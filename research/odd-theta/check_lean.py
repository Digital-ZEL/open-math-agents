"""Match every recorded module, claim and packed array to the data. No Lean execution."""
from hashlib import sha256
import json
from pathlib import Path
from theta import require
from staircase import check
from encode import encode
import pack_core, pack_frames, pack_labels

BASE = Path(__file__).resolve().parent/"lean"

def digest(path):
    return sha256(path.read_bytes()).hexdigest()

def audit_module(name,goal):
    src = BASE/(name+".lean")
    manifest = BASE/(name+".json")
    cfg = json.loads(manifest.read_text())
    entry = json.loads((BASE/(name+".receipt.json")).read_text())
    receipt = entry["reviewed_replay"]
    require(entry["indexed"] and receipt["verdict"] == "pass", name)
    require(receipt["theorem"] == cfg["theorem"] == goal, "theorem name")
    require(receipt["manifest_sha256"] == digest(manifest), "manifest hash")
    require(cfg["modules"] == [{"name":name,"sha256":digest(src)}], "module hash")
    require(receipt["modules"][0]["sha256"] == digest(src), "receipt module hash")
    require(receipt["statement_sha256"] == cfg["statement_sha256"] ==
            sha256(receipt["statement"].encode()).hexdigest(), "statement hash")
    require(not receipt["unexpected_axioms"] and
            set(receipt["axioms"]) <= {"propext","Classical.choice","Quot.sound"}, "axioms")
    require(cfg["version"]=="4.33.1" and receipt["lean"].startswith("Lean (version 4.33.1,"), "version")
    require(len(receipt["modules"])==1 and receipt["modules"][0]["name"]==name, "module")
    require(receipt["modules"][0]["replay"]=="replaying "+name, "missing replay")
    return receipt["statement"], entry["library_id"]

DEPENDENCIES = {'CubeIntervals': '8a91dbfbef4043d6dfa5ed4248288b57288c7154a8ee7fe129231c3301f8ad6d', 'DenseNine': 'aba5d5c273f83f658381421b9fffca8d01aa0879eed4afc4d23e0680fcc185e0', 'IntervalSamples': '81b60ec18641358b2b7fc96bcc317958def465697497e6f867d060e0a39e293e', 'Odd': 'a23e41cb1106435efc0b9d785b602aebfa7da6f3bd72ff9cb852dde38ffb1ec0', 'SharpFloor': '71602081a68be2932c1554343eded1a56e2559d09ab35216f32519db7794f943', 'UniformStarts': 'd7d420cd8364749fad29a47f7520013064a5c48b3d62ba10fc9bdbfb3724457e'}

