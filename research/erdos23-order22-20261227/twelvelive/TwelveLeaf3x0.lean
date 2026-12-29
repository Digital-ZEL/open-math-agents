import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace TwelveLeaf3x0
def chunk0 := ([36786561140502326667358440489700987735589491242553243578899127524757548786130367416357732442965622021991961885304674210700335021408000835256780858820768858603206131504597373683752019648829556120814667, 1997528054049443661320575409897460584976620771864367301385154372913016352106731455605967682998770595007115250673959333091263063745041743972305163518076133231721634308033238214339682080418621983395448039423075667442021770338620682595184799249127242896321696834009816713466029715410561017709389682871858824267] : List Nat).map Compact64.unpack
theorem ok0 : chunk0.all Aligned.valid = true := by decide +kernel
def rows := chunk0
theorem checked : rows.all Aligned.valid = true := by
  simp only [rows,List.all_append,ok0,Bool.and_self]
def keys : List Nat := [10433817232213067, 151115737885645879051339]
theorem linked : rows.map Prod.fst = keys := by decide +kernel
def moves : PivotRows.Table := []
theorem walked : BandStep.check 12 10433817232213067 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10433817232213067) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 10433817232213067 _ moves eq (by rw [linked]; exact walked))
end TwelveLeaf3x0
