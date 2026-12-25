"""Convert legacy linked-arrow prerequisites into solved two-arrow groups."""
import copy
import itertools
import json
from functools import lru_cache
from pathlib import Path

from solve_chain_levels import blocked_by_arrow, blocked_by_stone, solve, touches

ROOT = Path(__file__).resolve().parents[1]
LEVELS = ROOT / "assets" / "levels"
REPORT = ROOT / "tool" / "chain_conversion_report.json"
MAX_STATES = 20_000
MAX_CLEAR_PLACEMENTS_PER_GROUP = 80
MAX_PLACEMENTS_PER_GROUP = 150
MAX_LAYOUT_ATTEMPTS = 20_000
MAX_MATCHINGS = 128


def maximum_matchings(edges, unavailable, key_arrow, locked_arrow):
    adjacency = {}
    for dependent, prerequisite in edges:
        if dependent == prerequisite:
            continue
        if dependent in unavailable or prerequisite in unavailable:
            continue
        if {dependent, prerequisite} == {key_arrow, locked_arrow}:
            continue
        adjacency.setdefault(dependent, set()).add(prerequisite)
        adjacency.setdefault(prerequisite, set()).add(dependent)

    if not adjacency:
        return [()]

    nodes = sorted(adjacency)
    index = {node: position for position, node in enumerate(nodes)}
    neighbors = {
        node: sum(1 << index[other] for other in adjacency[node])
        for node in nodes
    }

    @lru_cache(maxsize=None)
    def maximum(mask):
        if not mask:
            return 0
        bit = mask & -mask
        node = nodes[bit.bit_length() - 1]
        remaining = mask ^ bit
        size = maximum(remaining)
        choices = neighbors[node] & remaining
        while choices:
            other = choices & -choices
            choices ^= other
            size = max(size, 1 + maximum(remaining ^ other))
        return size

    matchings = []
    full = (1 << len(nodes)) - 1

    def collect(mask, pairs):
        if len(matchings) >= MAX_MATCHINGS:
            return
        if not mask:
            matchings.append(tuple(sorted(pairs)))
            return
        bit = mask & -mask
        node = nodes[bit.bit_length() - 1]
        remaining = mask ^ bit
        target = maximum(mask)
        if maximum(remaining) == target:
            collect(remaining, pairs)
        choices = neighbors[node] & remaining
        while choices and len(matchings) < MAX_MATCHINGS:
            other = choices & -choices
            choices ^= other
            if 1 + maximum(remaining ^ other) == target:
                other_node = nodes[other.bit_length() - 1]
                collect(remaining ^ other, pairs + [(node, other_node)])

    collect(full, [])
    return sorted(set(matchings))


def _positions(piece, size, fixed, stones):
    results = []
    for y in range(size):
        for x in range(size):
            candidate = dict(piece, x=x, y=y)
            cells = {
                (x + step * candidate["dx"], y + step * candidate["dy"])
                for step in range(candidate["length"])
            }
            if any(
                not (0 <= cell_x < size and 0 <= cell_y < size)
                for cell_x, cell_y in cells
            ):
                continue
            if cells.intersection(stones):
                continue
            if any(touches(*_segment(candidate), *_segment(other)) for other in fixed):
                continue
            results.append(candidate)
    return results


def _segment(piece):
    return (
        (piece["x"], piece["y"]),
        (
            piece["x"] + piece["dx"] * (piece["length"] - 1),
            piece["y"] + piece["dy"] * (piece["length"] - 1),
        ),
    )


def _group_placements(group, pieces, fixed, size, mechanics, require_clear):
    first, second = (pieces[member] for member in group)
    stones = {
        tuple(cell)
        for field in ("stones", "breakableStones")
        for cell in mechanics.get(field, [])
    }
    first_positions = _positions(first, size, fixed, stones)
    second_positions = _positions(second, size, fixed, stones)
    options = []
    for left in first_positions:
        for right in second_positions:
            if touches(*_segment(left), *_segment(right)):
                continue
            if require_clear:
                clear = True
                for moving in (left, right):
                    for other in fixed:
                        if (
                            moving["id"] == mechanics.get("lockedArrow")
                            and other["id"] == mechanics.get("keyArrow")
                        ):
                            continue
                        if blocked_by_arrow(moving, other, size):
                            clear = False
                            break
                    if not clear or any(
                        blocked_by_stone(moving, tuple(stone), size)
                        for stone in mechanics.get("stones", [])
                    ):
                        clear = False
                        break
                if not clear:
                    continue
            movement = sum(
                abs(candidate[key] - original[key])
                for candidate, original in ((left, first), (right, second))
                for key in ("x", "y")
            )
            options.append((movement, left, right))
    options.sort(
        key=lambda option: (
            option[0],
            option[1]["y"],
            option[1]["x"],
            option[2]["y"],
            option[2]["x"],
        )
    )
    limit = (
        MAX_CLEAR_PLACEMENTS_PER_GROUP
        if require_clear
        else MAX_PLACEMENTS_PER_GROUP
    )
    return options[:limit]


