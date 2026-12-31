"""Negative controls for saved counters and comparison."""
from replay import parse, compare, require


def reject(call):
    try:
        call()
    except ValueError as exc:
        print("Rejected:", exc)
        return
    raise RuntimeError("accepted invalid record")


if __name__ == "__main__":
    record = b"C 0 7 11 0\n"
    valid = parse(record, 0, 1, b"C")
    orbit = parse(b"O 0 7 0 7\n", 0, 1, b"O")
    require(compare(orbit, valid, valid) == valid, "positive control")
    reject(lambda: parse(record, 0, 2, b"C"))
    reject(lambda: parse(record * 2, 0, 2, b"C"))
    reject(lambda: parse(b"C 0 7 11 1\n", 0, 1, b"C"))
    reject(lambda: parse(b"O 0 7 1 7\n", 0, 1, b"O"))
    reject(lambda: compare(orbit, valid, [(7, 13, 0)]))
    reject(lambda: compare([(8, 0, 8)], valid, valid))
