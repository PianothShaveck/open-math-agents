module

public import Wave4R75B48Database

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave4R75B48

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

private theorem block68762 {env : Nat → Bool}
    (prior : PrefixSat database env 68762) : PrefixSat database env 68770 :=
  Rup.checkBlock_sound prior
    [
      [51788, 61780],
      [51740, 5836],
      [55544, 61784],
      [53387, 10903],
      [53319, 40418],
      [54750, 4012],
      [52764, 5759],
      [55148, 57555]
    ] (by decide +kernel)

private theorem block68770 {env : Nat → Bool}
    (prior : PrefixSat database env 68770) : PrefixSat database env 68778 :=
  Rup.checkBlock_sound prior
    [
      [56565, 29560],
      [56213, 4035],
      [53321, 4192],
      [52875, 4268],
      [56804, 21725],
      [56909, 3940],
      [55481, 37542],
      [56229, 54259]
    ] (by decide +kernel)

private theorem block68778 {env : Nat → Bool}
    (prior : PrefixSat database env 68778) : PrefixSat database env 68786 :=
  Rup.checkBlock_sound prior
    [
      [59707, 61451],
      [61129, 29483],
      [61152, 6973],
      [60776, 67711],
      [61693, 67930],
      [58519, 68461],
      [57812, 4240],
      [61639, 68692]
    ] (by decide +kernel)

private theorem block68786 {env : Nat → Bool}
    (prior : PrefixSat database env 68786) : PrefixSat database env 68794 :=
  Rup.checkBlock_sound prior
    [
      [61538, 19345],
      [57277, 25986],
      [60264, 46935],
      [59851, 22866],
      [61700, 26307],
      [60119, 43923],
      [57821, 68497],
      [60501, 61859]
    ] (by decide +kernel)

private theorem block68794 {env : Nat → Bool}
    (prior : PrefixSat database env 68794) : PrefixSat database env 68802 :=
  Rup.checkBlock_sound prior
    [
      [60958, 4261],
      [60164, 190],
      [60363, 52173],
      [61726, 21548],
      [61721, 13896],
      [60694, 4259],
      [60664, 57555],
      [64793, 21684]
    ] (by decide +kernel)

private theorem block68802 {env : Nat → Bool}
    (prior : PrefixSat database env 68802) : PrefixSat database env 68810 :=
  Rup.checkBlock_sound prior
    [
      [66574, 57555],
      [65991, 57555],
      [66066, 5151],
      [65998, 62850],
      [66774, 61116],
      [64118, 46947],
      [63854, 41576],
      [65233, 2934]
    ] (by decide +kernel)

private theorem block68810 {env : Nat → Bool}
    (prior : PrefixSat database env 68810) : PrefixSat database env 68818 :=
  Rup.checkBlock_sound prior
    [
      [65418, 65381],
      [67369, 46935],
      [63242, 4263],
      [65965, 47149],
      [65808, 10638],
      [64779, 57363],
      [65803, 4567],
      [65499, 65329]
    ] (by decide +kernel)

private theorem block68818 {env : Nat → Bool}
    (prior : PrefixSat database env 68818) : PrefixSat database env 68826 :=
  Rup.checkBlock_sound prior
    [
      [66482, 4302],
      [67075, 15323],
      [65503, 46935],
      [65564, 61256],
      [64084, 17165],
      [61898, 1498],
      [62998, 10599],
      [14286, 57028]
    ] (by decide +kernel)

private theorem block68826 {env : Nat → Bool}
    (prior : PrefixSat database env 68826) : PrefixSat database env 68834 :=
  Rup.checkBlock_sound prior
    [
      [29420, 50415],
      [29425, 59092],
      [47403, 47002],
      [47406, 14815],
      [47412, 21684],
      [32787, 65623],
      [47418, 61351],
      [47419, 57781]
    ] (by decide +kernel)

private theorem block68834 {env : Nat → Bool}
    (prior : PrefixSat database env 68834) : PrefixSat database env 68842 :=
  Rup.checkBlock_sound prior
    [
      [47420, 23805],
      [47421, 4274],
      [37226, 37223],
      [47433, 37191],
      [38445, 5836],
      [40981, 40979],
      [39201, 3674],
      [41652, 67802]
    ] (by decide +kernel)

private theorem block68842 {env : Nat → Bool}
    (prior : PrefixSat database env 68842) : PrefixSat database env 68850 :=
  Rup.checkBlock_sound prior
    [
      [45817, 55614],
      [46075, 4148],
      [46858, 63001],
      [47447, 3781],
      [47452, 57729],
      [44872, 4234],
      [46179, 757],
      [45246, 61384]
    ] (by decide +kernel)

private theorem block68850 {env : Nat → Bool}
    (prior : PrefixSat database env 68850) : PrefixSat database env 68858 :=
  Rup.checkBlock_sound prior
    [
      [47672, 4498],
      [47449, 191],
      [52167, 68628],
      [52189, 10599],
      [64610, 40287],
      [52411, 6233],
      [48599, 47002],
      [49047, 63001]
    ] (by decide +kernel)

private theorem block68858 {env : Nat → Bool}
    (prior : PrefixSat database env 68858) : PrefixSat database env 68866 :=
  Rup.checkBlock_sound prior
    [
      [52345, 4959],
      [51599, 15346],
      [55853, 68628],
      [52510, 17138],
      [48313, 3137],
      [48661, 9388],
      [61842, 4163],
      [54144, 4157]
    ] (by decide +kernel)

private theorem block68866 {env : Nat → Bool}
    (prior : PrefixSat database env 68866) : PrefixSat database env 68874 :=
  Rup.checkBlock_sound prior
    [
      [55099, 20097],
      [54039, 105],
      [54127, 3387],
      [61845, 67593],
      [56927, 20664],
      [55224, 22574],
      [52893, 67802],
      [53571, 27925]
    ] (by decide +kernel)

private theorem block68874 {env : Nat → Bool}
    (prior : PrefixSat database env 68874) : PrefixSat database env 68882 :=
  Rup.checkBlock_sound prior
    [
      [56175, 2934],
      [55239, 46935],
      [55269, 16128],
      [56596, 17150],
      [52855, 5836],
      [53896, 990],
      [56106, 68524],
      [56237, 18902]
    ] (by decide +kernel)

private theorem block68882 {env : Nat → Bool}
    (prior : PrefixSat database env 68882) : PrefixSat database env 68890 :=
  Rup.checkBlock_sound prior
    [
      [56592, 17151],
      [60249, 68530],
      [60815, 4263],
      [59794, 4265],
      [60934, 46935],
      [59856, 61351],
      [59948, 26947],
      [61746, 67232]
    ] (by decide +kernel)

private theorem block68890 {env : Nat → Bool}
    (prior : PrefixSat database env 68890) : PrefixSat database env 68898 :=
  Rup.checkBlock_sound prior
    [
      [61109, 14467],
      [61078, 47187],
      [60083, 52173],
      [57735, 67802],
      [57208, 16050],
      [57837, 130],
      [60182, 46935],
      [61338, 4959]
    ] (by decide +kernel)

private theorem block68898 {env : Nat → Bool}
    (prior : PrefixSat database env 68898) : PrefixSat database env 68906 :=
  Rup.checkBlock_sound prior
    [
      [59823, 11875],
      [57185, 3781],
      [60136, 32577],
      [60764, 3502],
      [57114, 40287],
      [60373, 17147],
      [63912, 103],
      [63026, 4256]
    ] (by decide +kernel)

private theorem block68906 {env : Nat → Bool}
    (prior : PrefixSat database env 68906) : PrefixSat database env 68914 :=
  Rup.checkBlock_sound prior
    [
      [64957, 60780],
      [64092, 68663],
      [66248, 4263],
      [66824, 60736],
      [63238, 65784],
      [64849, 4263],
      [63407, 20048],
      [62750, 14707]
    ] (by decide +kernel)

private theorem block68914 {env : Nat → Bool}
    (prior : PrefixSat database env 68914) : PrefixSat database env 68922 :=
  Rup.checkBlock_sound prior
    [
      [63233, 68440],
      [64111, 12076],
      [64937, 32340],
      [66690, 41335],
      [64378, 23694],
      [66730, 57555],
      [65573, 19016],
      [66143, 47149]
    ] (by decide +kernel)

private theorem block68922 {env : Nat → Bool}
    (prior : PrefixSat database env 68922) : PrefixSat database env 68930 :=
  Rup.checkBlock_sound prior
    [
      [65061, 16363],
      [64192, 20653],
      [67595, 60736],
      [67704, 67689],
      [67796, 60780],
      [67909, 15868],
      [17113, 56851],
      [47456, 17150]
    ] (by decide +kernel)

private theorem block68930 {env : Nat → Bool}
    (prior : PrefixSat database env 68930) : PrefixSat database env 68938 :=
  Rup.checkBlock_sound prior
    [
      [32379, 52842],
      [47462, 3121],
      [34278, 52831],
      [30756, 51003],
      [37249, 68441],
      [35327, 47149],
      [35740, 63019],
      [47466, 57186]
    ] (by decide +kernel)

