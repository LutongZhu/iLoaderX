// siboot X's look for the in-app tiles: a white glyph on a garnet pattern
// over near-black, as siboot X (iamgasgass/sibootX) draws its tools. Its
// tiles are SideInstaller's original art with blue turned garnet
// (tools/icon/siboot-art/, cut by build_assets.py); the tiles SideInstaller
// never drew (My apps, custom IPA, Profiles, Devices) are drawn here in the
// same manner: Profiles and Devices as siboot X draws them (hexagons; rings
// spreading from the Wi-Fi).

import { TOOLS, TOOL_DEFS } from "./tools.mjs";

const BG = "#18050B";
const INK = "#8F0A35";
const MID = "#40061A";

const svg = (body, defs = "") =>
  `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024" width="1024" height="1024"><defs>${TOOL_DEFS}${defs}</defs>${body}</svg>`;

const PATTERNS = {
  // A grid of small tiles, every other one lit.
  MyAppsLogo: () => {
    let out = "";
    for (let y = 0; y < 8; y++) for (let x = 0; x < 8; x++) {
      const fill = (x + y) % 2 ? INK : MID;
      out += `<rect x="${x * 128 + 14}" y="${y * 128 + 14}" width="100" height="100" rx="22" fill="${fill}"/>`;
    }
    return out;
  },
  // Dashed diagonals.
  CustomIPALogo: () => {
    let out = "";
    for (let k = -1024; k < 2048; k += 112)
      out += `<path d="M${k},-20 L${k + 1064},1044" stroke="${INK}" stroke-width="34" stroke-dasharray="90 60" stroke-linecap="round"/>`;
    return out;
  },
  // Hexagon outlines, a honeycomb.
  ProfilesLogo: () => {
    let out = "";
    const r = 92, w = Math.sqrt(3) * r;
    for (let row = -1; row < 9; row++) for (let col = -1; col < 9; col++) {
      const cx = col * w + (row % 2 ? w / 2 : 0), cy = row * r * 1.5;
      let d = "";
      for (let i = 0; i < 6; i++) {
        const a = (Math.PI / 3) * i + Math.PI / 6;
        d += (i ? "L" : "M") + (cx + (r - 14) * Math.cos(a)).toFixed(1) + "," + (cy + (r - 14) * Math.sin(a)).toFixed(1);
      }
      out += `<path d="${d}Z" fill="none" stroke="${(row + col) % 3 ? MID : INK}" stroke-width="22" stroke-linejoin="round"/>`;
    }
    return out;
  },
  // Rings spreading from where the Wi-Fi is.
  DevicesLogo: () => {
    let out = "";
    for (let r = 120; r < 1500; r += 150)
      out += `<circle cx="512" cy="300" r="${r}" fill="none" stroke="${(r / 150) % 2 < 1 ? INK : MID}" stroke-width="40"/>`;
    return out;
  },
};

export const SIBOOT_DRAWN = Object.keys(PATTERNS);

export function sibootTile(name) {
  return svg(`<rect width="1024" height="1024" fill="${BG}"/>${PATTERNS[name]()}${TOOLS[name]("#FFFFFF")}`);
}
