"""Compile and independently replay the C5 research modules.

Set OMA_FC to a formal-conjectures checkout with built Mathlib artifacts.
Set LEAN_TOOLBIN to the matching Lean toolchain's bin directory.
"""

import os
import subprocess
from pathlib import Path


here = Path(__file__).resolve().parent
fc = Path(os.environ["OMA_FC"]).resolve()
toolbin = Path(os.environ["LEAN_TOOLBIN"]).resolve()
env = os.environ.copy()
env["PATH"] = f"{toolbin}{os.pathsep}{env['PATH']}"
base_path = subprocess.check_output(
    [str(toolbin / "lake"), "env", "printenv", "LEAN_PATH"],
    cwd=fc,
    env=env,
    text=True,
).strip()
env["LEAN_PATH"] = f"{here}{os.pathsep}{base_path}"

modules = (
    "CompactCertificateChecker",
    "C5CertificateTable",
    "C5PatternCoverage",
    "CompactAveragingBridge",
    "C5AveragingResult",
)
for module in modules:
    subprocess.run(
        [str(toolbin / "lean"), "-o", str(here / f"{module}.olean"),
         str(here / f"{module}.lean")],
        cwd=here,
        env=env,
        check=True,
    )
    print(f"compiled {module}", flush=True)

for module in modules:
    subprocess.run(
        [str(toolbin / "leanchecker"), module],
        cwd=here,
        env=env,
        check=True,
    )
    print(f"replayed {module}", flush=True)
