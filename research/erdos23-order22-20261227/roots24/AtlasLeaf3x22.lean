import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace AtlasLeaf3x22
def chunk0 := ([77846367250430806287227201298850638991829068932306118641546388736665893196982802958944922479986074726081609608977607336089121226821742237888701691117738489711855317135329750071623544423079785084117082051243251056394568779, 404555521162544656434888444375041742811353991001917902614524929731912382748715273063072805807243136007875589641595427567031469042500639636301049276639762290541071897909785382124990565376797788075875579162121516239996126848704717754322252586307813494611823040478007050267531496637479261242443] : List Nat).map Compact64.unpack
theorem ok0 : chunk0.all Aligned.valid = true := by decide +kernel
def rows := chunk0
theorem checked : rows.all Aligned.valid = true := by
  simp only [rows,List.all_append,ok0,Bool.and_self]
def keys : List Nat := [40379980294262817867, 151156107432122909656139]
theorem linked : rows.map Prod.fst = keys := by decide +kernel
def moves : PivotRows.Table := [(128, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (256, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (384, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 6), (10, 12), (11, 12)]), (512, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (640, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (768, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (896, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 6), (10, 12), (11, 12)]), (2176, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (2304, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (2432, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 6), (10, 12), (11, 12)]), (2560, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (2688, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)]), (2816, [(0, 1), (2, 8), (3, 7), (4, 9), (5, 6)])]
theorem walked : BandStep.check 12 40379980294262817867 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 40379980294262817867) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 40379980294262817867 _ moves eq (by rw [linked]; exact walked))
end AtlasLeaf3x22
