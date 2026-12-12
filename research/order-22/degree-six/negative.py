"""Fail if the independent checker tolerates a changed input or an invalid proof."""
import audit, tempfile
from pathlib import Path
def reject(root):
    try:audit.audit('A25',root)
    except AssertionError:return
    raise AssertionError('invalid data passed')
with tempfile.TemporaryDirectory() as tmp:
    root=Path(tmp)
    cnf=Path('proofs/A25.cnf').read_text()
    lines=cnf.splitlines(keepends=True)
    lines[1]=lines[1].replace('-','',1)
    (root/'A25.cnf').write_text(''.join(lines))
    (root/'A25.lrat').write_bytes(Path('proofs/A25.lrat').read_bytes())
    reject(root)
    (root/'A25.cnf').write_text(cnf)
    (root/'A25.lrat').write_text('4875 0 1 0\n')
    reject(root)
    (root/'A25.lrat').write_text('')
    reject(root)
print('rejected altered CNF, false empty-clause proof, and missing proof')
