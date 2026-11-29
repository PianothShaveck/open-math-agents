"""Exact integer certificate for the reflection-symmetric case of Erdős #142 at N=117.

A symmetric set of size 69 must contain 59 and exactly 34 pairs 59 ± i.
For each 5-AP, the nonzero distances of its points from 59 cannot all be chosen.
Each triple below is (start, positive difference, weight), or (distance, 0, weight)
for a singleton bound. Run with Python 3 to verify the three exhaustive cases.
"""
import json

CERTIFICATE = json.loads('[{"yes":[45,9],"no":[],"rows":[[36,0,5],[37,0,1],[54,0,4],[57,1,6],[53,3,3],[51,4,6],[49,5,6],[47,6,3],[45,7,6],[41,9,6],[35,12,2],[29,15,4],[27,16,6],[25,17,6],[21,19,6],[19,20,6],[17,21,5],[15,22,6],[13,23,6],[11,24,4],[9,25,6],[7,26,6],[3,28,6],[1,29,6],[44,6,2],[14,18,6],[4,22,6],[20,9,1],[6,22,1],[2,22,5],[5,6,1],[14,2,5],[10,2,1],[6,2,5],[2,3,1]]},{"yes":[45],"no":[9],"rows":[[13,0,20],[31,0,2],[57,1,29],[53,3,18],[51,4,29],[49,5,29],[47,6,11],[45,7,29],[37,11,1],[35,12,18],[33,13,7],[29,15,29],[27,16,29],[25,17,29],[23,18,29],[21,19,27],[19,20,29],[17,21,20],[15,22,28],[13,23,29],[11,24,11],[9,25,29],[7,26,22],[5,27,14],[3,28,29],[1,29,29],[4,22,28],[8,16,2],[8,24,9],[16,4,6],[12,4,20],[4,6,1],[6,5,1],[12,3,1],[14,2,1],[6,4,20],[2,5,7],[8,3,2],[2,4,7],[6,2,1],[2,3,15]]},{"yes":[],"no":[45],"rows":[[57,1,230],[53,3,93],[51,4,230],[49,5,230],[47,6,137],[45,7,230],[37,11,53],[35,12,15],[33,13,140],[29,15,137],[27,16,230],[25,17,230],[23,18,230],[21,19,230],[19,20,230],[17,21,151],[15,22,177],[13,23,230],[11,24,215],[9,25,116],[7,26,90],[5,27,230],[3,28,230],[1,29,230],[44,6,93],[4,22,131],[6,14,13],[20,9,31],[8,21,47],[6,22,45],[2,22,45],[8,10,33],[2,9,15],[10,6,49],[2,8,52],[12,4,48],[4,6,10],[16,2,92],[2,5,79],[4,4,31],[6,3,53],[4,2,19],[6,1,61],[2,2,39]]}]')

def verify():
    expected_cases = [({45, 9}, set()), ({45}, {9}), (set(), {45})]
    for case, (present, absent) in zip(CERTIFICATE, expected_cases, strict=True):
        assert set(case["yes"]) == present and set(case["no"]) == absent
        free = set(range(1, 59)) - present - absent
        coverage = dict.fromkeys(free, 0)
        rhs = 0
        for start, difference, weight in case["rows"]:
            assert isinstance(weight, int) and weight > 0
            if difference == 0:
                assert 1 <= start <= 58
                row = {start}
                capacity = 1
            else:
                assert difference > 0 and 1 <= start <= start + 4 * difference <= 117
                row = {abs(start + j * difference - 59) for j in range(5)} - {0}
                capacity = len(row) - 1
            rhs += weight * (capacity - len(row & present))
            for i in row & free:
                coverage[i] += weight
        multiplicity = min(coverage.values())
        required = (34 - len(present)) * multiplicity
        assert rhs < required
        print(f"present={sorted(present)}, absent={sorted(absent)}: {required} > {rhs}")

if __name__ == "__main__":
    verify()
