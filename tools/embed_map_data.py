#!/usr/bin/env python3
"""Embed a Synixe Civilians map export into the mod.

In Eden: Tools > Civilian Map Data > Export map data to clipboard.
Paste into a text file, then run:

    python3 tools/embed_map_data.py path/to/export.txt

This writes addons/maps/data/<World>.hpp and adds an #include for it to the
end of class CfgCivMaps in addons/maps/CfgCivMaps.hpp. Running it again with a
newer export overwrites the file, so exports are the source of updates.
"""
import pathlib
import re
import sys


def main() -> None:
    if len(sys.argv) != 2:
        sys.exit(__doc__)

    root = pathlib.Path(__file__).resolve().parent.parent
    text = pathlib.Path(sys.argv[1]).read_text(encoding="utf-8-sig")

    match = re.search(r"^class (\w+): Default\s*\{", text, re.M)
    if not match:
        sys.exit("No 'class <World>: Default {' block found. Is this a Synixe Civilians export?")
    world = match.group(1)

    data_file = root / "addons" / "maps" / "data" / f"{world}.hpp"
    data_file.parent.mkdir(parents=True, exist_ok=True)
    data_file.write_text(text.rstrip() + "\n", encoding="utf-8")

    points = len(re.findall(r'^\s*\{"', text, re.M))

    cfg = root / "addons" / "maps" / "CfgCivMaps.hpp"
    include = f'    #include "data\\{world}.hpp"'
    source = cfg.read_text(encoding="utf-8")
    if include not in source:
        close = source.rstrip().rfind("};")
        if close == -1:
            sys.exit(f"Could not find the end of class CfgCivMaps in {cfg}")
        source = (
            source[:close]
            + "    // Embedded map data, see tools/embed_map_data.py\n"
            + include + "\n"
            + source[close:]
        )
        cfg.write_text(source, encoding="utf-8")

    print(f"Embedded {points} points for {world} into {data_file.relative_to(root)}")


if __name__ == "__main__":
    main()
