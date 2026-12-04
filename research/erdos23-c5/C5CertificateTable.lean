import CompactCertificateChecker

namespace Erdos23Compact

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

/-- C5 blow-up with cyclic block sizes (1, 1, 1, 2, 5). -/
def c5Record00 : Certificate where
  edges := [(0, 1), (1, 2), (2, 3), (2, 4), (3, 5), (3, 6), (3, 7), (3, 8), (3, 9), (4, 5), (4, 6), (4, 7), (4, 8), (4, 9), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0)]
  cuts := [(996, 1), (25, 1)]
  denominator := 2

theorem c5Record00_checked : check c5Record00 = true := by decide

/-- C5 blow-up with cyclic block sizes (1, 1, 1, 3, 4). -/
def c5Record01 : Certificate where
  edges := [(0, 1), (1, 2), (2, 3), (2, 4), (2, 5), (3, 6), (3, 7), (3, 8), (3, 9), (4, 6), (4, 7), (4, 8), (4, 9), (5, 6), (5, 7), (5, 8), (5, 9), (6, 0), (7, 0), (8, 0), (9, 0)]
  cuts := [(964, 1), (57, 1)]
  denominator := 2

theorem c5Record01_checked : check c5Record01 = true := by decide

/-- C5 blow-up with cyclic block sizes (1, 1, 2, 2, 4). -/
def c5Record02 : Certificate where
  edges := [(0, 1), (1, 2), (1, 3), (2, 4), (2, 5), (3, 4), (3, 5), (4, 6), (4, 7), (4, 8), (4, 9), (5, 6), (5, 7), (5, 8), (5, 9), (6, 0), (7, 0), (8, 0), (9, 0)]
  cuts := [(13, 1), (49, 1)]
  denominator := 2

theorem c5Record02_checked : check c5Record02 = true := by decide

/-- C5 blow-up with cyclic block sizes (1, 1, 2, 3, 3). -/
def c5Record03 : Certificate where
  edges := [(0, 1), (1, 2), (1, 3), (2, 4), (2, 5), (2, 6), (3, 4), (3, 5), (3, 6), (4, 7), (4, 8), (4, 9), (5, 7), (5, 8), (5, 9), (6, 7), (6, 8), (6, 9), (7, 0), (8, 0), (9, 0)]
  cuts := [(13, 1), (113, 1)]
  denominator := 2

theorem c5Record03_checked : check c5Record03 = true := by decide

/-- C5 blow-up with cyclic block sizes (1, 1, 2, 4, 2). -/
def c5Record04 : Certificate where
  edges := [(0, 1), (1, 2), (1, 3), (2, 4), (2, 5), (2, 6), (2, 7), (3, 4), (3, 5), (3, 6), (3, 7), (4, 8), (4, 9), (5, 8), (5, 9), (6, 8), (6, 9), (7, 8), (7, 9), (8, 0), (9, 0)]
  cuts := [(242, 1), (770, 1)]
  denominator := 2

theorem c5Record04_checked : check c5Record04 = true := by decide

/-- C5 blow-up with cyclic block sizes (1, 1, 3, 2, 3). -/
def c5Record05 : Certificate where
  edges := [(0, 1), (1, 2), (1, 3), (1, 4), (2, 5), (2, 6), (3, 5), (3, 6), (4, 5), (4, 6), (5, 7), (5, 8), (5, 9), (6, 7), (6, 8), (6, 9), (7, 0), (8, 0), (9, 0)]
  cuts := [(924, 1), (97, 2)]
  denominator := 3

theorem c5Record05_checked : check c5Record05 = true := by decide

/-- C5 blow-up with cyclic block sizes (1, 2, 1, 2, 4). -/
def c5Record06 : Certificate where
  edges := [(0, 1), (0, 2), (1, 3), (2, 3), (3, 4), (3, 5), (4, 6), (4, 7), (4, 8), (4, 9), (5, 6), (5, 7), (5, 8), (5, 9), (6, 0), (7, 0), (8, 0), (9, 0)]
  cuts := [(9, 1), (49, 1)]
  denominator := 2

theorem c5Record06_checked : check c5Record06 = true := by decide

/-- C5 blow-up with cyclic block sizes (1, 2, 1, 3, 3). -/
def c5Record07 : Certificate where
  edges := [(0, 1), (0, 2), (1, 3), (2, 3), (3, 4), (3, 5), (3, 6), (4, 7), (4, 8), (4, 9), (5, 7), (5, 8), (5, 9), (6, 7), (6, 8), (6, 9), (7, 0), (8, 0), (9, 0)]
  cuts := [(9, 1), (904, 1), (113, 1)]
  denominator := 3

theorem c5Record07_checked : check c5Record07 = true := by decide

/-- C5 blow-up with cyclic block sizes (1, 2, 2, 2, 3). -/
def c5Record08 : Certificate where
  edges := [(0, 1), (0, 2), (1, 3), (1, 4), (2, 3), (2, 4), (3, 5), (3, 6), (4, 5), (4, 6), (5, 7), (5, 8), (5, 9), (6, 7), (6, 8), (6, 9), (7, 0), (8, 0), (9, 0)]
  cuts := [(25, 1), (97, 1)]
  denominator := 2

theorem c5Record08_checked : check c5Record08 = true := by decide

/-- C5 blow-up with cyclic block sizes (1, 2, 2, 3, 2). -/
def c5Record09 : Certificate where
  edges := [(0, 1), (0, 2), (1, 3), (1, 4), (2, 3), (2, 4), (3, 5), (3, 6), (3, 7), (4, 5), (4, 6), (4, 7), (5, 8), (5, 9), (6, 8), (6, 9), (7, 8), (7, 9), (8, 0), (9, 0)]
  cuts := [(25, 1), (230, 1), (792, 1), (225, 1)]
  denominator := 4

theorem c5Record09_checked : check c5Record09 = true := by decide

/-- C5 blow-up with cyclic block sizes (2, 2, 2, 2, 2). -/
def c5Record10 : Certificate where
  edges := [(0, 2), (0, 3), (1, 2), (1, 3), (2, 4), (2, 5), (3, 4), (3, 5), (4, 6), (4, 7), (5, 6), (5, 7), (6, 8), (6, 9), (7, 8), (7, 9), (8, 0), (8, 1), (9, 0), (9, 1)]
  cuts := [(51, 1), (204, 1), (816, 1), (195, 1), (780, 1)]
  denominator := 5

theorem c5Record10_checked : check c5Record10 = true := by decide

def c5Records : List Certificate := [c5Record00, c5Record01, c5Record02, c5Record03, c5Record04, c5Record05, c5Record06, c5Record07, c5Record08, c5Record09, c5Record10]

theorem c5Records_checked : c5Records.all check = true := by decide

#print axioms c5Records_checked

end Erdos23Compact
