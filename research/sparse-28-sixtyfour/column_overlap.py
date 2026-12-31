"""Bound the largest intersection with a fixed independent column."""


def column_overlap(owners, half, floor, weights, required=None):
    """Screen a proposed overlap lower bound. The common owner counts in every weight."""
    if (
        any(type(x) is not int for x in (owners, half, floor))
        or not 3 <= owners < half <= 128
        or floor < 0
        or type(weights) is not list
        or not 1 <= len(weights) <= half
        or any(type(w) is not int or not 1 <= w <= owners for w in weights)
        or (required is not None and (type(required) is not int or required < 0))
    ):
        raise ValueError(
            "need 3 <= owners < half <= 128, nonnegative floor and required, "
            "and 1..half weights in 1..owners including the common owner"
        )
    # Fees into the other owners after removing the shared owner.
    fees = sorted((w - 1 for w in weights), reverse=True)
    n = len(fees)
    total = sum(fees)
    columns = owners - 1
    start = half - columns
    omit = n - start
    smallest = sum(sorted(fees)[:start]) if n >= start else None
    trials = []
    for peak in range(n + 1):
        rest = total - peak
        reason = None
        least_loss = None
        after = None
        if peak > sum(v > 0 for v in fees) or rest > (columns - 1) * peak:
            reason = "occupancy"
        elif smallest is not None and smallest < floor:
            reason = "common owner"
        elif n >= start + 1:
            # Refund the incidence at the largest fees first to maximize the
            # sum of the cheapest remaining entries after one more omission.
            after = sum(
                sorted(x - int(i < peak) for i, x in enumerate(fees))[: start + 1]
            )
            if after < floor:
                reason = "one more omission"
            # Among the columns other than these two, balancing minimizes
            # the sum of the largest omit-1 overlaps.
            q, r = divmod(rest, columns - 1)
            least_loss = peak + (omit - 1) * q + min(omit - 1, r)
            if total - least_loss < floor and reason is None:
                reason = "all rows"
        trials.append(
            dict(peak=peak, reason=reason, after_one=after, minimum_loss=least_loss)
        )
    allowed = [row["peak"] for row in trials if row["reason"] is None]
    cap = max(allowed, default=None)
    excluded = cap is None or (required is not None and cap < required)
    return dict(
        status="excluded" if excluded else "inconclusive",
        upper_bound=cap,
        required=required,
        other_incidences=total,
        first_size=start,
        first_sum=smallest,
        possible_peaks=allowed,
        trials=trials,
        scope="Necessary for two disjoint independent sets of owners and rows. "
        "The column consists of neighbors of one common owner. "
        "Every selection of half vertices must induce at least floor edges. "
        "Passing this test does not establish realizability.",
    )
