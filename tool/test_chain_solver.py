import importlib.util
import unittest
from pathlib import Path
spec=importlib.util.spec_from_file_location('solver',Path(__file__).resolve().parents[1]/'tool/solve_chain_levels.py')
solver=importlib.util.module_from_spec(spec)
spec.loader.exec_module(solver)

def arrow(id,x,y,dx,dy,length=2):
    return dict(id=id,x=x,y=y,dx=dx,dy=dy,length=length)

def level(pieces,mechanics=None):
    return dict(id=1,size=6,pieces=pieces,mechanics=mechanics or {})

class ChainSolverTests(unittest.TestCase):
    def test_two_synchronized_arrows_one_move(self):
        l=level([arrow(1,0,1,1,0),arrow(2,0,3,1,0)],{'chainGroups':[[1,2]]})
        r=solver.solve(l)
        self.assertEqual(r['status'],'solved')
        self.assertEqual(r['steps'],[['move',1,2]])
    def test_blocked_member_requires_blocker_removed(self):
        l=level([arrow(1,0,1,1,0),arrow(2,0,3,1,0),arrow(3,3,3,0,1)],{'chainGroups':[[1,2]]})
        r=solver.solve(l)
        self.assertEqual(r['status'],'solved')
        self.assertEqual(r['steps'],[['move',3],['move',1,2]])
    def test_invalid_duplicate_members(self):
        l=level([arrow(1,0,1,1,0),arrow(2,0,3,1,0)],{'chainGroups':[[1,2],[1,2]]})
        with self.assertRaises(solver.LevelError):solver.solve(l)
    def test_chain_and_breakable(self):
        l=level([arrow(1,0,1,1,0),arrow(2,0,3,1,0)],{'chainGroups':[[1,2]],'breakableStones':[[3,1]]})
        r=solver.solve(l)
        self.assertEqual(r['status'],'solved')
        self.assertEqual(r['steps'],[['break',0],['break',0],['move',1,2]])
    def test_chain_and_frozen(self):
        l=level([arrow(1,0,1,1,0),arrow(2,0,3,1,0)],{'chainGroups':[[1,2]],'frozenArrows':[2]})
        r=solver.solve(l)
        self.assertEqual(r['status'],'solved')
        self.assertEqual(r['steps'],[['thaw',2],['move',1,2]])
    def test_timeout_not_unsolvable(self):
        l=level([arrow(1,0,1,1,0),arrow(2,0,3,1,0)],{'chainGroups':[[1,2]]})
        self.assertEqual(solver.solve(l,0)['status'],'timeout')

if __name__=='__main__':unittest.main()

class ExtraTests(unittest.TestCase):
    def test_legacy_prerequisite(self):
        l=level([arrow(1,0,1,1,0),arrow(2,0,3,1,0)],{'linkedArrows':{'1':2}})
        self.assertEqual(solver.solve(l)['steps'],[['move',2],['move',1]])
    def test_unsolvable_stone(self):
        l=level([arrow(1,0,1,1,0)],{'stones':[[3,1]]})
        self.assertEqual(solver.solve(l)['status'],'unsolvable')
    def test_rotate_escape(self):
        l=level([arrow(1,2,1,1,0)],{'stones':[[4,1]],'rotatableArrows':[1]})
        self.assertEqual(solver.solve(l)['steps'],[['rotate',1],['move',1]])

class MultipleGroupsTests(unittest.TestCase):
    def test_two_independent_colors(self):
        l=level([arrow(1,0,0,1,0),arrow(2,0,2,1,0),arrow(3,0,4,1,0),arrow(4,3,5,1,0)],{'chainGroups':[[1,2],[3,4]]})
        r=solver.solve(l)
        self.assertEqual(r['status'],'solved')
        self.assertEqual(len(r['steps']),2)
        self.assertEqual({tuple(x[1:]) for x in r['steps']},{(1,2),(3,4)})
    def test_one_blocked_by_permanent_stone_prevents_pair(self):
        l=level([arrow(1,0,1,1,0),arrow(2,0,3,1,0)],{'chainGroups':[[1,2]],'stones':[[3,1]]})
        self.assertEqual(solver.solve(l)['status'],'unsolvable')
