module

public import Wave4R75B48Database

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave4R75B48

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

private theorem block99482 {env : Nat → Bool}
    (prior : PrefixSat database env 99482) : PrefixSat database env 99490 :=
  Rup.checkBlock_sound prior
    [
      [96494, 79737],
      [96920, 69081],
      [97354, 88615],
      [98617, 68507],
      [17102, 87159],
      [29437, 72562],
      [23894, 72556],
      [47404, 77184]
    ] (by decide +kernel)

private theorem block99490 {env : Nat → Bool}
    (prior : PrefixSat database env 99490) : PrefixSat database env 99498 :=
  Rup.checkBlock_sound prior
    [
      [28189, 83773],
      [47405, 89313],
      [34486, 81966],
      [33443, 77414],
      [34919, 80742],
      [47426, 73956],
      [47429, 72017],
      [37790, 80669]
    ] (by decide +kernel)

private theorem block99498 {env : Nat → Bool}
    (prior : PrefixSat database env 99498) : PrefixSat database env 99506 :=
  Rup.checkBlock_sound prior
    [
      [35866, 90777],
      [47435, 77414],
      [69332, 69126],
      [47533, 71692],
      [45985, 44573],
      [45501, 82642],
      [44347, 99025],
      [44505, 87801]
    ] (by decide +kernel)

private theorem block99506 {env : Nat → Bool}
    (prior : PrefixSat database env 99506) : PrefixSat database env 99514 :=
  Rup.checkBlock_sound prior
    [
      [69333, 69197],
      [50661, 83352],
      [68950, 98957],
      [68951, 69463],
      [68954, 98957],
      [68955, 73956],
      [49173, 12248],
      [53372, 97583]
    ] (by decide +kernel)

private theorem block99514 {env : Nat → Bool}
    (prior : PrefixSat database env 99514) : PrefixSat database env 99522 :=
  Rup.checkBlock_sound prior
    [
      [56209, 69823],
      [56274, 13640],
      [58892, 87800],
      [61494, 65623],
      [68977, 87801],
      [87297, 2865],
      [69338, 46935],
      [61637, 52]
    ] (by decide +kernel)

private theorem block99522 {env : Nat → Bool}
    (prior : PrefixSat database env 99522) : PrefixSat database env 99530 :=
  Rup.checkBlock_sound prior
    [
      [60167, 190],
      [63282, 57028],
      [63315, 54],
      [63175, 10640],
      [65094, 23158],
      [64908, 77414],
      [62763, 71692],
      [64785, 70819]
    ] (by decide +kernel)

private theorem block99530 {env : Nat → Bool}
    (prior : PrefixSat database env 99530) : PrefixSat database env 99538 :=
  Rup.checkBlock_sound prior
    [
      [89235, 53382],
      [71690, 88998],
      [71455, 98886],
      [74064, 92132],
      [70839, 120],
      [70294, 83839],
      [70317, 83839],
      [69666, 4302]
    ] (by decide +kernel)

private theorem block99538 {env : Nat → Bool}
    (prior : PrefixSat database env 99538) : PrefixSat database env 99546 :=
  Rup.checkBlock_sound prior
    [
      [69960, 31832],
      [68330, 20921],
      [68063, 75247],
      [71358, 59092],
      [72682, 10698],
      [71873, 3054],
      [69873, 4180],
      [70397, 68423]
    ] (by decide +kernel)

private theorem block99546 {env : Nat → Bool}
    (prior : PrefixSat database env 99546) : PrefixSat database env 99554 :=
  Rup.checkBlock_sound prior
    [
      [70185, 2934],
      [69706, 79737],
      [70571, 71692],
      [70549, 47077],
      [70295, 83839],
      [68209, 2811],
      [72878, 84351],
      [74411, 98900]
    ] (by decide +kernel)

private theorem block99554 {env : Nat → Bool}
    (prior : PrefixSat database env 99554) : PrefixSat database env 99562 :=
  Rup.checkBlock_sound prior
    [
      [79071, 87273],
      [80126, 69126],
      [76922, 247],
      [94240, 91918],
      [75411, 56598],
      [73852, 84959],
      [75722, 61858],
      [78931, 3054]
    ] (by decide +kernel)

private theorem block99562 {env : Nat → Bool}
    (prior : PrefixSat database env 99562) : PrefixSat database env 99570 :=
  Rup.checkBlock_sound prior
    [
      [73535, 16],
      [76557, 5836],
      [78259, 69133],
      [73735, 28570],
      [75388, 64103],
      [73527, 47187],
      [73485, 17],
      [75120, 69072]
    ] (by decide +kernel)

private theorem block99570 {env : Nat → Bool}
    (prior : PrefixSat database env 99570) : PrefixSat database env 99578 :=
  Rup.checkBlock_sound prior
    [
      [73671, 3161],
      [73936, 3473],
      [74088, 4298],
      [74488, 6877],
      [78542, 69090],
      [77742, 33216],
      [76849, 17166],
      [79372, 17646]
    ] (by decide +kernel)

private theorem block99578 {env : Nat → Bool}
    (prior : PrefixSat database env 99578) : PrefixSat database env 99586 :=
  Rup.checkBlock_sound prior
    [
      [73559, 11840],
      [84161, 3223],
      [85942, 17539],
      [80460, 98943],
      [80431, 26307],
      [80693, 20921],
      [84346, 120],
      [81723, 5836]
    ] (by decide +kernel)

private theorem block99586 {env : Nat → Bool}
    (prior : PrefixSat database env 99586) : PrefixSat database env 99594 :=
  Rup.checkBlock_sound prior
    [
      [81289, 46961],
      [83882, 89169],
      [83574, 98890],
      [85378, 29045],
      [85410, 69071],
      [83807, 99072],
      [83777, 3054],
      [83771, 59092]
    ] (by decide +kernel)

private theorem block99594 {env : Nat → Bool}
    (prior : PrefixSat database env 99594) : PrefixSat database env 99602 :=
  Rup.checkBlock_sound prior
    [
      [83774, 59092],
      [94288, 94236],
      [83966, 89792],
      [84911, 4251],
      [84921, 22180],
      [87597, 83839],
      [87880, 69090],
      [90097, 97935]
    ] (by decide +kernel)

private theorem block99602 {env : Nat → Bool}
    (prior : PrefixSat database env 99602) : PrefixSat database env 99610 :=
  Rup.checkBlock_sound prior
    [
      [87622, 1498],
      [93604, 83301],
      [93169, 102],
      [93517, 69086],
      [93485, 94343],
      [89933, 83772],
      [90026, 20922],
      [88116, 59092]
    ] (by decide +kernel)

private theorem block99610 {env : Nat → Bool}
    (prior : PrefixSat database env 99610) : PrefixSat database env 99618 :=
  Rup.checkBlock_sound prior
    [
      [91847, 29600],
      [87848, 41605],
      [88046, 22566],
      [92654, 61766],
      [92209, 1509],
      [88334, 98985],
      [88079, 88132],
      [91079, 87058]
    ] (by decide +kernel)

private theorem block99618 {env : Nat → Bool}
    (prior : PrefixSat database env 99618) : PrefixSat database env 99626 :=
  Rup.checkBlock_sound prior
    [
      [93467, 99137],
      [91782, 81018],
      [90332, 95528],
      [89492, 83772],
      [90492, 67849],
      [93944, 69098],
      [93713, 103],
      [90685, 29045]
    ] (by decide +kernel)

private theorem block99626 {env : Nat → Bool}
    (prior : PrefixSat database env 99626) : PrefixSat database env 99634 :=
  Rup.checkBlock_sound prior
    [
      [90577, 40287],
      [88072, 96612],
      [90799, 23694],
      [91671, 61225],
      [89415, 10590],
      [92754, 98985],
      [93410, 11528],
      [95531, 98880]
    ] (by decide +kernel)

private theorem block99634 {env : Nat → Bool}
    (prior : PrefixSat database env 99634) : PrefixSat database env 99642 :=
  Rup.checkBlock_sound prior
    [
      [95603, 2778],
      [95608, 61872],
      [95818, 94116],
      [95839, 4159],
      [96254, 63645],
      [96363, 94116],
      [96373, 96087],
      [96794, 83839]
    ] (by decide +kernel)

private theorem block99642 {env : Nat → Bool}
    (prior : PrefixSat database env 99642) : PrefixSat database env 99650 :=
  Rup.checkBlock_sound prior
    [
      [96938, 79737],
      [69341, 63235],
      [54824, 92986],
      [94155, 95751],
      [58891, 99115],
      [61470, 70564],
      [71467, 3557],
      [65525, 121]
    ] (by decide +kernel)

private theorem block99650 {env : Nat → Bool}
    (prior : PrefixSat database env 99650) : PrefixSat database env 99658 :=
  Rup.checkBlock_sound prior
    [
      [65555, 297],
      [64657, 83839],
      [65595, 62643],
      [64983, 98978],
      [94190, 94141],
      [69864, 72556],
      [71889, 98886],
      [70328, 119]
    ] (by decide +kernel)

