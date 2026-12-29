import sys


def solve(it) -> None:
    a = int(next(it))
    b = int(next(it))
    print(a + b)


def main() -> None:
    data = sys.stdin.read().split()
    if not data:
        return
    it = iter(data)
    solve(it)


if __name__ == "__main__":
    main()
