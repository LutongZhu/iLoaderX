//! Enables developer-portal capabilities ("entitlements") on an App ID.
//!
//! Capabilities like Increased Memory Limit must be enabled on the App ID by
//! Apple; newly issued provisioning profiles then include them. This is a
//! developer-portal call only (no device), and the app must be signed and
//! installed again to pick up the change.
//!
//! Uses the developerservices2 JSON:API endpoint that Xcode uses (as do
//! GetMoreRam and `isideload::dev::app_ids::add_increased_memory_limit`).
//! Unlike isideload's version, the capability ID is a parameter and the body is
//! built with serde_json, so names containing quotes are escaped correctly.
//!
//! Swift holds the list, and Apple decides what a team may enable; only names
//! of the form Apple gives them are sent. Every capability goes in one request,
//! as GetMoreRam can send them; when Apple refuses them together, each is asked
//! for on its own, so one refusal doesn't affect the rest, and every result is
//! returned.

use std::ffi::c_char;
use std::panic::{catch_unwind, AssertUnwindSafe};

use isideload::dev::{app_ids::AppIdsApi, device_type::DeveloperDeviceType};
use serde::Serialize;

use crate::certs::CertSession;
use crate::error_text::{error_text, report_text};
use crate::ffi_util::{cstr, opt_str};

/// The content type this route speaks, for both request and response.
const JSON_API: &str = "application/vnd.api+json";

/// One App ID, flattened for Swift.
#[derive(Serialize)]
struct AppIdInfo {
    /// Apple's opaque id — what the capability call addresses.
    app_id_id: String,
    /// The reverse-DNS bundle identifier.
    identifier: String,
    name: String,
    /// When Apple frees the App ID, in Unix seconds; 0 when it gives no date
    /// (a paid team's App IDs don't expire). A free team's last 7 days.
    expires: i64,
}

/// What Apple said about one capability.
#[derive(Serialize)]
struct CapabilityResult {
    capability: String,
    ok: bool,
    /// Apple's message when `ok` is false, trimmed to something displayable.
    error: String,
}

/// `date` in Unix seconds, 0 for none (or one before 1970).
fn unix_seconds(date: Option<&plist::Date>) -> i64 {
    date.and_then(|d| {
        std::time::SystemTime::from(*d)
            .duration_since(std::time::UNIX_EPOCH)
            .ok()
    })
    .map_or(0, |d| d.as_secs() as i64)
}

/// List the team's App IDs as a JSON array of `AppIdInfo`.
///
/// # Safety
/// `session` must be a valid pointer from `cert_signin`; out pointers valid.
pub unsafe fn appid_list(
    session: *mut CertSession,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    if session.is_null() {
        *out_error = cstr("null session");
        return 2;
    }
    let session = &mut *session;

    let result = catch_unwind(AssertUnwindSafe(|| {
        let (rt, dev, team) = (&session.rt, &mut session.dev, &session.team);
        rt.block_on(async {
            let response = dev
                .list_app_ids(team, DeveloperDeviceType::Ios)
                .await
                .map_err(|e| format!("list app IDs failed: {}", report_text(&e)))?;
            tracing::info!("Entitlements: {} App ID(s)", response.app_ids.len());
            let infos: Vec<AppIdInfo> = response
                .app_ids
                .iter()
                .map(|a| AppIdInfo {
                    app_id_id: a.app_id_id.clone(),
                    identifier: a.identifier.clone(),
                    name: a.name.clone(),
                    expires: unix_seconds(a.expiration_date.as_ref()),
                })
                .collect();
            serde_json::to_string(&infos).map_err(|e| format!("serialize app IDs: {e}"))
        })
    }));

    match result {
        Ok(Ok(json)) => {
            *out_json = cstr(json);
            0
        }
        Ok(Err(e)) => {
            *out_error = cstr(e);
            1
        }
        Err(_) => {
            *out_error = cstr("panic while listing App IDs");
            2
        }
    }
}