private theorem block68938 {env : Nat → Bool}
    (prior : PrefixSat database env 68938) : PrefixSat database env 68946 :=
  Rup.checkBlock_sound prior
    [
      [39109, 68560],
      [42993, 17157],
      [42943, 66193],
      [46917, 10649],
      [47515, 26387],
      [47520, 52173],
      [52349, 4035],
      [47482, 47689]
    ] (by decide +kernel)

private theorem block68946 {env : Nat → Bool}
    (prior : PrefixSat database env 68946) : PrefixSat database env 68954 :=
  Rup.checkBlock_sound prior
    [
      [43591, 26307],
      [46835, 68630],
      [51707, 67802],
      [50757, 61450],
      [51568, 64140],
      [51582, 22574],
      [48659, 47689],
      [51893, 3387]
    ] (by decide +kernel)

private theorem block68954 {env : Nat → Bool}
    (prior : PrefixSat database env 68954) : PrefixSat database env 68962 :=
  Rup.checkBlock_sound prior
    [
      [51565, 64140],
      [51558, 42],
      [51652, 47716],
      [51539, 10445],
      [51029, 124],
      [52318, 4959],
      [55840, 15148],
      [52859, 4263]
    ] (by decide +kernel)

private theorem block68962 {env : Nat → Bool}
    (prior : PrefixSat database env 68962) : PrefixSat database env 68970 :=
  Rup.checkBlock_sound prior
    [
      [55109, 20097],
      [55336, 67802],
      [52890, 52173],
      [53367, 44412],
      [56567, 17146],
      [52827, 61450],
      [53308, 12564],
      [54133, 3387]
    ] (by decide +kernel)

private theorem block68970 {env : Nat → Bool}
    (prior : PrefixSat database env 68970) : PrefixSat database env 68978 :=
  Rup.checkBlock_sound prior
    [
      [55163, 31832],
      [54971, 10286],
      [53018, 17145],
      [53034, 921],
      [55885, 4012],
      [58911, 5252],
      [60315, 35276],
      [60072, 1519]
    ] (by decide +kernel)

private theorem block68978 {env : Nat → Bool}
    (prior : PrefixSat database env 68978) : PrefixSat database env 68986 :=
  Rup.checkBlock_sound prior
    [
      [58855, 1549],
      [60170, 4263],
      [60236, 17486],
      [59931, 16852],
      [61513, 61225],
      [65538, 6798],
      [66070, 3379],
      [65090, 20718]
    ] (by decide +kernel)

private theorem block68986 {env : Nat → Bool}
    (prior : PrefixSat database env 68986) : PrefixSat database env 68994 :=
  Rup.checkBlock_sound prior
    [
      [64433, 5096],
      [63990, 40095],
      [64154, 47002],
      [65496, 68560],
      [65151, 21725],
      [63115, 4463],
      [63237, 68688],
      [67373, 123]
    ] (by decide +kernel)

private theorem block68994 {env : Nat → Bool}
    (prior : PrefixSat database env 68994) : PrefixSat database env 69002 :=
  Rup.checkBlock_sound prior
    [
      [62715, 67802],
      [66391, 21548],
      [64065, 16363],
      [63574, 12013],
      [67123, 114],
      [64409, 68472],
      [65958, 21725],
      [67728, 17272]
    ] (by decide +kernel)

private theorem block69002 {env : Nat → Bool}
    (prior : PrefixSat database env 69002) : PrefixSat database env 69010 :=
  Rup.checkBlock_sound prior
    [
      [68240, 17000],
      [29466, 61225],
      [37024, 68425],
      [40844, 61450],
      [42452, 4306],
      [44897, 112],
      [47492, 45],
      [47494, 68481]
    ] (by decide +kernel)

private theorem block69010 {env : Nat → Bool}
    (prior : PrefixSat database env 69010) : PrefixSat database env 69018 :=
  Rup.checkBlock_sound prior
    [
      [50889, 29045],
      [48613, 12638],
      [48686, 65623],
      [55402, 17287],
      [56561, 17146],
      [56568, 4189],
      [56232, 16],
      [60811, 10642]
    ] (by decide +kernel)

private theorem block69018 {env : Nat → Bool}
    (prior : PrefixSat database env 69018) : PrefixSat database env 69026 :=
  Rup.checkBlock_sound prior
    [
      [60165, 29977],
      [60990, 67593],
      [57766, 87],
      [60169, 68483],
      [64162, 43654],
      [61922, 46935],
      [63575, 16896],
      [63903, 67492]
    ] (by decide +kernel)

private theorem block69026 {env : Nat → Bool}
    (prior : PrefixSat database env 69026) : PrefixSat database env 69034 :=
  Rup.checkBlock_sound prior
    [
      [42659, 106],
      [47654, 3557],
      [49621, 292],
      [51519, 67689],
      [57801, 31832],
      [64382, 46839],
      [65568, 29045],
      [63832, 68702]
    ] (by decide +kernel)

private theorem block69034 {env : Nat → Bool}
    (prior : PrefixSat database env 69034) : PrefixSat database env 69042 :=
  Rup.checkBlock_sound prior
    [
      [66355, 67802],
      [66191, 50870],
      [63354, 56197],
      [67729, 19016],
      [41643, 54347],
      [43028, 68575],
      [50483, 4241],
      [58871, 59073]
    ] (by decide +kernel)

private theorem block69042 {env : Nat → Bool}
    (prior : PrefixSat database env 69042) : PrefixSat database env 69050 :=
  Rup.checkBlock_sound prior
    [
      [44350, 68950],
      [54217, 10635],
      [55781, 20745],
      [65872, 4528],
      [65928, 105],
      [53779, 4012],
      [29488, 29489, 2865, 2857, 10618, 1509, 17153, 17157, 10621, 37, 10627, 4254, 4298, 109, 10633, 1545, 1494, 2861, 4302, 4260, 4258, 47, 10636, 1567, 293, 4306, 292, 36, 4256, 4264, 295, 4262, 294, 56972],
      [10638, 4374, 1646, 61761, 2899, 2895, 2904, 2887, 17161, 1762, 17165, 10642, 10645, 56, 10648, 4268, 4310, 128, 10658, 1798, 1747, 2891, 4266, 4272, 4314, 133, 10661, 1820, 312, 61767]
    ] (by decide +kernel)

private theorem block69050 {env : Nat → Bool}
    (prior : PrefixSat database env 69050) : PrefixSat database env 69058 :=
  Rup.checkBlock_sound prior
    [
      [13252, 10905, 688, 2951, 10735, 3091, 4235, 3125, 2814, 10566, 9592, 10570, 709],
      [2910, 1780, 2889, 1915, 4997],
      [4528, 306],
      [3473, 4257],
      [5134, 4153, 3416, 281],
      [2826, 6302, 4238, 28379, 320, 3399, 4234, 3125, 2814, 4093, 817],
      [10607, 2836, 1075, 26661, 2837, 4292, 2801, 938],
      [2815, 17143, 4183, 17141, 774, 4282, 79]
    ] (by decide +kernel)

private theorem block69058 {env : Nat → Bool}
    (prior : PrefixSat database env 69058) : PrefixSat database env 69066 :=
  Rup.checkBlock_sound prior
    [
      [4234, 3399, 17623, 3091, 4149, 72],
      [17141, 2814, 837, 715, 4174, 17133, 709, 828, 2815, 17135, 17134, 17127],
      [17272, 2866, 4264, 1571, 4163, 10636, 180, 44879, 4213],
      [4035, 10588, 203],
      [10576, 688],
      [10579, 688],
      [4280, 688],
      [10576, 4236]
    ] (by decide +kernel)

private theorem block69066 {env : Nat → Bool}
    (prior : PrefixSat database env 69066) : PrefixSat database env 69074 :=
  Rup.checkBlock_sound prior
    [
      [10579, 4236],
      [4280, 4236],
      [10576, 4234],
      [10579, 4234],
      [4280, 4234],
      [10591, 753],
      [10588, 753],
      [4283, 753]
    ] (by decide +kernel)

private theorem block69074 {env : Nat → Bool}
    (prior : PrefixSat database env 69074) : PrefixSat database env 69082 :=
  Rup.checkBlock_sound prior
    [
      [10591, 4238],
      [10588, 4238],
      [4283, 4238],
      [10591, 4240],
      [10588, 4240],
      [4283, 4240],
      [10604, 917],
      [10601, 917]
    ] (by decide +kernel)

private theorem block69082 {env : Nat → Bool}
    (prior : PrefixSat database env 69082) : PrefixSat database env 69090 :=
  Rup.checkBlock_sound prior
    [
      [4288, 917],
      [10604, 4242],
      [10601, 4242],
      [4288, 4242],
      [10604, 4244],
      [10601, 4244],
      [4288, 4244],
      [10609, 968]
    ] (by decide +kernel)