private theorem block99658 {env : Nat → Bool}
    (prior : PrefixSat database env 99658) : PrefixSat database env 99666 :=
  Rup.checkBlock_sound prior
    [
      [72130, 59949],
      [72242, 68546],
      [70331, 88615],
      [68407, 4267],
      [73134, 68714],
      [68216, 3490],
      [72271, 87797],
      [72981, 3178]
    ] (by decide +kernel)

private theorem block99666 {env : Nat → Bool}
    (prior : PrefixSat database env 99666) : PrefixSat database env 99674 :=
  Rup.checkBlock_sound prior
    [
      [68381, 68388],
      [70648, 4265],
      [71712, 4302],
      [70447, 99061],
      [71696, 37138],
      [70685, 3121],
      [69708, 10599],
      [70647, 12514]
    ] (by decide +kernel)

private theorem block99674 {env : Nat → Bool}
    (prior : PrefixSat database env 99674) : PrefixSat database env 99682 :=
  Rup.checkBlock_sound prior
    [
      [70008, 46395],
      [70309, 87],
      [75308, 99115],
      [78767, 112],
      [77918, 59964],
      [76515, 181],
      [74253, 20921],
      [74681, 2934]
    ] (by decide +kernel)

private theorem block99682 {env : Nat → Bool}
    (prior : PrefixSat database env 99682) : PrefixSat database env 99690 :=
  Rup.checkBlock_sound prior
    [
      [77259, 33472],
      [75068, 69072],
      [75386, 54361],
      [78865, 3400],
      [75170, 99023],
      [74454, 94260],
      [74434, 4463],
      [73528, 69077]
    ] (by decide +kernel)

private theorem block99690 {env : Nat → Bool}
    (prior : PrefixSat database env 99690) : PrefixSat database env 99698 :=
  Rup.checkBlock_sound prior
    [
      [85506, 84959],
      [81972, 4310],
      [81971, 32577],
      [81455, 30760],
      [86556, 61872],
      [81738, 47020],
      [81378, 9388],
      [86996, 16]
    ] (by decide +kernel)

private theorem block99698 {env : Nat → Bool}
    (prior : PrefixSat database env 99698) : PrefixSat database env 99706 :=
  Rup.checkBlock_sound prior
    [
      [85430, 26307],
      [85840, 4259],
      [83071, 17159],
      [80712, 84353],
      [80956, 4310],
      [87855, 94147],
      [93886, 99051],
      [87553, 83839]
    ] (by decide +kernel)

private theorem block99706 {env : Nat → Bool}
    (prior : PrefixSat database env 99706) : PrefixSat database env 99714 :=
  Rup.checkBlock_sound prior
    [
      [96762, 79737],
      [90893, 176],
      [88209, 69107],
      [90505, 69865],
      [93426, 99136],
      [93975, 10599],
      [89083, 64830],
      [92007, 98985]
    ] (by decide +kernel)

private theorem block99714 {env : Nat → Bool}
    (prior : PrefixSat database env 99714) : PrefixSat database env 99722 :=
  Rup.checkBlock_sound prior
    [
      [92464, 83652],
      [93761, 90546],
      [90040, 17468],
      [89683, 4180],
      [89244, 89246],
      [93091, 70034],
      [93421, 89772],
      [90204, 94236]
    ] (by decide +kernel)

private theorem block99722 {env : Nat → Bool}
    (prior : PrefixSat database env 99722) : PrefixSat database env 99730 :=
  Rup.checkBlock_sound prior
    [
      [90630, 97935],
      [88456, 3473],
      [89477, 17137],
      [94373, 95661],
      [94830, 18474],
      [95091, 46933],
      [95191, 4959],
      [96216, 4165]
    ] (by decide +kernel)

private theorem block99730 {env : Nat → Bool}
    (prior : PrefixSat database env 99730) : PrefixSat database env 99738 :=
  Rup.checkBlock_sound prior
    [
      [96803, 83839],
      [97206, 84815],
      [97320, 2867],
      [97328, 4259],
      [97396, 116],
      [97410, 52],
      [97451, 83839],
      [97760, 4259]
    ] (by decide +kernel)

private theorem block99738 {env : Nat → Bool}
    (prior : PrefixSat database env 99738) : PrefixSat database env 99746 :=
  Rup.checkBlock_sound prior
    [
      [97791, 4243],
      [98239, 5045],
      [98433, 17240],
      [94111, 97796],
      [94124, 99296],
      [52804, 37050],
      [61901, 87198],
      [66647, 66194]
    ] (by decide +kernel)

private theorem block99746 {env : Nat → Bool}
    (prior : PrefixSat database env 99746) : PrefixSat database env 99754 :=
  Rup.checkBlock_sound prior
    [
      [63267, 17162],
      [66054, 20639],
      [62761, 46933],
      [72774, 98901],
      [71803, 74241],
      [71890, 98957],
      [70826, 36],
      [70485, 16920]
    ] (by decide +kernel)

private theorem block99754 {env : Nat → Bool}
    (prior : PrefixSat database env 99754) : PrefixSat database env 99762 :=
  Rup.checkBlock_sound prior
    [
      [70290, 83839],
      [69667, 61450],
      [67812, 11875],
      [67622, 61779],
      [70286, 83839],
      [71280, 55717],
      [71636, 17287],
      [68031, 1762]
    ] (by decide +kernel)

private theorem block99762 {env : Nat → Bool}
    (prior : PrefixSat database env 99762) : PrefixSat database env 99770 :=
  Rup.checkBlock_sound prior
    [
      [68318, 20921],
      [68380, 63001],
      [71373, 69079],
      [75193, 72560],
      [73817, 84959],
      [76782, 246],
      [76140, 68428],
      [74352, 61225]
    ] (by decide +kernel)

private theorem block99770 {env : Nat → Bool}
    (prior : PrefixSat database env 99770) : PrefixSat database env 99778 :=
  Rup.checkBlock_sound prior
    [
      [77830, 32577],
      [75406, 98978],
      [76957, 46960],
      [94252, 94141],
      [73818, 84959],
      [75430, 70629],
      [74017, 84906],
      [73534, 59092]
    ] (by decide +kernel)

private theorem block99778 {env : Nat → Bool}
    (prior : PrefixSat database env 99778) : PrefixSat database env 99786 :=
  Rup.checkBlock_sound prior
    [
      [76934, 4934],
      [74295, 35975],
      [82718, 69075],
      [82798, 51713],
      [83893, 10205],
      [84318, 83839],
      [85820, 84815],
      [84102, 98901]
    ] (by decide +kernel)

private theorem block99786 {env : Nat → Bool}
    (prior : PrefixSat database env 99786) : PrefixSat database env 99794 :=
  Rup.checkBlock_sound prior
    [
      [84628, 84906],
      [85869, 20882],
      [81779, 54],
      [81367, 56],
      [83964, 92],
      [85739, 58229],
      [83264, 75066],
      [85841, 46]
    ] (by decide +kernel)

private theorem block99794 {env : Nat → Bool}
    (prior : PrefixSat database env 99794) : PrefixSat database env 99802 :=
  Rup.checkBlock_sound prior
    [
      [85538, 71692],
      [80423, 98957],
      [87018, 5235],
      [80573, 3054],
      [85199, 95],
      [80623, 87796],
      [81704, 188],
      [83618, 53836]
    ] (by decide +kernel)

private theorem block99802 {env : Nat → Bool}
    (prior : PrefixSat database env 99802) : PrefixSat database env 99810 :=
  Rup.checkBlock_sound prior
    [
      [87565, 83839],
      [90102, 87160],
      [92292, 94159],
      [88743, 4243],
      [88501, 71924],
      [91069, 21],
      [93708, 69127],
      [90936, 52]
    ] (by decide +kernel)

private theorem block99810 {env : Nat → Bool}
    (prior : PrefixSat database env 99810) : PrefixSat database env 99818 :=
  Rup.checkBlock_sound prior
    [
      [95122, 151],
      [95313, 73432],
      [95864, 31],
      [96129, 4192],
      [96253, 94184],
      [96804, 83839],
      [97911, 97796],
      [47496, 84021]
    ] (by decide +kernel)

private theorem block99818 {env : Nat → Bool}
    (prior : PrefixSat database env 99818) : PrefixSat database env 99826 :=
  Rup.checkBlock_sound prior
    [
      [69348, 47192],
      [94168, 98977],
      [63265, 1571],
      [87368, 95528],
      [76011, 93242],
      [74072, 5110],
      [78165, 3223],
      [84785, 62814]
    ] (by decide +kernel)

private theorem block99826 {env : Nat → Bool}
    (prior : PrefixSat database env 99826) : PrefixSat database env 99834 :=
  Rup.checkBlock_sound prior
    [
      [83334, 181],
      [84945, 98957],
      [84019, 29949],
      [91061, 94129],
      [87550, 17],
      [87562, 83839],
      [95120, 59092],
      [95347, 52840]
    ] (by decide +kernel)

