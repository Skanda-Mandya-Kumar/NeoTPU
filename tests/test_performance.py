import sys,unittest
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"tools"))
from performance import estimate
class ModelTests(unittest.TestCase):
 def test_tile(self):
  r=estimate(4,4,4,4)
  self.assertEqual(r["tiles"],1)
  self.assertEqual(r["compute_cycles"],11)
 def test_edges(self):
  self.assertEqual(estimate(5,5,5,4)["tiles"],8)
 def test_invalid(self):
  with self.assertRaises(ValueError): estimate(0,4,4,4)
if __name__=="__main__": unittest.main()