CLAIMS = {'AffineCover': ['NumberCube.AffineCover.sound', 'fcbd471ba622942ebf52cbfb35adf90b09f50eba63c0a0fdc41a55acc84ae538', 1689], 'Band71At3787': ['NumberCube.Band71At3787.sharp', 'f44233f764210cef7f1c8ed76b8d41ba87a5bb349d6ba5be97155cd1aaa1e1ea', 1657], 'Band71At3788': ['NumberCube.Band71At3788.sharp', '47308f60e4ba20be61f7aed0503d91288f459234ca00c28df6e49a3f11b9057d', 1658], 'Band73At4003': ['NumberCube.Band73At4003.sharp', '0852119562ed8d595cfd6c9d6a3130b884e1b1e7bfbc0d7bac0a8cc4c9db6d31', 1659], 'Band73At4004': ['NumberCube.Band73At4004.sharp', '2b611b5594472dc61968032efb6cb2f8985fc0e0d34c09f1b03ebb7bf347ea5f', 1660], 'Band75At4225': ['NumberCube.Band75At4225.sharp', '34b4d772262036e06dcfadb8ca2734ebf09e4087ff16d2875e3a86254aea5758', 1667], 'Band75At4226': ['NumberCube.Band75At4226.sharp', 'a7cf7273f02949b488f910514cf4af56d40357e061b0fabf7896013083ed9cd8', 1668], 'Band77At4453': ['NumberCube.Band77At4453.sharp', '01a7ab3bf90c9d07fcdcdc2ed892e23ce514a5c04d29bbbe862e2e99b6a4337e', 1669], 'Band77At4454': ['NumberCube.Band77At4454.sharp', '73918351adf4cf093478976d7ec940a1bcc74ac168c29551cf393ee1032c7ba8', 1670], 'Band79At4687': ['NumberCube.Band79At4687.sharp', '032ea1ca33125729db99bb299c99498cbf2c5d08155b701234bb0838e10bfd6f', 1671], 'Band79At4688': ['NumberCube.Band79At4688.sharp', '986cb71f247ead68f96f6f89e6556063f68cd13bf394b5f795e69a72b3f19a78', 1672], 'Band81At4927': ['NumberCube.Band81At4927.sharp', '8c254c331b7fc4090dd2e9fb6e697ae4d7d8ef02d1ae4b4fdb230e55cb7ecaa2', 1673], 'Band81At4928': ['NumberCube.Band81At4928.sharp', 'bf6d91aa3105b063155864092695c4b2b592e78c02b9ef6608682b09691edb9b', 1675], 'Decisive': ['AffineIdentity.decisive', 'b87fcbb89f3f6ed6a87e1a068730397038f5c15a71cd034b39a39cd26574c0f8', 1691], 'ProgressionEnergy': ['AffineIdentity.energy_test', 'dcd272ca7fd4ff246d290f54ee2809bbf092b883017b6b840065753be07c8801', 1695], 'RadixTest': ['AffineIdentity.radix', '57f3b5631e864ef7da01e52db94b3a6187156b22396ea09989e7df8631dc3eb6', 1692], 'ThetaCore': ['NumberCube.Theta.placed', '1d92a0b725232695a4214b09696c3dc11bc363489c47ee807a986df9fa2ea4de', 1693], 'ThetaDifferences': ['NumberCube.ThetaDiff.residual', '2466ea232b60c826de644a81e739aad64064506e8e5dd1f758314d8711511162', 1698], 'ThetaFrames': ['NumberCube.Geometry.ThetaFrames.tiles', 'b3691353711b1e849a33273af1f053a7c2bb204b7d8ce341a5abf1dd93cf4fd0', 1694], 'ThetaLabels': ['NumberCube.Theta.coverage', '7675503a5b873f0f0ac6c9ac6e0b1c011eb6b674964b96bb26d66e23720a3179', 1690], 'ThetaPositive': ['NumberCube.Theta.positiveCoverage', '2cbb394e457f8b8ff53134e95649980a244a7e54d15397555687112084e27c35', 1697]}

def audit():
    require({p.stem for p in BASE.glob("*.lean")}==set(CLAIMS)|set(DEPENDENCIES),"module inventory")
    for mod,h in DEPENDENCIES.items():
        require(digest(BASE/(mod+".lean"))==h,"dependency digest")
    for mod,(claim,h,idx) in CLAIMS.items():
        statement,record = audit_module(mod,claim)
        require(record==idx and sha256(statement.encode()).hexdigest()==h,"statement or ID changed")
    for m,gen in (("ThetaLabels",pack_labels.labels),("ThetaPositive",pack_labels.positive),
                  ("ThetaCore",pack_core.generate),("ThetaFrames",pack_frames.generate)):
        require(gen()==(BASE/(m+".lean")).read_text(),m+" encoding")
    for n in range(71,82,2):
        edge = (3*n*n+29)//4
        for t in [edge-1,edge]:
            cells = json.loads((BASE.parent/f"Cube-{n}-{t}.json").read_bytes())
            check(n,t,cells)
            require(encode(n,t,cells)==(BASE/f"Band{n}At{t}.lean").read_text(),"sample encoding")
    print("Verified 21 receipts, 6 dependencies, 4 generated modules and 12 concrete cubes.")


if __name__=="__main__":
    audit()