private theorem block99834 {env : Nat → Bool}
    (prior : PrefixSat database env 99834) : PrefixSat database env 99842 :=
  Rup.checkBlock_sound prior
    [
      [39744, 83839],
      [69042, 98957],
      [61233, 122],
      [70912, 94],
      [74258, 69130],
      [81727, 92132],
      [85737, 69121],
      [92851, 95534]
    ] (by decide +kernel)

private theorem block99842 {env : Nat → Bool}
    (prior : PrefixSat database env 99842) : PrefixSat database env 99850 :=
  Rup.checkBlock_sound prior
    [
      [69047, 83652],
      [67530, 53],
      [80598, 116],
      [93423, 94141],
      [89479, 78],
      [97814, 175],
      [80430, 69130],
      [69168, 61761, 2899, 2895, 2904, 1762, 2887, 10642, 17165, 17161, 10645, 56, 69138, 4310, 128, 69146, 69141, 2891, 4314, 69149, 69143, 66, 69156, 314, 55, 69159, 313, 4318, 311, 69049]
    ] (by decide +kernel)

private theorem block99850 {env : Nat → Bool}
    (prior : PrefixSat database env 99850) : PrefixSat database env 99858 :=
  Rup.checkBlock_sound prior
    [
      [5951, 4101, 4149, 367],
      [56969, 10608, 4247, 4292, 10607, 1023, 1076, 14237],
      [2934, 1768, 69138, 310],
      [774, 3125, 85525, 10585, 3453, 17141, 17137, 5813, 3010, 15156, 4241, 3012, 715, 3039, 260],
      [29960, 4239, 69071, 780, 2967, 775, 17137, 272],
      [3557, 4302, 84988, 3056, 2857, 10618, 17153, 87801, 3781, 84959, 69117, 71818, 59704, 95058, 3474, 10621, 17157, 65307, 95102, 92393, 288, 76432],
      [2819, 2815, 3081, 17138, 9505, 2810, 17129, 2826, 17895, 51944, 4093, 5709, 28379, 10573, 6806, 3135, 3417, 4282, 12345, 69080, 2801, 85887, 29045, 47511, 4286, 69055, 4247, 10610, 69823, 69086, 69078, 82642, 69083, 79593, 10582, 2814, 62558, 87208, 1023],
      [770, 11833, 3091, 829]
    ] (by decide +kernel)

private theorem block99858 {env : Nat → Bool}
    (prior : PrefixSat database env 99858) : PrefixSat database env 99866 :=
  Rup.checkBlock_sound prior
    [
      [87777, 638],
      [775, 17137, 769, 828, 10582, 59607, 497],
      [98921, 98887],
      [98929, 72562],
      [74252, 98904],
      [98950, 68443],
      [98993, 98980],
      [99014, 73956]
    ] (by decide +kernel)

private theorem block99866 {env : Nat → Bool}
    (prior : PrefixSat database env 99866) : PrefixSat database env 99874 :=
  Rup.checkBlock_sound prior
    [
      [99024, 89564],
      [99054, 68440],
      [99061, 70629],
      [99062, 98886],
      [99082, 95712],
      [99084, 60267],
      [99093, 46933],
      [99099, 15394]
    ] (by decide +kernel)

private theorem block99874 {env : Nat → Bool}
    (prior : PrefixSat database env 99874) : PrefixSat database env 99882 :=
  Rup.checkBlock_sound prior
    [
      [99104, 69150],
      [99110, 52382],
      [99113, 87801],
      [99142, 56146],
      [99143, 27203],
      [99159, 90777],
      [87206, 99149],
      [99176, 98989]
    ] (by decide +kernel)

private theorem block99882 {env : Nat → Bool}
    (prior : PrefixSat database env 99882) : PrefixSat database env 99890 :=
  Rup.checkBlock_sound prior
    [
      [99183, 69126],
      [99211, 10603],
      [99218, 4567],
      [99221, 4302],
      [99227, 98919],
      [99242, 74356],
      [99243, 87948],
      [99247, 47011]
    ] (by decide +kernel)

private theorem block99890 {env : Nat → Bool}
    (prior : PrefixSat database env 99890) : PrefixSat database env 99898 :=
  Rup.checkBlock_sound prior
    [
      [99250, 46933],
      [99252, 27699],
      [99256, 30343],
      [99258, 41631],
      [99260, 10594],
      [99267, 98919],
      [99272, 99862],
      [99273, 98885]
    ] (by decide +kernel)

private theorem block99898 {env : Nat → Bool}
    (prior : PrefixSat database env 99898) : PrefixSat database env 99906 :=
  Rup.checkBlock_sound prior
    [
      [99276, 1509],
      [99280, 27699],
      [99281, 40418],
      [99287, 92771],
      [99288, 26960],
      [99298, 20612],
      [99301, 98885],
      [99305, 37191]
    ] (by decide +kernel)

private theorem block99906 {env : Nat → Bool}
    (prior : PrefixSat database env 99906) : PrefixSat database env 99914 :=
  Rup.checkBlock_sound prior
    [
      [99306, 81614],
      [99308, 94141],
      [99339, 98886],
      [43148, 99254],
      [99342, 17153],
      [99343, 90777],
      [99344, 73956],
      [99345, 71692]
    ] (by decide +kernel)

private theorem block99914 {env : Nat → Bool}
    (prior : PrefixSat database env 99914) : PrefixSat database env 99922 :=
  Rup.checkBlock_sound prior
    [
      [99348, 98943],
      [99355, 94343],
      [99373, 10621],
      [99381, 69178],
      [99395, 6233],
      [99396, 10625],
      [99397, 72787],
      [99411, 63001]
    ] (by decide +kernel)

private theorem block99922 {env : Nat → Bool}
    (prior : PrefixSat database env 99922) : PrefixSat database env 99930 :=
  Rup.checkBlock_sound prior
    [
      [99412, 98900],
      [99421, 72904],
      [99428, 38347],
      [99429, 23694],
      [85576, 99881],
      [99442, 90777],
      [99443, 94236],
      [99448, 81018]
    ] (by decide +kernel)

private theorem block99930 {env : Nat → Bool}
    (prior : PrefixSat database env 99930) : PrefixSat database env 99938 :=
  Rup.checkBlock_sound prior
    [
      [99449, 3781],
      [99461, 69122],
      [99463, 17468],
      [99473, 53836],
      [99474, 97852],
      [99479, 9388],
      [99480, 800],
      [99482, 92276]
    ] (by decide +kernel)

private theorem block99938 {env : Nat → Bool}
    (prior : PrefixSat database env 99938) : PrefixSat database env 99946 :=
  Rup.checkBlock_sound prior
    [
      [99484, 61450],
      [99485, 73432],
      [99487, 72556],
      [99498, 99072],
      [99511, 99865],
      [99512, 17369],
      [99518, 84988],
      [99519, 3601]
    ] (by decide +kernel)

private theorem block99946 {env : Nat → Bool}
    (prior : PrefixSat database env 99946) : PrefixSat database env 99954 :=
  Rup.checkBlock_sound prior
    [
      [99521, 31832],
      [99528, 46933],
      [99532, 3557],
      [99537, 69123],
      [99538, 68440],
      [99539, 71692],
      [99540, 10603],
      [99546, 69248]
    ] (by decide +kernel)

private theorem block99954 {env : Nat → Bool}
    (prior : PrefixSat database env 99954) : PrefixSat database env 99962 :=
  Rup.checkBlock_sound prior
    [
      [99547, 95639],
      [99551, 68206],
      [99558, 972],
      [99559, 90678],
      [99565, 99179],
      [99570, 69251],
      [99572, 10667],
      [99573, 46933]
    ] (by decide +kernel)

private theorem block99962 {env : Nat → Bool}
    (prior : PrefixSat database env 99962) : PrefixSat database env 99970 :=
  Rup.checkBlock_sound prior
    [
      [99578, 90777],
      [99581, 72560],
      [99582, 84871],
      [83936, 99868],
      [99586, 22632],
      [99590, 10587],
      [99598, 20745],
      [99599, 40095]
    ] (by decide +kernel)

private theorem block99970 {env : Nat → Bool}
    (prior : PrefixSat database env 99970) : PrefixSat database env 99978 :=
  Rup.checkBlock_sound prior
    [
      [99600, 3151],
      [99602, 4498],
      [99603, 80341],
      [99606, 95661],
      [99613, 98985],
      [99616, 921],
      [99619, 96],
      [99620, 69099]
    ] (by decide +kernel)

private theorem block99978 {env : Nat → Bool}
    (prior : PrefixSat database env 99978) : PrefixSat database env 99986 :=
  Rup.checkBlock_sound prior
    [
      [99629, 4959],
      [99630, 16920],
      [99640, 91330],
      [14625, 99857],
      [99647, 98978],
      [99656, 4159],
      [99660, 29158],
      [99669, 70819]
    ] (by decide +kernel)

private theorem block99986 {env : Nat → Bool}
    (prior : PrefixSat database env 99986) : PrefixSat database env 99994 :=
  Rup.checkBlock_sound prior
    [
      [99673, 70711],
      [99684, 64103],
      [99686, 98943],
      [99689, 47187],
      [99690, 4255],
      [99691, 186],
      [99692, 37010],
      [99696, 69123]
    ] (by decide +kernel)

