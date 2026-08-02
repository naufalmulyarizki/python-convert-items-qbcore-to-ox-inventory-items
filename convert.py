"""Convert QBCore shared items into ox_inventory format.

- Entries with type == 'weapon' are written to output/weapons.lua (ox weapons format).
- All other entries are written to output/items.lua (ox items format).
"""

import os
import re

BASE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(BASE, "qbcore", "items.lua")
OUT_DIR = os.path.join(BASE, "output")

# QBCore ammotype -> ox_inventory ammoname
AMMO_MAP = {
    "AMMO_PISTOL": "ammo-9",
    "AMMO_SMG": "ammo-9",
    "AMMO_RIFLE": "ammo-rifle",
    "AMMO_MG": "ammo-rifle2",
    "AMMO_SHOTGUN": "ammo-shotgun",
    "AMMO_SNIPER": "ammo-sniper",
    "AMMO_SNIPER_REMOTE": "ammo-sniper",
    "AMMO_RPG": "ammo-rpg",
    "AMMO_GRENADELAUNCHER": "ammo-grenade",
    "AMMO_MINIGUN": "ammo-rifle2",
    "AMMO_STINGER": "ammo-stinger",
    "AMMO_FLARE": "ammo-flare",
    "AMMO_PETROLCAN": "ammo-petrol",
    "AMMO_BALL": "ammo-ball",
}

# Reasonable default durability for firearms (QBCore has no durability field).
DEFAULT_DURABILITY = 0.2

STRING_RE = r"(?:'((?:[^'\\]|\\.)*)'|\"((?:[^\"\\]|\\.)*)\")"


def _unescape(text):
    out = []
    i = 0
    while i < len(text):
        if text[i] == "\\" and i + 1 < len(text):
            out.append(text[i + 1])
            i += 2
        else:
            out.append(text[i])
            i += 1
    return "".join(out)


def find_str(field, text):
    m = re.search(field + r"\s*=\s*" + STRING_RE, text)
    if not m:
        return None
    raw = m.group(1) if m.group(1) is not None else m.group(2)
    return _unescape(raw)


def find_num(field, text):
    m = re.search(field + r"\s*=\s*(-?\d+(?:\.\d+)?)", text)
    return m.group(1) if m else None


def find_bool(field, text):
    m = re.search(field + r"\s*=\s*(true|false)", text)
    return m.group(1) if m else None


def find_ammotype(text):
    m = re.search(r"ammotype\s*=\s*(?:nil|" + STRING_RE + r")", text)
    if not m:
        return None
    raw = m.group(1) if m.group(1) is not None else m.group(2)
    return _unescape(raw) if raw is not None else None


def lua_str(value):
    # Normalize any source quoting into a Lua single-quoted string.
    return "'" + value.replace("\\", "\\\\").replace("'", "\\'") + "'"


def parse():
    weapons = []
    items = []
    with open(SRC, "r", encoding="utf-8") as fh:
        for line in fh:
            m = re.match(r"\s*([A-Za-z0-9_]+)\s*=\s*\{(.*)\}\s*,?\s*$", line)
            if not m:
                continue
            key = m.group(1)
            body = m.group(2)
            entry = {
                "key": key,
                "label": find_str("label", body),
                "weight": find_num("weight", body),
                "type": find_str("type", body),
                "ammotype": find_ammotype(body),
                "unique": find_bool("unique", body),
                "useable": find_bool("useable", body),
                "shouldClose": find_bool("shouldClose", body),
                "description": find_str("description", body),
            }
            if entry["type"] == "weapon":
                weapons.append(entry)
            else:
                items.append(entry)
    return weapons, items


def build_weapons(weapons):
    lines = ["return {", "\tWeapons = {"]
    for w in weapons:
        key = w["key"].upper()
        lines.append("\t\t['%s'] = {" % key)
        if w["label"] is not None:
            lines.append("\t\t\tlabel = %s," % lua_str(w["label"]))
        if w["weight"] is not None:
            lines.append("\t\t\tweight = %s," % w["weight"])
        ammoname = AMMO_MAP.get(w["ammotype"]) if w["ammotype"] else None
        if ammoname:
            lines.append("\t\t\tdurability = %s," % DEFAULT_DURABILITY)
            lines.append("\t\t\tammoname = '%s'," % ammoname)
        lines.append("\t\t},")
        lines.append("")
    if lines[-1] == "":
        lines.pop()
    lines.append("\t},")
    lines.append("}")
    lines.append("")
    return "\n".join(lines)


def build_items(items):
    lines = ["return {"]
    for it in items:
        lines.append("\t['%s'] = {" % it["key"])
        if it["label"] is not None:
            lines.append("\t\tlabel = %s," % lua_str(it["label"]))
        if it["weight"] is not None:
            lines.append("\t\tweight = %s," % it["weight"])
        if it["unique"] == "true":
            lines.append("\t\tstack = false,")
        if it["shouldClose"] is not None:
            lines.append("\t\tclose = %s," % it["shouldClose"])
        if it["description"]:
            lines.append("\t\tdescription = %s," % lua_str(it["description"]))
        lines.append("\t},")
        lines.append("")
    if lines[-1] == "":
        lines.pop()
    lines.append("}")
    lines.append("")
    return "\n".join(lines)


def main():
    weapons, items = parse()
    os.makedirs(OUT_DIR, exist_ok=True)
    with open(os.path.join(OUT_DIR, "weapons.lua"), "w", encoding="utf-8") as fh:
        fh.write(build_weapons(weapons))
    with open(os.path.join(OUT_DIR, "items.lua"), "w", encoding="utf-8") as fh:
        fh.write(build_items(items))
    print("Weapons converted: %d" % len(weapons))
    print("Items converted:   %d" % len(items))


if __name__ == "__main__":
    main()