private theorem block69090 {env : Nat → Bool}
    (prior : PrefixSat database env 69090) : PrefixSat database env 69098 :=
  Rup.checkBlock_sound prior
    [
      [10606, 968],
      [4291, 968],
      [10609, 4248],
      [10606, 4248],
      [4291, 4248],
      [10609, 4246],
      [10606, 4246],
      [4291, 4246]
    ] (by decide +kernel)

private theorem block69098 {env : Nat → Bool}
    (prior : PrefixSat database env 69098) : PrefixSat database env 69106 :=
  Rup.checkBlock_sound prior
    [
      [10615, 990],
      [10612, 990],
      [4295, 990],
      [10615, 4252],
      [10612, 4252],
      [4295, 4252],
      [10615, 4250],
      [10612, 4250]
    ] (by decide +kernel)

private theorem block69106 {env : Nat → Bool}
    (prior : PrefixSat database env 69106) : PrefixSat database env 69114 :=
  Rup.checkBlock_sound prior
    [
      [4295, 4250],
      [10624, 1494],
      [10627, 1494],
      [4300, 1494],
      [10624, 4256],
      [10627, 4256],
      [4300, 4256],
      [10624, 4254]
    ] (by decide +kernel)

private theorem block69114 {env : Nat → Bool}
    (prior : PrefixSat database env 69114) : PrefixSat database env 69122 :=
  Rup.checkBlock_sound prior
    [
      [10627, 4254],
      [4300, 4254],
      [10630, 1545],
      [10633, 1545],
      [4303, 1545],
      [10630, 4260],
      [10633, 4260],
      [4303, 4260]
    ] (by decide +kernel)

private theorem block69122 {env : Nat → Bool}
    (prior : PrefixSat database env 69122) : PrefixSat database env 69130 :=
  Rup.checkBlock_sound prior
    [
      [10630, 4258],
      [10633, 4258],
      [4303, 4258],
      [10639, 1567],
      [10636, 1567],
      [4308, 1567],
      [10639, 4262],
      [10636, 4262]
    ] (by decide +kernel)

private theorem block69130 {env : Nat → Bool}
    (prior : PrefixSat database env 69130) : PrefixSat database env 69138 :=
  Rup.checkBlock_sound prior
    [
      [4308, 4262],
      [10639, 4264],
      [10636, 4264],
      [4308, 4264],
      [10651, 1747],
      [10648, 1747],
      [4311, 1747],
      [10651, 4268]
    ] (by decide +kernel)

private theorem block69138 {env : Nat → Bool}
    (prior : PrefixSat database env 69138) : PrefixSat database env 69146 :=
  Rup.checkBlock_sound prior
    [
      [10648, 4268],
      [4311, 4268],
      [10651, 4266],
      [10648, 4266],
      [4311, 4266],
      [10658, 1798],
      [10655, 1798],
      [4315, 1798]
    ] (by decide +kernel)

private theorem block69146 {env : Nat → Bool}
    (prior : PrefixSat database env 69146) : PrefixSat database env 69154 :=
  Rup.checkBlock_sound prior
    [
      [10658, 4270],
      [10655, 4270],
      [4315, 4270],
      [10658, 4272],
      [10655, 4272],
      [4315, 4272],
      [10664, 1820],
      [10661, 1820]
    ] (by decide +kernel)

private theorem block69154 {env : Nat → Bool}
    (prior : PrefixSat database env 69154) : PrefixSat database env 69162 :=
  Rup.checkBlock_sound prior
    [
      [4319, 1820],
      [10664, 4274],
      [10661, 4274],
      [4319, 4274],
      [10664, 4276],
      [10661, 4276],
      [4319, 4276],
      [4411, 2841]
    ] (by decide +kernel)

private theorem block69162 {env : Nat → Bool}
    (prior : PrefixSat database env 69162) : PrefixSat database env 69170 :=
  Rup.checkBlock_sound prior
    [
      [4411, 26663],
      [4432, 2841],
      [4432, 26663],
      [4379, 2875],
      [4379, 1646],
      [4374, 2875],
      [4374, 1646],
      [10457, 68420]
    ] (by decide +kernel)

private theorem block69170 {env : Nat → Bool}
    (prior : PrefixSat database env 69170) : PrefixSat database env 69178 :=
  Rup.checkBlock_sound prior
    [
      [68442, 41631],
      [3415, 69075],
      [32399, 69149],
      [40953, 69147],
      [68465, 60793],
      [52321, 69149],
      [68482, 60267],
      [68491, 10582]
    ] (by decide +kernel)

private theorem block69178 {env : Nat → Bool}
    (prior : PrefixSat database env 69178) : PrefixSat database env 69186 :=
  Rup.checkBlock_sound prior
    [
      [68497, 46935],
      [58584, 69099],
      [68505, 20097],
      [4746, 69120],
      [16931, 68496],
      [68514, 68470],
      [13564, 68502],
      [30418, 69153]
    ] (by decide +kernel)

private theorem block69186 {env : Nat → Bool}
    (prior : PrefixSat database env 69186) : PrefixSat database env 69194 :=
  Rup.checkBlock_sound prior
    [
      [34030, 69128],
      [34964, 69137],
      [47061, 69090],
      [37548, 69101],
      [68527, 60915],
      [68529, 68448],
      [61822, 69174],
      [68534, 14323]
    ] (by decide +kernel)

private theorem block69194 {env : Nat → Bool}
    (prior : PrefixSat database env 69194) : PrefixSat database env 69202 :=
  Rup.checkBlock_sound prior
    [
      [68543, 52840],
      [55726, 68512],
      [68549, 10642],
      [57382, 69195],
      [68571, 46935],
      [68572, 46935],
      [68583, 61795],
      [63938, 69108]
    ] (by decide +kernel)

private theorem block69202 {env : Nat → Bool}
    (prior : PrefixSat database env 69202) : PrefixSat database env 69210 :=
  Rup.checkBlock_sound prior
    [
      [68592, 69122],
      [68593, 4253],
      [68598, 17150],
      [5406, 69134],
      [12032, 69095],
      [11316, 69128],
      [12635, 69140],
      [18476, 69145]
    ] (by decide +kernel)

private theorem block69210 {env : Nat → Bool}
    (prior : PrefixSat database env 69210) : PrefixSat database env 69218 :=
  Rup.checkBlock_sound prior
    [
      [68601, 52899],
      [20200, 69149],
      [22563, 69112],
      [22993, 69129],
      [28919, 69074],
      [34052, 69123],
      [68610, 4463],
      [47165, 69138]
    ] (by decide +kernel)

private theorem block69218 {env : Nat → Bool}
    (prior : PrefixSat database env 69218) : PrefixSat database env 69226 :=
  Rup.checkBlock_sound prior
    [
      [47166, 69093],
      [68613, 17151],
      [68614, 46833],
      [39191, 69120],
      [68624, 46933],
      [45276, 69089],
      [68634, 4302],
      [68638, 16363]
    ] (by decide +kernel)

private theorem block69226 {env : Nat → Bool}
    (prior : PrefixSat database env 69226) : PrefixSat database env 69234 :=
  Rup.checkBlock_sound prior
    [
      [68649, 1934],
      [55153, 69174],
      [68672, 46935],
      [59625, 69117],
      [58078, 69100],
      [68684, 68457],
      [61120, 69105],
      [68692, 31832]
    ] (by decide +kernel)

private theorem block69234 {env : Nat → Bool}
    (prior : PrefixSat database env 69234) : PrefixSat database env 69242 :=
  Rup.checkBlock_sound prior
    [
      [68694, 69231],
      [68695, 46935],
      [62306, 69113],
      [68704, 62098],
      [68710, 69107],
      [62925, 69075],
      [62647, 69118],
      [68713, 31196]
    ] (by decide +kernel)

private theorem block69242 {env : Nat → Bool}
    (prior : PrefixSat database env 69242) : PrefixSat database env 69250 :=
  Rup.checkBlock_sound prior
    [
      [68716, 5151],
      [68717, 63993],
      [10319, 69122],
      [29335, 69184],
      [26059, 69138],
      [26963, 69126],
      [68737, 65661],
      [68739, 46933]
    ] (by decide +kernel)

private theorem block69250 {env : Nat → Bool}
    (prior : PrefixSat database env 69250) : PrefixSat database env 69258 :=
  Rup.checkBlock_sound prior
    [
      [68756, 11222],
      [68760, 28570],
      [51816, 69078],
      [68762, 67378],
      [52778, 69141],
      [68767, 69108],
      [52578, 69184],
      [68772, 17151]
    ] (by decide +kernel)

private theorem block69258 {env : Nat → Bool}
    (prior : PrefixSat database env 69258) : PrefixSat database env 69266 :=
  Rup.checkBlock_sound prior
    [
      [68776, 55279],
      [68784, 69077],
      [68785, 31832],
      [68789, 5836],
      [68792, 31832],
      [68796, 4153],
      [68798, 18902],
      [57866, 69087]
    ] (by decide +kernel)