private theorem block99994 {env : Nat → Bool}
    (prior : PrefixSat database env 99994) : PrefixSat database env 100002 :=
  Rup.checkBlock_sound prior
    [
      [99698, 98885],
      [99701, 6877],
      [99704, 79737],
      [99708, 32],
      [99711, 950],
      [99712, 64819],
      [99717, 20922],
      [99721, 63645]
    ] (by decide +kernel)

private theorem block100002 {env : Nat → Bool}
    (prior : PrefixSat database env 100002) : PrefixSat database env 100010 :=
  Rup.checkBlock_sound prior
    [
      [99728, 57028],
      [99729, 4269],
      [99731, 2858],
      [99738, 68576],
      [99739, 88615],
      [99740, 3246],
      [99743, 68622],
      [56785, 99958]
    ] (by decide +kernel)

private theorem block100010 {env : Nat → Bool}
    (prior : PrefixSat database env 100010) : PrefixSat database env 100018 :=
  Rup.checkBlock_sound prior
    [
      [99744, 91330],
      [99746, 70018],
      [99749, 84906],
      [99751, 64140],
      [99754, 69087],
      [99756, 16635],
      [99759, 38347],
      [99761, 44433]
    ] (by decide +kernel)

private theorem block100018 {env : Nat → Bool}
    (prior : PrefixSat database env 100018) : PrefixSat database env 100026 :=
  Rup.checkBlock_sound prior
    [
      [99763, 61450],
      [99765, 3557],
      [99766, 72787],
      [99771, 61450],
      [99772, 99034],
      [99774, 69053],
      [99780, 17],
      [99782, 14466]
    ] (by decide +kernel)

private theorem block100026 {env : Nat → Bool}
    (prior : PrefixSat database env 100026) : PrefixSat database env 100034 :=
  Rup.checkBlock_sound prior
    [
      [99785, 46933],
      [99788, 186],
      [99790, 25],
      [99791, 1109],
      [99792, 10205],
      [99794, 72013],
      [99796, 10594],
      [99806, 27031]
    ] (by decide +kernel)

private theorem block100034 {env : Nat → Bool}
    (prior : PrefixSat database env 100034) : PrefixSat database env 100042 :=
  Rup.checkBlock_sound prior
    [
      [99807, 63645],
      [99812, 97],
      [99813, 17151],
      [99815, 69086],
      [99818, 98957],
      [99819, 96087],
      [99820, 68440],
      [99821, 29132]
    ] (by decide +kernel)

private theorem block100042 {env : Nat → Bool}
    (prior : PrefixSat database env 100042) : PrefixSat database env 100050 :=
  Rup.checkBlock_sound prior
    [
      [99822, 67306],
      [99823, 60780],
      [99827, 43],
      [99829, 95],
      [99833, 99318],
      [99839, 14449],
      [99840, 1519],
      [99841, 5042]
    ] (by decide +kernel)

private theorem block100050 {env : Nat → Bool}
    (prior : PrefixSat database env 100050) : PrefixSat database env 100058 :=
  Rup.checkBlock_sound prior
    [
      [76425, 99925],
      [99845, 79737],
      [99846, 147],
      [99848, 10637],
      [14271, 62889, 406, 526, 51838, 69354, 401, 1904, 87792, 17171, 1894, 100003],
      [20097, 36873, 97342, 98288, 54243, 345, 61765, 69117, 98359, 1665, 16273, 14364, 73453, 95624, 91163, 55870, 1664, 61766, 62889, 14271, 100054, 29190, 35129, 4911, 189, 487, 53840],
      [97342, 20097, 36533, 69117, 98359, 1596, 73453, 1665, 60678, 61765],
      [98278, 98864, 98808, 87153, 4210, 87149, 10618, 87151, 98871, 20097, 17154, 36533, 36873, 98874, 97342, 60678, 81086, 73453, 98870, 74370]
    ] (by decide +kernel)

private theorem block100058 {env : Nat → Bool}
    (prior : PrefixSat database env 100058) : PrefixSat database env 100066 :=
  Rup.checkBlock_sound prior
    [
      [10618, 87151, 98278, 98808, 98864, 98871, 20097, 98715, 97935, 10445, 4210, 87153, 87149, 98288, 17154, 10430, 36533, 97342, 36873, 100007, 98874, 100055, 10788, 1664, 61766, 83177, 100056, 100057, 61765, 1665, 1596, 8315, 69123, 297, 292, 46197, 57186, 57368, 92817, 3137, 51606, 487, 69144],
      [20097, 98288, 58862],
      [10900, 4429, 94096, 560, 576, 549, 308, 46395, 10599, 94273, 51382, 429, 951, 4243, 601, 16972, 544, 61335],
      [2910, 4906, 1775, 10652, 2888, 1905, 95912, 53852, 100060, 4562, 69139, 33936, 17164, 525, 19089, 488],
      [2910, 95912, 100061, 6588, 41027, 1780, 27298, 1915, 69140, 560, 30212],
      [20097, 70809, 95912, 442, 434, 92536, 100062, 51540, 354, 2895, 1915, 5815, 35350, 61263, 4269, 30340, 69139, 356, 63125],
      [17272, 95929, 238, 97342, 69123, 1594, 1663, 61764, 442, 92536, 20097, 70809, 23805, 61766, 1664, 1595, 100063, 44721, 10637, 4163, 483, 68560, 57810],
      [98864, 20097, 2832, 98808, 4255, 10618, 87151, 98715, 98278, 97935, 10445, 4068, 98871, 17272, 61761, 100058, 70809, 95929, 92536, 95614, 238, 100059, 10625, 87149, 17154, 98282, 81538, 97342, 99079, 88962, 92477, 95261, 69123, 95061, 434, 442, 69106, 95912, 69105, 1594, 16495, 99706, 1663, 20240, 61764, 94094, 4430, 100064, 98870, 98873, 4163, 3476, 1664, 61766, 26609, 51017, 1894, 559, 522, 14260]
    ] (by decide +kernel)

private theorem block100066 {env : Nat → Bool}
    (prior : PrefixSat database env 100066) : PrefixSat database env 100074 :=
  Rup.checkBlock_sound prior
    [
      [100065, 3056, 98864, 98715, 98278, 97935, 10445, 61872, 10634, 81270, 4161, 61761, 97035, 98867, 1666, 60837, 4265, 54243, 4307, 61765, 1596, 1665],
      [97935, 100066, 60780, 61765, 1665, 26075, 61761, 1666, 100065, 3056, 98864, 20097, 2836, 98715, 98278, 10445, 4265, 1571, 60963, 10634, 4161, 97035, 234, 60837, 10637, 97852, 1595, 1664, 61766, 46202, 29072, 16273, 76736, 93304, 478, 166, 94141, 69094, 285],
      [100065, 98864, 98715, 98278, 97935, 10445, 100067, 238, 4161, 97004, 10634, 69200],
      [98808, 4255, 98864, 97342, 98683, 17154, 98326, 87149, 10625],
      [100069, 100065, 98864, 98808, 98715, 97935, 10445, 100068, 98639, 4261, 96960, 10634, 69200],
      [4265, 10637, 1595, 1664, 61766, 87153, 87233, 12432, 62889, 61765, 10638, 1665, 1596],
      [4265, 69120, 69200, 10634, 81270, 4161, 61761, 1666, 100071, 4307, 4377, 1596, 54243, 1665, 61765],
      [97808, 95928, 16024]
    ] (by decide +kernel)

private theorem block100074 {env : Nat → Bool}
    (prior : PrefixSat database env 100074) : PrefixSat database env 100082 :=
  Rup.checkBlock_sound prior
    [
      [82189, 74370, 46929, 54789],
      [10445, 97935, 98278, 98715, 98808, 100065, 100069, 100070, 98864, 87153, 98288, 4210, 87149, 10618, 87151, 10629, 20097, 17154, 100007, 100072, 36873, 36533, 46933, 29045, 4261, 4161, 100073, 345, 100074, 10788, 61765, 1664, 1665, 61766, 8315, 87233, 292, 46197, 60059, 401, 68616],
      [10618, 87151, 98715, 98278, 97935, 10445, 98808, 98864, 20097, 100065, 100069, 100070, 4210, 87153, 10629, 87149, 98288, 17154, 100007, 4265, 1571, 100072, 4077, 61761, 1666, 100075, 10634, 1602, 61872, 60963, 42295, 1665, 61765],
      [20097, 2832, 81018, 69106, 95721, 168],
      [20097, 81538, 32127, 100077, 287, 93304, 81648, 94762],
      [2908, 566, 68565, 16049, 81966, 1904, 22270, 69354, 89319, 626],
      [98715, 98278, 100076, 98615, 17158, 87149, 4159, 10628, 4210, 89116, 1498, 87150, 10620, 100078, 97935, 292, 98985, 287, 46933, 27159, 36533, 36873, 71187, 16153, 226, 291, 88437, 286, 50872, 94551, 76313, 4261, 89772, 90090, 78482, 5235, 504, 514, 466, 279, 1663, 2143, 100079, 89194, 616, 22270, 89972, 89319, 381],
      [90090, 83839, 279]
    ] (by decide +kernel)

