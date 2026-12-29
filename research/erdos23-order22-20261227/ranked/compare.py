"""Compare exact decimal masks from the Lean lists with a ranked CSV."""
from pathlib import Path
import csv, json, re, sys
def compare(path):
    text = Path(__file__).with_name("Ranked.lean").read_text()
    lists = re.findall(r"^def ranked : List Nat := (\[.*\])$", text, re.M)
    if len(lists) != 2:
        raise ValueError("expected two ranked lists")
    with open(path, newline="") as stream:
        rows = [(int(row["order"]), int(row["mask_decimal"])) for row in csv.DictReader(stream)]
    expected = [(order, mask) for order, line in zip([13, 14], lists) for mask in json.loads(line)]
    if len(expected) != 328 or len(set(expected)) != len(expected) or sorted(rows) != sorted(expected):
        raise ValueError("mismatched queue")
    return len(expected)
if __name__ == "__main__":
    print(compare(sys.argv[1]), "exact matches")