private theorem block69266 {env : Nat → Bool}
    (prior : PrefixSat database env 69266) : PrefixSat database env 69274 :=
  Rup.checkBlock_sound prior
    [
      [63349, 69137],
      [68815, 57555],
      [68817, 3557],
      [68818, 69120],
      [68819, 69124],
      [68823, 69107],
      [12439, 69080],
      [16507, 69137]
    ] (by decide +kernel)

private theorem block69274 {env : Nat → Bool}
    (prior : PrefixSat database env 69274) : PrefixSat database env 69282 :=
  Rup.checkBlock_sound prior
    [
      [16189, 69107],
      [17230, 69107],
      [18618, 69104],
      [17282, 69120],
      [19333, 69132],
      [19376, 69074],
      [22174, 69123],
      [29392, 69243]
    ] (by decide +kernel)

private theorem block69282 {env : Nat → Bool}
    (prior : PrefixSat database env 69282) : PrefixSat database env 69290 :=
  Rup.checkBlock_sound prior
    [
      [27007, 68735],
      [30346, 69137],
      [68829, 20922],
      [68832, 65623],
      [68837, 52899],
      [68840, 20921],
      [52105, 69074],
      [68861, 17142]
    ] (by decide +kernel)

private theorem block69290 {env : Nat → Bool}
    (prior : PrefixSat database env 69290) : PrefixSat database env 69298 :=
  Rup.checkBlock_sound prior
    [
      [68862, 69101],
      [68871, 9420],
      [55365, 69174],
      [68875, 10274],
      [68877, 17151],
      [68882, 17150],
      [60425, 69174],
      [68885, 4263]
    ] (by decide +kernel)

private theorem block69298 {env : Nat → Bool}
    (prior : PrefixSat database env 69298) : PrefixSat database env 69306 :=
  Rup.checkBlock_sound prior
    [
      [68886, 69126],
      [68887, 123],
      [68889, 61846],
      [68897, 61225],
      [68899, 61765],
      [68901, 60795],
      [68906, 63993],
      [68909, 61116]
    ] (by decide +kernel)

private theorem block69306 {env : Nat → Bool}
    (prior : PrefixSat database env 69306) : PrefixSat database env 69314 :=
  Rup.checkBlock_sound prior
    [
      [64150, 69116],
      [68914, 31832],
      [17756, 69081],
      [17391, 69098],
      [68929, 21],
      [68936, 68611],
      [68939, 10618],
      [68940, 51505]
    ] (by decide +kernel)

private theorem block69314 {env : Nat → Bool}
    (prior : PrefixSat database env 69314) : PrefixSat database env 69322 :=
  Rup.checkBlock_sound prior
    [
      [68946, 68472],
      [68957, 6877],
      [68959, 57028],
      [68965, 44346],
      [68966, 40418],
      [68968, 16192],
      [68971, 69122],
      [68972, 26780]
    ] (by decide +kernel)

private theorem block69322 {env : Nat → Bool}
    (prior : PrefixSat database env 69322) : PrefixSat database env 69330 :=
  Rup.checkBlock_sound prior
    [
      [68975, 17153],
      [68979, 33076],
      [59720, 1934],
      [68981, 3526],
      [68985, 12561],
      [68991, 69197],
      [68992, 68705],
      [68999, 64413]
    ] (by decide +kernel)

private theorem block69330 {env : Nat → Bool}
    (prior : PrefixSat database env 69330) : PrefixSat database env 69338 :=
  Rup.checkBlock_sound prior
    [
      [69001, 31832],
      [69003, 67499],
      [69006, 69132],
      [69009, 57555],
      [69011, 69126],
      [69012, 44506],
      [69014, 4189],
      [69015, 29560]
    ] (by decide +kernel)

private theorem block69338 {env : Nat → Bool}
    (prior : PrefixSat database env 69338) : PrefixSat database env 69346 :=
  Rup.checkBlock_sound prior
    [
      [69021, 31832],
      [69024, 17],
      [21581, 69125],
      [69029, 186],
      [69030, 46935],
      [69037, 10273],
      [69039, 67802],
      [69041, 67802]
    ] (by decide +kernel)

private theorem block69346 {env : Nat → Bool}
    (prior : PrefixSat database env 69346) : PrefixSat database env 69354 :=
  Rup.checkBlock_sound prior
    [
      [61796, 69123],
      [69043, 10632],
      [69044, 64140],
      [69045, 46935],
      [27721, 69071],
      [69122, 69053, 1654, 4257, 1601, 1595, 1664, 5245, 4567, 55266],
      [1652, 4647, 16635],
      [15466, 29131, 60274]
    ] (by decide +kernel)

private theorem block69354 {env : Nat → Bool}
    (prior : PrefixSat database env 69354) : PrefixSat database env 69362 :=
  Rup.checkBlock_sound prior
    [
      [2891, 16137, 69158, 454],
      [20097, 68443, 52173, 59990],
      [4241, 757, 4093, 11661, 37373, 820, 46244, 4186, 10592, 786, 376, 29328, 17139, 50539, 780, 829],
      [69083, 950, 17148, 17147, 278, 945, 69085],
      [17145, 69083, 939, 944, 69085, 17146, 278],
      [37311, 829, 62859, 3412],
      [10471, 212, 945, 69085],
      [10206, 150, 37311, 4044, 820, 16300, 16896, 780, 786, 829, 17140, 704, 9409, 264, 204, 40531, 69067]
    ] (by decide +kernel)

private theorem block69362 {env : Nat → Bool}
    (prior : PrefixSat database env 69362) : PrefixSat database env 69370 :=
  Rup.checkBlock_sound prior
    [
      [15, 10206, 2815, 838, 150, 13573, 28702, 19325, 21560, 69171, 140, 829, 41594, 16425, 264],
      [2816, 780, 62134, 69074],
      [150, 4044, 820, 37311, 10206, 69361, 15, 69362, 204, 69363, 829, 9409, 69171, 69076, 786, 68997],
      [67802, 10231, 1107, 946, 4287, 69085, 4153, 945, 68203],
      [16403, 10311, 260],
      [4251, 4253, 47667],
      [10616, 43570, 20097, 44413, 13087, 27699, 51729, 2857, 69367, 279, 48852, 66194, 68439, 69106, 4157, 339, 29126, 69238, 293, 62588, 172, 54369, 237, 43962, 2161, 1654, 68915, 176, 395, 43958, 68293, 4263, 37318, 3476, 20193, 1653, 2142, 69243],
      [3474, 2857, 293, 43962, 51557, 68950, 63262, 46202, 69127, 2123, 2862, 1652]
    ] (by decide +kernel)

private theorem block69370 {env : Nat → Bool}
    (prior : PrefixSat database env 69370) : PrefixSat database env 69378 :=
  Rup.checkBlock_sound prior
    [
      [3474, 2857, 293, 43962, 69369, 69111, 23609, 47378, 393, 38325, 1652, 2123],
      [13087, 1521, 2858, 293, 3474, 2857, 43962, 69370, 390, 69111, 23609, 47378, 393, 39106, 37318, 1652, 37180, 2123],
      [4153, 27910, 26397, 10231, 16896, 1087, 9345, 939, 60404, 61067, 10603],
      [12666, 838, 616, 69372, 496, 5792, 5951, 829, 502, 29175],
      [10599, 17148, 17147, 68441, 153, 945, 1087, 10603, 10231, 61331],
      [637, 69067, 704, 716, 829, 21506, 2816, 10231, 17321, 1087, 17130, 3054, 633],
      [17145, 10603, 10904, 939, 633, 1087, 47450, 10231],
      [69375, 216, 10471, 153, 46989]
    ] (by decide +kernel)

private theorem block69378 {env : Nat → Bool}
    (prior : PrefixSat database env 69378) : PrefixSat database env 69386 :=
  Rup.checkBlock_sound prior
    [
      [4153, 921, 8267, 1076, 1098, 30982, 10239, 847, 69374, 616, 634, 69376, 69377, 4192, 27819, 10596, 944, 945, 46931, 14815, 1087, 10600, 15, 30799],
      [11554, 838, 616, 64518, 5951, 631, 10590, 46244, 47009, 14737, 829],
      [13809, 33597, 2142, 18829, 1653],
      [40186, 297, 64236, 62786, 637, 69380, 616, 64518, 69379, 4093, 376, 148, 820, 12419],
      [288, 12073, 19112, 28121, 13087, 279, 37547, 35975, 388, 274, 29126, 293, 2859, 68435, 39117, 105, 339, 41, 53422, 10623, 69094, 47428, 12161, 393, 47378, 4192, 2161, 4265, 1652, 944, 1654, 26458, 2123, 1086, 69371, 4161, 10239, 291, 69381, 4375, 11014, 6460, 1653, 2142, 2906, 1893, 20232, 9687, 522],
      [288, 12073, 279, 69382, 17155, 4207, 169],
      [279, 68580],
      [176, 23694, 12440, 69120, 68475, 294, 37138, 19345, 2123]
    ] (by decide +kernel)