private theorem block100082 {env : Nat → Bool}
    (prior : PrefixSat database env 100082) : PrefixSat database env 100090 :=
  Rup.checkBlock_sound prior
    [
      [4265, 4307, 2863, 1664, 2162, 89194, 98985, 69680, 22082, 2180, 1665, 4375, 71925, 100081, 521, 98883, 9598, 17161, 1893, 2887],
      [29045, 2837, 10611, 18595, 286, 97127, 83839, 4153, 75066, 221, 921, 40287, 1086, 89169, 90702, 4409, 273, 428, 68462],
      [100081, 98985, 69133, 2862, 1663, 2143, 100082, 52841, 16789, 69674, 446, 2162, 1664, 2863, 4307, 4163, 17287, 73461, 521, 1894, 4314, 95950, 2896, 2895, 1847, 528, 69148, 1904, 22706, 17171, 4165, 314],
      [524, 556, 69148, 2896, 1853, 1905, 69159, 81409, 528],
      [4314, 2895, 1915, 2889, 100085, 17162, 10644, 1774, 303, 69138],
      [655, 27756, 2811, 90673, 17356, 22838],
      [93065, 4243, 40287],
      [398, 41448, 2896, 446, 296, 84546, 1075, 4413, 100081, 16172, 10277, 1774, 66818, 255, 1915, 36137, 626, 87778, 55834, 643, 100087, 100088]
    ] (by decide +kernel)

private theorem block100090 {env : Nat → Bool}
    (prior : PrefixSat database env 100090) : PrefixSat database env 100098 :=
  Rup.checkBlock_sound prior
    [
      [398, 296, 4161, 73430, 17162, 16049, 53836, 78490, 1905, 78146, 81958, 100089, 303, 61924, 10644, 1915, 2889],
      [17147, 945, 69084, 69085, 950, 90735],
      [292, 98985, 73430, 4161, 100084, 296, 84546, 1075, 4413, 100081, 92033, 398, 94541, 446, 100086, 100090, 524, 514, 556, 545, 69146, 10783, 10945, 100088, 1915, 4407, 221, 12011, 92009, 1097, 100091, 508, 518, 20101, 81409, 4165, 69138, 78146, 1905, 33658, 69211, 1847, 100087, 69156],
      [296, 27545, 10642, 2887, 1894, 64085, 22084, 84546, 1075, 4413, 100081, 524, 545, 5029, 10783, 4167, 100088, 1847, 1904, 69156, 1768, 100087, 69141],
      [73430, 84546, 1075, 4413, 100081, 292, 98985, 4161, 100084, 296, 27549, 2162, 1664, 2863, 100092, 4265, 53794, 10641, 12325, 2862, 351, 1663, 2143, 2908, 22084, 27545, 5415, 22632, 63023, 255, 43863, 643, 100093, 17162, 27678, 1774, 1904, 55592, 35832, 69141, 55834, 603, 100087, 100088],
      [48542, 98802, 87793, 2180],
      [100080, 97935, 98278, 98715, 100076, 17158, 87149, 4210, 4159, 1498, 87150, 10620, 98615, 10628, 89116, 100078, 292, 100095, 1549, 87256, 1662, 2124, 98985, 287, 46933, 29045, 168, 100083, 100081, 64672, 100094, 395, 94551, 439, 296, 5836, 94541, 83179],
      [439, 92008, 84374]
    ] (by decide +kernel)

private theorem block100098 {env : Nat → Bool}
    (prior : PrefixSat database env 100098) : PrefixSat database env 100106 :=
  Rup.checkBlock_sound prior
    [
      [100078, 4077, 2180, 292, 53794, 2862, 1663, 2143, 4157, 53899, 287, 12248, 97, 4155, 12564, 87256, 1662, 2124, 10642, 2887, 1894, 2892, 100097, 73430, 4161, 27549, 27545, 22084, 2162, 446, 1664, 2863, 37330, 5415, 186, 22632, 20101, 63023, 526, 29627, 255, 69157, 66818, 15782, 1904, 69141, 314, 27678],
      [446, 9687, 55834, 69354, 72843, 603, 8668, 8697, 643, 100088, 69071, 10592, 780, 4239, 4241, 829, 632, 57796],
      [301, 2785, 1894, 84546, 1075, 4413, 100081, 446, 186, 47213, 19334, 408, 100099, 1904, 1763, 27678, 11295, 74573, 69142, 524, 545, 2966, 9331, 17262, 17028, 100088, 1847, 608, 643, 69156, 88769, 69071, 8697, 10592, 780, 4239, 4241, 829, 632, 57796],
      [301, 292, 53794, 2862, 1663, 2143, 73430, 4161, 27549, 2162, 1664, 2863, 37330, 35131, 100100, 16881, 61497],
      [98985, 60678, 92008, 2162, 88887],
      [292, 100095, 1549, 4161, 69680, 2180, 1665, 73430, 53794, 2862, 1663, 2143, 4265, 84546, 1075, 4413, 100081, 98985, 100101, 89194, 4375, 4307, 89177, 2863, 1664, 2162, 5788, 31196, 71925, 100099, 55082, 1893, 2887, 1762, 87792, 87789, 17161, 17212, 408, 9331, 69801, 545, 643, 641, 1847, 69071, 17141, 69156, 774, 8668, 838, 24045, 2812],
      [29045, 4157, 53899, 287, 12248, 12564, 100081, 97, 4155, 100078, 292, 100095, 1549, 98985, 4265, 53794, 2862, 1663, 2143, 100102, 4161, 100103, 100098, 22082, 4307, 2162, 2863, 1664],
      [16067, 2162, 1664, 2863, 69133, 4307, 2862, 4163, 1663, 17287, 2143]
    ] (by decide +kernel)

private theorem block100106 {env : Nat → Bool}
    (prior : PrefixSat database env 100106) : PrefixSat database env 100114 :=
  Rup.checkBlock_sound prior
    [
      [10642, 69138, 1768, 1905, 66818, 526, 81958, 69139, 524, 1769, 10783, 1915],
      [446, 73430, 2143, 78146, 1663, 2862, 100106, 303, 528, 17166, 78491, 2888, 524, 1905, 16810],
      [73430, 4161, 100107, 20101, 22084, 303],
      [100095, 1549, 98985, 94541, 100105, 100108, 439, 17166, 47389, 2888, 2143, 1905, 1663, 2892, 2862, 74485, 68774, 10277, 558, 526, 528, 4277, 10663],
      [439, 84255],
      [528, 61924, 16810, 1915, 524, 1774, 4222],
      [4310, 29169, 446, 100111, 69139, 4165, 87896],
      [398, 301, 4310, 84546, 1075, 4413, 100081, 2910, 1663, 88843, 2862, 37010, 1770, 1768, 74485, 4312, 1905, 100110, 4161, 100112, 303, 44705, 98998, 4269, 1769, 100099, 1915]
    ] (by decide +kernel)

private theorem block100114 {env : Nat → Bool}
    (prior : PrefixSat database env 100114) : PrefixSat database env 100122 :=
  Rup.checkBlock_sound prior
    [
      [301, 100113, 2143, 14289, 81966, 185, 73430, 4161, 76533, 524, 1904, 10783],
      [35127, 19334, 303],
      [446, 46955, 73461, 1894, 100099, 1904, 3940, 16049, 81284, 309, 5029, 556, 545, 16810, 15782, 1847, 643, 641, 69156, 69071, 17141, 8668, 774, 24045, 838, 2812],
      [100080, 97935, 98278, 98715, 100076, 17158, 87149, 4210, 4159, 1498, 87150, 10620, 98615, 10628, 89116, 100078, 292, 100095, 1549, 87256, 1662, 2124, 98985, 287, 46933, 29045, 10445, 100096, 4157, 12564, 12248, 53899, 84546, 100081, 1075, 97, 4413, 4155, 100104, 398, 100109, 100114, 94551, 69133, 76313, 73430, 2862, 69674, 73461, 1663, 2162, 2143, 1664, 1894, 2863, 4307, 4163, 56178, 446, 100115, 100116, 24035, 69138, 528, 92046, 16810, 4222, 524],
      [98278, 100076, 98615, 287, 17158, 87149, 4159, 4210, 89116, 10628, 46933, 29045, 100117, 226, 18595, 50469, 163],
      [97935, 98278, 98715, 100076, 17158, 87149, 4210, 4159, 1498, 87150, 10620, 98615, 10628, 89116, 100078, 292, 100095, 98985, 46933, 29045, 287, 4102, 1018, 100080, 100118, 4201, 4251, 98506, 168, 12248, 53899, 291, 4249, 94551, 76313, 226, 88213, 64696, 40287],
      [98278, 100076, 98615, 17158, 87149, 4159, 10628, 4210, 89116, 1498, 87150, 10620, 100078, 46933, 29045, 98715, 97935, 287, 4102, 292, 1018, 98985, 100095, 1549, 100119, 10613, 50492, 93304, 17369, 46261, 4157, 4251, 286, 94551, 100081, 4161, 340],
      [29045, 1018, 69095, 96752]
    ] (by decide +kernel)