/// Enable each capability in `capabilities` (comma-separated ids) on the App ID
/// with `app_id_id`. Always reports per-capability results in `*out_json`
/// unless the whole call failed before any request went out.
///
/// # Safety
/// `session` must be a valid pointer from `cert_signin`; the C strings valid;
/// out pointers valid and writable.
pub unsafe fn appid_enable(
    session: *mut CertSession,
    app_id_id: *const c_char,
    capabilities: *const c_char,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    if session.is_null() {
        *out_error = cstr("null session");
        return 2;
    }
    let session = &mut *session;
    let app_id_id = opt_str(app_id_id, "");
    let capabilities = opt_str(capabilities, "");
    if app_id_id.is_empty() {
        *out_error = cstr("empty App ID");
        return 2;
    }
    let wanted = match wanted_capabilities(&capabilities) {
        Ok(w) => w,
        Err(e) => {
            *out_error = cstr(e);
            return 2;
        }
    };

    let result = catch_unwind(AssertUnwindSafe(|| {
        let (rt, dev, team) = (&session.rt, &mut session.dev, &session.team);
        rt.block_on(async {
            // Fetch the App ID fresh: its identifier and name go into the request
            // body, and stale values would rename it.
            let listing = dev
                .list_app_ids(team, DeveloperDeviceType::Ios)
                .await
                .map_err(|e| format!("list app IDs failed: {}", report_text(&e)))?;
            let app = listing
                .app_ids
                .into_iter()
                .find(|a| a.app_id_id == app_id_id)
                .ok_or_else(|| format!("App ID {app_id_id} is no longer on this team"))?;

            let team_id = team.team_id.clone();
            let mut results: Vec<CapabilityResult> = Vec::with_capacity(wanted.len());

            // Every capability in one request, as GetMoreRam can send them: the
            // App ID ends up with all of them whether Apple adds the request's
            // list to its capabilities or puts it in their place. Only when
            // Apple refuses them together are they asked for one by one, to
            // say which one it refuses.
            if wanted.len() > 1 {
                let body = capabilities_body(&app.app_id_id, &team_id, &app.identifier, &app.name, &wanted);
                match patch_app_id(dev, &app.app_id_id, body).await {
                    Ok(()) => {
                        tracing::info!("Entitlements: {} enabled on {}", wanted.join(", "), app.identifier);
                        results.extend(wanted.iter().map(|c| CapabilityResult {
                            capability: c.clone(),
                            ok: true,
                            error: String::new(),
                        }));
                    }
                    Err(e) => {
                        tracing::warn!("Entitlements: refused together ({e}); asking for each on its own");
                    }
                }
            }
            if results.is_empty() {
                for capability in &wanted {
                    let body = capabilities_body(
                        &app.app_id_id,
                        &team_id,
                        &app.identifier,
                        &app.name,
                        std::slice::from_ref(capability),
                    );
                    match patch_app_id(dev, &app.app_id_id, body).await {
                        Ok(()) => {
                            tracing::info!("Entitlements: {capability} enabled on {}", app.identifier);
                            results.push(CapabilityResult {
                                capability: capability.clone(),
                                ok: true,
                                error: String::new(),
                            });
                        }
                        Err(error) => {
                            tracing::warn!("Entitlements: {capability} refused — {error}");
                            results.push(CapabilityResult { capability: capability.clone(), ok: false, error });
                        }
                    }
                }
            }

            serde_json::to_string(&results).map_err(|e| format!("serialize results: {e}"))
        })
    }));

    match result {
        Ok(Ok(json)) => {
            *out_json = cstr(json);
            0
        }
        Ok(Err(e)) => {
            *out_error = cstr(e);
            1
        }
        Err(_) => {
            *out_error = cstr("panic while enabling entitlements");
            2
        }
    }
}