private theorem block69386 {env : Nat → Bool}
    (prior : PrefixSat database env 69386) : PrefixSat database env 69394 :=
  Rup.checkBlock_sound prior
    [
      [13087, 393, 513, 503, 3474, 2857, 4580, 41631, 17167, 2142, 2888, 1653, 69385, 466, 40186, 291, 64120, 294, 18829, 4163, 12538, 1652, 2123, 23805, 20701, 1904, 62784, 33088, 637],
      [393, 3474, 2857, 40186, 291, 64120, 294, 17499, 4163, 11014, 1653, 2142, 4103, 54508, 1893, 33088, 522],
      [13087, 23694, 51557, 4257, 4580, 69385],
      [15394, 69053, 174],
      [163, 288, 13087, 25548, 286, 4153, 21114, 1086, 10239, 40186, 513, 17167, 2888, 41631, 2142, 1653, 503, 393, 4163, 18829, 12538, 1652, 2123, 23805, 20701, 23372, 16897, 1904, 33088, 356, 10302, 23418, 637, 621, 39351, 62784, 10231, 12344, 1097],
      [163, 288, 13087, 25548, 286, 4153, 21114, 1086, 10239, 34, 44, 4257, 15865, 69104, 4580, 4567, 433, 278, 20667, 10236, 69390, 10610, 1023, 1098, 1087, 21129, 12344, 68408, 10231, 466, 69364, 150, 68099, 26027],
      [1109, 29774],
      [9910, 10235, 34, 13087, 288, 44, 4257, 15865, 69104, 513, 41631, 2142, 1653, 433, 17145, 25548, 503, 278, 2761, 163, 286, 4153, 69391, 4287, 940, 1097, 10231, 837, 69392, 1023, 10610, 393, 6056, 4163, 18829, 10236, 12538, 1108, 1652, 53317, 946, 2123, 153, 17147, 23805, 5573, 616]
    ] (by decide +kernel)

private theorem block69394 {env : Nat → Bool}
    (prior : PrefixSat database env 69394) : PrefixSat database env 69402 :=
  Rup.checkBlock_sound prior
    [
      [837, 46395, 5573, 535],
      [10611, 6056, 10236, 1098, 17145, 278, 2761, 68750, 153, 69394, 10231, 1087, 69358, 939, 16191, 69088],
      [4153, 8267, 68441, 154, 430, 1076, 466, 58877, 39123, 10239, 41991, 829],
      [29045, 288, 13087, 25548, 234, 69053, 5245, 13605, 20109, 2861, 1651, 2104, 393, 294, 4163, 4257, 4567, 2761, 503, 153, 69394, 10231, 1087, 10205, 513, 441, 69388, 4580, 69396, 24, 25569, 63176, 29479, 5109, 2123, 556, 1076, 1652, 10239, 2862, 847, 10637, 4216, 36868, 17168, 17912, 21725, 50596, 2889, 633, 616, 1915, 17129, 29630, 9328, 711, 637, 636, 10578],
      [17165, 2887, 1894, 2896, 50977, 69396, 25569, 521, 522, 446, 69145],
      [288, 2761, 503, 153, 69394, 10231, 1087, 10205, 16339, 29045, 2161, 13087, 513, 25548, 234, 393, 4257, 69053, 5245, 13605, 4567, 1654, 176, 294, 282, 10616, 69397, 16046, 2862, 1652, 2123, 69398, 69120, 38325],
      [13087, 4257, 59065, 4567, 4157, 282, 10616],
      [69400, 336, 38347, 68536, 4157, 282, 10616]
    ] (by decide +kernel)

private theorem block69402 {env : Nat → Bool}
    (prior : PrefixSat database env 69402) : PrefixSat database env 69410 :=
  Rup.checkBlock_sound prior
    [
      [2912, 1781, 4567, 466, 4310, 26387, 69142, 1780, 52801, 1926, 10617, 20707, 56971, 641, 5042, 5113, 550, 62924],
      [13087, 4567, 287, 46064, 4251, 10616, 56970, 513, 4580, 10647, 2878, 2085, 2761, 847, 475, 153, 21114, 503, 37849, 2104, 1651, 2861, 1571, 4265, 69402, 516, 616, 6890, 10725, 4093, 56971, 56209, 10617, 4241, 4239, 501, 502, 11286],
      [21114, 4243, 278, 12123, 287, 10725, 54237, 56970, 10616, 4157, 63146, 433, 69358, 69397],
      [21114, 513, 13087, 288, 45, 4257, 4580, 37849, 4567, 287, 23072, 46064, 5245, 22585, 62836, 278, 29479, 4153, 5109, 12123, 4243, 1075, 514, 64236, 10238, 4249, 5113, 56971, 69404, 286, 516, 506, 8914, 4157, 10617, 21725, 68586, 41027, 53899, 386, 12929, 633, 1915, 1076, 69358, 26648, 20706, 10239, 637, 661, 838, 12407],
      [4567, 41027, 1915, 2895, 2891, 12731, 10716, 69156, 21725, 68586, 560, 52801, 36868, 4249, 10616, 972, 56970, 56971, 4198, 10617, 163],
      [17167, 2888, 1905, 2896, 2910, 226, 69406, 301, 586, 17168, 2889, 1780, 1915, 16172, 64466, 20632],
      [288, 14488, 13087, 45, 5245, 46352, 1651, 2104, 4257, 4580, 2761, 503, 23072, 330, 69394, 10231, 4567, 287, 16024, 22585, 46064, 513, 10273, 30420, 37849, 2123, 1652, 2862, 60093, 4216, 356, 69407, 69405, 1087, 1023, 46334, 289, 46474, 54507, 53899, 291, 4157],
      [17145, 17147, 29300]
    ] (by decide +kernel)

private theorem block69410 {env : Nat → Bool}
    (prior : PrefixSat database env 69410) : PrefixSat database env 69418 :=
  Rup.checkBlock_sound prior
    [
      [69089, 10610, 56971, 4249, 16448],
      [2906, 2142, 1653, 2863, 4163, 10638, 10637, 2862, 1652, 2123, 23805, 1904, 586, 20706],
      [513, 288, 13087, 45, 22585, 438, 17167, 2888, 23072, 5245, 14488, 46352, 69408, 1651, 27031, 2104, 245, 68822, 10649, 69411, 484, 7064, 4165, 36805],
      [68584, 1915, 586, 20706],
      [46064, 4251, 10616, 56970, 438, 13087, 245, 69413, 2104, 1651, 2861, 4528, 12054, 52801, 69136, 10617, 443, 56971, 4198, 66321],
      [288, 14488, 2878, 2085, 2912, 13087, 45, 22585, 438, 23072, 384, 4257, 4567, 5245, 513, 222, 69412, 294, 31295, 10647, 2889, 1781, 69414, 27031, 22579, 5836, 4383, 48611, 1926, 2104, 1751, 2895, 20725, 1651, 64466, 2861, 586, 1571, 26387, 4265, 4529],
      [22579, 50977, 16046, 2123, 2862, 1652],
      [17167, 2888, 19345, 1904, 586, 20706]
    ] (by decide +kernel)

private theorem block69418 {env : Nat → Bool}
    (prior : PrefixSat database env 69418) : PrefixSat database env 69426 :=
  Rup.checkBlock_sound prior
    [
      [13087, 513, 288, 14488, 46, 45, 4257, 5245, 22585, 1498, 4567, 109, 438, 1521, 69415, 15346, 1651, 2104, 2910, 69416, 69417, 2123, 1652, 2862, 16046, 31295, 10647, 61351, 26051, 2889, 69133, 1751, 1915, 65345, 47722],
      [11901, 2861, 13087, 234, 438, 4257, 69053, 5245, 1498, 4567, 1651, 176, 1521, 2104, 2910, 69416, 69417, 2123, 1652, 2862, 10452, 16046, 109, 31295, 10647, 61351, 26051, 2889, 69133, 1751, 1915, 65345, 47722],
      [61501, 20706, 586],
      [69420, 1915, 2889, 13203, 10647, 304],
      [69417, 2123, 11901, 2861, 1651, 1652, 2104, 2862, 16046, 69421],
      [2889, 13203, 10647, 304],
      [10452, 4959, 182, 69127],
      [3473, 16046, 11901, 37010, 1594, 69424, 40095, 46, 45, 38814, 14291, 60016, 40983, 4257, 12561, 6846, 294, 53794, 4251, 293, 56999, 57001, 296, 345, 69133, 4155, 346]
    ] (by decide +kernel)