private theorem block100122 {env : Nat → Bool}
    (prior : PrefixSat database env 100122) : PrefixSat database env 100130 :=
  Rup.checkBlock_sound prior
    [
      [88437, 340, 94, 4161, 4259, 388, 339, 386, 83839, 83246],
      [29045, 2832, 1018, 64430, 97389, 90619, 100121, 10900, 4408, 1108, 100122, 5042, 83839, 279, 339, 333, 73430, 388, 2801, 99641, 92, 69088, 39747, 951],
      [100081, 388, 431, 40287, 69083, 4243, 950, 279, 89840, 17223, 97659],
      [40287, 69083, 4243, 950, 279, 17148, 76750, 153, 100091, 40185, 273],
      [100125, 84546, 1075, 4413, 100081, 279, 100091, 57790, 273, 95493, 93066, 49776, 47187, 99325, 4409, 28121, 1086, 838, 13276, 26038, 85273, 68891, 15427, 502],
      [98444, 69106, 168, 88257, 4251, 29045, 3137, 1023, 100078, 4198, 4155, 95402, 226, 32127, 84546, 9583, 72179, 1075, 4412, 4407, 4413, 1097, 100124, 73430, 386, 100125, 381, 100126, 95489, 4243, 83912, 93049, 46395, 502, 4409, 99857, 1086, 3054, 73513, 68630],
      [69054, 10900, 4408, 72179, 1108, 1075, 95291, 4407, 4413, 286, 281, 1097, 95492, 98985, 69661, 279, 46391, 15868, 2162, 95494, 17663, 1664, 386, 68758, 73430, 97902, 388],
      [73430, 98985, 69120, 297, 2865, 48542, 73432, 73464, 1662, 67343, 2124, 1905, 67606, 69963, 526, 356, 524, 15782]
    ] (by decide +kernel)

private theorem block100130 {env : Nat → Bool}
    (prior : PrefixSat database env 100130) : PrefixSat database env 100138 :=
  Rup.checkBlock_sound prior
    [
      [88383, 90090, 279],
      [88437, 73430, 4161, 386, 100129, 39554, 100130],
      [388, 10900, 4408, 100130, 90090, 89772, 379, 279, 5235, 502, 536, 89972, 94115, 45892, 30391, 320],
      [168, 3137, 100128, 1017, 48300, 100131, 17272, 395, 2861, 1662, 2124, 100132, 39554, 439, 98985, 69661, 76451, 99377, 4163, 69117, 351, 68728, 84418],
      [98985, 439, 76451, 99377, 4163, 19016, 69117, 351, 84418, 89231],
      [99134, 286, 98985, 95487, 297, 100134, 73430, 69120, 386, 2865, 48542, 73432, 73464, 95505, 1662, 67343, 480, 2124, 1905, 68925, 67606, 69963, 51003, 303, 526, 356, 18815, 16137, 68427, 1915],
      [100078, 98444, 88257, 4251, 100123, 100127, 69106, 3137, 29045, 100133, 19319, 95412, 100135, 83839, 4153, 921, 40287, 20667, 4407, 1097, 89195, 95283, 950, 20, 88132, 56460],
      [98444, 100078, 88257, 4251, 100123, 69106, 168, 29045, 3137, 1023, 100127, 100136, 4053, 163]
    ] (by decide +kernel)

private theorem block100138 {env : Nat → Bool}
    (prior : PrefixSat database env 100138) : PrefixSat database env 100146 :=
  Rup.checkBlock_sound prior
    [
      [100076, 17158, 87149, 98278, 98615, 46933, 29045, 98715, 97935, 10445, 4159, 4210, 1498, 10628, 89116, 87150, 10620, 100078, 100120, 3137, 98444, 1023, 88257, 4251, 100123, 69106, 168, 100137, 10610, 69092, 17900, 4249, 4155, 1017, 100081, 286, 98985, 69661, 297, 100129, 100134],
      [174, 100078, 108, 70629, 97356, 291],
      [88437, 4161, 98578, 291, 97356],
      [100138, 98278, 100076, 98615, 98715, 97935, 46933, 98444, 100139, 10620, 87150, 83757, 100140, 20097, 2832, 32127, 17240, 69106, 4251, 230, 94762, 75458],
      [73430, 99868, 73456, 94568],
      [100138, 100076, 17158, 87149, 98278, 98615, 46933, 29045, 2833, 98715, 97935, 100141, 69114, 10628, 87150, 4255, 10620, 100077, 21992, 100142, 174, 4157, 95076, 95152, 64430, 163],
      [100138, 100076, 17158, 87149, 98278, 98615, 46933, 29045, 2833, 98715, 97935, 4157, 10617, 81018, 98444, 4296, 10616, 69114, 10628, 64430, 100121, 87150, 4255, 10620, 100142, 342, 73432, 97356, 3056, 98985, 69123, 481, 95116],
      [97935, 98715, 100138, 3601, 1662, 2124, 100076, 17158, 87149, 98278, 98615, 46933, 29045, 174, 171, 99868, 100142, 17369, 94568, 97356, 4255, 99134, 10628, 2180, 296, 98802, 71859, 61626, 297, 61406, 18403, 483]
    ] (by decide +kernel)

private theorem block100146 {env : Nat → Bool}
    (prior : PrefixSat database env 100146) : PrefixSat database env 100154 :=
  Rup.checkBlock_sound prior
    [
      [94568, 94766, 97356, 95178, 88993, 95312],
      [100138, 98278, 100076, 98615, 98715, 97935, 23574, 100145, 10620, 66194, 87150, 1498, 83757, 69114, 4255, 100146, 98985, 98578, 75424, 61187],
      [3137, 100143, 100144, 100147, 20097, 98880, 1017],
      [98880, 386, 40645, 163, 94125, 94141, 4195, 94159, 219],
      [2910, 20097, 10634, 69123, 4161, 95929, 344, 350, 90351, 69089, 97722, 61766, 1664, 1595, 3476, 10637, 297, 55875, 432, 65623, 68565, 1775, 1915, 100149, 92263, 61924, 30340, 450, 35984],
      [100076, 10620, 87150, 1498, 4255, 69114, 98278, 83757, 98880, 20097, 100138, 98615, 98715, 97935, 10445, 345, 339, 4163, 79833, 12538, 1663, 61764, 100150, 93541, 94343, 95834, 98326, 10900, 91346, 99970, 4245, 37250, 92263, 4429, 98685, 921, 94236, 94241, 94095, 94096, 96367, 17618, 4433, 96163, 99187, 94211, 16833, 273, 83892, 68715, 4430, 83820, 94094],
      [3137, 20097, 1017, 98880, 95639, 98278, 100076, 98615, 95721, 100148, 100138, 98715, 97935, 10445, 10620, 87150, 1498, 83757, 69114, 4255, 100151, 86314, 4259, 93541, 94343, 95834, 98326, 291, 46204, 91346, 3606, 92263, 69200, 98685, 4245, 4213, 94241, 95929, 474, 4163, 83175, 10637, 297, 59098, 78386],
      [100148, 3137, 100138, 100076, 17158, 87149, 98278, 98615, 98715, 97935, 10445, 20097, 95639, 1017, 98880, 100152, 232, 174, 97342, 4255, 96960, 10628, 69200, 91163, 10634, 238, 4261, 95929]
    ] (by decide +kernel)

private theorem block100154 {env : Nat → Bool}
    (prior : PrefixSat database env 100154) : PrefixSat database env 100162 :=
  Rup.checkBlock_sound prior
    [
      [23574, 63224, 91673, 83174, 94568, 97356, 4213, 2180, 95929, 98802, 50, 64813],
      [97935, 10445, 94568, 94766, 97356, 100146, 95178, 43419, 88993, 98151, 70564, 99336],
      [98715, 100153, 97935, 98278, 100076, 98615, 100138, 100148, 100154, 100155, 98985, 26075, 23574, 17158, 87149, 98340, 98628, 61187],
      [97935, 98715, 100138, 3601, 1662, 98278, 100076, 98615, 100148, 100153, 2124, 100154, 100155, 98985, 297, 100156, 73432, 75424, 3056, 68916, 95929, 119, 51003],
      [98978, 61451, 94568, 98802],
      [98278, 100076, 98615, 100157, 287, 97935, 98715, 100138, 292, 100158, 93541, 20097, 96960, 97035, 97004, 177, 66838, 95929, 10620, 1595, 87150, 1664, 69114, 30122, 61766, 69962, 98553, 51017, 14271, 91197, 69778, 402, 80952],
      [246, 442, 4259, 85203, 4249, 345],
      [10445, 97935, 98278, 100076, 98615, 100157, 292, 61872, 287, 98715, 100138, 100158, 93541, 10634, 20097, 32127, 17158, 87149, 4163, 4265, 17287, 23721, 100160, 35129, 46956, 47031, 125, 4261, 4161, 100115, 23117]
    ] (by decide +kernel)

