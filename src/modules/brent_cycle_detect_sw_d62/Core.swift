public enum BrentCycle {
    public struct Result: Sendable, Equatable {
        public let mu: Int
        public let lambda: Int
        public init(mu: Int, lambda: Int) {
            self.mu = mu
            self.lambda = lambda
        }
    }

    public static func detect(start: Int, next: (Int) -> Int) -> Result {
        var power = 1
        var lam = 1
        var tortoise = start
        var hare = next(start)
        while tortoise != hare {
            if power == lam {
                tortoise = hare
                power *= 2
                lam = 0
            }
            hare = next(hare)
            lam += 1
        }
        var mu = 0
        tortoise = start
        hare = start
        for _ in 0..<lam {
            hare = next(hare)
        }
        while tortoise != hare {
            tortoise = next(tortoise)
            hare = next(hare)
            mu += 1
        }
        return Result(mu: mu, lambda: lam)
    }
}