private theorem block69426 {env : Nat → Bool}
    (prior : PrefixSat database env 69426) : PrefixSat database env 69434 :=
  Rup.checkBlock_sound prior
    [
      [16046, 60016, 294, 14291, 5890, 38814, 12561, 6846, 40095, 173, 2805, 69425, 3557, 1641, 57001, 44816, 296, 29045, 64334, 69133, 69127, 2104, 238, 56838, 64599, 46426, 1915, 17185],
      [16046, 69133, 64334, 352, 64599, 17185, 1915],
      [69285, 5230],
      [17161, 1769, 446, 12379, 438, 2892, 294, 173, 4201, 56970, 48689, 4310, 65445, 4028, 61263, 1774, 451, 518, 528, 4222, 17162, 69084, 29479, 4169, 18799, 16810, 56734, 69160, 1076, 69094, 10610, 69092, 10239, 10449, 603, 4249, 4155, 56971, 10235, 476, 10617, 1109, 68411, 68409],
      [446, 2896, 294, 173, 4201, 56970, 2889, 69429, 35938, 10644, 17162, 396, 1774, 24036, 68413, 528, 4155, 56734, 10610],
      [3557, 14488, 40095, 60016, 53794, 293, 37010, 1641, 38814, 12561, 14291, 6846, 16046, 48690, 5890, 17161, 26868, 294, 173, 64495, 48689, 4201, 2104, 56970, 2910, 69427, 1770, 27678, 62834, 1905, 2896, 69428, 438, 69430, 1915, 55834, 10783, 9687, 69354, 61924, 522, 24036, 19094, 10610, 56978, 1780, 396, 4249, 4155, 10449, 283, 603, 69092, 68412, 10235, 69084, 29479, 56971, 1109, 1076, 10617, 68415, 68411, 10239, 68409],
      [29479, 1076, 10239, 2822, 69071, 51745, 10236, 62819, 4153, 4243, 655, 639, 64642, 4180, 27647, 10592, 780, 497, 4241, 829, 57796],
      [1109, 69071, 17145, 69392, 69432, 4287, 69358, 69085, 4153, 4243, 1087, 951, 655, 639, 10231, 4180, 24203, 780]
    ] (by decide +kernel)

private theorem block69434 {env : Nat → Bool}
    (prior : PrefixSat database env 69434) : PrefixSat database env 69442 :=
  Rup.checkBlock_sound prior
    [
      [38814, 12561, 9687, 522, 60016, 53794, 405, 69354, 10783, 55834, 2895, 16046, 14291, 5890, 17161, 2910, 1770, 40095, 26868, 294, 17644, 56969, 173, 4251, 6846, 3473, 2858, 69431, 438, 446, 61924, 168, 291, 69149, 4314, 19094, 58532, 4155, 10611, 64466, 53899, 10610, 4292, 16156, 626, 56970, 10449, 643, 29479, 10616, 10235, 69071, 1076, 1109, 10239, 69433, 43463, 221, 63157, 17141, 4243, 28153, 774, 62867],
      [60016, 53794, 26868, 40095, 38814, 173, 16046, 294, 4251, 14291, 5890, 12561, 6846, 9687, 405, 69434, 57001, 56999, 69426, 291, 17162, 4155, 41448, 443],
      [60016, 38814, 110, 26868, 40095, 173, 16046, 294, 4251, 12561, 14291, 6846, 57001, 56999, 69426, 64658, 291, 69435, 4155, 1915, 3584, 36142],
      [29479, 1076, 10239, 29045, 43463, 221, 63157, 425, 4183, 4243, 28153, 2815, 62867],
      [4153, 10602, 21114, 21129, 4287, 639, 1087, 57791, 10231],
      [12344, 62867],
      [4180, 2815, 838, 715, 10573, 17134, 709, 632, 829, 16425],
      [4180, 2815, 838, 650, 636, 4093, 4101, 4237, 69062, 820, 4235, 781, 69440, 663, 366, 413, 17148, 16896]
    ] (by decide +kernel)

private theorem block69442 {env : Nat → Bool}
    (prior : PrefixSat database env 69442) : PrefixSat database env 69450 :=
  Rup.checkBlock_sound prior
    [
      [639, 4180, 69441, 51743, 10596, 1087, 663, 10231, 68372],
      [38814, 16046, 14291, 60016, 5890, 27678, 53794, 40095, 26868, 294, 17644, 56969, 173, 4251, 12561, 6846, 3557, 2858, 69431, 293, 438, 446, 168, 296, 291, 37010, 48690, 17162, 58532, 4155, 1641, 62834, 53899, 29045, 2104, 1905, 41448, 69435, 2896, 2892, 12379, 451, 1915, 36142, 1774, 3896, 24036, 518, 528, 34771, 47153, 18512, 69084, 29479, 4169, 56734, 69159, 69160, 1076, 10611, 10610, 4292, 1847, 626, 10239, 56970, 10449, 69149, 10616, 10235, 1109, 69437, 17145, 69433, 69392, 2758, 69438, 655, 10945, 10236, 1098, 950, 69442, 4243, 37961, 69439, 504, 45685],
      [26868, 40095, 38814, 173, 16046, 60016, 294, 4251, 12561, 14291, 6846, 3557, 69443, 57001, 56999, 64658, 69436, 291, 2104, 4155, 1641, 345, 37010],
      [61764, 1662, 1663, 2124, 37010, 20097, 55279],
      [4257, 4568, 2880, 61759, 2882, 1662, 23459, 41582, 2861, 12338, 15346, 46352, 4306, 46351, 46389],
      [69180, 4247, 167],
      [4568, 1663, 2862, 39554, 291, 63645, 4306, 69127, 69130, 391, 66321, 2861, 17155, 345, 1673, 1522, 10625],
      [61764, 994, 2831, 4257, 69446, 2124, 20097, 2832, 12261, 1017, 11800, 10616, 10613, 972, 69447, 69448, 12338, 1673, 23459, 170, 41582, 19319, 67930, 96]
    ] (by decide +kernel)

private theorem block69450 {env : Nat → Bool}
    (prior : PrefixSat database env 69450) : PrefixSat database env 69458 :=
  Rup.checkBlock_sound prior
    [
      [20097, 2832, 10613, 11800, 994, 1017, 2831, 15477, 22571, 66321, 67930],
      [3155, 29132, 290, 1527, 10623],
      [1498, 69107, 37152, 345],
      [61764, 12338, 1673, 994, 20097, 1017, 972, 2832, 10616, 69447, 69450, 17155, 1522, 10613, 11800, 2831, 18773, 1663, 2862, 37010, 10452, 69449, 69451, 67930, 66321, 69452, 1527, 10623, 36849, 4255, 10625, 345, 30332, 69130],
      [12338, 994, 20097, 1017, 972, 2832, 10616, 69447, 69450, 10613, 11800, 12261, 61764, 2831, 17155, 69453, 2858, 69445, 12558, 55279, 1653, 2859, 13491, 63331, 2867, 10623, 10675, 225, 66319, 1600, 69081, 281, 69128, 11275, 474, 392, 67930, 17150, 4304, 96, 4259, 40478, 4428, 1096, 950, 945, 17152, 69082, 59072],
      [20097, 2832, 10613, 994, 1017, 972, 10616, 69447, 66321, 11800, 12558, 2778, 12261, 162, 2831, 10449, 474, 4429, 61366, 4245, 281, 17152, 37038, 16155],
      [10634, 1606, 1600, 4304, 68422, 287],
      [69454, 12338, 994, 20097, 1017, 972, 2832, 10616, 69447, 69450, 12261, 3474, 2857, 61764, 1643, 69445, 55279, 340, 334, 10565, 4259, 69456, 69125, 69128, 69455, 22568, 1653, 2867, 63331, 4304, 3373, 287]
    ] (by decide +kernel)

private theorem block69458 {env : Nat → Bool}
    (prior : PrefixSat database env 69458) : PrefixSat database env 69466 :=
  Rup.checkBlock_sound prior
    [
      [51018, 1653, 2867, 37010, 63331, 1663, 13605, 234, 4259, 4304, 36518, 287],
      [69107, 4567, 1521, 4255, 4207, 36849],
      [2912, 4306, 69125, 69131, 183, 29994, 4906, 1522, 1776, 4207, 300, 399, 30295, 4312, 69139, 6588, 58890, 1775, 1926],
      [10452, 3474, 1517, 58849, 483, 69460, 234, 1594, 69123],
      [12261, 2832, 10616, 10613, 69458, 51018, 1653, 994, 1017, 66321, 3474, 12338, 1673, 1517, 11800, 345, 69459, 1663, 61859, 69461, 69124, 63190, 234, 36849, 4257, 4207, 10625, 1522],
      [69128, 2862, 1594, 69130, 4959],
      [69454, 994, 20097, 1017, 972, 2832, 10616, 69447, 69450, 10613, 61764, 69457, 51018, 1653, 69462, 69128, 1600, 69463, 1663, 13605, 69459, 234, 17240, 69124],
      [972, 69447, 67930, 63645, 3155, 281, 12468, 51743, 67861, 1085, 220, 67845, 4430, 67846]
    ] (by decide +kernel)