/// The capabilities asked for, as Apple names them (`INCREASED_MEMORY_LIMIT`):
/// comma-separated, each once, in the order given. Only names of that form are
/// sent: anything else would be a request Apple can only refuse.
fn wanted_capabilities(csv: &str) -> Result<Vec<String>, String> {
    let mut wanted: Vec<String> = Vec::new();
    for name in csv.split(',').map(str::trim).filter(|s| !s.is_empty()) {
        if !valid_capability(name) {
            return Err(format!("not a capability: {name}"));
        }
        if !wanted.iter().any(|w| w == name) {
            wanted.push(name.to_string());
        }
    }
    if wanted.is_empty() {
        return Err("no capabilities requested".into());
    }
    Ok(wanted)
}

/// `^[A-Z][A-Z0-9_]{0,63}$`: a capability id as Apple writes them.
fn valid_capability(name: &str) -> bool {
    let b = name.as_bytes();
    !b.is_empty()
        && b.len() <= 64
        && b[0].is_ascii_uppercase()
        && b.iter().all(|c| c.is_ascii_uppercase() || c.is_ascii_digit() || *c == b'_')
}

/// The JSON:API body Xcode sends to change an App ID's capabilities
/// (StosSign's `updateAppID`, GetMoreRam's request): the App ID's own
/// attributes, as Apple has them, and one `bundleIdCapabilities` entry for each
/// capability to enable.
fn capabilities_body(app_id_id: &str, team_id: &str, identifier: &str, name: &str, capabilities: &[String]) -> String {
    let entries: Vec<serde_json::Value> = capabilities
        .iter()
        .map(|c| {
            serde_json::json!({
                "type": "bundleIdCapabilities",
                "attributes": { "settings": [], "enabled": true },
                "relationships": {
                    "capability": { "data": { "id": c, "type": "capabilities" } }
                }
            })
        })
        .collect();
    serde_json::json!({
        "data": {
            "relationships": { "bundleIdCapabilities": { "data": entries } },
            "id": app_id_id,
            "attributes": {
                "hasExclusiveManagedCapabilities": false,
                "teamId": team_id,
                "bundleType": "bundle",
                "identifier": identifier,
                "seedId": team_id,
                "name": name
            },
            "type": "bundleIds"
        }
    })
    .to_string()
}

/// Sends one capabilities PATCH for the App ID; Apple's words when it refuses.
async fn patch_app_id(
    dev: &mut isideload::dev::developer_session::DeveloperSession,
    app_id_id: &str,
    body: String,
) -> Result<(), String> {
    // Fetch headers per request: they carry a one-time anisette password that
    // can expire during a batch.
    let mut headers = dev
        .get_headers()
        .await
        .map_err(|e| format!("anisette headers: {}", report_text(&e)))?;
    // Set the JSON:API content type in this map, not on the builder.
    // `GrandSlam::patch` already sets `text/x-xml-plist`;
    // `RequestBuilder::headers` replaces same-named headers, while
    // `RequestBuilder::header` would add a second Content-Type, which Apple
    // rejects with an empty 400.
    for (name, value) in [("Content-Type", JSON_API), ("Accept", JSON_API)] {
        if let Ok(v) = value.parse() {
            headers.insert(name, v);
        }
    }
    let url = format!("https://developerservices2.apple.com/services/v1/bundleIds/{app_id_id}");
    let request = dev
        .get_grandslam_client()
        .patch(&url)
        .map_err(|e| format!("build request: {}", report_text(&e)))?;
    let response = request
        .headers(headers)
        .body(body)
        .send()
        .await
        .map_err(|e| format!("request failed: {}", error_text(&e)))?;
    let status = response.status();
    if status.is_success() {
        return Ok(());
    }
    let detail = response.text().await.unwrap_or_default();
    Err(summarize_apple_error(status.as_u16(), &detail))
}

