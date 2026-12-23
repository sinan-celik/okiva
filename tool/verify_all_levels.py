"""Solve every packaged level and optionally refresh its deterministic report."""
import hashlib
import json
from pathlib import Path

from solve_chain_levels import solve

ROOT = Path(__file__).resolve().parents[1]
LEVELS = ROOT / "assets" / "levels"


def main(write_report=False):
    pack_files = sorted(LEVELS.glob("pack_[0-9][0-9][0-9].json"))
    expected_ids = set(range(1, 1501))
    seen_ids = set()
    mechanic_levels = []
    packs = []
    total_states = 0

    for path in pack_files:
        data = json.loads(path.read_text(encoding="utf-8"))
        levels = data["levels"]
        pack_ids = [level["id"] for level in levels]
        if len(pack_ids) != len(set(pack_ids)) or seen_ids.intersection(pack_ids):
            raise ValueError(f"Duplicate level ID in {path.name}")
        seen_ids.update(pack_ids)

        states = 0
        for level in levels:
            result = solve(level)
            if result["status"] != "solved":
                raise ValueError(
                    f"Level {level['id']} solver status: {result['status']}"
                )
            states += result["states"]
            if level.get("mechanics"):
                mechanic_levels.append(level["id"])
        total_states += states

        pack_number = int(path.stem[-3:])
        packs.append(
            {
                "pack": pack_number,
                "levels": len(levels),
                "range": f"{min(pack_ids)}-{max(pack_ids)}",
                "boardSizes": sorted({level["size"] for level in levels}),
                "min_arrows": min(len(level["pieces"]) for level in levels),
                "max_arrows": max(len(level["pieces"]) for level in levels),
                "mechanic_levels": sum(
                    bool(level.get("mechanics")) for level in levels
                ),
                "solver_states": states,
                "solvable": True,
                "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
            }
        )

    if seen_ids != expected_ids:
        missing = sorted(expected_ids - seen_ids)
        extra = sorted(seen_ids - expected_ids)
        raise ValueError(f"Level ID inventory mismatch; missing={missing}, extra={extra}")

    report = {
        "version": 2,
        "total": len(seen_ids),
        "solver": {
            "implementation": "tool/solve_chain_levels.py",
            "status": "solved",
            "solved": len(seen_ids),
            "inconclusive": 0,
            "total_states": total_states,
        },
        "packs": packs,
        "mechanicLevels": mechanic_levels,
    }
    if write_report:
        target = LEVELS / "validation_report.json"
        target.write_text(
            json.dumps(report, ensure_ascii=False, indent=2) + "\n",
            encoding="utf-8",
        )
    print(
        f"PASS: {report['total']} levels solved across {len(packs)} packs "
        f"({total_states} states)"
    )


if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--write-report",
        action="store_true",
        help="refresh assets/levels/validation_report.json after successful validation",
    )
    main(write_report=parser.parse_args().write_report)