private theorem block69466 {env : Nat → Bool}
    (prior : PrefixSat database env 69466) : PrefixSat database env 69474 :=
  Rup.checkBlock_sound prior
    [
      [234, 31288, 69123],
      [68750, 29673, 1096, 4428],
      [4239, 21438, 422, 945, 10582, 38066, 1096, 828, 4428, 4900, 2820, 69073, 775],
      [972, 69447, 69465, 66321, 162, 96, 59072, 60089, 4245, 281, 50563, 1074, 4433, 17149, 4425, 2849, 60350, 4429, 1107, 538, 69082, 29300, 951, 1085, 4430, 6887, 69467, 329, 17400, 69468, 16619, 10585, 12666, 3408, 828, 4900, 69076, 4282, 422, 45583, 4180],
      [6887, 2821, 329, 17400, 4239, 422, 63716, 10582, 4900, 69073, 775, 781, 819, 17138, 4093, 371],
      [972, 69447, 69465, 66321, 162, 96, 4425, 2849, 60350, 59072, 538, 4429, 2801, 60089, 1107, 4245, 281, 50563, 1074, 4433, 69469, 216, 278, 17150, 944, 1085, 4430, 69470, 68750, 48719, 1096, 4428],
      [12063, 2801, 48719, 1107, 4429, 3135, 28379, 46729, 69072, 3417],
      [2826, 4147, 5709, 41101, 46729, 35801, 139, 703, 69069]
    ] (by decide +kernel)

private theorem block69474 {env : Nat → Bool}
    (prior : PrefixSat database env 69474) : PrefixSat database env 69482 :=
  Rup.checkBlock_sound prior
    [
      [994, 2831, 20097, 12261, 2832, 10613, 1017, 11800, 10616, 69465, 972, 69447, 66321, 278, 4350, 1096, 4428, 69472, 3474, 40478, 69123, 2865, 1673, 1517, 69450, 283, 51018, 1653, 69473, 4429, 1107, 4351, 2801, 44921, 5814, 827, 419, 40474, 3391, 69459, 590, 1663, 61806, 9420, 31288, 69124, 58849],
      [3474, 69123, 2865, 1673, 1517, 11800, 2832, 10613, 283, 13605, 1663, 2866, 69124, 12440, 10626, 26073, 17240],
      [69123, 2866, 31288, 10634, 51772, 69124, 392, 4259, 4255, 4207, 345, 1522, 10625],
      [994, 20097, 1017, 972, 2832, 10616, 69447, 69450, 11800, 10613, 283, 51018, 1653, 2867, 278, 2831, 12261, 69471, 69465, 66321, 281, 4350, 1096, 4428, 40478, 69123, 2865, 1673, 69472, 69474, 69475, 397, 69476, 1663, 18773, 69459, 282, 17240, 2801, 4304, 69124, 5045, 16154, 4351, 4259, 4161, 1600, 382, 1107, 345, 534, 17272, 4255, 4429, 4263, 69129, 1498, 4147, 28867, 41101, 46729, 638, 600, 68667, 640, 624, 703, 4956, 300, 4167, 69063, 1926, 23476, 69141, 1802, 1780, 1906, 1848, 40442, 10660, 4275, 13620, 527, 1916, 30071],
      [994, 2831, 20097, 12261, 1017, 11800, 2832, 10616, 10613, 69471, 972, 69447, 69465, 66321, 162, 278, 69477, 4245, 921, 60089, 55110],
      [17147, 4425, 1118, 60089, 12024, 10600, 4429, 945, 1107, 1096, 51736, 4428, 17169],
      [2832, 10613, 10616, 11800, 12261, 18773, 69459, 282],
      [61764, 2866, 1663, 2859, 43182, 6855, 517, 507, 282, 35409, 41577, 4568, 10623, 69075, 1600, 44194, 577, 62999, 69129, 4263, 4163, 10650, 4267, 30071, 560, 528, 4312, 1916, 4169, 526, 2892, 10663]
    ] (by decide +kernel)

private theorem block69482 {env : Nat → Bool}
    (prior : PrefixSat database env 69482) : PrefixSat database env 69490 :=
  Rup.checkBlock_sound prior
    [
      [10650, 30071, 560, 528, 1916, 35295],
      [20097, 2832, 10613, 994, 2831, 12261, 1017, 11800, 10616, 69465, 972, 69447, 66321, 61764, 69464, 69478, 2778, 69471, 162, 69479, 4245, 281, 10599, 950, 1096, 4428, 40478, 2820, 69450, 9505, 55110, 6855, 12063, 43182, 4429, 215, 370, 51647, 1107, 818, 951, 703, 2810, 3081, 56863, 42059, 69066, 69069, 10573, 17133, 52747, 2866, 503, 530, 590, 1663, 61277, 397, 630, 69480, 69481, 68422, 60267, 4567, 25986, 69113, 1600, 10635, 44194, 577, 1521, 69129, 17272, 4263, 17155, 624, 640, 23476, 637, 35478, 1906, 4271, 1802, 1848, 10660, 69482, 587, 69157, 4169, 526, 641, 643, 13632],
      [528, 643, 66249, 4222],
      [4169, 10662, 4320, 642, 641, 17164],
      [502, 69456, 4304, 4370, 1571, 69129, 61256, 60267, 341, 17272, 4263, 600, 6856, 6877, 46979, 624, 640, 23476, 65250, 397, 35478, 1906, 2893, 69484, 69485, 587, 560, 10650],
      [61764, 11800, 10449, 22574, 1663, 2859, 3135, 28379, 2832, 10613, 46729, 3417, 69078, 69072, 2810, 10573, 5709, 2819, 12603, 4147, 994, 1017, 66321, 10616, 12261, 3474, 2857, 1643, 69486, 17155, 4568, 10623, 13491, 2858, 1521, 36849, 577, 397, 630, 1653, 69113, 69141, 17161, 62999, 63357, 44194, 1768, 14090, 4263, 4163, 1906, 10650, 65250, 69484, 640, 2893, 560, 69485],
      [994, 2831, 20097, 12261, 1017, 11800, 2832, 10616, 10613, 69465, 69464, 69471, 972, 69447, 66321, 162, 69450, 4425, 1118, 61764, 69478, 2778, 69479, 4245, 281, 10599, 950, 1096, 4428, 40478, 37039, 69483, 69082, 4353, 951, 1107, 4429, 2819, 3135, 5709, 28379, 10449, 46729, 2815, 3400, 370, 703, 4093, 3417, 16061, 12603, 69069, 69078, 503, 22572, 22574, 1663, 69487, 51018, 18773, 1653, 502, 63357],
      [10305, 11732, 502, 503, 63357]
    ] (by decide +kernel)

private theorem block69490 {env : Nat → Bool}
    (prior : PrefixSat database env 69490) : PrefixSat database env 69498 :=
  Rup.checkBlock_sound prior
    [
      [433, 4255, 1498, 18773, 13605, 15865, 1521, 234, 4304, 4207, 4161, 505],
      [2866, 10634, 69123, 4161, 69476, 59947],
      [1498, 505, 10623, 35195, 1527, 10625, 1673, 61116, 59947, 2861, 69117, 10274, 345],
      [2866, 10634, 69491, 234, 69492, 69120, 9420, 4261, 69121, 2865, 345, 392, 1673, 28725],
      [4210, 35195, 23459, 10623, 1673, 505, 2865, 69120],
      [2866, 10634, 69120, 9420, 4261, 2865, 345, 1673, 4928],
      [51018, 1653, 2867, 11800, 433, 4255, 2832, 10613, 10616, 69490, 1663, 69493, 4210, 69494, 69495, 505, 4207, 35194, 1522, 10626, 67593, 17240],
      [1673, 67593, 2861, 2865, 29483, 69123, 438, 10274, 68779, 53202, 10623, 574]
    ] (by decide +kernel)

private theorem block69498 {env : Nat → Bool}
    (prior : PrefixSat database env 69498) : PrefixSat database env 69506 :=
  Rup.checkBlock_sound prior
    [
      [2866, 13605, 4210, 69495, 35195, 69497, 4928, 23459, 287, 4302, 61871, 69118, 1594, 345, 48, 69129],
      [17151, 945, 2801, 69082, 950, 278, 17152],
      [281, 4255, 162, 69498, 69491, 40478, 234, 4428, 1096, 69499, 507, 469, 10625, 10623, 35195],
      [69141, 1780, 17162, 17164, 20721, 23158, 33243, 66249, 1775, 1916, 5098, 57210],
      [23476, 1906, 2895, 1848, 1926, 69501, 641, 665, 10663, 69155, 4275, 1847, 527, 1916, 30071],
      [994, 2831, 2758, 2814, 45090, 4429, 1107, 20097, 1017, 972, 2832, 10616, 69447, 69450, 51018, 1653, 2867, 11800, 433, 4255, 1498, 12261, 10613, 69471, 69465, 66321, 162, 281, 329, 69496, 12666, 69500, 1663, 69480, 18773, 13605, 69459, 15865, 1521, 69499, 234, 397, 4304, 5045, 4207, 2844, 1096, 69124, 4259, 4161, 515, 4430, 4428, 1600, 345, 2820, 13252, 818, 17272, 4263, 69129, 2816, 577, 2810, 624, 17133, 828, 539, 20600, 503, 17152, 17144, 951, 69502, 69082, 1802, 638, 4167],
      [2758, 994, 2831, 20097, 12261, 1017, 11800, 2832, 10616, 10613, 69471, 972, 69447, 69465, 66321, 162, 69503, 4245, 60089, 21114, 16596, 18771, 1085, 4428, 10446, 4430, 1096, 774, 29501, 47087, 64533, 62261, 278],
      [62261, 37038, 278]
    ] (by decide +kernel)