/// Pull the human-readable part out of Apple's JSON:API error body, falling
/// back to the status code. Their payload is
/// `{"errors":[{"title":"...","detail":"..."}]}`, and the detail is the line
/// worth showing ("There is no capability matching ..." and the like).
fn summarize_apple_error(status: u16, body: &str) -> String {
    if let Ok(value) = serde_json::from_str::<serde_json::Value>(body) {
        if let Some(errors) = value.get("errors").and_then(|e| e.as_array()) {
            let messages: Vec<String> = errors
                .iter()
                .filter_map(|e| {
                    e.get("detail")
                        .or_else(|| e.get("title"))
                        .and_then(|d| d.as_str())
                        .map(|s| s.to_string())
                })
                .collect();
            if !messages.is_empty() {
                return messages.join("; ");
            }
        }
    }
    let trimmed = body.trim();
    if trimmed.is_empty() {
        format!("Apple returned HTTP {status}.")
    } else {
        // Truncate long bodies such as HTML error pages.
        let short: String = trimmed.chars().take(200).collect();
        format!("HTTP {status}: {short}")
    }
}

#[cfg(test)]
mod tests {
    use super::{capabilities_body, unix_seconds, wanted_capabilities};

    #[test]
    fn capabilities_are_apples_names_each_once() {
        assert_eq!(
            wanted_capabilities(" INCREASED_MEMORY_LIMIT, EXTENDED_VIRTUAL_ADDRESSING ,INCREASED_MEMORY_LIMIT,").unwrap(),
            vec!["INCREASED_MEMORY_LIMIT", "EXTENDED_VIRTUAL_ADDRESSING"]
        );
        for bad in ["", " , ", "increased_memory_limit", "A-B", "\"X\"", "1ABC"] {
            assert!(wanted_capabilities(bad).is_err(), "{bad:?}");
        }
        assert!(wanted_capabilities(&"A".repeat(64)).is_ok());
        assert!(wanted_capabilities(&"A".repeat(65)).is_err());
    }

    #[test]
    fn one_request_names_every_capability() {
        let body: serde_json::Value = serde_json::from_str(&capabilities_body(
            "ABC123",
            "TEAM123456",
            "com.example.app.TEAM123456",
            "Example \"App\"",
            &["INCREASED_MEMORY_LIMIT".into(), "EXTENDED_VIRTUAL_ADDRESSING".into()],
        ))
        .unwrap();
        let data = &body["data"];
        assert_eq!(data["id"], "ABC123");
        assert_eq!(data["type"], "bundleIds");
        let a = &data["attributes"];
        assert_eq!(a["teamId"], "TEAM123456");
        assert_eq!(a["seedId"], "TEAM123456");
        assert_eq!(a["identifier"], "com.example.app.TEAM123456");
        assert_eq!(a["name"], "Example \"App\"");
        assert_eq!(a["bundleType"], "bundle");
        assert_eq!(a["hasExclusiveManagedCapabilities"], false);
        let entries = data["relationships"]["bundleIdCapabilities"]["data"].as_array().unwrap();
        let ids: Vec<&str> = entries
            .iter()
            .map(|e| e["relationships"]["capability"]["data"]["id"].as_str().unwrap())
            .collect();
        assert_eq!(ids, ["INCREASED_MEMORY_LIMIT", "EXTENDED_VIRTUAL_ADDRESSING"]);
        for e in entries {
            assert_eq!(e["type"], "bundleIdCapabilities");
            assert_eq!(e["attributes"]["enabled"], true);
            assert_eq!(e["attributes"]["settings"], serde_json::json!([]));
            assert_eq!(e["relationships"]["capability"]["data"]["type"], "capabilities");
        }
    }
    use std::time::{Duration, UNIX_EPOCH};

    #[test]
    fn an_app_ids_expiry_in_unix_seconds() {
        let when = UNIX_EPOCH + Duration::from_secs(1_796_000_000);
        assert_eq!(unix_seconds(Some(&plist::Date::from(when))), 1_796_000_000);
        assert_eq!(unix_seconds(None), 0, "a paid team's App IDs have none");
    }
}
