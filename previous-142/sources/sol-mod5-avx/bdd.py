from pathlib import Path
p = Path("verify.py")
s = p.read_text().replace("from itertools import product", "from itertools import combinations, product")
pos = s.index("    def write(self, p):")
s = s[:pos] + """    def fiber_bdd(self, sites, select, endpoint_units):
        import numpy as np

        width = len(sites)
        universe = (1 << width) - 1
        holes = [1 << i for i, x in enumerate(sites) if x not in endpoint_units]
        masks = np.fromiter((universe ^ sum(group) for group in combinations(holes, width - select)),
                            dtype=np.uint32)
        for edge in aps(width):
            code = sum(1 << (i - 1) for i in edge)
            masks = masks[masks & code != code]

        # Intern full Shannon nodes from the leaves. True and false here
        # are Python Booleans. All DIMACS variables have absolute value > 1.
        unique = {}

        def add_simplified(*clause):
            if not any(x is True for x in clause):
                self.add(*(x for x in clause if x is not False))

        def branch(pos, masks):
            if not masks:
                return False
            if pos == width:
                return True
            low = []
            high = []
            for mask in masks:
                (high if mask & (1 << pos) else low).append(mask)
            lhs = branch(pos + 1, low)
            rhs = branch(pos + 1, high)
            if lhs == rhs:
                return lhs
            key = (pos, lhs, rhs)
            found = unique.get(key)
            if found is not None:
                return found
            z = self.var()
            x = sites[pos]
            # The asserted root only needs forward implications.
            add_simplified(-z, x, lhs)
            add_simplified(-z, -x, rhs)
            unique[key] = z
            return z

        add_simplified(branch(0, masks.tolist()))

""" + s[pos:]
s = s.replace("""            obj.interval(sorted(x for x in sites if x % 5 == r), count, count, endpoints)""",
"""            fiber = sorted(x for x in sites if x % 5 == r)
            if args.bdd_min is not None and count >= args.bdd_min:
                obj.fiber_bdd(fiber, count, endpoints)
            else:
                obj.interval(fiber, count, count, endpoints)""", 1)
s = s.replace('    c.add_argument("--bisect", type=int)', '    c.add_argument("--bisect", type=int)\n    c.add_argument("--bdd-min", type=int)')
p.write_text(s)
