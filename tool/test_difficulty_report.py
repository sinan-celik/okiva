import unittest

from tool.analyze_difficulty import metrics


class DifficultyReportTests(unittest.TestCase):
    def test_mechanic_effort_is_included_in_report_rows(self):
        level = {
            "id": 1,
            "size": 6,
            "pieces": [
                {"id": 1, "x": 0, "y": 0, "dx": 1, "dy": 0, "length": 2}
            ],
            "mechanics": {
                "breakableStones": [[4, 4]],
                "rotatableArrows": [1],
            },
        }

        result = metrics(level)

        self.assertEqual(result["breakActions"], 2)
        self.assertEqual(result["rotateActions"], 1)


if __name__ == "__main__":
    unittest.main()
