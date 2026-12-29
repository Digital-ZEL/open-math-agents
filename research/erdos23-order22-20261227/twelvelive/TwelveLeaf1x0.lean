import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace TwelveLeaf1x0
def chunk0 := ([230268886620331174855603291280925561602745421028142047151792510053806566856122370057985342553292040378337352464710818124179121916288192838385028708787535719285533693740107, 63558949001939293861333567704522442123835766060690685643207622281426094054265605975733185465959075359822192083159835937575489884401268282200144119483388104383342604747952155608608745272300474901659311132663007678977573963] : List Nat).map Compact64.unpack
theorem ok0 : chunk0.all Aligned.valid = true := by decide +kernel
def rows := chunk0
theorem checked : rows.all Aligned.valid = true := by
  simp only [rows,List.all_append,ok0,Bool.and_self]
def keys : List Nat := [12973141517173835, 151115740424970164012107]
theorem linked : rows.map Prod.fst = keys := by decide +kernel
def moves : PivotRows.Table := []
theorem walked : BandStep.check 12 12973141517173835 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12973141517173835) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 12973141517173835 _ moves eq (by rw [linked]; exact walked))
end TwelveLeaf1x0