def _reposition(level, groups, require_clear):
    mechanics = level["mechanics"]
    members = {member for group in groups for member in group}
    pieces = {piece["id"]: piece for piece in level["pieces"]}
    fixed = [piece for piece in level["pieces"] if piece["id"] not in members]
    options = [
        _group_placements(
            group,
            pieces,
            fixed,
            level["size"],
            mechanics,
            require_clear,
        )
        for group in groups
    ]
    if any(not group_options for group_options in options):
        return None

    for attempt, selected in enumerate(itertools.product(*options)):
        if attempt >= MAX_LAYOUT_ATTEMPTS:
            break
        placed = {}
        valid = True
        for _, first, second in selected:
            for candidate in (first, second):
                if any(
                    touches(*_segment(candidate), *_segment(other))
                    for other in placed.values()
                ):
                    valid = False
                    break
                placed[candidate["id"]] = candidate
            if not valid:
                break
        if not valid:
            continue

        candidate = copy.deepcopy(level)
        candidate["pieces"] = [
            placed.get(piece["id"], piece) for piece in candidate["pieces"]
        ]
        if solve(candidate, MAX_STATES)["status"] == "solved":
            return candidate
    return None


def _serialize(data, source):
    compact = "\n" not in source
    rendered = json.dumps(
        data,
        ensure_ascii=False,
        indent=None if compact else 2,
        separators=(",", ":") if compact else None,
    )
    return rendered + ("\n" if source.endswith("\n") else "")


def convert():
    report = {"version": 1, "converted": [], "repositioned": []}
    for path in sorted(LEVELS.glob("pack_[0-9][0-9][0-9].json")):
        source = path.read_text(encoding="utf-8")
        data = json.loads(source)
        changed = False
        for level in data["levels"]:
            mechanics = level.get("mechanics") or {}
            legacy = mechanics.get("linkedArrows")
            if not legacy:
                continue
            if not isinstance(legacy, dict):
                raise ValueError(f"Level {level['id']} has invalid linkedArrows")

            edges = [(int(dependent), prerequisite) for dependent, prerequisite in legacy.items()]
            ids = {piece["id"] for piece in level["pieces"]}
            if any(a not in ids or b not in ids for a, b in edges):
                raise ValueError(f"Level {level['id']} links an unknown arrow")

            existing = mechanics.get("chainGroups", [])
            unavailable = {member for group in existing for member in group}
            matchings = maximum_matchings(
                edges,
                unavailable,
                mechanics.get("keyArrow"),
                mechanics.get("lockedArrow"),
            )
            if not matchings or (not matchings[0] and not existing):
                raise ValueError(f"Level {level['id']} has no available chain pair")

            original = copy.deepcopy(level)
            selected = None
            for matching in matchings:
                candidate = copy.deepcopy(original)
                candidate["mechanics"].pop("linkedArrows", None)
                candidate["mechanics"]["chainGroups"] = existing + [
                    list(pair) for pair in matching
                ]
                if solve(candidate, MAX_STATES)["status"] == "solved":
                    selected = candidate
                    break
            if selected is None:
                for matching in matchings:
                    candidate = copy.deepcopy(original)
                    candidate["mechanics"].pop("linkedArrows", None)
                    candidate["mechanics"]["chainGroups"] = existing + [
                        list(pair) for pair in matching
                    ]
                    selected = _reposition(candidate, matching, require_clear=True)
                    if selected is None:
                        selected = _reposition(
                            candidate,
                            matching,
                            require_clear=False,
                        )
                    if selected is not None:
                        break
            if selected is None:
                raise ValueError(
                    f"Could not solve converted level {level['id']} "
                    f"within {MAX_STATES} states"
                )

            level.clear()
            level.update(selected)
            moved = any(
                before["x"] != after["x"] or before["y"] != after["y"]
                for before, after in zip(original["pieces"], level["pieces"])
            )
            entry = {
                "level": level["id"],
                "groups": level["mechanics"]["chainGroups"],
                "legacyLinks": len(edges),
            }
            report["repositioned" if moved else "converted"].append(entry)
            changed = True
        if changed:
            path.write_text(_serialize(data, source), encoding="utf-8")
        print(f"Processed {path.name}", flush=True)

    if not report["converted"] and not report["repositioned"]:
        print("No legacy linkedArrows remain; no level packs changed.")
        return

    REPORT.write_text(
        json.dumps(report, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )
    print(
        f"Converted {len(report['converted'])} levels without moving arrows; "
        f"repositioned arrows in {len(report['repositioned'])} levels. "
        f"Report: {REPORT}"
    )


if __name__ == "__main__":
    convert()
