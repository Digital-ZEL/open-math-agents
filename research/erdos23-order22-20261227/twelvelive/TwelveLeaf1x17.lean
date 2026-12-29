import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace TwelveLeaf1x17
def chunk0 := ([535700933483795806733626997284641129058017479701006537976910951737283781091524261211348741226735155748942723894184819820412565520329414546202997295429340810492045652656931906341539687061029963, 10361963041283516654762896135503557734433764257122394043006067968528971934785368764441098312775657637901816568726837213727616976925398661472397927857779635773102131468858059675731718012144267037654995914066640773350475, 3544971410434839583624241025532041431392999670572213245103018804459807835488468023683428754339927880509726838337219289416028223985660628379546648690618344486345962980427] : List Nat).map Compact64.unpack
theorem ok0 : chunk0.all Aligned.valid = true := by decide +kernel
def rows := chunk0
theorem checked : rows.all Aligned.valid = true := by
  simp only [rows,List.all_append,ok0,Bool.and_self]
def keys : List Nat := [17306795710619878475, 2378490037145442485323, 7100856520015087699019]
theorem linked : rows.map Prod.fst = keys := by decide +kernel
def moves : PivotRows.Table := [(64, [(5, 6)]), (128, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (160, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (192, [(5, 6)]), (512, [(0, 8), (4, 11), (5, 9), (6, 10)]), (640, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1024, [(9, 10)]), (1152, [(9, 10)]), (1536, [(0, 8), (4, 11), (5, 9), (6, 10)]), (2048, [(0, 8), (4, 11), (5, 9), (6, 10)]), (2560, [(0, 8), (4, 11), (5, 9), (6, 10)]), (3072, [(9, 10)])]
theorem walked : BandStep.check 12 17306795710619878475 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17306795710619878475) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 17306795710619878475 _ moves eq (by rw [linked]; exact walked))
end TwelveLeaf1x17