private theorem block100162 {env : Nat → Bool}
    (prior : PrefixSat database env 100162) : PrefixSat database env 100170 :=
  Rup.checkBlock_sound prior
    [
      [70923, 3502, 4161],
      [10445, 97935, 98278, 100076, 98615, 100157, 292, 61872, 287, 98715, 100138, 100158, 93541, 10634, 20097, 46933, 29045, 100162, 95929, 4161, 83757, 100073, 87150, 10620, 98924, 69789, 4261],
      [4265, 95929, 8315, 96661, 69120, 180, 1596, 4307],
      [97935, 100163, 61765, 1665, 98278, 100076, 98615, 100157, 292, 1596, 1595, 4307, 1664, 100161, 61766],
      [10445, 97935, 98278, 98715, 100076, 98615, 100138, 100157, 292, 287, 100158, 93541, 100163, 61765, 1665, 100164, 17158, 87149, 83757, 23117, 87150, 98553, 10620, 174],
      [98278, 100076, 98615, 100157, 287, 97935, 98715, 100138, 292, 100158, 93541, 66838, 100166, 69123, 100159, 100165],
      [97935, 98278, 98715, 100076, 98615, 100138, 100157, 287, 292, 100158, 93541, 100167, 96960, 69117, 69133, 100165],
      [96960, 97059, 1664, 4261, 4259, 61766, 95929, 82816, 67655, 246, 4163, 65723, 17287]
    ] (by decide +kernel)

private theorem block100170 {env : Nat → Bool}
    (prior : PrefixSat database env 100170) : PrefixSat database env 100178 :=
  Rup.checkBlock_sound prior
    [
      [16143, 98941],
      [3502, 350, 61765, 53836, 1655, 1602, 74070, 66165, 579, 14025],
      [1595, 96960, 100168, 20097, 96962, 26063, 32127, 17240, 6877, 61781, 100169, 100170, 1521, 1498, 10667, 83757, 69114, 84093, 4255, 96837, 10635, 4247, 4249, 10675, 4068, 79737, 1601, 61761, 34, 1654, 1656, 92315, 61766, 99642, 283, 53378, 334, 2778, 4429, 96919, 94096, 99483, 100171, 4265, 4378, 4307, 66235, 1602, 61765, 1655],
      [4068, 2180, 1655, 4265, 94756, 4307, 66235, 1596, 2162, 1654],
      [1653, 50870, 75417, 2143, 10634, 4259, 100173, 70923, 2162, 1654, 1596, 97918, 69645, 65723, 246],
      [6877, 97904, 3473, 4255, 169, 1510, 29045, 97917, 83839, 4155, 91811, 16232, 46571, 99730, 42687, 462, 16540, 89966],
      [10667, 1515, 3474, 3473, 4255, 6877, 29045, 100168, 71852, 65307, 58861, 434, 169, 42683, 58532, 97904, 100175, 44092, 91811, 53899, 97906, 90674, 42680],
      [2908, 35156, 23721, 17161, 246, 1769, 54249]
    ] (by decide +kernel)

private theorem block100178 {env : Nat → Bool}
    (prior : PrefixSat database env 100178) : PrefixSat database env 100186 :=
  Rup.checkBlock_sound prior
    [
      [6877, 66194, 87801, 62846, 96960, 99876, 100168, 100176, 10635, 26530, 70923, 1601, 1643, 2143, 100177, 2162, 89001, 1644, 1602],
      [4265, 4307, 66194, 62846, 10635, 26530, 1602, 1644, 2162, 54243, 4378, 1645, 2180, 44900, 69680, 71828],
      [87801, 4068, 2180, 1645, 100168, 4378, 16304, 95055, 95050],
      [1595, 96960, 99876, 29045, 100168, 87801, 100172, 62846, 66194, 10667, 100174, 3473, 1515, 6877, 4255, 3474, 100178, 4265, 4307, 1596, 1643, 2143, 100179, 71852, 65307, 58861, 169, 42683, 100180, 392, 100081, 100175, 222],
      [4265, 66192, 4307, 66235, 1602, 2162, 1644],
      [69118, 96960, 87801, 62846, 62643, 2143, 4304, 3473, 4261, 4259, 4255, 100182, 44947, 100177, 2162, 4163, 1644, 4307, 1602],
      [238, 70923, 69114, 61765, 1655, 1515, 6877, 3474, 92536],
      [69118, 55916, 1602, 100184, 96205, 4259, 3473, 4304, 4255, 1608, 44947, 82351]
    ] (by decide +kernel)

private theorem block100186 {env : Nat → Bool}
    (prior : PrefixSat database env 100186) : PrefixSat database env 100194 :=
  Rup.checkBlock_sound prior
    [
      [96960, 100185, 4307, 20097, 96205, 4259, 3473, 6877, 68460, 4255, 92536, 70809, 68544, 2908, 17287, 26602, 483, 402, 188, 96909, 4165],
      [87801, 69118, 1601, 1643, 100183, 96960, 100185, 4307, 4163, 100186, 238, 100177, 69114, 43419, 1515, 6877, 3474, 92536],
      [87801, 69118, 1601, 1643, 100183, 96960, 100168, 100187, 4261, 4304, 87772, 61781, 88018, 61156, 98966, 4373, 99849, 82351, 16072],
      [96960, 87801, 4261, 99849, 4304, 87772, 61781, 88018, 98966, 61156],
      [6877, 98966, 92536, 3474],
      [4068, 61761, 1656, 1655, 63723, 61765, 66235],
      [96960, 100168, 87801, 100181, 69118, 1601, 1643, 100183, 100188, 4265, 4307, 1602, 61682, 100189, 100191, 6877, 100190, 4259, 4304, 87422, 1608, 66235, 82351],
      [69118, 1601, 57555, 61766, 68460, 1654, 4259, 100190]
    ] (by decide +kernel)

private theorem block100194 {env : Nat → Bool}
    (prior : PrefixSat database env 100194) : PrefixSat database env 100202 :=
  Rup.checkBlock_sound prior
    [
      [60780, 82351, 61765, 100193, 4261, 4373, 4304, 1607, 1655, 3473, 6877, 98966, 4255, 96255, 3474],
      [96960, 87801, 69118, 1601, 1643, 100194, 65329, 2143, 4304, 57555, 4261],
      [87801, 60780, 2162, 1644, 96960, 65329, 100195, 292, 297, 99876, 100168, 4261, 10635, 10634, 68805, 1601, 1602, 6877, 1643, 2143, 27001, 74070, 74313, 65875],
      [1601, 1602, 1643, 74482, 2143],
      [29045, 3137, 1023, 100168, 87801, 1653, 1643, 1510, 3473, 6877, 48623, 100176, 99349, 1596, 4255, 36, 71852, 10638, 97786, 232, 58862, 70639, 42683, 336, 392, 100175],
      [100192, 100195, 292, 297, 60780, 1595, 96960, 99876, 29045, 100168, 87801, 66194, 2162, 1644, 100196, 100197, 10634, 4259, 100198, 2143, 74482, 68451, 65888, 1596, 1654, 1510, 6877, 48623, 99349, 36, 71852, 97786, 95055, 95050],
      [1664, 95929, 61766, 65888],
      [60780, 61765, 6877, 1655, 100195, 297, 100168, 100200, 1521, 47064, 69114, 10675, 1601, 1602, 1654, 74482, 61766]
    ] (by decide +kernel)

private theorem block100202 {env : Nat → Bool}
    (prior : PrefixSat database env 100202) : PrefixSat database env 100210 :=
  Rup.checkBlock_sound prior
    [
      [1595, 100168, 100192, 60780, 61765, 100195, 292, 100199, 20097, 96962, 95639, 26063, 17240, 6877, 171, 100170, 1655, 1607, 100201, 4261, 10635, 97059, 83757, 1521],
      [100168, 96962, 96783, 4207, 96716],
      [96960, 99876, 29045, 292, 3137, 1023, 297, 4261, 2837, 100168, 87801, 65329, 66194, 68805, 2143, 10635, 3473, 6877, 48623, 2908, 42593, 41026, 4255, 187, 397, 39315, 65923, 5214, 65944, 13204, 71828, 68652, 37083, 92520, 92779, 4247, 53309, 55657, 58905, 87474, 16232, 42597, 99799, 1086, 4409],
      [87801, 4261, 10634, 1601, 1643, 100168, 29678, 61765, 1665, 100204, 96962, 100203, 6877, 1521, 1655, 83757, 1607, 10635],
      [2858, 1521, 61781, 83757, 10635],
      [3137, 100168, 36, 55997, 21070, 76473, 47025, 35344, 27545, 89772, 512],
      [100081, 100175, 222],
      [100168, 6877, 36, 3473, 4255, 48623, 1510, 29045, 3137, 97786, 1023, 69046, 100207, 83839, 100208, 92779, 53309, 58905, 10725, 16232, 6056, 68714, 4407, 1097]
    ] (by decide +kernel)

