import json
import unittest
from pathlib import Path

from solve_chain_levels import solve

LEVELS = Path(__file__).resolve().parents[1] / "assets" / "levels"


class PackagedChainDataTests(unittest.TestCase):
    def test_all_packs_have_valid_solved_chain_groups(self):
        seen_ids = set()
        for path in sorted(LEVELS.glob("pack_[0-9][0-9][0-9].json")):
            data = json.loads(path.read_text(encoding="utf-8"))
            for level in data["levels"]:
                level_id = level["id"]
                self.assertNotIn(level_id, seen_ids, f"duplicate level {level_id}")
                seen_ids.add(level_id)
                mechanics = level.get("mechanics") or {}
                self.assertFalse(
                    mechanics.get("linkedArrows"),
                    f"legacy links remain in level {level_id}",
                )

                piece_ids = {piece["id"] for piece in level["pieces"]}
                grouped = set()
                for group in mechanics.get("chainGroups", []):
                    self.assertEqual(len(group), 2, f"level {level_id}")
                    self.assertNotEqual(group[0], group[1], f"level {level_id}")
                    for member in group:
                        self.assertIn(member, piece_ids, f"level {level_id}")
                        self.assertNotIn(member, grouped, f"level {level_id}")
                        grouped.add(member)

                result = solve(level)
                self.assertEqual(result["status"], "solved", f"level {level_id}")
        self.assertEqual(seen_ids, set(range(1, 1501)))


if __name__ == "__main__":
    unittest.main()
