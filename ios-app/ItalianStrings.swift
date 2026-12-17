import Foundation

/// Italian translations (same rules as `spanishStrings`).

let italianStrings: [String: String] = [

    // MARK: - Shared

    "Cancel": "Annulla",
    "Copy": "Copia",
    "Copy logs": "Copia log",
    "Email": "Email",
    "Password": "Password",
    "Install": "Installa",
    "Installing": "Installazione in corso",
    "Cancelling": "Annullamento in corso",
    "Installed": "Installato",
    "Something went wrong": "Qualcosa è andato storto",
    "an app by iamgasgass": "un'app di iamgasgass",
    "device": "dispositivo",

    // MARK: - Welcome

    "I have accepted the": "Ho letto e accetto i",
    "Start": "Inizia",

    // Pre-iOS 27: the pairing file has to be imported

    "You'll need a pairing file": "Ti servirà un file di abbinamento",
    "This iPhone runs iOS %@. Only iOS %@ can pair with itself, so you'll have to make a pairing file on a computer — with jitterbugpair or pymobiledevice3 — and import it in the app. iLoader X walks you through it.":
        "Questo iPhone usa iOS %@. Solo iOS %@ può abbinarsi da solo, quindi dovrai creare un file di abbinamento su un computer — con jitterbugpair o pymobiledevice3 — e importarlo nell'app. iLoader X ti guida passo passo.",

    // iOS 27 runs on this iPhone: recommended at setup

    "Update to iOS %@": "Aggiorna a iOS %@",
    "This iPhone can run iOS %@, where iLoader X works without a computer: the iPhone pairs with itself, so there's no pairing file to make. Update in Settings › General › Software Update.":
        "Questo iPhone può usare iOS %@, dove iLoader X funziona senza computer: l'iPhone si abbina da solo, quindi non serve creare un file di abbinamento. Aggiorna in Impostazioni › Generali › Aggiornamento software.",
    "OK": "OK",

    // MARK: - Account setup & Settings › Account

    "Sign in with your Apple ID": "Accedi con il tuo Apple ID",
    "Don't worry, these are stored locally":
        "Tranquillo, restano salvati solo su questo iPhone",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in.":
        "Salvato nel portachiavi di questo iPhone e inviato solo ad Apple durante l'accesso.",
    "Continue": "Continua",
    "Set this up later": "Configuralo più tardi",
    "Add Apple ID": "Aggiungi Apple ID",
    "Edit Apple ID": "Modifica Apple ID",
    "Save": "Salva",
    "Enter the password again to save this Apple ID.":
        "Inserisci di nuovo la password per salvare questo Apple ID.",
    "Account": "Account",
    "In use": "In uso",
    "Edit": "Modifica",
    "Remove": "Rimuovi",
    "No Apple ID saved yet. Add one and iLoader X will use it for every sign-in.":
        "Nessun Apple ID salvato. Aggiungine uno e iLoader X lo userà per ogni accesso.",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in. Swipe a row to edit its password or remove it.":
        "Salvato nel portachiavi di questo iPhone e inviato solo ad Apple durante l'accesso. Scorri una riga per modificarne la password o per rimuoverla.",
    "Remove this Apple ID?": "Rimuovere questo Apple ID?",
    "“%@” and its saved password will be deleted from this iPhone. Nothing changes on your Apple account.":
        "“%@” e la password salvata verranno eliminati da questo iPhone. Il tuo account Apple non cambia.",
    "This iPhone's keychain refused to store the password (error %d), so it's kept only until iLoader X quits.":
        "Il portachiavi di questo iPhone ha rifiutato di salvare la password (errore %d), quindi resta in memoria solo finché iLoader X è aperto.",
    "No Apple ID saved. Add one in Settings › Account.":
        "Nessun Apple ID salvato. Aggiungine uno in Impostazioni › Account.",

    "Add your Apple ID": "Aggiungi il tuo Apple ID",
    "Open Settings with the gear at the top right.":
        "Apri le Impostazioni con l'ingranaggio in alto a destra.",
    "Under Account, tap “Add Apple ID” and enter your email and password.":
        "Nella sezione Account, tocca “Aggiungi Apple ID” e inserisci email e password.",

    // MARK: - Tabs, Tools menu & two-factor prompt

    "Tools": "Strumenti",

    // MARK: - Tabs & two-factor prompt

    "Pairing": "Abbinamento",
    "Certificates": "Certificati",
    "Two-Factor Code": "Codice di verifica",
    "6-digit code": "Codice a 6 cifre",
    "Submit": "Invia",
    "Enter the code Apple just sent to your trusted device.":
        "Inserisci il codice che Apple ha appena inviato al tuo dispositivo.",
    "Enter the code Apple texted to %@.":
        "Inserisci il codice che Apple ha inviato via SMS al %@.",
    "Enter the code Apple texted to your phone.":
        "Inserisci il codice che Apple ha inviato via SMS al tuo telefono.",
    "Apple is calling %@. Enter the code you hear.":
        "Apple sta chiamando il %@. Inserisci il codice che senti.",
    "Apple is calling your phone. Enter the code you hear.":
        "Apple sta chiamando il tuo telefono. Inserisci il codice che senti.",
    "Choose how Apple should send your verification code.":
        "Scegli come Apple deve inviarti il codice di verifica.",
    "Choose How to Get a Code":
        "Scegli come ricevere il codice",
    "Verify":
        "Verifica",
    "Didn't get it?":
        "Non l'hai ricevuto?",
    "Send a new code to my devices":
        "Invia un nuovo codice ai miei dispositivi",
    "Text me a new code":
        "Inviami un nuovo codice via SMS",
    "Call me again":
        "Chiamami di nuovo",
    "Send a code to my Apple devices":
        "Invia un codice ai miei dispositivi Apple",
    "Text %@":
        "SMS al %@",
    "Call %@":
        "Chiama il %@",
    "Checking the code…":
        "Verifica del codice…",
    "Requesting a new code…":
        "Richiesta di un nuovo codice…",
    "Sending a code to your devices…":
        "Invio di un codice ai tuoi dispositivi…",
    "Texting a code to %@…":
        "Invio del codice via SMS al %@…",
    "Calling %@…":
        "Chiamata al %@…",

    // MARK: - Install tab

    "Tunnel connected": "Tunnel connesso",
    "Tunnel off": "Tunnel disattivato",
    "Update available": "Aggiornamento disponibile",
    "iLoader X %@ is available — you're on %@.":
        "iLoader X %@ è disponibile — tu hai la %@.",
    "Get the latest version": "Scarica l'aggiornamento",

    // Release notes (About, the update banner's "What's new")

    "Release notes": "Note di rilascio",
    "What changed in each version, from GitHub.": "Cosa è cambiato in ogni versione, da GitHub.",
    "New": "Nuova",
    "No notes for this version.": "Nessuna nota per questa versione.",
    "View on GitHub": "Vedi su GitHub",
    "Open on GitHub": "Apri su GitHub",
    "Couldn't load the release notes. Check your connection and try again.":
        "Impossibile caricare le note di rilascio. Controlla la connessione e riprova.",
    "GitHub is limiting requests from this network. Try again in a few minutes.":
        "GitHub sta limitando le richieste da questa rete. Riprova tra qualche minuto.",

    "From the website": "Dal sito web",
    "Sign it with your Apple ID": "Firmala con il tuo Apple ID",
    "Install it in LiveContainer": "Installala in LiveContainer",
    "LiveContainer isn't installed on this iPhone.": "LiveContainer non è installato su questo iPhone.",
    "Release": "Canale",
    "Reinstall": "Reinstalla",
    "Install %@": "Installa %@",
    "Custom .ipa": "IPA personalizzato",
    "Import .ipa": "Importa .ipa",
    "Importing…": "Importazione…",
    "Replace": "Sostituisci",
    "or": "oppure",
    "Paste a download link": "Incolla un link di download",
    "iLoader X recognizes this as %@ and sets it up just like its own download.":
        "iLoader X lo riconosce come %@ e lo configura proprio come se l'avesse scaricato da sé.",
    "Downloading… %d%%": "Download… %d%%",
    "iOS %@ required": "Serve iOS %@",
    "This iPhone runs iOS %@, which iLoader X can't install on. Update to iOS %@ or later in Settings › General › Software Update.":
        "Questo iPhone ha iOS %@, su cui iLoader X non può installare nulla. Aggiorna a iOS %@ in Impostazioni › Generali › Aggiornamento software.",
    "Pairing code": "Codice di abbinamento",
    "Type this into the prompt in Settings.":
        "Scrivi questo codice nella richiesta che compare in Impostazioni.",
    "Install stopped": "Installazione interrotta",
    "Close": "Chiudi",
    "Yes": "Sì",
    "No": "No",
    "Closing this popup will end the process. Are you sure?":
        "Chiudere questo popup interromperà il processo. Vuoi continuare?",
    "Cancel the install?": "Annullare l'installazione?",
    "%@ is installed. Finish the trust step above to open it.":
        "%@ è installato. Completa il passaggio di autorizzazione qui sopra per aprirlo.",
    "%@ is installed. Finish the trust step below to open it.":
        "%@ è installato. Completa il passaggio di autorizzazione qui sotto per aprirlo.",
    "Success: last steps": "Fatto: ultimi passaggi",
    "Action needed": "Serve il tuo intervento",
    "Step %@ of %@": "Passaggio %@ di %@",
    "Show all steps": "Mostra tutti i passaggi",
    "Show fewer steps": "Mostra meno passaggi",

    // MARK: - LocalDevVPN

    "LocalDevVPN isn't connected. Connect it, then try again.":
        "LocalDevVPN non è connessa. Connettila e riprova.",
    "If GitHub is blocked where you are, use a VPN that can proxy your traffic too: iOS runs one VPN at a time, so a local-only tunnel leaves nothing to download SideStore through.":
        "Se GitHub è bloccato dove sei, usa una VPN che sappia anche instradare il tuo traffico: iOS esegue una VPN alla volta, quindi un tunnel solo locale non lascia nulla da cui scaricare SideStore.",

    // MARK: - Install steps

    "Get pairing file": "Ottieni il file di abbinamento",
    "Open the device link": "Aprire il collegamento al dispositivo",
    "Sign in to Apple ID": "Accedere con l'Apple ID",
    "Download %@": "Scaricare %@",
    "Use your imported IPA": "Usa l'IPA importato",
    "Use a custom .ipa instead": "Usa invece un .ipa personalizzato",
    "Pick an .ipa to install.": "Scegli il file .ipa da installare.",
    "Signed with the Apple ID and installed as it is, without a pairing file.": "Firmato con l'Apple ID e installato così com'è, senza file di abbinamento.",
    "Open %@.": "Apri %@.",
    "Sign the app": "Firmare l'app",
    "Finish setup": "Completare la configurazione",

    // MARK: - Pairing tab

    "Pairing file ready": "File di abbinamento pronto",
    "No pairing file": "Nessun file di abbinamento",
    "Pairing file": "File di abbinamento",
    "Pairing…": "Abbinamento…",
    "Regenerate": "Rigenera",
    "Generate pairing file": "Genera il file di abbinamento",
    "Export pairing file": "Esporta il file di abbinamento",
    "Pair in Settings": "Abbina in Impostazioni",
    "Install into an app": "Installa in un'app",
    "Scanning": "Ricerca in corso",
    "Rescan apps": "Cerca di nuovo",
    "Scan installed apps": "Cerca le app installate",
    "%d supported app installed": "%d app compatibile installata",
    "%d supported apps installed": "%d app compatibili installate",
    "No supported apps found": "Nessuna app compatibile trovata",
    "Install an app like SideStore, StikDebug, or Feather first, then rescan.":
        "Installa prima un'app come SideStore, StikDebug o Feather, poi cerca di nuovo.",
    "Install pairing": "Installa l'abbinamento",
    "Pairing file ready. You can export it or install it into an app below.":
        "File di abbinamento pronto. Puoi esportarlo o installarlo in un'app qui sotto.",
    "Pairing file installed into %@.": "File di abbinamento installato in %@.",
    "Install pairing into all apps": "Installa l'abbinamento in tutte le app",
    "Installing into all apps": "Installazione in tutte le app",
    "Pairing file installed into all %d apps.": "File di abbinamento installato in tutte le %d app.",
    "Couldn't write into %@.": "Impossibile scrivere in %@.",
    "The %@ record isn't a plist dictionary.": "Il record %@ non è un dizionario plist.",

    // Importing a pairing file (required below iOS 27, under Advanced from 27)

    "Import pairing file": "Importa il file di abbinamento",
    "How do I make one?": "Come lo creo?",
    "(Optional)": "(Facoltativo)",
    "imported pairing file": "file di abbinamento importato",
    "No pairing file yet — tap “Import pairing file” first.":
        "Nessun file di abbinamento — tocca prima “Importa il file di abbinamento”.",
    "Pairing file missing — import it first.": "File di abbinamento mancante: importalo prima.",
    "%@ isn't a pairing file. Pick the file your computer made — a .mobiledevicepairing or .plist holding this iPhone's pair record.":
        "%@ non è un file di abbinamento. Scegli il file creato dal tuo computer — un .mobiledevicepairing o .plist che contiene il record di abbinamento di questo iPhone.",
    "iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.":
        "iOS %@ non può creare il proprio file di abbinamento: serve iOS %@. Importane uno creato su un computer in “File di abbinamento”, poi riprova.",

    // MARK: - Pairing service status

    "not paired": "non abbinato",
    "connected": "connesso",
    "requesting Local Network…": "richiesta di accesso alla rete locale…",
    "Local Network denied": "accesso alla rete locale negato",
    "waiting for device…": "in attesa del dispositivo…",
    "advertising — open Settings › Privacy & Security › Developer Mode":
        "in ascolto — apri Impostazioni › Privacy e sicurezza › Modalità sviluppatore",
    "enter PIN %@ in Settings": "inserisci il PIN %@ in Impostazioni",
    "paired: %@ (%dB)": "abbinato: %@ (%d B)",
    "failed: empty pairing file": "errore: file di abbinamento vuoto",
    "failed: %@": "errore: %@",
    "Pairing is already in progress.": "C'è già un abbinamento in corso.",
    "Local Network permission is off. Enable it in Settings › iLoader X › Local Network, then try again.":
        "Il permesso Rete locale è disattivato. Attivalo in Impostazioni › iLoader X › Rete locale, poi riprova.",
    "Pairing produced an empty file. Make sure you approved the pairing request, then try again.":
        "L'abbinamento ha prodotto un file vuoto. Assicurati di aver accettato la richiesta di abbinamento, poi riprova.",

    // MARK: - Certificates tab

    "Revoke this certificate?": "Revocare questo certificato?",
    "Revoke": "Revoca",
    "Revoking": "Revoca in corso",
    "“%@” will be revoked. Apps already signed with it will stop launching on every device. This can't be undone.":
        "“%@” verrà revocato. Le app già firmate con questo certificato smetteranno di aprirsi su tutti i dispositivi. L'operazione non può essere annullata.",
    "Refreshing": "Aggiornamento in corso",
    "Signing in": "Accesso in corso",
    "Refresh": "Aggiorna",
    "Load certificates": "Carica i certificati",
    "%d certificate(s)": "%d certificato/i",
    "No certificates": "Nessun certificato",
    "This Apple ID has no development certificates to revoke.":
        "Questo Apple ID non ha certificati di sviluppo da revocare.",
    "Expired": "Scaduto",
    "Expires %@": "Scade il %@",
    "Unnamed certificate": "Certificato senza nome",
    "This certificate has no serial number, so it can't be revoked.":
        "Questo certificato non ha un numero di serie, quindi non può essere revocato.",

    // Export: the certificate iLoader X signs with, as a .p12
    "This certificate has no serial number, so it can't be exported.":
        "Questo certificato non ha un numero di serie, quindi non può essere esportato.",
    "Only the certificate iLoader X signs with can be exported: the private key of any other stays on the device that asked Apple for it.":
        "Si può esportare solo il certificato con cui firma iLoader X: la chiave privata di ogni altro resta sul dispositivo che l'ha chiesto ad Apple.",
    "Couldn't export the certificate: %@": "Impossibile esportare il certificato: %@",
    "Export certificate": "Esporta il certificato",
    "Password (optional)": "Password (facoltativa)",
    "Export": "Esporta",
    "Exporting": "Esportazione",
    "Saves this certificate and its private key as a .p12 file, for another signing app or a computer to sign with. Choose a password, which you'll need to import the file, or leave it empty: signing apps import it without one, but a Mac won't. Keep the file to yourself.":
        "Salva questo certificato e la sua chiave privata in un file .p12, con cui un'altra app di firma o un computer può firmare. Scegli una password, che ti servirà per importare il file, oppure lascia il campo vuoto: le app di firma lo importano anche senza, un Mac invece no. Non darlo a nessuno.",
    "iLoader X can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it.":
        "iLoader X può esportare solo il certificato con cui firma, e nessuno di questi lo è: la chiave privata di un certificato resta sul dispositivo che l'ha chiesto ad Apple.",
    "iLoader X signs with this one": "iLoader X firma con questo",
    "SideInstaller can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it.":
        "SideInstaller può esportare solo il certificato con cui firma, e nessuno di questi lo è: la chiave privata di un certificato resta sul dispositivo che l'ha chiesto ad Apple.",
    "SideInstaller signs with this one": "SideInstaller firma con questo",
    "iLoader X itself is signed with this one": "iLoader X stesso è firmato con questo",

    // MARK: - SideStore's certificate (sidestore://certificate)

    "Use SideStore's certificate": "Usa il certificato di SideStore",
    "Checking the certificate": "Verifica del certificato",
    "SideStore opens and sends back its certificate. iLoader X then signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideStore si apre e restituisce il suo certificato. Poi iLoader X firma anche con quello, così con un Apple ID gratuito nessuna delle due app deve revocare quello dell'altra.",
    "Apple won't issue a second signing certificate for this Apple ID. If SideStore made the one it has, iLoader X can sign with that one too, and nothing is revoked. Revoking it lets the install continue as well — but it can't be undone.":
        "Apple non rilascia un secondo certificato di firma per questo Apple ID. Se quello che c'è l'ha creato SideStore, iLoader X può firmare anche con quello, senza revocare nulla. Anche revocarlo fa proseguire l'installazione, ma è un'operazione irreversibile.",
    "If SideStore made it, tap “Use SideStore's certificate” above: iLoader X signs with that one too, and nothing is revoked.":
        "Se l'ha creato SideStore, tocca “Usa il certificato di SideStore” qui sopra: iLoader X firma anche con quello e non viene revocato nulla.",
    "iLoader X signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.":
        "D'ora in poi iLoader X firma con “%@”. Non è stato revocato nulla, quindi le app già firmate con esso continuano a funzionare.",
    "iLoader X already signs with “%@”.": "iLoader X firma già con “%@”.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed.":
        "Quel certificato non è di questo Apple ID: è stato revocato, oppure appartiene a un altro Apple ID (forse SideStore ha effettuato l'accesso con un altro). Non è stato modificato nulla.",
    "Couldn't use that certificate: %@": "Impossibile usare quel certificato: %@",
    "SideStore isn't installed on this iPhone, so there's no certificate to get from it.":
        "SideStore non è installato su questo iPhone, quindi non c'è nessun certificato da prendere.",
    "Inside LiveContainer, SideStore can't send its certificate back to iLoader X, and LiveContainer doesn't hold one yet. In LiveContainer's Settings, tap “Import Certificate From SideStore” (sign in to SideStore first if it has no certificate), then try again here.":
        "Dentro LiveContainer, SideStore non può restituire il suo certificato a iLoader X, e LiveContainer non ne ha ancora uno. Nelle Settings di LiveContainer tocca “Import Certificate From SideStore” (prima accedi a SideStore se non ha un certificato), poi riprova qui.",
    "The certificate LiveContainer holds for SideStore isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed. If SideStore has made a new one since, tap “Refresh Certificate from SideStore” in LiveContainer's Settings, then try again here.":
        "Il certificato che LiveContainer conserva per SideStore non è di questo Apple ID: è stato revocato, oppure appartiene a un altro Apple ID. Non è stato modificato nulla. Se nel frattempo SideStore ne ha creato uno nuovo, tocca “Refresh Certificate from SideStore” nelle Settings di LiveContainer, poi riprova qui.",
    "iLoader X takes SideStore's certificate from LiveContainer and signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "iLoader X prende il certificato di SideStore da LiveContainer e firma anche con quello, così con un Apple ID gratuito nessuna delle due app deve revocare quello dell'altra.",
    "Sign with this certificate?": "Firmare con questo certificato?",
    "A link sent iLoader X a signing certificate. Only use it if you asked for one: iLoader X will sign apps with it from now on, in place of its own. It's used only if it's one of your Apple ID's certificates.":
        "Un link ha inviato a iLoader X un certificato di firma. Usalo solo se l'hai chiesto tu: d'ora in poi iLoader X firmerà le app con esso, al posto del proprio. Viene usato solo se è uno dei certificati del tuo Apple ID.",
    "Use it": "Usalo",
    "That link was meant to carry a signing certificate, but what it holds can't be read.":
        "Quel link doveva contenere un certificato di firma, ma il contenuto non si può leggere.",

    // MARK: - Location tab

    "Location spoofing": "Simulazione posizione",
    "Not simulating": "Non in simulazione",
    "Simulated": "Simulata",
    "Pick a place": "Scegli un luogo",
    "Search for a place": "Cerca un luogo",
    "Nothing found for “%@”.": "Nessun risultato per “%@”.",
    "Set location": "Imposta posizione",
    "Setting": "Impostazione",
    "Reset to real location": "Torna alla posizione reale",
    "Location set to %@.": "Posizione impostata su %@.",
    "Location reset. The device is using its own again.":
        "Posizione ripristinata. Il dispositivo usa di nuovo la sua.",
    "That isn't a valid coordinate.": "Quella coordinata non è valida.",
    "Location session closed — set it up again.":
        "La sessione di posizione è chiusa: preparala di nuovo.",
    "Downloading %@ failed (HTTP %d).": "Il download di %@ non è riuscito (HTTP %d).",
    "Couldn't build the download URL for %@.": "Impossibile costruire l'URL di download per %@.",

    // Location › saved places and GPX routes.
    "Saved places": "Luoghi salvati",
    "Save this place": "Salva questo luogo",
    "Name": "Nome",
    "Show on map": "Mostra sulla mappa",
    "Tap Save under the map to keep the spot under the pin. Tapping a saved place sets it straight away.":
        "Tocca Salva sotto la mappa per tenere il punto sotto la puntina. Toccando un luogo salvato lo imposti subito.",
    "Play a GPX route": "Riproduci un percorso GPX",
    "Import a GPX, KML or GeoJSON file, or a list of coordinates, and the device moves along it at the speed you pick, then stays at its last point.":
        "Importa un file GPX, KML o GeoJSON, o un elenco di coordinate: il dispositivo lo percorre alla velocità che scegli, poi resta sull'ultimo punto.",
    "Import GPX file": "Importa file GPX",
    "Couldn't read %@ as a GPX file.": "Impossibile leggere %@ come file GPX.",
    "Couldn't read %@ as a route. Import a GPX, KML or GeoJSON file, or one with a latitude and longitude on each line.":
        "Impossibile leggere %@ come percorso. Importa un file GPX, KML o GeoJSON, o un file con una latitudine e una longitudine per riga.",
    "%@ has no track, route or waypoints in it.": "%@ non contiene tracce, percorsi o waypoint.",
    "As recorded": "Come registrato",
    "Walk": "A piedi",
    "Cycle": "In bici",
    "Drive": "In auto",
    "Speed": "Velocità",
    "Play route": "Riproduci percorso",
    "Playing route · %d%%": "Percorso in corso · %d%%",
    "Stop here": "Fermati qui",
    "%@ of %@": "%@ di %@",
    "Route finished. The device stays at its last point.":
        "Percorso finito. Il dispositivo resta sull'ultimo punto.",
    "Route stopped. The device stays where it got to.":
        "Percorso fermato. Il dispositivo resta dove è arrivato.",
    "Route playback stopped: %@": "Riproduzione del percorso interrotta: %@",
    // Location › planned routes (OpenStreetMap).
    "Add stop": "Aggiungi tappa",
    "Add as stop": "Aggiungi come tappa",
    "Plan a route": "Pianifica un percorso",
    "Travel by": "Mezzo",
    "Goes along each street at its speed limit, from OpenStreetMap. A street without one mapped gets the usual limit for its kind of road.":
        "Percorre ogni strada al suo limite di velocità, secondo OpenStreetMap. Una strada senza limite mappato prende quello abituale per il suo tipo di strada.",
    "Rides streets and paths a bike can take, at a cycling pace.":
        "Percorre strade e sentieri adatti alla bici, a un ritmo da ciclista.",
    "Walks streets and paths at a walking pace.": "Percorre strade e sentieri a passo d'uomo.",
    "Start where the device is": "Parti da dove si trova il dispositivo",
    "Move the map so the pin is on a place, then tap Add stop. Add as many as you like: the route goes to each in order.":
        "Sposta la mappa in modo che la puntina sia su un luogo, poi tocca Aggiungi tappa. Aggiungine quante vuoi: il percorso passa da ognuna in ordine.",
    "The device's location": "Posizione del dispositivo",
    "Stop %d": "Tappa %d",
    "Clear stops": "Cancella tappe",
    "Move up": "Sposta su",
    "Move down": "Sposta giù",
    "Find route": "Trova percorso",
    "Finding route": "Ricerca del percorso",
    "Add one more stop to plan a route.": "Aggiungi un'altra tappa per pianificare un percorso.",
    "Routes from OpenStreetMap, © OpenStreetMap contributors":
        "Percorsi da OpenStreetMap, © contributori di OpenStreetMap",
    "Speed limits are mapped for all of it.":
        "I limiti di velocità sono mappati su tutto il percorso.",
    "Speed limits are mapped for %d%% of it; the rest is estimated.":
        "I limiti di velocità sono mappati sul %d%% del percorso; il resto è stimato.",
    "Average %@": "Media %@",
    "Speed limit %@": "Limite di velocità %@",
    "No speed limit · going %@": "Nessun limite di velocità · a %@",
    "No limit mapped · going %@": "Nessun limite mappato · a %@",
    "Going %@": "A %@",
    "No street name": "Strada senza nome",
    "Estimated speed limit %@": "Limite di velocità stimato %@",
    "No speed limit": "Nessun limite di velocità",
    "No route found between these stops. Move them onto roads or paths, or travel another way.":
        "Nessun percorso trovato tra queste tappe. Spostale su strade o sentieri, o prova un altro mezzo.",
    "A stop is too far from any road or path. Move it closer and try again.":
        "Una tappa è troppo lontana da qualsiasi strada o sentiero. Avvicinala e riprova.",
    "Too many stops for the route server. Take some out and try again.":
        "Troppe tappe per il server dei percorsi. Togline qualcuna e riprova.",
    "That route is too long for the route server. Make it shorter, or split it up.":
        "Questo percorso è troppo lungo per il server dei percorsi. Accorcialo o dividilo.",
    "The route server is busy. Try again in a minute.":
        "Il server dei percorsi è occupato. Riprova tra un minuto.",
    "The route server couldn't plan this route (%@).":
        "Il server dei percorsi non è riuscito a pianificare questo percorso (%@).",

    // MARK: - Entitlements tab

    "Entitlements": "Permessi",
    "Load apps": "Carica le app",
    "%d App ID": "%d App ID",
    "%d App IDs": "%d App ID",
    "No App IDs": "Nessun App ID",
    "This Apple ID hasn't registered any apps yet. Install something with iLoader X first, then come back.":
        "Questo Apple ID non ha ancora registrato nessuna app. Installane una con iLoader X, poi torna qui.",
    "Memory and performance": "Memoria e prestazioni",
    "Other free capabilities": "Altre funzionalità gratuite",
    "Beta": "Beta",
    "Recommended": "Consigliati",
    "Select all": "Seleziona tutto",
    "None": "Nessuno",
    "Enable %d selected": "Attiva %d selezionati",
    "Asking Apple": "Richiesta ad Apple",
    "%d of %d enabled": "%d di %d attivati",
    "Install the app again for these to take effect.":
        "Installa di nuovo l'app perché abbiano effetto.",

    // MARK: - Sideloaded apps tab

    "Sideloaded apps": "App sideloadate",
    "Reading the device": "Lettura del dispositivo",

    // Refresh all: signing the installed apps again.
    "iOS %@ isn't supported — iLoader X needs iOS %@ or later.":
        "iOS %@ non è supportato: iLoader X richiede iOS %@ o successivo.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Under Tools › Certificates, use SideStore's certificate or revoke that one, then refresh again.":
        "Apple non rilascia un certificato di firma per questo Apple ID: segnala che ne esiste già uno (errore 7460). In Strumenti › Certificati usa il certificato di SideStore o revoca quello, poi rinnova di nuovo.",
    "An install is already running. Wait for it to finish, then refresh.":
        "C'è già un'installazione in corso. Aspetta che finisca, poi rinnova.",
    "Getting ready": "Preparazione",
    "Stopping after this app": "In arresto dopo questa app",
    "Refreshing %@": "Rinnovo di %@",
    "Signed by team %@, not the one you're signed in as — refreshing it here would install a second copy.":
        "Firmata dal team %@, non da quello con cui hai fatto accesso: rinnovarla qui installerebbe una seconda copia.",
    "Refreshed. Its seven days start again now.":
        "Rinnovata. I suoi sette giorni ripartono adesso.",
    "Nothing was refreshed.": "Non è stato rinnovato niente.",
    "Refreshed %d of %d apps.": "Rinnovate %d app su %d.",
    "Refresh all apps?": "Rinnovare tutte le app?",
    "Refresh all": "Rinnova tutte",
    "%@ will be signed again with your Apple ID and installed over the copy on this device. It keeps its data, and its seven days start over.":
        "%@ verrà firmata di nuovo con il tuo Apple ID e installata sopra la copia presente su questo dispositivo. Mantiene i suoi dati e i suoi sette giorni ripartono.",
    "%d apps will be signed again with your Apple ID and installed over the copies on this device. They keep their data, and their seven days start over.":
        "%d app verranno firmate di nuovo con il tuo Apple ID e installate sopra le copie presenti su questo dispositivo. Mantengono i loro dati e i loro sette giorni ripartono.",
    "%d app can be signed again from an IPA already on this iPhone.":
        "%d app può essere firmata di nuovo da un IPA già presente su questo iPhone.",
    "%d apps can be signed again from IPAs already on this iPhone.":
        "%d app possono essere firmate di nuovo da IPA già presenti su questo iPhone.",
    "Reload": "Ricarica",
    "Waiting": "In attesa",
    "In progress": "In corso",
    "Failed": "Non riuscito",
    "%d app here has no IPA in iLoader X, so it can't be refreshed from this page. Refresh it in whatever installed it, or import its .ipa first.":
        "%d app qui non ha un IPA in iLoader X, quindi non può essere rinnovata da questa pagina. Rinnovala nell'app che l'ha installata, oppure importa prima il suo .ipa.",
    "%d apps here have no IPA in iLoader X, so they can't be refreshed from this page. Refresh them in whatever installed them, or import their .ipa first.":
        "%d app qui non hanno un IPA in iLoader X, quindi non possono essere rinnovate da questa pagina. Rinnovale nell'app che le ha installate, oppure importa prima i loro .ipa.",
    "%d app": "%d app",
    "%d apps": "%d app",
    "%d app needs refreshing": "%d app da rinnovare",
    "%d apps need refreshing": "%d app da rinnovare",
    "No sideloaded apps": "Nessuna app sideloadata",
    "Nothing on this device was installed with a provisioning profile. App Store apps don't expire, so they aren't listed here.":
        "Niente su questo dispositivo è stato installato con un profilo di provisioning. Le app dell'App Store non scadono, quindi non compaiono qui.",
    "No matching profile": "Nessun profilo corrispondente",
    "Expires today": "Scade oggi",
    "Expires tomorrow": "Scade domani",
    "Expires in %d days — %@": "Scade tra %d giorni — %@",
    "Expired %@": "Scaduto il %@",
    "Unused profiles": "Profili inutilizzati",
    "Issued to App IDs no installed app is running on.":
        "Rilasciati per App ID su cui non gira nessuna app installata.",
    "Older profiles": "Profili più vecchi",
    "Bundle identifier": "Identificativo bundle",
    "App ID": "App ID",
    "Version": "Versione",
    "Profile name": "Nome del profilo",
    "Team": "Team",
    "Team ID": "ID del team",
    "Issued": "Rilasciato",
    "Profile UUID": "UUID del profilo",
    "Capabilities": "Funzionalità",
    "Wildcard App ID — it covers any bundle id under it, and can't carry app-specific capabilities.":
        "App ID con carattere jolly: copre qualsiasi bundle id sotto di sé e non può contenere funzionalità specifiche di un'app.",
    "The device has no provisioning profile for this App ID. The app may already have stopped launching — install it again to fix that.":
        "Il dispositivo non ha un profilo di provisioning per questo App ID. L'app potrebbe già aver smesso di avviarsi: installala di nuovo per risolvere.",

    // MARK: - Side by Side tool

    // The tool's name is left in English everywhere, as SideStore's is.
    "Side by Side": "Side by Side",
    "Pair with their iPhone": "Abbinarsi al loro iPhone",
    "Install on their iPhone": "Installare sul loro iPhone",
    "The iPhone that paired was this one. Pair from their iPhone's Settings instead. To install on this iPhone, use the Install tab.":
        "L'iPhone che si è abbinato è questo. Abbina dalle Impostazioni del loro iPhone. Per installare su questo iPhone, usa la scheda Installa.",
    "Enter the Apple ID to sign with, and its password.":
        "Inserisci l'Apple ID con cui firmare e la sua password.",
    "Wi-Fi is off. Both iPhones have to be on the same Wi-Fi network for this to work.":
        "Il Wi-Fi è spento. Entrambi gli iPhone devono essere sulla stessa rete Wi-Fi perché funzioni.",
    "The release download wasn't an IPA. GitHub may be returning an error page, so try again in a minute.":
        "Il download della release non era un IPA. GitHub potrebbe restituire una pagina di errore: riprova tra un minuto.",
    "Couldn't download the latest iLoader X release: %@":
        "Impossibile scaricare l'ultima release di iLoader X: %@",
    "No iLoader X IPA downloaded.": "Nessun IPA di iLoader X scaricato.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). One has to be revoked first. Use the Certificates tool if this is the Apple ID saved in Settings › Account, or developer.apple.com signed in as it otherwise.":
        "Apple non rilascia un certificato di firma per questo Apple ID: segnala che ne esiste già uno (errore 7460). Bisogna prima revocarne uno: con lo strumento Certificati se questo è l'Apple ID salvato in Impostazioni › Account, altrimenti su developer.apple.com effettuando l'accesso con quell'account.",
    "Apple wouldn't register their iPhone with this Apple ID's developer team, so it won't issue a provisioning profile. %@":
        "Apple non ha registrato il loro iPhone nel team di sviluppo di questo Apple ID, quindi non rilascerà un profilo di provisioning. %@",
    "No pair record for their iPhone.": "Nessun record di abbinamento per il loro iPhone.",
    "The link to their iPhone dropped. Start again.":
        "Il collegamento con il loro iPhone è caduto: ricomincia.",
    "Set up someone else's iPhone": "Configura l'iPhone di un'altra persona",
    "Same Wi-Fi network": "Stessa rete Wi-Fi",
    "Apple ID to sign with": "Apple ID con cui firmare",
    "Waiting for them to pair in Settings…":
        "In attesa che abbinino l'iPhone in Impostazioni…",
    "Waiting for them to enter the code…":
        "In attesa che inseriscano il codice…",
    "Pair their iPhone in Settings":
        "Abbina il loro iPhone in Impostazioni",
    "Their iPhone won't ask by itself. Pairing starts from its Settings.":
        "Il loro iPhone non lo chiederà da solo: l'abbinamento parte dalle sue Impostazioni.",
    "On their iPhone, open Settings › Privacy & Security › Developer Mode.":
        "Sul loro iPhone, apri Impostazioni › Privacy e sicurezza › Modalità sviluppatore.",
    "Tap “Pair with %@”.":
        "Tocca “Abbina a %@”.",
    "Enter their iPhone’s passcode if it asks for it.":
        "Inserisci il codice del loro iPhone se lo chiede.",
    "Type the code that appears here into the prompt on their iPhone.":
        "Scrivi il codice che compare qui nella richiesta sul loro iPhone.",
    "Type this into the prompt on their iPhone.":
        "Scrivi questo codice nella richiesta che compare sul loro iPhone.",
    "iLoader X is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or an earlier attempt here. Finish that pairing, or close and reopen iLoader X, then try again.":
        "iLoader X sta già aspettando che un iPhone si abbini: dalla scheda Installa, dalla pagina Abbinamento o da un tentativo precedente qui. Completa quell'abbinamento, oppure chiudi e riapri iLoader X, poi riprova.",
    "Pairing with their iPhone didn't finish: %@":
        "L'abbinamento con il loro iPhone non è stato completato: %@",
    "Their iPhone at %@ refused the connection. It only accepts one while Developer Mode is on, and iOS asks to confirm Developer Mode again after every restart: on their iPhone, turn it on under Settings › Privacy & Security › Developer Mode, then try again.":
        "Il loro iPhone su %@ ha rifiutato la connessione. La accetta solo con la Modalità sviluppatore attiva, e iOS chiede di confermarla di nuovo dopo ogni riavvio: sul loro iPhone, attivala in Impostazioni › Privacy e sicurezza › Modalità sviluppatore, poi riprova.",
    "Couldn't reach their iPhone at %@. Check that both iPhones are on the same Wi-Fi network, and that Local Network is on for iLoader X in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "Impossibile raggiungere il loro iPhone su %@. Controlla che entrambi gli iPhone siano sulla stessa rete Wi-Fi e che Rete locale sia attiva per iLoader X nelle Impostazioni di questo iPhone. Le reti ospiti e quelle pubbliche spesso impediscono ai dispositivi di comunicare tra loro.",
    "The link to their iPhone didn't come up: %@":
        "Il collegamento con il loro iPhone non si è aperto: %@",
    "%d%% downloaded": "%d%% scaricato",
    "%d%% uploaded": "%d%% caricato",
    "Start the install": "Avvia l'installazione",
    "Clear their details": "Cancella i loro dati",
    "This iPhone is still paired with theirs. Clearing forgets it.":
        "Questo iPhone è ancora abbinato al loro. Cancellando i dati, l'abbinamento viene rimosso.",
    "On their iPhone: Settings › General › VPN & Device Management.":
        "Sul loro iPhone: Impostazioni › Generali › VPN e gestione dispositivi.",
    "Tap the Apple ID under “Developer App”, then tap Trust.":
        "Tocca l'Apple ID sotto “App dello sviluppatore”, poi tocca Autorizza.",

    // MARK: - Side by Side, step by step

    "Couldn't download %@: %@": "Impossibile scaricare %@: %@",
    "Their iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. They need to delete one, then you can try again.":
        "Il loro iPhone ha già tre app firmate con un Apple ID gratuito, il massimo consentito da iOS, contando anche quelle scadute. Devono eliminarne una, poi puoi riprovare.",
    "%@ is on their iPhone, but its pairing file couldn't be added (%@). Run Side by Side again, or import a pairing file in %@.":
        "%@ è sul loro iPhone, ma non è stato possibile aggiungere il suo file di abbinamento (%@). Esegui di nuovo Side by Side, oppure importa un file di abbinamento in %@.",
    "Get started": "Iniziamo",
    "What should go on their iPhone?": "Cosa vuoi mettere sul loro iPhone?",
    "Pick one. You can come back for another one later.":
        "Scegline una. Potrai tornare per un'altra più tardi.",
    "Which Apple ID signs it?": "Quale Apple ID la firma?",
    "The app is signed with it, and needs it again every 7 days to keep opening. Use the iPhone owner's.":
        "L'app viene firmata con questo Apple ID, e ne ha di nuovo bisogno ogni 7 giorni per continuare ad aprirsi. Usa quello del proprietario dell'iPhone.",
    "Their Apple ID": "Il loro Apple ID",
    "Recommended: they keep their apps signed with it.":
        "Consigliato: lo usano per tenere firmate le loro app.",
    "My Apple ID": "Il mio Apple ID",
    "Only if you'll keep their apps signed yourself: they won't have this Apple ID's password.":
        "Solo se terrai tu firmate le loro app: non avranno la password di questo Apple ID.",
    "Used for this install only, and never saved.":
        "Usato solo per questa installazione, e mai salvato.",
    "Apple may send a code to their devices, so keep their iPhone close.":
        "Apple potrebbe inviare un codice ai loro dispositivi: tieni il loro iPhone a portata di mano.",
    "Get their iPhone ready": "Prepara il loro iPhone",
    "Do this on their iPhone, then start.": "Fai questo sul loro iPhone, poi inizia.",
    "Connect their iPhone to the same Wi-Fi network as this one.":
        "Collega il loro iPhone alla stessa rete Wi-Fi di questo.",
    "Turn on Developer Mode under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "Attiva la Modalità sviluppatore in Impostazioni › Privacy e sicurezza › Modalità sviluppatore, e confermala dopo il riavvio.",
    "Unlock their iPhone and keep it next to this one.":
        "Sblocca il loro iPhone e tienilo accanto a questo.",
    "Installing %@ on their iPhone": "Installazione di %@ sul loro iPhone",
    "Waiting for their iPhone…": "In attesa del loro iPhone…",
    "Looking for their iPhone…": "Ricerca del loro iPhone…",
    "Handing over the pairing file…": "Consegna del file di abbinamento…",
    "Change details": "Modifica i dettagli",
    "%@ is on their iPhone": "%@ è sul loro iPhone",
    "Finish on their iPhone": "Completa sul loro iPhone",
    "This iPhone no longer keeps a pairing with theirs.":
        "Questo iPhone non conserva più un abbinamento con il loro.",
    "Install another app": "Installa un'altra app",
    "Open SideStore and sign in with the same Apple ID. Its pairing file is already in place.":
        "Apri SideStore e accedi con lo stesso Apple ID. Il suo file di abbinamento è già al suo posto.",
    "Open LiveContainer, go to its Settings tab, and tap “Import Certificate From SideStore”.":
        "Apri LiveContainer, vai nella sua scheda Settings e tocca “Import Certificate From SideStore”.",

    // MARK: - Settings

    "Settings": "Impostazioni",
    "Done": "Fine",
    "Language": "Lingua",
    "App language": "Lingua dell'app",
    "Sounds": "Suoni",
    "Sound effects": "Effetti sonori",
    "Auto": "Automatica",
    // The Tunnel section: starting LocalDevVPN from here.
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic — the device just isn't listening on its pairing port. That port only opens while Developer Mode is on, and iOS asks for it again after every restart: turn it on under Settings › Privacy & Security › Developer Mode, then try again. If it's already on, pair this iPhone again under “Pairing file”.":
        "Qualcosa su %@:%d ha rifiutato la connessione, quindi il tunnel funziona: è il dispositivo che non è in ascolto sulla sua porta di abbinamento. Quella porta si apre solo con la Modalità sviluppatore attiva, e iOS la richiede di nuovo dopo ogni riavvio: attivala in Impostazioni › Privacy e sicurezza › Modalità sviluppatore, poi riprova. Se è già attiva, abbina di nuovo questo iPhone da “File di abbinamento”.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port: Developer Mode is off. Turn it on under Settings › Privacy & Security › Developer Mode (the iPhone restarts), then try again.":
        "Qualcosa su %@:%d ha rifiutato la connessione, quindi il tunnel funziona, ma questo iPhone non è in ascolto sulla sua porta di abbinamento: la Modalità sviluppatore è disattivata. Attivala in Impostazioni › Privacy e sicurezza › Modalità sviluppatore (l'iPhone si riavvia), poi riprova.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port, although Developer Mode is on. Pair this iPhone again under “Pairing file”, then try again. If it still fails, restart the iPhone.":
        "Qualcosa su %@:%d ha rifiutato la connessione, quindi il tunnel funziona, ma questo iPhone non è in ascolto sulla sua porta di abbinamento, anche se la Modalità sviluppatore è attiva. Abbina di nuovo questo iPhone da “File di abbinamento”, poi riprova. Se non funziona ancora, riavvia l'iPhone.",
    "Start LocalDevVPN when needed": "Avvia LocalDevVPN quando serve",
    "Start LocalDevVPN now": "Avvia LocalDevVPN adesso",

    "Downloaded IPAs": "IPA scaricati",
    "%@ used": "%@ occupati",
    "imported": "importato",
    "No downloaded IPAs. Ones you install from the Install tab are cached here.":
        "Nessun IPA scaricato. Quelli che installi dalla scheda Installa vengono conservati qui.",
    "Downloaded %@": "Scaricato il %@",
    "Added %@": "Aggiunto %@",
    "Delete this download?": "Eliminare questo download?",
    "Delete": "Elimina",
    "“%@” (%@) will be removed. You can download it again any time from the Install tab.":
        "“%@” (%@) verrà rimosso. Puoi riscaricarlo quando vuoi dalla scheda Installa.",
    "Couldn't delete %@: %@": "Impossibile eliminare %@: %@",
    "Server": "Server",
    "Custom…": "Personalizzato…",
    "Server URL": "URL del server",
    "Anisette Server": "Server Anisette",
    "Starts with %@": "Parte da %@",
    "Auto starts with the server that signed in last, then tries the others, the ones most likely to work first.":
        "La modalità Automatica parte dal server con cui è riuscito l'ultimo accesso, poi prova gli altri, prima quelli che hanno più probabilità di funzionare.",
    "Only this server is tried. If it fails, so does sign-in: choose Auto to have iLoader X try the others.":
        "Viene provato solo questo server. Se non funziona, l'accesso non riesce: scegli Automatica perché iLoader X provi gli altri.",
    "Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let iLoader X try the others when one fails.":
        "È stato provato solo il server scelto in Impostazioni › Server Anisette. Scegli Automatica lì perché iLoader X provi gli altri quando uno non funziona.",
    "Device IP": "IP del dispositivo",
    "Advanced": "Avanzate",
    "Clear": "Cancella",
    "Activity Log (%d)": "Registro attività (%d)",
    "Verbose logging": "Registrazione dettagliata",
    "Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log.":
        "Aggiunge al registro i messaggi scambiati con iOS, per individuare un problema di connessione. Altrimenti lasciala disattivata, perché riempiono in fretta il registro.",

    // Settings › Developer Mode: AMFI requests over the device link.
    "Developer Mode": "Modalità sviluppatore",
    "Show Developer Mode in Settings": "Mostra Modalità sviluppatore in Impostazioni",
    "Turn on Developer Mode": "Attiva Modalità sviluppatore",
    "Asking this iPhone…": "Chiedo a questo iPhone…",
    "Both need a link to this iPhone that already works: LocalDevVPN plus a pairing file, such as one imported on iOS 17.4 to 26. On iOS 27 the link itself needs Developer Mode, so they can't bring back a missing option there.":
        "Entrambe richiedono un collegamento con questo iPhone che funzioni già: LocalDevVPN più un file di abbinamento, come uno importato su iOS da 17.4 a 26. Su iOS 27 il collegamento stesso richiede la Modalità sviluppatore, quindi non possono far ricomparire l'opzione se è sparita.",
    "Turn on Developer Mode?": "Attivare la Modalità sviluppatore?",
    "Turn On and Restart": "Attiva e riavvia",
    "This iPhone restarts right away. Once you unlock it, tap Turn On in the alert that appears. iOS allows this only while the iPhone has no passcode.":
        "Questo iPhone si riavvia subito. Dopo averlo sbloccato, tocca Attiva nell'avviso che compare. iOS lo consente solo se l'iPhone non ha un codice.",
    "Developer Mode is already on.": "La Modalità sviluppatore è già attiva.",
    "Developer Mode now shows under Settings › Privacy & Security, near the bottom. Turn it on there, and iOS restarts to finish.":
        "La Modalità sviluppatore ora compare in Impostazioni › Privacy e sicurezza, verso il fondo. Attivala lì e iOS si riavvia per completare.",
    "Developer Mode is set to turn on, and this iPhone restarts now. Once you unlock it, tap Turn On.":
        "La Modalità sviluppatore sta per attivarsi e questo iPhone si riavvia ora. Dopo averlo sbloccato, tocca Attiva.",
    "An install is already running. Wait for it to finish, then try again.":
        "C'è già un'installazione in corso. Aspetta che finisca, poi riprova.",
    "iOS turns Developer Mode on from here only while this iPhone has no passcode. Tap “Show Developer Mode in Settings” and turn it on there instead.":
        "iOS attiva la Modalità sviluppatore da qui solo se questo iPhone non ha un codice. Tocca “Mostra Modalità sviluppatore in Impostazioni” e attivala lì.",
    "This iPhone didn't take the Developer Mode request: %@":
        "Questo iPhone non ha accettato la richiesta per la Modalità sviluppatore: %@",

    // MARK: - Release channels & downloads

    "Stable": "Stabile",
    "Nightly": "Nightly",

    // Version picker (Advanced)

    "%@ version": "Versione di %@",
    "Latest": "Più recente",
    "Latest (%@)": "Più recente (%@)",
    "Couldn't load the other versions: %@": "Impossibile caricare le altre versioni: %@",
    "Try again": "Riprova",

    "couldn't find the IPA in the %@ %@ release":
        "impossibile trovare l'IPA nella release %@ di %@",
    "%@ has no %@ release right now": "%@ al momento non ha nessuna release %@",
    "bad asset URL": "URL della risorsa non valido",
    "GitHub is rate-limiting this network — it isn't blocked, and the limit clears itself. Try again %@.":
        "GitHub sta limitando le richieste da questa rete — non è bloccato, e il limite si azzera da solo. Riprova %@.",
    "GitHub answered HTTP %d%@": "GitHub ha risposto HTTP %d%@",
    "GitHub isn't serving %@ right now — the repository has been taken down, moved or made private, so there's nothing to download. Nothing is wrong with this iPhone or its network.":
        "GitHub al momento non rende disponibile %@ — il repository è stato rimosso, spostato o reso privato, quindi non c'è nulla da scaricare. Questo iPhone e la sua rete non hanno nessun problema.",
    "couldn't reach GitHub: %@": "impossibile raggiungere GitHub: %@",
    "GitHub's answer wasn't release information (%@) — something on this network may have replaced it.":
        "la risposta di GitHub non conteneva le informazioni sulla release (%@) — qualcosa su questa rete potrebbe averla sostituita.",
    "what downloaded as %@ isn't an IPA — something on this network returned a page instead, or the transfer stopped partway.":
        "ciò che è stato scaricato come %@ non è un IPA — qualcosa su questa rete ha restituito una pagina, oppure il trasferimento si è interrotto.",
    "that link answered HTTP %d — it isn't a direct download, or it needs a sign-in.":
        "quel link ha risposto HTTP %d — non è un download diretto, oppure richiede l'accesso.",
    "GitHub has no build of %@'s %@ branch to download right now.":
        "Al momento GitHub non ha build del ramo %2$@ di %1$@ da scaricare.",
    "couldn't download %@ through nightly.link, which passes on GitHub's builds: %@":
        "impossibile scaricare %@ tramite nightly.link, che inoltra le build di GitHub: %@",
    "the %@ build that arrived isn't the file GitHub recorded, so it isn't installed. Try again later.":
        "la build di %@ arrivata non è il file registrato da GitHub, quindi non viene installata. Riprova più tardi.",

    // MARK: - Engine failures

    "Two-factor verification was cancelled.":
        "La verifica a due fattori è stata annullata.",
    "Incorrect Apple ID or password. Check your Apple Account email and password, then try again.":
        "Apple ID o password non corretti. Controlla l'email e la password del tuo Apple Account e riprova.",
    "Apple ID sign-in failed on %@. Error: %@":
        "Accesso con l'Apple ID non riuscito su %@. Errore: %@",
    "Apple ID sign-in failed on %@. Error via %@: %@":
        "Accesso con l'Apple ID non riuscito su %@. Errore tramite %@: %@",
    "Apple's sign-in server refused the request (HTTP 503). It isn't your password or the anisette server, so trying more servers won't help. Try again later, or update iLoader X.":
        "Il server di accesso di Apple ha rifiutato la richiesta (HTTP 503). Non dipende dalla password né dal server anisette, quindi provare altri server non serve. Riprova più tardi o aggiorna iLoader X.",
    "“%@” makes its anisette data with Apple's Android library, and Apple now refuses to finish signing in through those servers (error -80046), after your password and code. In Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "“%@” crea i dati anisette con la libreria Android di Apple, e ora Apple si rifiuta di completare l'accesso tramite quei server (errore -80046), dopo la password e il codice. In Impostazioni › Server Anisette, scegli Automatica o un server Mac come “SideStore (New)”.",
    "Apple refused to finish signing in (error -80046), even through a Mac anisette server, the kind it still accepted. Try again later, or check for a iLoader X update.":
        "Apple si è rifiutata di completare l'accesso (errore -80046), anche tramite un server anisette Mac, il tipo che ancora accettava. Riprova più tardi o controlla se c'è un aggiornamento di iLoader X.",
    "Apple refused to finish signing in through “%@” (error -80046). It now only accepts sign-ins through anisette servers on its macOS library: in Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "Apple si è rifiutata di completare l'accesso tramite “%@” (errore -80046). Ora accetta solo accessi tramite server anisette con la sua libreria macOS: in Impostazioni › Server Anisette, scegli Automatica o un server Mac come “SideStore (New)”.",
    "Apple won't send a code by text or call to this sign-in, so it was sent to your Apple devices.":
        "Apple non invia codici tramite SMS o chiamata per questo accesso, quindi è stato inviato ai tuoi dispositivi Apple.",
    "Apple didn't confirm sending a code to your Apple devices. If one arrived, enter it; if not, try another way.":
        "Apple non ha confermato l'invio di un codice ai tuoi dispositivi Apple. Se ne è arrivato uno, inseriscilo; altrimenti prova in un altro modo.",
    "iLoader X can't reach Apple's sign-in server (gsa.apple.com), though this iPhone has an internet connection. Something is blocking it: a firewall, a DNS filter or ad blocker, Screen Time content restrictions, or another VPN app. Turn it off or try another network, then try again.":
        "iLoader X non riesce a raggiungere il server di accesso di Apple (gsa.apple.com), anche se questo iPhone è connesso a internet. Qualcosa lo sta bloccando: un firewall, un filtro DNS o un ad blocker, le restrizioni dei contenuti di Tempo di utilizzo o un’altra app VPN. Disattivalo o prova un’altra rete, poi riprova.",
    "iLoader X can't reach Apple: Cellular Data is turned off for it. Turn iLoader X on in Settings › Cellular, or join a Wi-Fi network with internet access, then try again.":
        "iLoader X non riesce a raggiungere Apple: i dati cellulare sono disattivati per l’app. Attiva iLoader X in Impostazioni › Cellulare, oppure connettiti a una rete Wi-Fi con accesso a internet, poi riprova.",
    "iLoader X can't reach Apple: iOS isn't letting it use Wi-Fi. In Settings › Apps › iLoader X › Wireless Data, choose WLAN & Cellular Data, then try again.":
        "iLoader X non riesce a raggiungere Apple: iOS non gli permette di usare il Wi-Fi. In Impostazioni › App › iLoader X › Dati wireless, scegli «WLAN e dati cellulare», poi riprova.",
    "iLoader X can't reach Apple: a VPN set to carry all traffic is disconnected, so iOS is holding traffic back. Reconnect it, or turn off its kill switch or Connect On Demand, then try again.":
        "iLoader X non riesce a raggiungere Apple: una VPN impostata per far passare tutto il traffico è disconnessa, quindi iOS trattiene il traffico. Riconnettila, oppure disattiva il suo kill switch o la connessione su richiesta, poi riprova.",
    "iLoader X can't reach Apple: this iPhone has no internet connection. Connect to Wi-Fi or turn on cellular data, then try again.":
        "iLoader X non riesce a raggiungere Apple: questo iPhone non è connesso a internet. Connettiti a una rete Wi-Fi o attiva i dati cellulare, poi riprova.",
    "Apple is temporarily limiting sign-ins for this Apple ID or network (HTTP 429). Trying other servers won't help, and every attempt can extend the wait, so leave it a while before signing in again.":
        "Apple sta limitando temporaneamente gli accessi per questo Apple ID o questa rete (HTTP 429). Provare altri server non serve e ogni tentativo può allungare l'attesa, quindi lascia passare un po' di tempo prima di accedere di nuovo.",
    "If you're sure the password is right, Apple may be limiting sign-in attempts: wait a while before trying again.":
        "Se sei sicuro che la password sia corretta, Apple potrebbe star limitando i tentativi di accesso: aspetta un po' prima di riprovare.",
    "Apple has locked this Apple Account for security reasons (error -20209), so every sign-in fails until it's unlocked. Reset its password at iforgot.apple.com, then sign in again with the new password.":
        "Apple ha bloccato questo Apple Account per motivi di sicurezza (errore -20209), quindi ogni accesso non riesce finché non viene sbloccato. Reimposta la password su iforgot.apple.com, poi accedi di nuovo con la nuova password.",
    "the anisette server": "il server anisette",
    "all %d anisette servers": "tutti e %d i server anisette",
    "%d anisette servers (%d skipped)": "%d server anisette (%d saltati)",
    "Not signed in.": "Accesso non effettuato.",
    "No SideStore IPA downloaded.": "Nessun IPA di SideStore scaricato.",
    "Signing failed: %@": "Firma non riuscita: %@",
    "No signed bundle to install.": "Nessun pacchetto firmato da installare.",
    "Device link dropped — reconnect.":
        "Collegamento al dispositivo perso: riconnettilo.",
    "Pairing didn't finish — no pairing file yet.":
        "L'abbinamento non è stato completato: non c'è ancora un file di abbinamento.",
    "Pairing file missing — pairing must run first.":
        "Manca il file di abbinamento: prima bisogna eseguire l'abbinamento.",
    "Pairing file missing — generate it first.":
        "Manca il file di abbinamento: generalo prima.",
    "No pairing file yet — tap “Generate pairing file” first.":
        "Non c'è ancora un file di abbinamento: tocca prima “Genera il file di abbinamento”.",
    "%@ isn't installed yet — install must run first.":
        "%@ non è ancora installato: prima bisogna installarlo.",
    "%@ isn't a valid IPA — the download it came from probably returned an error page, or the copy stopped partway. Replace it and tap Install again.":
        "%@ non è un IPA valido: probabilmente il download ha restituito una pagina di errore, oppure la copia si è interrotta a metà. Sostituiscilo e tocca Installa di nuovo.",
    "%@ isn't an IPA. Pick the .ipa file itself — if it looks right, the download may have saved an error page instead, or stopped partway.":
        "%@ non è un IPA. Scegli il file .ipa vero e proprio: se sembra giusto, forse il download ha salvato una pagina di errore o si è interrotto a metà.",
    "No IPA imported yet. Tap “Import .ipa” and pick one.":
        "Non hai ancora importato nessun IPA. Tocca “Importa .ipa” e scegline uno.",
    "Couldn't import %@: %@": "Impossibile importare %@: %@",
    "That isn't a link iLoader X can download. Paste the whole https:// address the .ipa downloads from.":
        "iLoader X non può scaricare quel link. Incolla l'indirizzo https:// completo da cui si scarica l'.ipa.",
    "That link didn't return an IPA. It has to download the file itself — a page that only links to the .ipa, or one that asks you to sign in first, arrives here as a web page.":
        "Quel link non ha restituito un IPA. Deve scaricare il file direttamente: una pagina che si limita a linkare l'.ipa, o che prima chiede di accedere, qui arriva come pagina web.",
    "Couldn't download that link: %@": "Impossibile scaricare quel link: %@",
    "there's nothing to download for a custom IPA — import one first":
        "non c'è nulla da scaricare per un IPA personalizzato: importalo prima",
    "your app": "la tua app",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists, or that a request for one is still pending (error 7460). iLoader X couldn't reuse the certificate that's already there, so it stopped instead of replacing it. See the steps above.":
        "Apple non rilascia un certificato di firma per questo Apple ID: segnala che ne esiste già uno, o che una richiesta è ancora in sospeso (errore 7460). iLoader X non è riuscito a riutilizzare il certificato già presente, quindi si è fermato invece di sostituirlo. Vedi i passaggi qui sopra.",
    " (UDID %@)": " (UDID %@)",
    "Couldn't register this iPhone%@ with your Apple ID's developer team, so Apple won't issue a provisioning profile. %@ — see the steps above.":
        "Non è stato possibile registrare questo iPhone%@ nel team di sviluppo del tuo Apple ID, quindi Apple non rilascerà un profilo di provisioning. %@ — vedi i passaggi qui sopra.",
    "Then come back here — this continues automatically.":
        "Poi torna qui: il processo va avanti da solo.",
    "Import an .ipa first": "Importa prima un .ipa",
    "Tap “Import .ipa” above and pick the file — it can live anywhere the Files app can reach, including iCloud Drive or a USB drive.":
        "Tocca “Importa .ipa” qui sopra e scegli il file: può trovarsi ovunque arrivi l'app File, iCloud Drive o una chiavetta USB compresi.",
    "Or paste a direct download link under that button, and iLoader X fetches the .ipa itself.":
        "Oppure incolla un link di download diretto sotto quel pulsante: iLoader X scarica l'.ipa da sé.",
    "Or open the Files app, press and hold the .ipa, tap Share, and pick iLoader X — that hands the file over without the picker.":
        "Oppure apri l'app File, tieni premuto l'.ipa, tocca Condividi e scegli iLoader X: così il file arriva senza passare dal selettore.",
    "Or copy it into Files › On My iPhone › iLoader X, where iLoader X also finds it.":
        "Oppure copialo in File › Sul mio iPhone › iLoader X, dove iLoader X lo trova comunque.",
    "This is the way in where GitHub is blocked: fetch the IPA on any device, bring it over, and install it here.":
        "È la strada da seguire dove GitHub è bloccato: procurati l'IPA su un dispositivo qualsiasi, portalo qui e installalo.",
    "Bring the .ipa yourself": "Procurati tu l'.ipa",
    "%@ can't be downloaded while its GitHub repository is offline. The other apps still install as usual.":
        "%@ non si può scaricare finché il suo repository GitHub è offline. Le altre app si installano come sempre.",
    "To install it anyway, get its .ipa from somewhere you trust, name it %@, and copy it into Files › On My iPhone › iLoader X.":
        "Per installarlo comunque, procurati il suo .ipa da una fonte di cui ti fidi, chiamalo %@ e copialo in File › Sul mio iPhone › iLoader X.",
    "Then tap Install again — iLoader X uses your file instead of downloading one.":
        "Poi tocca di nuovo Installa — iLoader X usa il tuo file invece di scaricarne uno.",
    "Tap “Get the .ipa” below and save the file, or download it on another device and bring it over.":
        "Tocca “Ottieni l'.ipa” qui sotto e salva il file, oppure scaricalo su un altro dispositivo e portalo qui.",
    "Back in iLoader X, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. iLoader X recognizes %@ and sets it up just like its own download.":
        "Di nuovo in iLoader X, scegli IPA personalizzato sotto Installa, tocca “Importa .ipa” e scegli il file. iLoader X riconosce %@ e lo configura proprio come se l'avesse scaricato da sé.",
    "Get the .ipa": "Ottieni l'.ipa",
    "Pair this iPhone in Settings": "Abbina questo iPhone in Impostazioni",
    "Open the Settings app, then go to Privacy & Security › Developer Mode.":
        "Apri l'app Impostazioni, poi vai in Privacy e sicurezza › Modalità sviluppatore.",
    "Tap “Pair with iLoader X”.": "Tocca “Abbina a iLoader X”.",
    "Enter your iPhone’s passcode if it asks for it.":
        "Inserisci il codice del tuo iPhone se te lo chiede.",
    "Come back to iLoader X, read the code it shows you, then type that same code into the prompt in Settings.":
        "Torna in iLoader X, leggi il codice che ti mostra e scrivi lo stesso codice nella richiesta in Impostazioni.",
    "Type the code that appears at the top of the screen into the prompt in Settings. If none appears, come back to iLoader X to read it.":
        "Scrivi il codice che compare in alto sullo schermo nella richiesta in Impostazioni. Se non compare, torna in iLoader X per leggerlo.",
    "Allow notifications when iLoader X asks: that's how the pairing code reaches you in Settings.":
        "Consenti le notifiche quando iLoader X lo chiede: è così che il codice di abbinamento ti arriva in Impostazioni.",

    // The pairing Live Activity
    "Privacy & Security › Developer Mode › Pair with iLoader X":
        "Privacy e sicurezza › Modalità sviluppatore › Abbina a iLoader X",
    "Paired": "Abbinato",
    "Tap to return to iLoader X.": "Tocca per tornare in iLoader X.",

    // The install's progress outside the app
    "Installing %@": "Installazione di %@",
    "Paused": "In pausa",
    "Open iLoader X to finish the install.":
        "Apri iLoader X per completare l'installazione.",
    "Check the App IDs it needs, then tap Install.":
        "Controlla gli App ID che servono, poi tocca Installa.",
    "Tap Trust": "Tocca Autorizza",
    "Unlock this iPhone and tap Trust when it asks.":
        "Sblocca questo iPhone e tocca Autorizza quando te lo chiede.",

    "A signing certificate already exists": "Esiste già un certificato di firma",
    "Apple returned error 7460: this Apple ID already has an iOS development certificate, or a request for one is still pending.":
        "Apple ha restituito l'errore 7460: questo Apple ID ha già un certificato di sviluppo iOS, oppure una richiesta è ancora in sospeso.",
    "iLoader X couldn't reuse it. That happens when the certificate was issued somewhere else — AltStore, SideStore, Sideloadly or Xcode on another device — so the private key it needs isn't on this iPhone.":
        "iLoader X non è riuscito a riutilizzarlo. Succede quando il certificato è stato rilasciato altrove — AltStore, SideStore, Sideloadly o Xcode su un altro dispositivo — quindi la chiave privata che serve non è su questo iPhone.",
    "Use “Revoke and retry” above, or open Certificates in the Tools tab, tap “Load certificates”, and revoke it there.":
        "Usa “Revoca e riprova” qui sopra, oppure apri Certificati nella scheda Strumenti, tocca “Carica i certificati” e revocalo da lì.",
    "Revoking is permanent: every app already signed with that certificate stops launching, on every device.":
        "La revoca è definitiva: tutte le app già firmate con quel certificato smettono di aprirsi, su qualsiasi dispositivo.",
    "Alternatively, sign in with a different (or spare) Apple ID above, then tap Install again.":
        "In alternativa, accedi qui sopra con un altro Apple ID (o uno di riserva) e tocca di nuovo Installa.",

    // MARK: - Guide cards

    // Guide: reset a locked Apple Account

    "Reset your Apple Account password": "Reimposta la password del tuo Apple Account",
    "Apple has locked this Apple Account for security reasons, often after too many sign-in attempts. Every sign-in fails until it's unlocked, so tapping Install again won't help yet.":
        "Apple ha bloccato questo Apple Account per motivi di sicurezza, spesso dopo troppi tentativi di accesso. Ogni accesso non riesce finché non viene sbloccato, quindi per ora toccare di nuovo Installa non serve.",
    "Open iForgot, enter this Apple Account's email, and follow Apple's steps to unlock it and reset its password.":
        "Apri iForgot, inserisci l'email di questo Apple Account e segui i passaggi di Apple per sbloccarlo e reimpostarne la password.",
    "Back in iLoader X, open Settings › Account, swipe left on this Apple ID, tap Edit, and enter the new password.":
        "Tornato in iLoader X, apri Impostazioni › Account, scorri verso sinistra su questo Apple ID, tocca Modifica e inserisci la nuova password.",
    "Then tap Install again.": "Poi tocca di nuovo Installa.",
    "Open iForgot": "Apri iForgot",
    "Apple won't let this Apple Account use developer services because of its owner's age (error 1102). Sign in with an adult's Apple Account instead.":
        "Apple non permette a questo Apple Account di usare i servizi per sviluppatori a causa dell'età del titolare (errore 1102). Accedi invece con l'Apple Account di un adulto.",
    "This Apple ID has no App IDs left (error 9120). A free Apple ID can register 10 a week, and each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "Questo Apple ID non ha più App ID disponibili (errore 9120). Un Apple ID gratuito può registrarne 10 a settimana e ognuno conta per 7 giorni, quindi aspetta che alcuni scadano oppure accedi con un altro Apple ID.",
    "This iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. Delete one of them, then try again.":
        "Questo iPhone ha già tre app firmate con un Apple ID gratuito, il massimo consentito da iOS, comprese quelle scadute. Eliminane una, poi riprova.",
    "This Apple Account can't sign apps":
        "Questo Apple Account non può firmare app",
    "Apple only lets adults use the developer services iLoader X signs apps with, and it reports that this Apple Account belongs to someone younger (error 1102).":
        "Apple consente solo agli adulti di usare i servizi per sviluppatori con cui iLoader X firma le app, e segnala che questo Apple Account appartiene a una persona più giovane (errore 1102).",
    "Sign in with an adult's Apple Account instead: open Settings › Account and add it there.":
        "Accedi invece con l'Apple Account di un adulto: apri Impostazioni › Account e aggiungilo lì.",
    "Apple won't let this Apple Account use developer services until its email address is verified (error 2160). Verify it at account.apple.com, then try again.":
        "Apple non permette a questo Apple Account di usare i servizi per sviluppatori finché il suo indirizzo email non è verificato (errore 2160). Verificalo su account.apple.com, poi riprova.",
    "Verify your Apple Account's email":
        "Verifica l'email del tuo Apple Account",
    "Apple won't let this Apple Account sign apps until its email address is verified (error 2160). Signing in again or through another anisette server won't change that.":
        "Apple non permette a questo Apple Account di firmare app finché il suo indirizzo email non è verificato (errore 2160). Accedere di nuovo o passare per un altro server anisette non cambia nulla.",
    "Sign in at account.apple.com with this Apple Account and verify its email address when Apple asks. Apple sends the code or link to that address, so check its spam folder too.":
        "Accedi a account.apple.com con questo Apple Account e verifica l'indirizzo email quando Apple te lo chiede. Apple invia il codice o il link a quell'indirizzo, quindi controlla anche la cartella spam.",
    "Open Apple Account":
        "Apri Apple Account",
    "No App IDs left this week": "App ID esauriti per questa settimana",
    "Every app iLoader X signs needs an App ID, which its extensions share. A free Apple ID can register 10 a week, and each one counts for 7 days.":
        "Ogni app che iLoader X firma ha bisogno di un App ID, condiviso dalle sue estensioni. Un Apple ID gratuito può registrarne 10 a settimana e ognuno conta per 7 giorni.",
    "They can't be deleted sooner. Wait until some expire, then tap Install again.":
        "Non si possono eliminare prima. Aspetta che alcuni scadano, poi tocca di nuovo Installa.",
    "Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again.":
        "Oppure accedi con un altro Apple ID (o uno di riserva) in Impostazioni › Account, poi tocca di nuovo Installa.",
    "Three sideloaded apps already": "Già tre app sideloadate",
    "iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth.":
        "iOS consente tre app firmate con un Apple ID gratuito su un iPhone alla volta, e ne ha rifiutata una quarta.",
    "Expired apps count too. Delete one you no longer need from the Home Screen.":
        "Contano anche le app scadute. Elimina dalla schermata Home una che non ti serve più.",

    // Guide: import a pairing file

    "Import a pairing file": "Importa un file di abbinamento",
    "iOS %@ is the first version an iPhone can pair with itself on. On this one the pairing file has to be made on a computer.":
        "iOS %@ è la prima versione in cui un iPhone può abbinarsi da solo. Su questo il file di abbinamento va creato su un computer.",
    "On a Mac, Windows PC or Linux box, plug this iPhone in, trust the computer, and run jitterbugpair (or “pymobiledevice3 lockdown pair”).":
        "Su un Mac, un PC Windows o Linux, collega questo iPhone, autorizza il computer ed esegui jitterbugpair (oppure “pymobiledevice3 lockdown pair”).",
    "Send the file it writes — a .mobiledevicepairing or .plist — to this iPhone, by AirDrop, iCloud Drive or a cable.":
        "Invia il file che ottieni — un .mobiledevicepairing o .plist — a questo iPhone, con AirDrop, iCloud Drive o un cavo.",
    "Come back here, tap “Import pairing file”, and pick it. Everything after that works as it does on iOS %@.":
        "Torna qui, tocca “Importa il file di abbinamento” e scegli il file. Da lì in poi funziona tutto come su iOS %@.",
    "Get jitterbugpair": "Scarica jitterbugpair",
    "Get idevice_pair": "Scarica idevice_pair",
    "Make a remote pairing file": "Crea un file “Remote pairing”",
    "Come back here, tap “Replace” on the Pairing file card, and pick it.":
        "Torna qui, tocca “Sostituisci” nella scheda “File di abbinamento” e scegli il file.",
    "On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done.":
        "Su un Mac, un PC Windows o Linux, apri idevice_pair, collega questo iPhone e tocca Autorizza se te lo chiede. Selezionalo, scegli “Remote pairing”, fai clic su “Create” e tieni questo iPhone sbloccato finché non ha finito.",
    "Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too.":
        "Fai clic su “Save to file…” e invia il file a questo iPhone, con AirDrop, iCloud Drive o un cavo. Va bene anche un file di abbinamento esportato da iLoader.",

    // MARK: - Revoke-and-retry (Apple error 7460)

    "A certificate already exists": "Esiste già un certificato",
    "Apple won't issue a second signing certificate for this Apple ID. Revoking the one it already has lets the install continue — but it can't be undone.":
        "Apple non rilascia un secondo certificato di firma per questo Apple ID. Revocare quello che c'è già fa proseguire l'installazione, ma è un'operazione irreversibile.",
    "Loading certificates": "Caricamento certificati",
    "Revoke and retry": "Revoca e riprova",
    "Which certificate should be revoked?": "Quale certificato vuoi revocare?",
    "Apple reports a certificate on this Apple ID, but none came back in the list. It may be a request that's still pending — wait a few minutes and tap Install again.":
        "Apple segnala un certificato su questo Apple ID, ma la lista è arrivata vuota. Potrebbe essere una richiesta ancora in sospeso: aspetta qualche minuto e tocca di nuovo Installa.",
    "Every app already signed with the certificate you pick will stop launching, on every device — including apps installed by AltStore, SideStore, or a computer. This can't be undone. The install retries straight afterwards.":
        "Tutte le app già firmate con il certificato che scegli smetteranno di aprirsi, su qualsiasi dispositivo, comprese quelle installate con AltStore, SideStore o da un computer. L'operazione è irreversibile. L'installazione riparte subito dopo.",
    " (expired)": " (scaduto)",
    " (signed iLoader X)": " (ha firmato iLoader X)",
    "Revoking the certificate iLoader X itself is signed with stops it from opening too, until it's installed again.":
        "Revocare il certificato con cui è firmato iLoader X stesso impedisce anche a iLoader X di aprirsi, finché non viene reinstallato.",

    "Couldn't register this device": "Impossibile registrare questo dispositivo",
    "Your Apple ID has hit its limit of registered devices. Free accounts can only register a handful of devices per year and can't remove old ones until the year resets.":
        "Il tuo Apple ID ha raggiunto il limite di dispositivi registrati. Gli account gratuiti possono registrare solo pochi dispositivi all'anno e non possono rimuovere quelli vecchi finché l'anno non riparte.",
    "Easiest fix: put a different (or spare) Apple ID in the fields above, then tap Install again.":
        "La soluzione più semplice: metti un altro Apple ID (o uno di riserva) nei campi qui sopra e tocca di nuovo Installa.",
    "iLoader X couldn't add this iPhone to your Apple ID's developer team automatically. Tapping Install again often works — Apple's developer service is sometimes briefly unavailable.":
        "iLoader X non è riuscito ad aggiungere automaticamente questo iPhone al team di sviluppo del tuo Apple ID. Spesso basta toccare di nuovo Installa: il servizio sviluppatori di Apple ogni tanto non è disponibile per qualche momento.",
    "If it keeps failing, add the device by hand. Its UDID is:":
        "Se continua a non funzionare, aggiungi il dispositivo a mano. Il suo UDID è:",
    "Paste that into the “Register a Device” form in the Apple Developer portal (this requires a paid Apple Developer account), then tap Install again.":
        "Incollalo nel modulo “Register a Device” del portale Apple Developer (serve un account Apple Developer a pagamento), poi tocca di nuovo Installa.",
    "Open device list": "Apri l'elenco dei dispositivi",

    "Last step: trust %@": "Ultimo passaggio: autorizza %@",
    "Open Settings › General › VPN & Device Management.":
        "Apri Impostazioni › Generali › VPN e gestione dispositivi.",
    "Tap your Apple ID under “Developer App”, then tap Trust.":
        "Tocca il tuo Apple ID sotto “App dello sviluppatore”, poi tocca Autorizza.",
    "Open %@ from your Home Screen — you're done.":
        "Apri %@ dalla schermata Home: è tutto pronto.",

    "Import the certificate into LiveContainer": "Importa il certificato in LiveContainer",
    "Open LiveContainer from your Home Screen.":
        "Apri LiveContainer dalla schermata Home.",
    "Tap the Settings tab.": "Tocca la scheda Settings.",
    "Tap “Import Certificate From SideStore”.":
        "Tocca “Import Certificate From SideStore”.",
    "Wrong device IP": "IP del dispositivo errato",
    "The address in Settings › Advanced › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to.":
        "L’indirizzo in Impostazioni › Avanzate › IP del dispositivo è uno che questo iPhone possiede già, quindi non c’è nulla all’altro capo a cui connettersi.",
    "If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one.":
        "Se hai cambiato gli indirizzi di LocalDevVPN, copia qui il suo Device IP — compreso il /32, se lo mostra.",

    // MARK: - About

    "About": "Info",
    "Version %@ (%@)": "Versione %@ (%@)",
    "iLoader X installs SideStore and LiveContainer straight onto your iPhone, with no PC involved.":
        "iLoader X installa SideStore e LiveContainer direttamente sul tuo iPhone, senza bisogno di un PC.",

    "Links": "Link",
    "Source code": "Codice sorgente",
    "Support the project": "Sostieni il progetto",
    "Crypto": "Cripto",
    "Donation wallets for Bitcoin, Ethereum and Solana.":
        "Wallet per donazioni in Bitcoin, Ethereum e Solana.",
    "Crypto donations": "Donazioni in cripto",
    "Donations are entirely optional. They don't buy anything, unlock any feature or get you anything in return; they're just a way to say thanks if iLoader X has helped you.":
        "Le donazioni sono del tutto facoltative. Non comprano nulla, non sbloccano alcuna funzione e non ti danno nulla in cambio: sono solo un modo per dire grazie se iLoader X ti è stato utile.",
    "Coin": "Moneta",
    "Network: %@": "Rete: %@",
    "QR code for the %@ address": "Codice QR dell'indirizzo %@",
    "Copied": "Copiato",
    "Send each coin only on the network shown. Crypto sent on another network can't be recovered.":
        "Invia ogni moneta solo sulla rete indicata. Le criptovalute inviate su un'altra rete non si possono recuperare.",

    "Special thanks": "Ringraziamenti speciali",
    "For idevice, the library iLoader X talks to your iPhone through. None of this exists without it.":
        "Per idevice, la libreria con cui iLoader X comunica con il tuo iPhone. Senza, niente di tutto questo esisterebbe.",
    "For the support, and for spotting the bugs that got fixed because of it.":
        "Per il supporto e per aver individuato i bug poi corretti.",
    "For the Japanese translation.": "Per la traduzione in giapponese.",
    "For the Korean translation.": "Per la traduzione in coreano.",
    "For the Turkish translation.": "Per la traduzione in turco.",

    "Built with": "Realizzato con",
    "The open source work this app is built on:":
        "Il lavoro open source su cui questa app si appoggia:",
    "Pairing, the tunnel and the install itself. By jkcoxson, MIT.":
        "Associazione, tunnel e installazione vera e propria. Di jkcoxson, MIT.",
    "Apple ID sign in, certificates and signing on the device. By nab138, MIT.":
        "Accesso con Apple ID, certificati e firma sul dispositivo. Di nab138, MIT.",
    "The code signer isideload uses for each app. By Dadoum, LGPL-2.1.":
        "Lo strumento di firma del codice che isideload usa per ogni app. Di Dadoum, LGPL-2.1.",
    "The sideloading app this installs for you.":
        "L’app di sideloading che questa installa per te.",
    "Runs sideloaded apps without spending an app slot on each one.":
        "Esegue le app sideloadate senza consumare uno slot per ognuna.",
    "The developer disk image location spoofing mounts. Mirrored by doronz88.":
        "La developer disk image montata dalla simulazione della posizione. Mirror di doronz88.",

    "Where to get it": "Dove scaricarlo",
    "Only the builds on the official install page and repository are mine. Anyone can fork the source, add a credential stealer and ship it under the same name and icon — so don't trust your Apple ID to a copy from anywhere else.":
        "Solo le build sulla pagina di installazione e sul repository ufficiali sono mie. Chiunque può forkare il codice, aggiungere un ladro di credenziali e distribuirlo con lo stesso nome e la stessa icona: non affidare il tuo Apple ID a una copia presa altrove.",
    "Install page": "Pagina di installazione",
    "Terms": "Termini",

    // MARK: - Madeira

    "%@ needs iOS %d or later. This iPhone runs iOS %@.":
        "%@ richiede iOS %d o versioni successive. Questo iPhone usa iOS %@.",
    "Open Madeira from your Home Screen.": "Apri Madeira dalla schermata Home.",
    "In its setup, under “Set up JIT”, pick “In-app with pairing file”: iLoader X already put the file there, so tap “Continue”.":
        "Nella sua configurazione, in “Set up JIT”, scegli “In-app with pairing file”: iLoader X ci ha già messo il file, quindi tocca “Continue”.",
    "In its setup, under “Set up JIT”, pick how this iPhone gets JIT.":
        "Nella sua configurazione, in “Set up JIT”, scegli come questo iPhone ottiene il JIT.",
    "Its signing lasts 7 days. Before they run out, refresh it here under Tools › Sideloaded apps.":
        "La sua firma dura 7 giorni. Prima che scadano, rinnovala qui in Strumenti › App sideloadate.",
    "This pairing file has no RPPairing record, the only kind %@ reads.":
        "Questo file di abbinamento non contiene un record RPPairing, l'unico tipo che %@ legge.",
    "Runs Windows PC games on your iPhone. By Will Faust, GPL-3.0.":
        "Esegue i giochi per PC Windows sul tuo iPhone. Di Will Faust, GPL-3.0.",

    // MARK: - App ID cost

    "App IDs for this app": "App ID per questa app",
    "Cost": "Costo",
    "Left now": "Rimasti ora",
    "Left after": "Rimasti dopo",
    "New App IDs": "Nuovi App ID",
    "This Apple ID doesn't have enough App IDs left: this app needs %d, and %d are left. Each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "A questo Apple ID non restano abbastanza App ID: questa app ne richiede %d e ne restano %d. Ognuno conta per 7 giorni, quindi aspetta che alcuni scadano o accedi con un altro Apple ID.",
    "The next one frees up on %@.": "Il prossimo si libera il %@.",
    "Your Apple ID already has every App ID this app needs, so installing it uses none.":
        "Il tuo Apple ID ha già tutti gli App ID che servono a questa app, quindi installarla non ne usa nessuno.",
    "Signing registers one App ID for the app, and its extensions share it. It counts for 7 days.":
        "La firma registra un solo App ID per l'app, condiviso dalle sue estensioni. Conta per 7 giorni.",
    "This Apple ID can register %d a week.":
        "Questo Apple ID può registrarne %d a settimana.",

    // MARK: - Links (iloaderx://install, iloaderx://pairingFile)

    "Install from a link?": "Installare da un link?",
    "Download and install": "Scarica e installa",
    "iLoader X will download this .ipa, then sign it with your Apple ID and install it. Only go ahead if you trust where the link came from.":
        "iLoader X scaricherà questo .ipa, lo firmerà con il tuo Apple ID e lo installerà. Continua solo se ti fidi della provenienza del link.",
    "It replaces %@, the custom .ipa you have now.": "Sostituisce %@, l'IPA personalizzato che hai ora.",
    "Use SideStore's pairing file?": "Usare il file di abbinamento di SideStore?",
    "Import this pairing file?": "Importare questo file di abbinamento?",
    "Import": "Importa",
    "SideStore sent back the pairing file it has. iLoader X will connect to this iPhone with it.":
        "SideStore ha rimandato il file di abbinamento che ha. iLoader X lo userà per collegarsi a questo iPhone.",
    "A link sent iLoader X a pairing file. Only import it if you asked for one: iLoader X will connect to this iPhone with it.":
        "Un link ha inviato a iLoader X un file di abbinamento. Importalo solo se l'hai chiesto tu: iLoader X lo userà per collegarsi a questo iPhone.",
    "It replaces %@.": "Sostituisce %@.",
    "It replaces the pairing file in use now.": "Sostituisce il file di abbinamento in uso.",
    "Get it from SideStore": "Prendilo da SideStore",
    "SideStore opens and sends back the pairing file it has.":
        "SideStore si apre e rimanda il file di abbinamento che ha.",
    "SideStore isn't installed on this iPhone, so there's no pairing file to get from it.":
        "SideStore non è installato su questo iPhone, quindi non c'è nessun file di abbinamento da prendere.",
    "iLoader X takes the pairing file LiveContainer's built-in SideStore has.":
        "iLoader X prende il file di abbinamento del SideStore integrato in LiveContainer.",
    "This is the pairing file LiveContainer's built-in SideStore has. iLoader X will connect to this iPhone with it.":
        "Questo è il file di abbinamento del SideStore integrato in LiveContainer. iLoader X lo userà per collegarsi a questo iPhone.",
    "In LiveContainer's Multitask Mode, iLoader X can't open the built-in SideStore's files. Open iLoader X in LiveContainer without Multitask Mode, then try again, or tap “Import pairing file” and pick the file your computer made.":
        "Nella modalità Multitasking di LiveContainer, iLoader X non può aprire i file del SideStore integrato. Apri iLoader X in LiveContainer senza la modalità Multitasking, poi riprova, oppure tocca “Importa il file di abbinamento” e scegli il file creato dal tuo computer.",
    "Inside LiveContainer, SideStore can't send its pairing file back to iLoader X, and LiveContainer's built-in SideStore has none that iLoader X can use. Tap “Import pairing file” and pick the file your computer made, or import one into SideStore first, then try again here.":
        "Dentro LiveContainer, SideStore non può restituire il suo file di abbinamento a iLoader X, e il SideStore integrato in LiveContainer non ne ha nessuno che iLoader X possa usare. Tocca “Importa il file di abbinamento” e scegli il file creato dal tuo computer, oppure importane prima uno in SideStore, poi riprova qui.",
    "That install link has no .ipa in it. It needs ?url= followed by the https:// address the .ipa downloads from.":
        "Quel link di installazione non contiene nessun .ipa. Serve ?url= seguito dall'indirizzo https:// da cui si scarica l'.ipa.",
    "That link was meant to carry a pairing file, but what it holds can't be read.":
        "Quel link doveva contenere un file di abbinamento, ma il contenuto non si può leggere.",
    "That link carries a file, but it isn't a pairing file.":
        "Quel link contiene un file, ma non è un file di abbinamento.",

    // MARK: - Report a problem

    "Report a problem": "Segnala un problema",
    "Report this problem": "Segnala questo problema",
    "Opens a GitHub issue with this app's details, its log and crash logs.":
        "Apre una segnalazione su GitHub con i dettagli dell'app, il registro e i log degli arresti anomali.",
    "What happened?": "Cos'è successo?",
    "What were you doing, and what went wrong?": "Cosa stavi facendo e cosa è andato storto?",
    "Say what you tapped, what you expected and what happened instead. English is best, but any language is fine.":
        "Scrivi cosa hai toccato, cosa ti aspettavi e cosa è successo invece. L'inglese è preferibile, ma va bene qualsiasi lingua.",
    "Included": "Incluso",
    "Device": "Dispositivo",
    "App": "App",
    "Stopped at": "Interrotta a",
    "not connected": "non connesso",
    "none": "nessuno",
    "made on this iPhone": "creato su questo iPhone",
    "Runs inside LiveContainer": "Eseguito dentro LiveContainer",
    "on": "attiva",
    "off": "disattivata",
    "unknown": "sconosciuta",
    "yes": "sì",
    "no": "no",
    "latest": "più recente",
    "custom server": "server personalizzato",
    "Auto, starts with %@": "Auto, parte da %@",
    "Error": "Errore",
    "Activity log": "Registro attività",
    "%d lines": "%d righe",
    "Your Apple ID, device name, serial numbers and keys are taken out of the log first.":
        "Dal registro vengono prima tolti Apple ID, nome del dispositivo, numeri di serie e chiavi.",
    "Crash logs": "Log degli arresti anomali",
    "Looking for crash logs …": "Ricerca dei log degli arresti anomali …",
    "Look for crash logs on this iPhone": "Cerca i log degli arresti anomali su questo iPhone",
    "Look again": "Cerca di nuovo",
    "No crash logs from SideStore, LiveContainer or Madeira in the last %d days.":
        "Nessun log di arresti anomali di SideStore, LiveContainer o Madeira negli ultimi %d giorni.",
    "Open a GitHub issue": "Apri una segnalazione su GitHub",
    "Share the report": "Condividi la segnalazione",
    "Preview the report": "Anteprima della segnalazione",
    "Report": "Segnalazione",
    "The issue opens filled in. When the log is too long for that, iLoader X copies it for you to paste at the end of the issue. The whole report is also saved in %@.":
        "La segnalazione si apre già compilata. Se il registro è troppo lungo per farlo, iLoader X lo copia perché tu lo incolli alla fine della segnalazione. La segnalazione completa viene salvata anche in %@.",
    "Files › On My iPhone": "File › Sul mio iPhone",
    "Copy the full log": "Copia il registro completo",
    "Paste the log into the issue": "Incolla il registro nella segnalazione",
    "Open GitHub": "Apri GitHub",
    "The full log is too long to fill in, so iLoader X copied it. On GitHub, tap the end of the text, choose Paste, then submit the issue.":
        "Il registro completo è troppo lungo per compilarlo, quindi iLoader X l'ha copiato. Su GitHub tocca la fine del testo, scegli Incolla, poi invia la segnalazione.",
    "Describe the problem above first.": "Prima descrivi il problema qui sopra.",
    "Couldn't save the report: %@": "Impossibile salvare la segnalazione: %@",

    // MARK: - Official download check

    "Did you download iLoader X from iamgasgass.github.io/iLoaderX?":
        "Hai scaricato iLoader X da iamgasgass.github.io/iLoaderX?",
    "iLoader X is open source, so anyone can publish a modified copy that steals the Apple ID typed into it. Only iamgasgass.github.io/iLoaderX is official.":
        "iLoader X è open source, quindi chiunque può pubblicarne una copia modificata che ruba l'Apple ID inserito. Solo iamgasgass.github.io/iLoaderX è ufficiale.",
    "Yes, from iamgasgass.github.io/iLoaderX":
        "Sì, da iamgasgass.github.io/iLoaderX",
    "No, or I'm not sure":
        "No, o non ne sono sicuro",
    "Don't sign in with this copy":
        "Non accedere con questa copia",
    "Copies from anywhere other than iamgasgass.github.io/iLoaderX are unofficial and may have been changed to steal your Apple ID. Delete this one and install iLoader X from iamgasgass.github.io/iLoaderX, then sign in there.":
        "Le copie scaricate da siti diversi da iamgasgass.github.io/iLoaderX non sono ufficiali e potrebbero essere state modificate per rubare il tuo Apple ID. Elimina questa, installa iLoader X da iamgasgass.github.io/iLoaderX e accedi da lì.",
    "Open iamgasgass.github.io/iLoaderX":
        "Apri iamgasgass.github.io/iLoaderX",
    "Back":
        "Indietro",
    "I understand the risks":
        "Comprendo i rischi",
    "Use an unofficial copy?":
        "Usare una copia non ufficiale?",
    "If this copy was changed, it can send your Apple ID and password to someone else. Continue only if you trust where it came from.":
        "Se questa copia è stata modificata, può inviare il tuo Apple ID e la password a qualcun altro. Continua solo se ti fidi della sua provenienza.",

    // MARK: - Side by Side: their address, and the pairing file iLoader X gets

    "Couldn't reach their iPhone at %@. Check the address (Settings › Wi-Fi › ⓘ on their iPhone), that both iPhones are on the same Wi-Fi network, and that Local Network is on for iLoader X in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "Impossibile raggiungere il loro iPhone su %@. Controlla l'indirizzo (Impostazioni › Wi-Fi › ⓘ sul loro iPhone), che entrambi gli iPhone siano sulla stessa rete Wi-Fi e che Rete locale sia attiva per iLoader X nelle Impostazioni di questo iPhone. Le reti ospiti e quelle pubbliche spesso impediscono ai dispositivi di comunicare tra loro.",
    "Their iPhone": "Il loro iPhone",
    "They tapped “Don't Trust” on their iPhone. Start again, and have them tap Trust.":
        "Hanno toccato “Non autorizzare” sul loro iPhone. Ricomincia e chiedi loro di toccare Autorizza.",
    "Pairs from its Settings": "Si abbina dalle sue Impostazioni",
    "Waiting for them to tap Trust…": "In attesa che tocchino Autorizza…",
    "Tap Trust on their iPhone": "Tocca Autorizza sul loro iPhone",
    "On their iPhone: Settings › Wi-Fi › ⓘ next to the network, then “IP Address”.":
        "Sul loro iPhone: Impostazioni › Wi-Fi › ⓘ accanto alla rete, poi “Indirizzo IP”.",
    "Unlock their iPhone, then tap Trust in the prompt that comes up.":
        "Sblocca il loro iPhone, poi tocca Autorizza nella richiesta che compare.",
    "This iPhone is %@, so theirs will look similar.": "Questo iPhone è %@, quindi il loro sarà simile.",
    "“%@” isn't an IPv4 address. It should look like 192.168.1.42.":
        "“%@” non è un indirizzo IPv4. Deve avere questa forma: 192.168.1.42.",
    "Do you have the device's IP?": "Hai l'IP del dispositivo?",
    "Optional": "Facoltativo",
    "iLoader X asks their iPhone to pair directly. Needed below iOS 27.":
        "iLoader X chiede direttamente al loro iPhone di abbinarsi. Serve sotto iOS 27.",
    "Their iPhone pairs from its own Settings, which needs iOS 27.":
        "Il loro iPhone si abbina dalle sue Impostazioni, il che richiede iOS 27.",
    "IP address": "Indirizzo IP",
    "Their iPhone runs iOS %@. From iOS 26.4 on, iLoader X can't use the pairing their iPhone gives over Wi-Fi, so it needs a pairing file made on a computer.":
        "Il loro iPhone usa iOS %@. Da iOS 26.4 in poi, iLoader X non può usare l'abbinamento che il loro iPhone fornisce via Wi-Fi, quindi gli serve un file di abbinamento creato su un computer.",
    "Open iLoader X. Its pairing file is already in place.":
        "Apri iLoader X. Il suo file di abbinamento è già al suo posto.",
    "Open iLoader X and import a pairing file made on a computer.":
        "Apri iLoader X e importa un file di abbinamento creato su un computer.",
    "%@ is an address this iPhone already holds. Side by Side installs onto someone else's iPhone, so use theirs. To install on this one, use the Install tab.":
        "%@ è un indirizzo che questo iPhone già possiede. Side by Side installa sull'iPhone di un'altra persona: usa il suo. Per installare su questo, usa la scheda Installa.",
    "Their iPhone runs iOS %@. From iOS 26.4 on, %@ can't use the pairing their iPhone gives over Wi-Fi. iOS 27 pairs from its own Settings instead, which works: update their iPhone, then try again and answer No when asked for its IP.":
        "Il loro iPhone usa iOS %@. Da iOS 26.4 in poi, %@ non può usare l'abbinamento che il loro iPhone fornisce via Wi-Fi. iOS 27 invece si abbina dalle sue Impostazioni, e così funziona: aggiorna il loro iPhone, poi riprova rispondendo No quando ti chiede il suo IP.",

    // MARK: - AltStore

    "couldn't reach %@: %@":
        "impossibile raggiungere %@: %@",
    "%@ answered HTTP %d":
        "%@ ha risposto HTTP %d",
    "%@'s list of apps couldn't be read (%@). Something on this network may have replaced it.":
        "impossibile leggere l'elenco di app di %@ (%@). Qualcosa su questa rete potrebbe averlo sostituito.",
    "the %@ that arrived isn't the file %@ lists, so it isn't installed. Try again later.":
        "il %@ arrivato non è il file indicato da %@, quindi non viene installato. Riprova più tardi.",
    "%@ lists no version of %@ that runs on iOS %@.":
        "%@ non elenca nessuna versione di %@ che funzioni su iOS %@.",
    "Open AltStore from your Home Screen and sign in with your Apple ID.":
        "Apri AltStore dalla schermata Home e accedi con il tuo Apple ID.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings. Its pairing file is already in place, so the setup skips pairing.":
        "Per installare e rinnovare le app senza computer, tocca “Set up Remote AltServer” nelle impostazioni di AltStore. Il suo file di abbinamento è già al suo posto, quindi la configurazione salta l'abbinamento.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings and follow its steps.":
        "Per installare e rinnovare le app senza computer, tocca “Set up Remote AltServer” nelle impostazioni di AltStore e segui i passaggi.",
    "Open AltStore and sign in with the same Apple ID.":
        "Apri AltStore e accedi con lo stesso Apple ID.",

    // MARK: - Developer team

    "Free · %@": "Gratuito · %@",
    "Paid · %@": "A pagamento · %@",
    "This Apple Account is on %d developer teams. Pick the one that signs.":
        "Questo Apple Account è in %d team di sviluppo. Scegli quello che firma.",
    "Which Team?": "Quale team?",
    "Signed this copy of iLoader X": "Ha firmato questa copia di iLoader X",
    "A free team's apps last 7 days; a paid team's last a year.":
        "Le app di un team gratuito durano 7 giorni; quelle di un team a pagamento, un anno.",
    "An app installed with another team isn't replaced: signing it with this one installs a second copy.":
        "Un'app installata con un altro team non viene sostituita: firmarla con questo ne installa una seconda copia.",
    "iLoader X remembers the pick for this Apple ID. To pick again, open Settings › Account, swipe the Apple ID left and tap Team.":
        "iLoader X ricorda la scelta per questo Apple ID. Per scegliere di nuovo, apri Impostazioni › Account, scorri verso sinistra sull'Apple ID e tocca Team.",
    "No developer team was picked, so the sign-in stopped.":
        "Non è stato scelto nessun team di sviluppo, quindi l'accesso si è fermato.",
    "Your Apple Account is on more than one developer team. Open iLoader X and pick the one that signs.":
        "Il tuo Apple Account è in più di un team di sviluppo. Apri iLoader X e scegli quello che firma.",
    "Pick the team again?": "Scegliere di nuovo il team?",
    "Pick Again": "Scegli di nuovo",
    "The next sign-in with “%@” asks which developer team signs.":
        "Il prossimo accesso con “%@” chiederà quale team di sviluppo firma.",
    "iLoader X is a fork of it, with its own name, bundle ID and icon.":
        "iLoader X ne è un fork, con nome, bundle ID e icona propri.",
    "App Icon":
        "Icona dell'app",
    "Couldn't change the icon: %@":
        "Impossibile cambiare l'icona: %@",
    "Each icon has Dark and Tinted versions, which iOS uses with the Home Screen's appearance.":
        "Ogni icona ha le versioni Scura e Colorata, che iOS usa in base all'aspetto della schermata Home.",
    // Shortcuts actions (ShortcutsSupport.swift and the *Shortcuts.swift files).
    "%@ can't be refreshed: iLoader X has no IPA to sign it again from. Refresh it in whatever installed it, or import its .ipa into iLoader X first.":
        "Impossibile rinnovare %@: iLoader X non ha un IPA da cui firmarla di nuovo. Rinnovala nell'app che l'ha installata, oppure importa prima il suo .ipa in iLoader X.",
    "%@ is installed.":
        "%@ è installato.",
    "Apple is asking you to finish signing in. Continue in iLoader X to answer it.":
        "Apple ti chiede di completare l'accesso. Continua in iLoader X per rispondere.",
    "LocalDevVPN is connected.":
        "LocalDevVPN è connessa.",
    "LocalDevVPN isn't connected. Continue in iLoader X to connect it.":
        "LocalDevVPN non è connessa. Continua in iLoader X per connetterla.",
    "No route is playing.":
        "Nessun percorso in riproduzione.",
    "Open iLoader X and accept its terms first.":
        "Apri prima iLoader X e accettane i termini.",
    "Pick where the route starts, or set a location first.":
        "Scegli da dove parte il percorso, oppure imposta prima una posizione.",
    "Route started: %@, about %@.":
        "Percorso avviato: %@, circa %@.",
    "That place has no coordinates. Pick it on the map, or type its address.":
        "Quel luogo non ha coordinate. Sceglilo sulla mappa o scrivine l'indirizzo.",
    "The install didn't start. Open iLoader X to see why.":
        "L'installazione non è partita. Apri iLoader X per vedere perché.",

    // MARK: - Sources

    "Suggested":
        "Suggerite",

    "Paste the link of a SideStore or AltStore source, or of a .json source file. Its apps, their updates and release notes show here.":
        "Incolla il link di una sorgente di SideStore o AltStore, o di un file sorgente .json. Qui compaiono le sue app, gli aggiornamenti e le note di rilascio.",

    "Sources":
        "Sorgenti",
    "Add a source":
        "Aggiungi una sorgente",
    "Add":
        "Aggiungi",
    "Apps":
        "App",
    "Updates":
        "Aggiornamenti",
    "Update":
        "Aggiorna",
    "Your sources":
        "Le tue sorgenti",
    "Check for updates":
        "Cerca aggiornamenti",
    "Copy link":
        "Copia link",
    "Source options":
        "Opzioni sorgente",
    "Loading…":
        "Caricamento…",
    "What's new":
        "Novità",
    "Version history":
        "Cronologia versioni",
    "This version has no release notes.":
        "Questa versione non ha note di rilascio.",
    "%d update":
        "%d aggiornamento",
    "%d updates":
        "%d aggiornamenti",
    "%d source":
        "%d sorgente",
    "%d sources":
        "%d sorgenti",
    "Update to %@":
        "Aggiorna a %@",
    "Install %@ %@?":
        "Installare %@ %@?",
    "Version %@ · from %@":
        "Versione %@ · da %@",
    "%@ installed · %@ available":
        "%@ installata · %@ disponibile",
    "%@ installed · up to date":
        "%@ installata · aggiornata",
    "That source is already added.":
        "Questa sorgente è già stata aggiunta.",
    "The source answered with HTTP %d.":
        "La sorgente ha risposto con HTTP %d.",
    "Couldn't reach the source: %@":
        "Impossibile raggiungere la sorgente: %@",
    "That isn't a source link. Paste the whole https:// address of the source.":
        "Questo non è un link di una sorgente. Incolla l'intero indirizzo https:// della sorgente.",
    "That link didn't return a source. It has to be the source's JSON file itself.":
        "Quel link non ha restituito una sorgente. Deve essere il file JSON della sorgente.",
    "Downloads the IPA from the source, then signs it with your Apple ID and installs it, as a custom .ipa would be.":
        "Scarica l'IPA dalla sorgente, poi lo firma con il tuo Apple ID e lo installa, come un .ipa personalizzato.",
    "This version is older than the newest one. It's installed over the copy on this iPhone, which may not open data a newer version saved.":
        "Questa versione è più vecchia dell'ultima. Viene installata sopra la copia su questo iPhone, che potrebbe non aprire i dati salvati da una versione più recente.",
    "This version is older than the one on this iPhone (%@). Installed over it, it may not open data the newer version saved.":
        "Questa versione è più vecchia di quella su questo iPhone (%@). Installata sopra, potrebbe non aprire i dati salvati dalla versione più recente.",

    // MARK: - JIT

    "%@ has the JIT memory it asked for, so iLoader X let go of it. JIT stays on until it quits.":
        "%@ ha la memoria JIT che ha chiesto, quindi iLoader X si è scollegato. Il JIT resta attivo finché l'app non si chiude.",
    "%@ of JIT memory prepared": "%@ di memoria JIT preparata",
    "%d app can use JIT": "%d app può usare il JIT",
    "%d apps can use JIT": "%d app possono usare il JIT",
    "Attach and detach": "Collega e scollega",
    "Attaching the debugger": "Collegamento del debugger",
    "Auto: %@": "Automatica: %@",
    "Connecting to this iPhone's debugger": "Connessione al debugger di questo iPhone",
    "Couldn't open %@ under the debugger: %@": "Impossibile aprire %@ con il debugger: %@",
    "Couldn't reach the debugger on this iPhone: %@":
        "Impossibile raggiungere il debugger di questo iPhone: %@",
    "Enable JIT": "Attiva JIT",
    "JIT is on for %@ until it quits.": "Il JIT è attivo per %@ finché non si chiude.",
    "JIT is on. iLoader X stays attached while %@ runs: keep iLoader X in the background, since closing it ends JIT.":
        "Il JIT è attivo. iLoader X resta collegato mentre %@ è in esecuzione: lascia iLoader X in background, perché chiuderlo termina il JIT.",
    "JIT needs Developer Mode. Turn it on under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "Il JIT richiede la Modalità sviluppatore. Attivala in Impostazioni › Privacy e sicurezza › Modalità sviluppatore, e confermala dopo il riavvio.",
    "JIT on for %@": "JIT attivo per %@",
    "Legacy": "Legacy",
    "No app on this iPhone is signed for development, which a debugger needs. Install the app with SideStore or iLoader X, which sign apps that way, then load the apps again.":
        "Nessuna app su questo iPhone è firmata per lo sviluppo, cosa che serve a un debugger. Installa l'app con SideStore o iLoader X, che firmano le app così, poi ricarica le app.",
    "No apps can use JIT": "Nessuna app può usare il JIT",
    "Opening %@": "Apertura di %@",
    "Quit %@": "Chiudi %@",
    "The debugger couldn't attach to %@ (%@). Install it again with SideStore or iLoader X, which sign apps so a debugger can attach.":
        "Il debugger non è riuscito a collegarsi a %@ (%@). Reinstallala con SideStore o iLoader X, che firmano le app in modo che un debugger possa collegarsi.",
    "The debugger lost %@ (%@). Open it with JIT again.":
        "Il debugger ha perso %@ (%@). Riaprila con il JIT.",
    "Universal": "Universale",
    "The a-Shell and rootshell engine of siboot X, which installs iLoader X with no computer.":
        "Il motore per a-Shell e rootshell di siboot X, che installa iLoader X senza computer.",
    "For BariStore, the a-Shell and rootshell engine siboot X is built on.":
        "Per BariStore, il motore per a-Shell e rootshell su cui è costruito siboot X.",
    "The a-Shell and rootshell engine siboot X installs iLoader X with. By barismd, MIT.":
        "Il motore per a-Shell e rootshell con cui siboot X installa iLoader X. Di barismd, MIT.",
    "The certificate siboot X left couldn't be opened: its password belongs to an earlier install. Nothing was changed. To sign with the same certificate, install iLoader X again with siboot X, or export its certificate there and import it in Tools › Certificates.":
        "Non è stato possibile aprire il certificato lasciato da siboot X: la sua password appartiene a un'installazione precedente. Non è stato modificato nulla. Per firmare con lo stesso certificato, installa di nuovo iLoader X con siboot X, oppure esporta lì il suo certificato e importalo in Strumenti › Certificati.",
    "For SideInstaller, the base iLoader X is built on.":
        "Per SideInstaller, la base su cui è costruito iLoader X.",
    "The app iLoader X is a fork of: pairing, signing and installing on the device. By FrizzleM, SideInstaller License.":
        "L'app di cui iLoader X è un fork: associazione, firma e installazione sul dispositivo. Di FrizzleM, SideInstaller License.",
    "Export for BariStore":
        "Esporta per BariStore",
    "For BariStore, type a password and tap Export for BariStore: it imports only that format (Options › Apple ID › Certificates › Import).":
        "Per BariStore, inserisci una password e tocca Esporta per BariStore: importa solo quel formato (Options › Apple ID › Certificates › Import).",
    "Import a certificate":
        "Importa un certificato",
    "Import a certificate (.p12)":
        "Importa un certificato (.p12)",
    "Signing with BariStore or another app on this Apple ID? Import its certificate (.p12): iLoader X signs with it too, so on a free Apple ID none of them has to revoke the other's. In BariStore: Options › Apple ID › Certificates › Export.":
        "Firmi anche con BariStore o un'altra app su questo ID Apple? Importa il suo certificato (.p12): iLoader X firmerà con lo stesso, così con un ID Apple gratuito nessuna delle app deve revocare quello dell'altra. In BariStore: Options › Apple ID › Certificates › Export.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (BariStore or the app it came from may be signed in with a different one). Nothing was changed.":
        "Quel certificato non è di questo ID Apple: è stato revocato oppure appartiene a un altro ID Apple (BariStore o l'app da cui proviene potrebbero usare un account diverso). Non è stato cambiato nulla.",
    "That file isn't a certificate (.p12) iLoader X can read.":
        "Quel file non è un certificato (.p12) che iLoader X può leggere.",
    "“%@”: iLoader X signs with this certificate from now on, once Apple lists it for this Apple ID, and nothing is revoked. Type the password it was exported with (BariStore shows it after its export).":
        "“%@”: da ora iLoader X firma con questo certificato, appena Apple lo elenca per questo ID Apple, e non viene revocato nulla. Inserisci la password con cui è stato esportato (BariStore la mostra dopo l'esportazione).",

    // MARK: - Mobile Data Mode (beta)

    "Next, iLoader X signs in to Apple, downloads the app and has Apple sign it, which needs the internet.":
        "Ora iLoader X accede ad Apple, scarica l'app e la fa firmare da Apple: serve internet.",
    "Next, iLoader X signs in to Apple, which needs the internet.":
        "Ora iLoader X accede ad Apple: serve internet.",
    "Next, Apple signs the app, which needs the internet.":
        "Ora Apple firma l'app: serve internet.",
    "Next, iLoader X downloads the developer disk image, which needs the internet.":
        "Ora iLoader X scarica la developer disk image: serve internet.",
    "Next, Apple signs the developer disk image for this iPhone, which needs the internet.":
        "Ora Apple firma la developer disk image per questo iPhone: serve internet.",
    "Try Mobile Data Mode?":
        "Provare la Modalità dati cellulare?",
    "Mobile Data Mode works around that with Airplane Mode: you turn it on while iLoader X connects, and off again when iLoader X needs the internet. iLoader X tells you when.":
        "La Modalità dati cellulare lo aggira con la modalità aereo: la attivi mentre iLoader X si connette e la disattivi quando iLoader X ha bisogno di internet. Te lo dice iLoader X.",
    "Wi-Fi is the stable way, and the safer one. To use it, turn on Wi-Fi and try again.":
        "Il Wi-Fi è il modo stabile, e il più sicuro. Per usarlo, attiva il Wi-Fi e riprova.",
    "Try Mobile Data Mode":
        "Prova la Modalità dati cellulare",
    "Use Wi-Fi Instead":
        "Usa il Wi-Fi",
    "Turn on Airplane Mode":
        "Attiva la modalità aereo",
    "The connection iLoader X kept has closed, so it needs a new one.":
        "La connessione che iLoader X teneva aperta si è chiusa, quindi ne serve una nuova.",
    "Open Control Center: swipe down from the top-right corner of the screen.":
        "Apri Centro di Controllo: scorri verso il basso dall'angolo in alto a destra dello schermo.",
    "Come back to iLoader X. It carries on by itself.":
        "Torna su iLoader X. Prosegue da solo.",
    "Then pair this iPhone with iLoader X in Settings, as usual.":
        "Poi abbina questo iPhone a iLoader X in Impostazioni, come al solito.",
    "Connecting in Airplane Mode":
        "Connessione in modalità aereo",
    "Keep Airplane Mode on until iLoader X asks you to turn it off.":
        "Tieni attiva la modalità aereo finché iLoader X non ti chiede di disattivarla.",
    "Turn off Airplane Mode":
        "Disattiva la modalità aereo",
    "iLoader X is connected, and keeps its connection once mobile data is back.":
        "iLoader X è connesso e mantiene la connessione quando tornano i dati cellulare.",
    "Open Control Center again.":
        "Apri di nuovo Centro di Controllo.",
    "Tap Airplane Mode to turn it off.":
        "Tocca Modalità aereo per disattivarla.",
    "Come back to iLoader X. It carries on once mobile data is back.":
        "Torna su iLoader X. Prosegue appena tornano i dati cellulare.",
    "You can turn off Airplane Mode":
        "Puoi disattivare la modalità aereo",
    "iLoader X is done with Airplane Mode for now, and keeps its connection for what you do next. Turn Airplane Mode off whenever you like.":
        "Per ora iLoader X non ha più bisogno della modalità aereo e mantiene la connessione per quello che farai dopo. Disattiva la modalità aereo quando vuoi.",
    "Waiting for Airplane Mode…":
        "In attesa della modalità aereo…",
    "Waiting for mobile data…":
        "In attesa dei dati cellulare…",
    "This iPhone is on mobile data. Continue in iLoader X to use Mobile Data Mode.":
        "Questo iPhone usa i dati cellulare. Continua in iLoader X per usare la Modalità dati cellulare.",
    "Mobile data":
        "Dati cellulare",
    "Mobile Data Mode":
        "Modalità dati cellulare",

    // MARK: - Filled in by iLoader X

    // My apps: the apps iLoader X installed.
    "My apps":
        "Le mie app",
    "No apps yet":
        "Ancora nessuna app",
    "Apps iLoader X installs show up here, with how long they have left.":
        "Le app installate da iLoader X compaiono qui, con il tempo che resta a ciascuna.",
    "Apps on a free Apple ID last seven days. Refreshing one starts its seven days again.":
        "Le app di un Apple ID gratuito durano sette giorni. Rinnovandone una, i suoi sette giorni ripartono.",
    "Its IPA is gone. Install it again to refresh it.":
        "La sua IPA non c'è più. Installala di nuovo per rinnovarla.",
    // Settings › Icons
    "Icons":
        "Icone",
    "The look of the tool tiles and app tiles inside iLoader X: iLoader X's garnet glass, or siboot X's white glyphs on a garnet pattern. The apps' own icons stay the same.":
        "L'aspetto dei riquadri degli strumenti e delle app dentro iLoader X: il vetro granata di iLoader X, oppure i glifi bianchi su motivo granata di siboot X. Le icone delle app restano le stesse.",
    // Settings › Appearance
    "Appearance":
        "Aspetto",
    "System":
        "Sistema",
    "Light":
        "Chiaro",
    "Dark":
        "Scuro",
    "Black background":
        "Sfondo nero",
    "Dark mode on pure black, for OLED screens.":
        "Modalità scura su nero puro, per schermi OLED.",

    // MARK: - Tools › Pairing › This iPhone; My apps › App IDs

    "Model":
        "Modello",
    "Not paired yet.":
        "Non ancora abbinato.",
    "App IDs":
        "App ID",
    "Extension":
        "Estensione",
    "Under %@":
        "Sotto %@",
    "Each app you install, and each extension it keeps, takes an App ID.":
        "Ogni app che installi, e ogni estensione che tiene, usa un App ID.",
    "%1$d of %2$d left":
        "%1$d di %2$d rimasti",
    "No App IDs yet.":
        "Ancora nessun App ID.",
    "Each app and each of its extensions needs one. They free up 7 days after they were made.":
        "Ne serve uno per ogni app e per ciascuna delle sue estensioni. Si liberano 7 giorni dopo essere stati creati.",
    "Each app and each of its extensions needs one.":
        "Ne serve uno per ogni app e per ciascuna delle sue estensioni.",
    "Not on this iPhone":
        "Non su questo iPhone",
    "until %@":
        "fino al %@",
    "Reading the App IDs":
        "Lettura degli App ID",
    "Load App IDs":
        "Carica App ID",

    // MARK: - Loopback: WireGuard, in place of LocalDevVPN
    "Turn on Loopback": "Attiva Loopback",
    "The install runs over Loopback: a VPN in WireGuard that hands this iPhone's connections back to it.":
        "L'installazione passa da Loopback: una VPN in WireGuard che rimanda a questo iPhone le sue stesse connessioni.",
    "Set up Loopback": "Configura Loopback",
    "iOS refused the connection to %@ on this iPhone, before anything was sent. It does that for this iPhone's own addresses, like the tunnel's own end. Device IP, in Settings › Advanced, has to be the tunnel's other end: 10.7.0.1, the default. If it already is, turn Loopback off and on again, then try again.":
        "iOS ha rifiutato la connessione a %@ su questo iPhone, prima che venisse inviato qualcosa. Lo fa con gli indirizzi di questo iPhone stesso, come il capo del tunnel dalla sua parte. L’IP del dispositivo, in Impostazioni › Avanzate, deve essere l’altro capo del tunnel: 10.7.0.1, il valore predefinito. Se lo è già, spegni e riaccendi Loopback, poi riprova.",
    "This iPhone hung up on the connection as soon as it opened. From iOS 26.4 on it does that to lockdown pairing files, like this one, when they come through Loopback. Pair this iPhone with itself instead: tap “Regenerate” under Tools › Pairing, or tap Install, which pairs it first.":
        "Questo iPhone ha chiuso la connessione appena aperta. Da iOS 26.4 lo fa con i file di abbinamento lockdown, come questo, quando passano da Loopback. Abbina invece questo iPhone con sé stesso: tocca “Rigenera” in Strumenti › Abbinamento, oppure tocca Installa, che prima lo abbina.",
    "This iPhone hung up on the connection as soon as it opened. Since iOS 26.4 it does that to lockdown pairing files, like this one, when they come through Loopback, so a new one of the same kind won't help. A remote pairing file still works: on a computer, open idevice_pair, choose “Remote pairing”, click “Create”, then “Save to file…”, and import the file under “Pairing file”.":
        "Questo iPhone ha chiuso la connessione appena aperta. Da iOS 26.4 lo fa con i file di abbinamento lockdown, come questo, quando passano da Loopback, quindi crearne uno nuovo dello stesso tipo non serve. Un file di abbinamento “Remote pairing” funziona ancora: su un computer apri idevice_pair, scegli “Remote pairing”, fai clic su “Create”, poi su “Save to file…”, e importa il file in “File di abbinamento”.",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, then try again: WireGuard stops in Airplane Mode, so it can't loop the connection back on mobile data.":
        "Questo iPhone usa i dati cellulare, e in quel caso iOS tiene chiusa la sua porta di abbinamento, quindi %@:%d ha rifiutato la connessione. Connettiti al Wi-Fi, poi riprova: WireGuard si ferma in modalità aereo, quindi con i dati cellulare non può rimandare indietro la connessione.",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Turn on Airplane Mode, keep Loopback connected, then try again.":
        "Questo iPhone usa i dati cellulare, e in quel caso iOS tiene chiusa la sua porta di abbinamento, quindi %@:%d ha rifiutato la connessione. Attiva la modalità aereo, lascia Loopback connesso, poi riprova.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. Check that Loopback is the VPN that's on and that Developer Mode is on (Settings › Privacy & Security › Developer Mode), then try again. If it still fails, restart the iPhone.":
        "Qualcosa su %@:%d ha accettato la connessione ma non ha risposto come la porta di abbinamento di questo iPhone, e nessun'altra porta ha risposto come tale. Controlla che la VPN attiva sia Loopback e che la Modalità sviluppatore sia attiva (Impostazioni › Privacy e sicurezza › Modalità sviluppatore), poi riprova. Se non funziona ancora, riavvia l'iPhone.",
    "LocalDevVPN isn't installed, and it's gone from the App Store. Turn on Loopback in WireGuard instead: iLoader X's Settings › Loopback shows how.":
        "LocalDevVPN non è installata, e non è più sull'App Store. Attiva invece Loopback in WireGuard: Impostazioni › Loopback, in iLoader X, spiega come.",
    "This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one when they come through Loopback. See the steps above.":
        "Questo iPhone ha chiuso la connessione: da iOS 26.4 lo fa con i file di abbinamento lockdown come questo quando passano da Loopback. Vedi i passaggi qui sopra.",
    "Device IP is %@, one of this iPhone's own addresses, and iOS won't let an app connect to those. In Settings › Advanced, set Device IP back to 10.7.0.1, the default: the tunnel's other end, not its own.":
        "L’IP del dispositivo è %@, uno degli indirizzi di questo iPhone, e iOS non permette alle app di connettersi a quelli. In Impostazioni › Avanzate, reimposta l’IP del dispositivo su 10.7.0.1, il valore predefinito: l’altro capo del tunnel, non quello di questo iPhone.",
    "Get WireGuard from the App Store.": "Scarica WireGuard dall'App Store.",
    "Add Loopback to it from iLoader X: Settings › Loopback.":
        "Aggiungi Loopback all'app da iLoader X: Impostazioni › Loopback.",
    "Turn on Loopback in it. Then come back here — this continues automatically.":
        "Attiva Loopback nell'app. Poi torna qui: il processo va avanti da solo.",
    "Close the other app": "Chiudi l'altra app",
    "WireGuard is on, but another app answers it (SideStore or siboot X), so iLoader X can't.":
        "WireGuard è attivo, ma gli risponde un'altra app (SideStore o siboot X), quindi iLoader X non può farlo.",
    "Swipe that app away in the App Switcher.":
        "Chiudi quell'app scorrendola verso l'alto nel selettore app.",
    "Set it back to 10.7.0.1, the default: the tunnel's other end, which Loopback hands back to this iPhone. The tunnel's own end is the address the VPN app shows as this iPhone's.":
        "Reimpostalo su 10.7.0.1, il valore predefinito: l’altro capo del tunnel, che Loopback rimanda a questo iPhone. Il capo del tunnel stesso è l’indirizzo che l’app VPN mostra come quello di questo iPhone.",
    "If you reach GitHub through a VPN or proxy app, turn off Loopback and turn that one on: iOS runs only one VPN at a time.":
        "Se raggiungi GitHub tramite un'app VPN o proxy, disattiva Loopback e attiva quella: iOS esegue una sola VPN alla volta.",
    "Turn Loopback back on, then tap Install.": "Riattiva Loopback, poi tocca Installa.",
    "From iOS 26.4 on it has to be a remote pairing file: this iPhone hangs up on lockdown ones, like jitterbugpair's, when they come through Loopback.":
        "Da iOS 26.4 deve essere un file “Remote pairing”: questo iPhone chiude la connessione con i file lockdown, come quello di jitterbugpair, quando passano da Loopback.",
    "The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on those when they come through Loopback, so it can't connect, and a new one of the same kind won't either.":
        "Il file di abbinamento che hai importato è di tipo lockdown. Da iOS 26.4 questo iPhone chiude la connessione con questi file quando passano da Loopback, quindi non può connettersi, e nemmeno un file nuovo dello stesso tipo.",
    "Madeira renews its own signing from now on, when it's open and Loopback is connected. iLoader X gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.":
        "D'ora in poi Madeira rinnova da solo la propria firma, quando è aperto e Loopback è connesso. iLoader X gli ha dato un accesso per farlo: un token per il servizio sviluppatori di Apple, non la tua password. Madeira può dimenticarlo in Settings › Signing.",
    "Turn on Loopback. Spoofing runs over it, like everything else here.":
        "Attiva Loopback. La simulazione passa da lì, come tutto il resto qui.",
    "Loopback isn't on. Turn it on in WireGuard, then try again.":
        "Loopback non è attivo. Attivalo in WireGuard, poi riprova.",
    "WireGuard is on, but another app answers it (SideStore or siboot X), so iLoader X can't. Close that app: swipe it away in the App Switcher. Then try again.":
        "WireGuard è attivo, ma gli risponde un'altra app (SideStore o siboot X), quindi iLoader X non può farlo. Chiudi quell'app: scorrila verso l'alto nel selettore app. Poi riprova.",
    "iLoader X reaches this iPhone through a VPN that hands its connections back to it. LocalDevVPN did that, and it's gone from the App Store: use WireGuard.":
        "iLoader X raggiunge questo iPhone tramite una VPN che gli rimanda le sue stesse connessioni. Lo faceva LocalDevVPN, che non è più sull'App Store: usa WireGuard.",
    "Tap Share Loopback.conf, pick WireGuard, and allow the VPN configuration.":
        "Tocca Condividi Loopback.conf, scegli WireGuard e consenti la configurazione VPN.",
    "Turn on Loopback in WireGuard, then come back here.":
        "Attiva Loopback in WireGuard, poi torna qui.",
    "Share Loopback.conf": "Condividi Loopback.conf",
    "WireGuard works only while iLoader X is open, and stops in Airplane Mode, so Mobile Data Mode can't use it.":
        "WireGuard funziona solo mentre iLoader X è aperto, e si ferma in modalità aereo, quindi la Modalità dati cellulare non può usarlo.",
    "Still have LocalDevVPN? Connecting it works too.":
        "Hai ancora LocalDevVPN? Funziona anche connetterla.",
    "This iPhone is on mobile data, not Wi-Fi, and iOS doesn't accept new connections from Loopback then. Join Wi-Fi: WireGuard stops in Airplane Mode, so Mobile Data Mode can't use it.":
        "Questo iPhone usa i dati cellulare, non il Wi-Fi, e in quel caso iOS non accetta nuove connessioni da Loopback. Connettiti al Wi-Fi: WireGuard si ferma in modalità aereo, quindi la Modalità dati cellulare non può usarlo.",
    "This iPhone is on mobile data, not Wi-Fi, and iOS doesn't accept new connections from Loopback then.":
        "Questo iPhone usa i dati cellulare, non il Wi-Fi, e in quel caso iOS non accetta nuove connessioni da Loopback.",
    "Tap Airplane Mode to turn it on. Leave Wi-Fi off and Loopback connected.":
        "Tocca Modalità aereo per attivarla. Lascia il Wi-Fi spento e Loopback connesso.",
    "Airplane Mode is on, but Loopback isn't connected. Turn it on again.":
        "La modalità aereo è attiva, ma Loopback non è connesso. Riattivalo.",
    "Turn on Loopback to scan and install. The write runs over it.":
        "Attiva Loopback per cercare e installare. La scrittura passa da lì.",
    "Loopback app": "App di Loopback",
    "iOS hands iLoader X its own crashes the next time it opens. Crash logs from SideStore, LiveContainer and Madeira are read from this iPhone through Loopback.":
        "iOS passa a iLoader X i suoi arresti anomali alla successiva apertura. I log degli arresti anomali di SideStore, LiveContainer e Madeira vengono letti da questo iPhone tramite Loopback.",
    "LocalDevVPN didn't open, so it isn't installed. It's gone from the App Store: use Loopback in WireGuard instead.":
        "LocalDevVPN non si è aperta, quindi non è installata. Non è più sull'App Store: usa invece Loopback in WireGuard.",
    "Off": "Non attivo",
    "On": "Attivo",
    "On · %@": "Attivo · %@",
    "Loopback isn't on. Turn it on before this action runs: in Shortcuts, Set VPN can turn on WireGuard's Loopback.":
        "Loopback non è attivo. Attivalo prima che venga eseguita questa azione: in Comandi Rapidi, l'azione VPN può attivare il Loopback di WireGuard.",
    "Needs Loopback on their iPhone": "Serve Loopback sul loro iPhone",
    "Get WireGuard from the App Store: iLoader X works through Loopback, and shows how to turn it on.":
        "Scarica WireGuard dall'App Store: iLoader X funziona attraverso Loopback e mostra come attivarlo.",
    "Get WireGuard from the App Store and add Loopback from iamgasgass.github.io/iLoaderX/loopback. In SideStore's settings, turn on EMProxy (WireGuard) Server: SideStore works through it.":
        "Scarica WireGuard dall'App Store e aggiungi Loopback da iamgasgass.github.io/iLoaderX/loopback. Nelle impostazioni di SideStore attiva EMProxy (WireGuard) Server: SideStore funziona attraverso di esso.",

    // MARK: - Customize: tweaks and entitlements
    "Customize %@":
        "Personalizza %@",
    "Change its name, icon or identifier, inject tweaks or add entitlements before it's signed.":
        "Cambiane nome, icona o identificativo, inietta tweak o aggiungi permessi prima che venga firmata.",
    "Installs and refreshes are signed with your changes. Open it and tap Reset to go back to the build as published.":
        "Installazioni e aggiornamenti vengono firmati con le tue modifiche. Aprila e tocca Ripristina per tornare alla build com'è pubblicata.",
    "%@ has no room left for another library to load.":
        "%@ non ha più spazio per un'altra libreria da caricare.",
    "%@ has no tweak library in it.": "%@ non contiene una libreria tweak.",
    "%@ isn't a .deb, .dylib or .framework.": "%@ non è un .deb, un .dylib o un .framework.",
    "%@ isn't a list of entitlements.": "%@ non è un elenco di permessi.",
    "%@ isn't built for this iPhone (arm64).": "%@ non è compilato per questo iPhone (arm64).",
    "%d items": "%d elementi",
    "1 item": "1 elemento",
    "%d keys": "%d chiavi",
    "1 key": "1 chiave",
    "A .deb, .dylib or .framework. Its libraries are copied into the app, which loads them when it opens. Tweaks that hook with Substrate get ElleKit added, which can hook only a few functions on an iPhone that isn't jailbroken.":
        "Un .deb, .dylib o .framework. Le sue librerie vengono copiate nell'app, che le carica all'apertura. Ai tweak che agganciano con Substrate viene aggiunto ElleKit, che su un iPhone senza jailbreak può agganciare solo poche funzioni.",
    "Add a tweak": "Aggiungi un tweak",
    "Brings %d more libraries": "Porta altre %d librerie",
    "Brings 1 more library": "Porta un'altra libreria",
    "Changed": "Modificata",
    "Choose an entitlements file": "Scegli un file di permessi",
    "Choose another file": "Scegli un altro file",
    "Couldn't unpack %@: %@": "Impossibile estrarre %@: %@",
    "From a file": "Da un file",
    "Hooks with Substrate, so ElleKit is added":
        "Aggancia con Substrate, quindi viene aggiunto ElleKit",
    "In this file": "In questo file",
    "Inject into extensions too": "Inietta anche nelle estensioni",
    "Its entitlements are signed in on top of the ones your provisioning profile gives, replacing any with the same name. The App ID and team always come from the profile. One the profile doesn't allow stops the app installing, and a free Apple ID allows few.":
        "I suoi permessi vengono firmati sopra quelli del profilo di provisioning, sostituendo quelli con lo stesso nome. App ID e team vengono sempre dal profilo. Un permesso che il profilo non consente impedisce l'installazione, e un ID Apple gratuito ne consente pochi.",
    "Loads %@": "Carica %@",
    "Needs %@, which no tweak here adds, so the app may not open.":
        "Richiede %@, che nessun tweak qui aggiunge, quindi l'app potrebbe non aprirsi.",
    "Reading…": "Lettura…",
    "iLoader X's copy of ElleKit is missing, so a tweak that needs Substrate can't be added.":
        "Manca la copia di ElleKit di iLoader X, quindi non si può aggiungere un tweak che richiede Substrate.",
    "Signed with the Apple ID as you customized it, without a pairing file.":
        "Firmata con l'ID Apple come l'hai personalizzata, senza file di abbinamento.",
    "Tweaks": "Tweak",
    "Widgets, share sheets and the app's other extensions load the tweaks as well.":
        "Anche widget, menu di condivisione e le altre estensioni dell'app caricano i tweak.",

    // MARK: - Customize (custom .ipa)

    "%d of %d": "%d di %d",
    "%d system libraries aren't shown.": "%d librerie di sistema non sono mostrate.",
    "A new identifier installs a separate copy of the app, with its own data, and takes one of your Apple ID's App IDs.":
        "Un nuovo identificativo installa una copia separata dell'app, con i suoi dati, e usa uno degli App ID del tuo Apple ID.",
    "A new name is written over the app's translated names as well, which the Home Screen shows first.":
        "Il nuovo nome sostituisce anche i nomi tradotti dell'app, che la schermata Home mostra per primi.",
    "Alternate icons": "Icone alternative",
    "App features": "Funzioni dell'app",
    "Change icon": "Cambia icona",
    "Choose from Files": "Scegli da File",
    "Choose from Photos": "Scegli da Foto",
    "Couldn't change %@ before signing: %@": "Impossibile modificare %@ prima della firma: %@",
    "Couldn't save the changes": "Impossibile salvare le modifiche",
    "Couldn't unpack %@ to change it: %@": "Impossibile estrarre %@ per modificarlo: %@",
    "Customization": "Personalizzazione",
    "Customize": "Personalizza",
    "Default": "Predefinito",
    "Default (%@)": "Predefinito (%@)",
    "Document browser": "Browser documenti",
    "Existing dylibs": "Dylib esistenti",
    "Experiments": "Sperimentale",
    "Frameworks": "Framework",
    "Frameworks & PlugIns": "Framework e PlugIn",
    "Game Mode": "Modalità Gioco",
    "General": "Generali",
    "Hidden": "Nascoste",
    "Identifier": "Identificativo",
    "Install as it is": "Installa così com'è",
    "Lasts 7 days": "Dura 7 giorni",
    "Lasts a year": "Dura un anno",
    "Links meant for the app stop opening it.": "I link destinati all'app non la aprono più.",
    "Liquid Glass": "Liquid Glass",
    "Minimum iOS": "iOS minimo",
    "Modify": "Modifica",
    "No Apple ID": "Nessun Apple ID",
    "Off keeps the look from before iOS 26. On makes the app report the iOS 26 SDK, so iOS draws it with Liquid Glass; not every app copes.":
        "Disattivo mantiene l'aspetto di prima di iOS 26. Attivo fa dichiarare all'app l'SDK di iOS 26, così iOS la disegna con Liquid Glass; non tutte le app lo reggono.",
    "PlugIns": "PlugIn",
    "ProMotion (120 Hz)": "ProMotion (120 Hz)",
    "Properties": "Proprietà",
    "Removal": "Rimozione",
    "Remove URL schemes": "Rimuovi schemi URL",
    "Rename translations too": "Rinomina anche le traduzioni",
    "Reset": "Ripristina",
    "Show its files in Files": "Mostra i suoi file in File",
    "iLoader X can't read this IPA's app, so there's nothing to change. It can still try to install it as it is.":
        "iLoader X non riesce a leggere l'app di questo IPA, quindi non c'è nulla da modificare. Può comunque provare a installarlo così com'è.",
    "Signing": "Firma",
    "Signing adds your team ID to the end, as with every app iLoader X installs.":
        "La firma aggiunge il tuo ID del team alla fine, come per ogni app che iLoader X installa.",
    "Signing adds your team ID, so it installs as %@.":
        "La firma aggiunge il tuo ID del team, quindi si installa come %@.",
    "The app has no Info.plist to change.": "L'app non ha un Info.plist da modificare.",
    "The app loads nothing of its own.": "L'app non carica nulla di suo.",
    "This app has no frameworks or extensions.": "Questa app non ha framework né estensioni.",
    "Turn one off and the app stops loading it: that's how to take out a tweak injected into it. Turning off one the app needs keeps it from opening.":
        "Disattivane una e l'app smette di caricarla: è così che si toglie un tweak iniettato. Se disattivi una che serve all'app, l'app non si apre.",
    "Turn one off to leave it out of the app. Widgets, share sheets and other extensions can go without harm; an app won't open without a framework it needs.":
        "Disattivane uno per lasciarlo fuori dall'app. Widget, menu di condivisione e altre estensioni si possono togliere senza problemi; un'app non si apre senza un framework che le serve.",
    "Unknown": "Sconosciuta",
    "Use the app's own icon": "Usa l'icona dell'app",
    "Use the app's own: %@": "Usa l'originale: %@",
    "iPad full screen": "Schermo intero su iPad",

    // MARK: - Tools › Profiles, Tools › Devices, install links to LiveContainer

    "%@ is at %@ now.": "%@ ora è a %@.",
    "%@ is forgotten. Its own copy of the pairing stays on it until it's removed there: Settings › Privacy & Security › Developer Mode.":
        "%@ è stato dimenticato. La sua copia dell'abbinamento resta su di lui finché non la rimuovi lì: Impostazioni › Privacy e sicurezza › Modalità sviluppatore.",
    "%@ is this iPhone's own address. Type the other iPhone's: on it, Settings › Wi-Fi › ⓘ.":
        "%@ è l'indirizzo di questo iPhone. Scrivi quello dell'altro iPhone: su di lui, Impostazioni › Wi-Fi › ⓘ.",
    "%@ isn't on this Wi-Fi: iLoader X looked for it and didn't find it. Unlock it, keep it on the same Wi-Fi as this iPhone, then try again. Or type its address in Tools › Devices.":
        "%@ non è su questa Wi-Fi: iLoader X l'ha cercato e non l'ha trovato. Sbloccalo, tienilo sulla stessa Wi-Fi di questo iPhone, poi riprova. Oppure scrivi il suo indirizzo in Strumenti › Dispositivi.",
    "%@'s pairing and the list of apps iLoader X installed on it go. The apps stay on it.":
        "Spariscono l'abbinamento di %@ e l'elenco delle app che iLoader X vi ha installato. Le app restano lì.",
    "%d can go": "%d da rimuovere",
    "%d days left": "%d giorni rimasti",
    "%d profile(s)": "%d profili",
    "1 day left": "1 giorno rimasto",
    "A refresh is running. Wait for it to finish, then try again.":
        "È in corso un aggiornamento. Aspetta che finisca, poi riprova.",
    "Address": "Indirizzo",
    "An install is running. Wait for it to finish, then try again.":
        "È in corso un'installazione. Aspetta che finisca, poi riprova.",
    "Code": "Codice",
    "Devices": "Dispositivi",
    "Enter its passcode if it asks, then type the code iLoader X shows here.":
        "Inserisci il suo codice se lo chiede, poi scrivi il codice che iLoader X mostra qui.",
    "Every provisioning profile on this iPhone, with the apps it covers. With a free Apple ID, the profiles of apps deleted long ago stay, one for each week's refresh, and expired ones stay too. Those can go; a wildcard profile stays while it's valid.":
        "Ogni profilo di provisioning su questo iPhone, con le app che copre. Con un Apple ID gratuito restano i profili di app eliminate da tempo, uno per ogni aggiornamento settimanale, e restano anche quelli scaduti. Quelli si possono rimuovere; un profilo wildcard resta finché è valido.",
    "Forget": "Dimentica",
    "Forget this iPhone?": "Dimenticare questo iPhone?",
    "Install in LiveContainer?": "Installare in LiveContainer?",
    "Installed by iLoader X": "Installate da iLoader X",
    "Its address": "Il suo indirizzo",
    "Join Wi-Fi": "Collegati alla Wi-Fi",
    "Join Wi-Fi first: other iPhones are found on the Wi-Fi this one is on.":
        "Prima collegati alla Wi-Fi: gli altri iPhone si trovano sulla Wi-Fi di questo.",
    "Join Wi-Fi first: the other iPhone pairs over the Wi-Fi both are on.":
        "Prima collegati alla Wi-Fi: l'altro iPhone si abbina tramite la Wi-Fi su cui siete entrambi.",
    "Join Wi-Fi: iLoader X reaches %@ over the Wi-Fi both iPhones are on.":
        "Collegati alla Wi-Fi: iLoader X raggiunge %@ tramite la Wi-Fi su cui sono entrambi gli iPhone.",
    "Keep both iPhones on the same Wi-Fi, and this one open on iLoader X.":
        "Tieni entrambi gli iPhone sulla stessa Wi-Fi, e questo aperto su iLoader X.",
    "Knocking at %@": "Busso a %@",
    "LiveContainer on this iPhone will download this .ipa and install it inside itself, without signing it with your Apple ID. Only go ahead if you trust where the link came from.":
        "LiveContainer su questo iPhone scaricherà questo .ipa e lo installerà al suo interno, senza firmarlo con il tuo Apple ID. Procedi solo se ti fidi della provenienza del link.",
    "Load profiles": "Carica profili",
    "Look on this Wi-Fi": "Cerca su questa Wi-Fi",
    "Looking on this Wi-Fi": "Ricerca su questa Wi-Fi",
    "No profile to remove.": "Nessun profilo da rimuovere.",
    "No profiles": "Nessun profilo",
    "No “Pair with iLoader X” after a minute? Import a pairing file instead, made by LL Pair: Developer Mode, SideStore, StikDebug or a computer.":
        "Nessun “Abbina a iLoader X” dopo un minuto? Importa invece un file di abbinamento, creato da LL Pair: Developer Mode, SideStore, StikDebug o un computer.",
    "None to remove": "Nessuno da rimuovere",
    "Not known yet": "Non ancora noto",
    "Not read yet": "Non ancora letto",
    "Nothing answers at %@ right now. iLoader X keeps it as %@'s address, and looks for it on this Wi-Fi when it doesn't answer.":
        "Nessuno risponde a %@ in questo momento. iLoader X lo tiene come indirizzo di %@, e lo cerca su questa Wi-Fi quando non risponde.",
    "Nothing answers at %@. Is %@ on, unlocked and on this Wi-Fi? Type its address in Tools › Devices if it changed (Settings › Wi-Fi › ⓘ on it).":
        "Nessuno risponde a %@. %@ è acceso, sbloccato e su questa Wi-Fi? Se il suo indirizzo è cambiato, scrivilo in Strumenti › Dispositivi (Impostazioni › Wi-Fi › ⓘ su di lui).",
    "On %@": "Su %@",
    "On %@, open Settings › Privacy & Security › Developer Mode.":
        "Su %@, apri Impostazioni › Privacy e sicurezza › Modalità sviluppatore.",
    "On this iPhone": "Su questo iPhone",
    "Open in LiveContainer": "Apri in LiveContainer",
    "Other devices": "Altri dispositivi",
    "Pair %@ in its Settings": "Abbina %@ nelle sue Impostazioni",
    "Pair another iPhone": "Abbina un altro iPhone",
    "Paired with %@. It's selected: the Install tab, My apps and the Tools work on it now.":
        "Abbinato a %@. È selezionato: la scheda Installa, Le mie app e gli Strumenti ora lavorano su di lui.",
    "Pairing didn't finish: %@": "L'abbinamento non è finito: %@",
    "Profiles": "Profili",
    "Reading its apps": "Lettura delle sue app",
    "Reading the iPhone's profiles": "Lettura dei profili dell'iPhone",
    "Remove the unneeded": "Rimuovi quelli inutili",
    "Remove the unneeded profiles?": "Rimuovere i profili inutili?",
    "Remove this profile?": "Rimuovere questo profilo?",
    "Removed %d of %d profiles: %@": "Rimossi %d profili su %d: %@",
    "Removed %d profiles.": "Rimossi %d profili.",
    "Removed 1 profile.": "Rimosso 1 profilo.",
    "Removing profile %d of %d": "Rimozione del profilo %d di %d",
    "Replaced": "Sostituito",
    "Tap “Pair with %@” at the bottom.": "Tocca “Abbina a %@” in fondo.",
    "That iPhone isn't in Tools › Devices any more.": "Quell'iPhone non è più in Strumenti › Dispositivi.",
    "The expired ones, those no app uses and those a newer one replaced go. Every app keeps the profile it opens with.":
        "Vanno via quelli scaduti, quelli che nessuna app usa e quelli sostituiti da uno più recente. Ogni app tiene il profilo con cui si apre.",
    "The iPhone listed no apps, so iLoader X can't tell which profiles they use.":
        "L'iPhone non ha elencato app, quindi iLoader X non può sapere quali profili usano.",
    "The iPhone that paired didn't say which one it is (no UDID), so iLoader X can't keep it apart. Try again.":
        "L'iPhone che si è abbinato non ha detto quale sia (nessun UDID), quindi iLoader X non può tenerlo distinto. Riprova.",
    "The iPhone that paired is %@, not %@. Pair %@ from its own Settings.":
        "L'iPhone che si è abbinato è %@, non %@. Abbina %@ dalle sue Impostazioni.",
    "The iPhone that paired was this one. Pair from the other iPhone's Settings. This iPhone is paired under Tools › Pairing.":
        "L'iPhone che si è abbinato era questo. Abbina dalle Impostazioni dell'altro iPhone. Questo iPhone si abbina in Strumenti › Abbinamento.",
    "This iPhone": "Questo iPhone",
    "This iPhone has no provisioning profiles.": "Questo iPhone non ha profili di provisioning.",
    "To install on this iPhone instead, select This iPhone in Tools › Devices.":
        "Per installare invece su questo iPhone, seleziona Questo iPhone in Strumenti › Dispositivi.",
    "Unused": "Inutilizzato",
    "Waiting for the other iPhone": "In attesa dell'altro iPhone",
    "Where iLoader X reaches %@ on this Wi-Fi. It's in Settings › Wi-Fi › ⓘ on it. iLoader X finds it again by itself when it changes, while both are on the same Wi-Fi.":
        "Dove iLoader X raggiunge %@ su questa Wi-Fi. Lo trovi in Impostazioni › Wi-Fi › ⓘ su di lui. Quando cambia, iLoader X lo ritrova da solo, finché sono entrambi sulla stessa Wi-Fi.",
    "Wildcard": "Wildcard",
    "from pairing": "dall'abbinamento",
    "iLoader X doesn't know where %@ is. Type its address in Tools › Devices (Settings › Wi-Fi › ⓘ on it), or pair it again.":
        "iLoader X non sa dove sia %@. Scrivi il suo indirizzo in Strumenti › Dispositivi (Impostazioni › Wi-Fi › ⓘ su di lui), oppure abbinalo di nuovo.",
    "iLoader X has no pairing for %@ any more. Pair it again in Tools › Devices, or tap Install, which pairs it first.":
        "iLoader X non ha più un abbinamento per %@. Abbinalo di nuovo in Strumenti › Dispositivi, oppure tocca Installa, che prima lo abbina.",
    "iLoader X has no pairing for that iPhone any more. Pair it again with Pair another iPhone.":
        "iLoader X non ha più un abbinamento per quell'iPhone. Abbinalo di nuovo con Abbina un altro iPhone.",
    "iLoader X is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or Side by Side. Finish that pairing, or close and reopen iLoader X, then try again.":
        "iLoader X sta già aspettando che un iPhone si abbini, dalla scheda Installa, dalla pagina Abbinamento o da Side by Side. Completa quell'abbinamento, oppure chiudi e riapri iLoader X, poi riprova.",
    "iLoader X reaches %@ over Wi-Fi, without Loopback: join the same Wi-Fi it's on.":
        "iLoader X raggiunge %@ tramite Wi-Fi, senza Loopback: collegati alla stessa Wi-Fi su cui si trova.",
    "paired": "abbinato",
    "the other iPhone": "l'altro iPhone",
    "typed": "scritto a mano",
    "“%@” goes from the iPhone. Nothing on it opens with this profile.":
        "“%@” viene rimosso dall'iPhone. Niente su di esso si apre con questo profilo.",
    "“%@” isn't an address on this Wi-Fi. It's four numbers with dots, like 192.168.1.20: on the other iPhone, Settings › Wi-Fi › ⓘ.":
        "“%@” non è un indirizzo di questa Wi-Fi. Sono quattro numeri separati da punti, come 192.168.1.20: sull'altro iPhone, Impostazioni › Wi-Fi › ⓘ.",

    // MARK: - Tools › Devices: JIT on another iPhone, pairing at an address

    "Connecting to %@'s debugger": "Connessione al debugger di %@",
    "No app on %@ is signed for development, which a debugger needs. Install the app with iLoader X, which signs apps that way, then load the apps again.":
        "Nessuna app su %@ è firmata per lo sviluppo, cosa che serve a un debugger. Installa l'app con iLoader X, che firma le app in quel modo, poi carica di nuovo le app.",
    "Pair": "Abbina",
    "Pair at an address": "Abbina a un indirizzo",
    "The iPhone at %@ isn't %@: the pairing service there is another iPhone's. Check the address on %@: Settings › Wi-Fi › ⓘ.":
        "L'iPhone a %@ non è %@: il servizio di abbinamento lì è di un altro iPhone. Controlla l'indirizzo su %@: Impostazioni › Wi-Fi › ⓘ.",
    "The other iPhone's address on this Wi-Fi, in Settings › Wi-Fi › ⓘ on it. iLoader X shows itself in that iPhone's Settings › Privacy & Security › Developer Mode by sending to the address directly, for a Wi-Fi where it isn't found by itself.":
        "L'indirizzo dell'altro iPhone su questa Wi-Fi, in Impostazioni › Wi-Fi › ⓘ su di esso. iLoader X si mostra nelle Impostazioni › Privacy e sicurezza › Modalità sviluppatore di quell'iPhone inviando direttamente all'indirizzo, per una Wi-Fi in cui non viene trovato da solo.",

    // MARK: - Tools › Devices as siboot X lays it out; an imported file for another iPhone

    "%@ holds only a lockdown record, which works for this iPhone alone, through Loopback. For %@ import a remote pairing file (idevice_pair › Remote pairing), or pair it again in Tools › Devices.":
        "%@ contiene solo un record lockdown, che funziona solo per questo iPhone, tramite Loopback. Per %@ importa un file di abbinamento remoto (idevice_pair › Remote pairing), oppure abbinalo di nuovo in Strumenti › Dispositivi.",
    "Address…": "Indirizzo…",
    "An iPhone not paired with iLoader X": "Un iPhone non abbinato a iLoader X",
    "Kept": "Conservato",
    "Last connected": "Ultima connessione",
    "Missing: pair it again": "Mancante: abbinalo di nuovo",
    "No apps installed by iLoader X yet.": "Ancora nessuna app installata da iLoader X.",
    "No other iPhone answered. A locked iPhone may not: unlock it and look again.":
        "Nessun altro iPhone ha risposto. Un iPhone bloccato potrebbe non farlo: sbloccalo e cerca di nuovo.",
    "No other iPhone paired yet.": "Nessun altro iPhone abbinato.",
    "Not paired yet: iLoader X pairs it the first time you install.":
        "Non ancora abbinato: iLoader X lo abbina la prima volta che installi.",
    "Not yet": "Non ancora",
    "On this Wi-Fi": "Su questa Wi-Fi",
    "Other devices (%d)": "Altri dispositivi (%d)",
    "Other iPhones": "Altri iPhone",
    "Pair again": "Abbina di nuovo",
    "Reached": "Raggiunto",
    "This iPhone doesn't take the pairing file you imported (%@): it's for another iPhone, or this one was erased or its computers' trust reset since. Make a new one on a computer and import it.":
        "Questo iPhone non accetta il file di abbinamento che hai importato (%@): è di un altro iPhone, oppure questo è stato inizializzato o l'autorizzazione dei computer è stata reimpostata. Creane uno nuovo su un computer e importalo.",
    "Through Loopback": "Tramite Loopback",
    "Use": "Usa",
    "Use this iPhone": "Usa questo iPhone",
    "found on this Wi-Fi": "trovato su questa Wi-Fi",
    "iLoader X installs on another iPhone on this Wi-Fi too, once paired. It finds it again by itself when its address changes; a typed address works where the network hides it.":
        "iLoader X installa anche su un altro iPhone su questa Wi-Fi, una volta abbinato. Lo ritrova da solo quando cambia indirizzo; un indirizzo scritto a mano funziona dove la rete lo nasconde.",
]