private theorem block100210 {env : Nat → Bool}
    (prior : PrefixSat database env 100210) : PrefixSat database env 100218 :=
  Rup.checkBlock_sound prior
    [
      [287, 100168, 6877, 36, 3473, 4255, 1510, 29045, 52901, 78108, 35344, 227, 16232, 387, 85565, 68714, 40287, 1097, 55852, 4407],
      [100168, 100210, 100208, 164],
      [287, 100168, 6877, 36, 3473, 4255, 48623, 1510, 29045, 100211, 4253, 29584, 68652, 73133, 97790, 12566, 387, 85565, 90502, 83839, 12574, 68714, 16095, 40287, 52912, 29667, 42891, 87],
      [100168, 6877, 36, 48623, 1510, 4406, 94092, 100209, 287, 4102, 100212, 17240, 17539, 37374, 44856, 98889, 85203, 35344, 16232, 387, 90090, 42597, 17149, 51729, 60350, 504, 94094, 4408, 4413, 94121, 97914],
      [100168, 6877, 36, 48623, 1510, 29045, 65426, 100213, 10613, 16537, 65923, 26063, 23292, 1023, 287, 10610, 58905, 90674, 4155, 100081, 35344],
      [100168, 6877, 36, 3473, 4255, 48623, 29045, 71828, 4157, 98916, 48689, 53899, 29642, 44092, 100208],
      [87801, 1643, 4261, 10634, 2934, 96960, 99876, 29045, 100168, 100206, 100203, 65329, 66194, 54145, 2143, 10635, 3473, 48623, 4255, 26688, 346, 100215, 100214, 4307, 1602, 1644, 2162, 55404, 50995, 22082, 68652, 93494, 58905, 19561, 100211, 1023, 3137],
      [100202, 100168, 4261, 10634, 1601, 100205, 100216, 99096, 97059, 96962, 6877]
    ] (by decide +kernel)

private theorem block100218 {env : Nat → Bool}
    (prior : PrefixSat database env 100218) : PrefixSat database env 100226 :=
  Rup.checkBlock_sound prior
    [
      [100168, 6877, 38719, 96962, 100215, 66194],
      [2934, 2908, 1769, 52751, 47003, 75341, 57781, 2888, 1768, 305, 16128, 70017, 97114],
      [96960, 99876, 100218, 100168, 99868, 2143, 1511, 95983, 99223, 76427, 2162, 10634, 1654, 4259, 1596, 4307, 100219, 98213, 4263, 97113, 99533, 246],
      [2934, 2887, 1894, 52751, 51651, 98511, 92132, 11528, 69248, 59710, 124, 305, 99432, 14451, 76880, 81409, 42498],
      [100168, 96962, 20097, 26063, 17240, 100170, 32127, 96960, 99876, 100218, 100219, 4259, 97059, 1521, 10667, 69114, 68504, 84093, 96837, 4247, 4249, 79737, 99147, 92315, 99642, 96936],
      [1596, 1602, 1665, 10634, 1521, 4259, 83757],
      [100221, 100222, 4263],
      [1664, 1654, 1521, 1601, 83757, 10634, 4259]
    ] (by decide +kernel)

private theorem block100226 {env : Nat → Bool}
    (prior : PrefixSat database env 100226) : PrefixSat database env 100234 :=
  Rup.checkBlock_sound prior
    [
      [100202, 1595, 96960, 99876, 100168, 100217, 97060, 100218, 1653, 1655, 100220, 20097, 96962, 26063, 17240, 100170, 100223, 100225, 61766, 95983, 100224, 4307],
      [20097, 2832, 96960, 100168, 2858, 86839, 70388, 1521, 1498, 10667, 69114, 4255, 96635, 234, 68683, 346, 10895],
      [100227, 69118, 96960, 86839, 70388, 1511, 98209, 1655, 1602, 97504, 100219, 4263, 98213, 97531, 238, 97113, 96783, 98911, 4207, 89247, 89059],
      [96960, 100228, 6877, 46979, 100190, 66193, 44232, 4259, 82351, 4304, 87422, 1608, 97531],
      [69118, 2934, 96960, 87801, 100229, 65329, 62643, 4304, 3473, 6877, 46979, 4259, 4255, 66193, 352, 66192, 20149],
      [87801, 69118, 1601, 1643, 100195, 100230, 61766, 2143, 68460, 1654, 4259, 100190],
      [96960, 100168, 87801, 100202, 100226, 100195, 100231, 4261, 4304, 87772, 65329, 61781, 88018, 100189, 61156, 19329, 98966, 82351, 4373],
      [4306, 69130, 4371, 37191, 61682]
    ] (by decide +kernel)

private theorem block100234 {env : Nat → Bool}
    (prior : PrefixSat database env 100234) : PrefixSat database env 100242 :=
  Rup.checkBlock_sound prior
    [
      [69126, 69199, 31832, 4528, 60131, 68646, 99946],
      [4528, 69126, 69199, 100234, 450, 190, 59748, 42534],
      [4261, 90407, 4370, 68417, 100233, 100235, 4371, 61682, 60915, 98995, 65888],
      [6877, 63328, 98966, 3474, 97852, 97033],
      [96960, 100168, 87801, 4261, 4304, 90407, 2867, 65329, 100236, 100237, 1653, 61781, 98910, 86520, 61764, 100235, 246, 238, 1606, 99315, 43419],
      [295, 96783],
      [96960, 100168, 100227, 100190, 86839, 100239, 96655, 96635],
      [2910, 91869, 97925, 17167, 36029, 1775]
    ] (by decide +kernel)

private theorem block100242 {env : Nat → Bool}
    (prior : PrefixSat database env 100242) : PrefixSat database env 100250 :=
  Rup.checkBlock_sound prior
    [
      [2934, 1905, 100241, 10698, 42860, 91867, 68405, 4222, 408, 12620, 94669, 1915],
      [17166, 12620, 13632, 33243, 1916, 404, 309, 29346, 30197, 69136],
      [69118, 2866, 3314, 57227, 90453],
      [99735, 30706, 100244, 99500, 251, 29977, 68780, 1926, 69139, 1775],
      [409, 309, 57227, 2966, 4167, 62466, 1847, 313, 69158],
      [99735, 100243, 2934, 2896, 100245, 17162, 404, 10654, 100246, 30208, 68780, 42481, 22534, 1926],
      [1906, 2934, 69118, 100242, 2124, 1642, 1600, 6723, 63357, 99735, 100243, 100247, 1916, 1769, 30076, 77178, 20721, 69136, 17162, 409, 309, 251, 2966, 26015, 1848, 312, 10663, 69152, 34886, 1853, 10654],
      [69118, 100248, 4306, 69130, 1600, 1642, 2124, 1905, 47072, 29265, 8038, 63344, 70191, 68921, 33600, 309, 69136, 20228]
    ] (by decide +kernel)

private theorem blocks99482 {env : Nat → Bool}
    (prior : PrefixSat database env 99482) : PrefixSat database env 99738 :=
  block99730 (block99722 (block99714 (block99706 (block99698 (block99690 (block99682 (block99674 (block99666 (block99658 (block99650 (block99642 (block99634 (block99626 (block99618 (block99610 (block99602 (block99594 (block99586 (block99578 (block99570 (block99562 (block99554 (block99546 (block99538 (block99530 (block99522 (block99514 (block99506 (block99498 (block99490 (block99482 (prior))))))))))))))))))))))))))))))))

private theorem blocks99738 {env : Nat → Bool}
    (prior : PrefixSat database env 99738) : PrefixSat database env 99994 :=
  block99986 (block99978 (block99970 (block99962 (block99954 (block99946 (block99938 (block99930 (block99922 (block99914 (block99906 (block99898 (block99890 (block99882 (block99874 (block99866 (block99858 (block99850 (block99842 (block99834 (block99826 (block99818 (block99810 (block99802 (block99794 (block99786 (block99778 (block99770 (block99762 (block99754 (block99746 (block99738 (prior))))))))))))))))))))))))))))))))

private theorem blocks99994 {env : Nat → Bool}
    (prior : PrefixSat database env 99994) : PrefixSat database env 100250 :=
  block100242 (block100234 (block100226 (block100218 (block100210 (block100202 (block100194 (block100186 (block100178 (block100170 (block100162 (block100154 (block100146 (block100138 (block100130 (block100122 (block100114 (block100106 (block100098 (block100090 (block100082 (block100074 (block100066 (block100058 (block100050 (block100042 (block100034 (block100026 (block100018 (block100010 (block100002 (block99994 (prior))))))))))))))))))))))))))))))))

theorem through100250 {env : Nat → Bool}
    (pref : PrefixSat database env 99482) : PrefixSat database env 100250 := by
  have pref1 := blocks99482 pref
  have pref2 := blocks99738 pref1
  have pref3 := blocks99994 pref2
  exact pref3

end Erdos142Kernel.Wave4R75B48
