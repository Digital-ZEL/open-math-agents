"""Independent dense checks for signed integer cubes."""
def require(test, message):
    if not test:
        raise ValueError(message)


def line_sums(n, cells):
    """Materialize the entire cube, then inspect it one direction at a time."""
    require(type(cells) is list, "expected a list of sparse entries")
    grid = [0]*(n**3)
    for point, value in cells:
        require(type(point) is list and len(point) == 3 and all(
            type(i) is int and 0 <= i < n for i in point), "bad coordinate")
        require(type(value) is int and value != 0, "bad cell value")
        x, y, z = point
        k = (n*x+y)*n+z
        require(grid[k] == 0, "repeated cell")
        grid[k] = value
    square = n*n
    sums = []
    for i in range(n):
        for j in range(n):
            k = n*i+j
            sums.append(sum(grid[k::square]))
            b = square*i
            sums.append(sum(grid[b+j:b+square:n]))
            sums.append(sum(grid[n*k:n*k+n]))
    return sums


def check(n, a, cells):
    """Test feasibility independently of the formula and the stored examples."""
    require(type(a) is int, "integer start required")
    require(sorted(line_sums(n, cells)) == list(range(a, a+3*n*n)), f"wrong sums at {a}")
    return len(cells)


def reject(n, a, cells):
    try:
        check(n, a, cells)
    except ValueError:
        return
    raise RuntimeError(f"accepted invalid data at {a}")