private theorem block69506 {env : Nat → Bool}
    (prior : PrefixSat database env 69506) : PrefixSat database env 69514 :=
  Rup.checkBlock_sound prior
    [
      [10905, 4245, 921, 60089, 21114, 1085, 4430, 2821, 69505, 29560, 68452, 62496, 13, 270, 19524, 4345, 29120, 819],
      [994, 2831, 69504, 10905, 4428, 1096, 20097, 11800, 433, 4255, 1498, 12261, 1017, 2832, 10616, 10613, 69471, 972, 69447, 69465, 66321, 162, 69450, 69506, 281, 329, 69496, 50563, 69499, 1074, 69480, 4433, 1663, 69498, 69491, 430, 234, 469, 535, 69075, 10623, 4093, 35195, 1527, 820, 10625, 1673, 786, 3577, 17140, 539],
      [69507, 994, 2831, 69504, 10905, 4428, 1096, 20097, 11800, 433, 12261, 1017, 2832, 10616, 10613, 69471, 972, 69447, 69465, 66321, 162, 69450, 281, 329, 69496, 50563, 69499, 1074, 69480, 4433, 1663, 37311, 69498, 10589, 69491, 4151, 430],
      [994, 2831, 20097, 12261, 1017, 11800, 2832, 10616, 10613, 69471, 972, 69447, 69465, 66321, 162, 69504, 10905, 69507, 69508, 4245, 921, 60089, 21114, 69505, 1085, 4430, 26024, 17468, 62496, 21531, 270, 17140],
      [4245, 921, 60089, 21114, 16596, 69505, 1085, 4430, 29560, 68452, 62496, 272, 12644],
      [20097, 994, 1017, 972, 2832, 10616, 69447, 69450, 12261, 11800, 10613, 2831, 69465, 66321, 162, 69510, 281, 329, 4282, 7440, 4428, 1096, 69499, 69480, 1663, 50563, 1074, 4433, 37311, 69073, 69076, 19523, 430, 4430, 69491, 1085, 69475, 28633],
      [994, 2831, 20097, 12261, 1017, 11800, 2832, 10616, 10613, 69471, 972, 69447, 69465, 66321, 162, 69450, 69509, 69510, 281, 329, 69496, 50563, 4282, 10585, 1074, 7440, 4433, 4428, 17646, 1096, 4284, 69499, 69480, 1663, 69511, 18771, 69076, 4239, 4151, 775, 829, 62757, 21156, 4430, 535, 1085, 69491, 28633, 69475],
      [4282, 2821, 20097, 2832, 10613, 11800, 12261, 994, 2831, 270, 5236, 12666, 4428, 828, 1096, 45575, 69499, 4180, 37038, 18771, 781, 26656]
    ] (by decide +kernel)

private theorem block69514 {env : Nat → Bool}
    (prior : PrefixSat database env 69514) : PrefixSat database env 69522 :=
  Rup.checkBlock_sound prior
    [
      [2983, 45090, 4429, 994, 2831, 20097, 12558, 28633, 1085, 4430, 11800, 2778, 2832, 10613, 12261, 69513, 61335, 69499, 16155, 1096, 17152, 4428, 9553],
      [994, 2831, 20097, 12558, 28633, 1085, 4430, 2758, 774, 828, 2832, 10616, 329, 2983, 45090, 4429, 11800, 433, 12261, 10613, 162, 69499, 16155, 1096, 17152, 4428, 13252, 69050, 818, 7440, 703, 2810, 56863, 69066, 10573, 2866, 495, 1663, 6877, 2859, 10565, 1653, 10623, 35723, 69489],
      [2758, 20097, 11800, 417, 994, 2831, 12558, 28633, 1085, 4430, 2832, 10616, 329, 2778, 433, 12261, 69072, 774, 828, 45575, 69515, 37038, 507, 18771, 17468, 4239, 20048, 29058, 4180, 819, 22583, 56863, 495, 2866, 25986, 1663],
      [2897, 2934, 4228, 10659, 10656, 2896, 1853, 1916, 69156, 69155, 1769, 41031, 526],
      [69141, 2934, 1769, 1774, 23362, 69142, 3338, 35569, 643],
      [417, 329, 270, 12666, 828, 45575, 281, 433, 61764, 37038, 507, 20922, 52747, 47246, 68422, 60267, 69113, 819, 703, 2810, 4093, 56863, 69066, 69069, 10573, 17133, 535, 2866, 1600, 22572, 590, 10635, 1663, 1571, 17272, 4304, 4263, 69129, 619, 61277, 1521, 624, 244, 630, 17155, 23476, 637, 1906, 4271, 1802, 1848, 69518, 1916, 14258, 46924, 528, 526, 47133],
      [69140, 2892, 397, 630, 65822, 62999, 47133, 4312, 560, 528, 4267, 14258, 35569, 4231, 17164, 312],
      [22568, 13491, 1653, 69489]
    ] (by decide +kernel)

private theorem block69522 {env : Nat → Bool}
    (prior : PrefixSat database env 69522) : PrefixSat database env 69530 :=
  Rup.checkBlock_sound prior
    [
      [69520, 577, 550, 25986],
      [1600, 69456, 41577],
      [2859, 17155, 10623, 1521, 69113, 69484, 69501, 35569],
      [624, 61764, 590, 69521, 630, 397, 2892, 69522, 526, 22016, 1926, 69524, 69489, 1653, 68422, 6877, 69484, 69501, 35569],
      [61764, 590, 69521, 630, 69141, 397, 17161, 624, 23476, 1906, 2893, 69525, 1916, 1769, 1774, 30071, 23362, 69142, 3338, 17163, 587, 641, 643, 46987, 10665, 312],
      [590, 1571, 4263, 69129, 69526, 17272],
      [69488, 20097, 2832, 10616, 329, 2983, 45090, 4429, 994, 2831, 61764, 16510, 15327, 12261, 1017, 11800, 10613, 69465, 69464, 69512, 12558, 69471, 972, 69447, 281, 28633, 1085, 4430, 66321, 2778, 55279, 433, 162, 69450, 3474, 2857, 1643, 417, 69514, 69516, 270, 12666, 828, 45575, 69519, 69499, 16155, 69515, 1096, 17152, 10446, 69078, 4428, 430, 2820, 818, 4259, 2816, 703, 2810, 56863, 17144, 69066, 10573, 17133, 2866, 590, 1663, 69523, 1571, 69129, 600, 69527, 4163, 4370, 10635, 502, 53828, 61256],
      [2867, 60267, 41577, 282]
    ] (by decide +kernel)

private theorem blocks68762 {env : Nat → Bool}
    (prior : PrefixSat database env 68762) : PrefixSat database env 69018 :=
  block69010 (block69002 (block68994 (block68986 (block68978 (block68970 (block68962 (block68954 (block68946 (block68938 (block68930 (block68922 (block68914 (block68906 (block68898 (block68890 (block68882 (block68874 (block68866 (block68858 (block68850 (block68842 (block68834 (block68826 (block68818 (block68810 (block68802 (block68794 (block68786 (block68778 (block68770 (block68762 (prior))))))))))))))))))))))))))))))))

private theorem blocks69018 {env : Nat → Bool}
    (prior : PrefixSat database env 69018) : PrefixSat database env 69274 :=
  block69266 (block69258 (block69250 (block69242 (block69234 (block69226 (block69218 (block69210 (block69202 (block69194 (block69186 (block69178 (block69170 (block69162 (block69154 (block69146 (block69138 (block69130 (block69122 (block69114 (block69106 (block69098 (block69090 (block69082 (block69074 (block69066 (block69058 (block69050 (block69042 (block69034 (block69026 (block69018 (prior))))))))))))))))))))))))))))))))

private theorem blocks69274 {env : Nat → Bool}
    (prior : PrefixSat database env 69274) : PrefixSat database env 69530 :=
  block69522 (block69514 (block69506 (block69498 (block69490 (block69482 (block69474 (block69466 (block69458 (block69450 (block69442 (block69434 (block69426 (block69418 (block69410 (block69402 (block69394 (block69386 (block69378 (block69370 (block69362 (block69354 (block69346 (block69338 (block69330 (block69322 (block69314 (block69306 (block69298 (block69290 (block69282 (block69274 (prior))))))))))))))))))))))))))))))))

theorem through69530 {env : Nat → Bool}
    (pref : PrefixSat database env 68762) : PrefixSat database env 69530 := by
  have pref1 := blocks68762 pref
  have pref2 := blocks69018 pref1
  have pref3 := blocks69274 pref2
  exact pref3

end Erdos142Kernel.Wave4R75B48
