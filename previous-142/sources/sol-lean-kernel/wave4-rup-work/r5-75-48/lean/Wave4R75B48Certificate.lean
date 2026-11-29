module

public import Wave4R75B48Part1
public import Wave4R75B48Part2
public import Wave4R75B48Part3
public import Wave4R75B48Part4
public import Wave4R75B48Part5
public import Wave4R75B48Part6
public import Wave4R75B48Part7
public import Wave4R75B48Part8
public import Wave4R75B48Part9
public import Wave4R75B48Part10
public import Wave4R75B48Part11
public import Wave4R75B48Part12
public import Wave4R75B48Part13
public import Wave4R75B48Part14
public import Wave4R75B48Part15
public import Wave4R75B48Part16
public import Wave4R75B48Part17
public import Wave4R75B48Part18
public import Wave4R75B48Part19
public import Wave4R75B48Part20
public import Wave4R75B48Part21
public import Wave4R75B48Part22
public import Wave4R75B48Part23
public import Wave4R75B48Part24
public import Wave4R75B48Part25
public import Wave4R75B48Part26
public import Wave4R75B48Part27
public import Wave4R75B48Part28
public import Wave4R75B48Part29
public import Wave4R75B48Part30
public import Wave4R75B48Part31
public import Wave4R75B48Part32
public import Wave4R75B48Part33
public import Wave4R75B48Part34
public import Wave4R75B48Part35
public import Wave4R75B48Part36
public import Wave4R75B48Part37
public import Wave4R75B48Part38
public import Wave4R75B48Part39
public import Wave4R75B48Part40
public import Wave4R75B48Part41
public import Wave4R75B48Part42
public import Wave4R75B48Part43
public import Wave4R75B48Part44
public import Wave4R75B48Part45
public import Wave4R75B48Part46
public import Wave4R75B48Part47
public import Wave4R75B48Part48
public import Wave4R75B48Part49
public import Wave4R75B48Part50
public import Wave4R75B48Part51
public import Wave4R75B48Part52
public import Wave4R75B48Part53
public import Wave4R75B48Part54
public import Wave4R75B48Part55
public import Wave4R75B48Part56
public import Wave4R75B48Part57
public import Wave4R75B48Part58
public import Wave4R75B48Part59
public import Wave4R75B48Part60
public import Wave4R75B48Part61
public import Wave4R75B48Part62
public import Wave4R75B48Part63
public import Wave4R75B48Part64
public import Wave4R75B48Part65
public import Wave4R75B48Part66
public import Wave4R75B48Part67
public import Wave4R75B48Part68
public import Wave4R75B48Part69
public import Wave4R75B48Part70
public import Wave4R75B48Part71
public import Wave4R75B48Part72
public import Wave4R75B48Part73
public import Wave4R75B48Part74
public import Wave4R75B48Part75
public import Wave4R75B48Part76
public import Wave4R75B48Part77
public import Wave4R75B48Part78
public import Wave4R75B48Part79
public import Wave4R75B48Part80
public import Wave4R75B48Part81
public import Wave4R75B48Part82
public import Wave4R75B48Part83
public import Wave4R75B48Part84
public import Wave4R75B48Part85
public import Wave4R75B48Part86
public import Wave4R75B48Part87
public import Wave4R75B48Part88
public import Wave4R75B48Part89
public import Wave4R75B48Part90
public import Wave4R75B48Part91
public import Wave4R75B48Part92
public import Wave4R75B48Part93
public import Wave4R75B48Part94
public import Wave4R75B48Part95
public import Wave4R75B48Part96
public import Wave4R75B48Part97
public import Wave4R75B48Part98
public import Wave4R75B48Part99
public import Wave4R75B48Part100
public import Wave4R75B48Part101
public import Wave4R75B48Part102
public import Wave4R75B48Part103
public import Wave4R75B48Part104
public import Wave4R75B48Part105
public import Wave4R75B48Part106
public import Wave4R75B48Part107
public import Wave4R75B48Part108
public import Wave4R75B48Part109
public import Wave4R75B48Part110
public import Wave4R75B48Part111
public import Wave4R75B48Part112
public import Wave4R75B48Part113
public import Wave4R75B48Part114
public import Wave4R75B48Part115
public import Wave4R75B48Part116
public import Wave4R75B48Part117
public import Wave4R75B48Part118
public import Wave4R75B48Part119
public import Wave4R75B48Part120
public import Wave4R75B48Part121
public import Wave4R75B48Part122
public import Wave4R75B48Part123
public import Wave4R75B48Part124
public import Wave4R75B48Part125
public import Wave4R75B48Part126
public import Wave4R75B48Part127
public import Wave4R75B48Part128
public import Wave4R75B48Part129
public import Wave4R75B48Part130
public import Wave4R75B48Part131
public import Wave4R75B48Part132
public import Wave4R75B48Part133
public import Wave4R75B48Part134
public import Wave4R75B48Part135
public import Wave4R75B48Part136
public import Wave4R75B48Part137
public import Wave4R75B48Part138
public import Wave4R75B48Part139
public import Wave4R75B48Part140
public import Wave4R75B48Part141
public import Wave4R75B48Part142
public import Wave4R75B48Part143
public import Wave4R75B48Part144
public import Wave4R75B48Part145
public import Wave4R75B48Part146
public import Wave4R75B48Part147
public import Wave4R75B48Part148
public import Wave4R75B48Part149
public import Wave4R75B48Part150
public import Wave4R75B48Part151
public import Wave4R75B48Part152
public import Wave4R75B48Part153
public import Wave4R75B48Part154
public import Wave4R75B48Part155
public import Wave4R75B48Part156
public import Wave4R75B48Part157
public import Wave4R75B48Part158
public import Wave4R75B48Part159
public import Wave4R75B48Part160
public import Wave4R75B48Part161
public import Wave4R75B48Part162
public import Wave4R75B48Part163
public import Wave4R75B48Part164
public import Wave4R75B48Part165

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave4R75B48

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem unsat (cnf : CNF Nat) (h : cnf.clauses.size = 2714)
    (matching : Rup.inputsMatch database cnf) : cnf.Unsat := by
  apply Rup.refute (db := database) (idx := 128993) (by decide +kernel)
  intro env sat
  have pref0 : PrefixSat database env 2714 := by
    rw [← h]
    exact Rup.inputs_of_cnf matching sat
  have pref1 := through3482 pref0
  have pref2 := through4250 pref1
  have pref3 := through5018 pref2
  have pref4 := through5786 pref3
  have pref5 := through6554 pref4
  have pref6 := through7322 pref5
  have pref7 := through8090 pref6
  have pref8 := through8858 pref7
  have pref9 := through9626 pref8
  have pref10 := through10394 pref9
  have pref11 := through11162 pref10
  have pref12 := through11930 pref11
  have pref13 := through12698 pref12
  have pref14 := through13466 pref13
  have pref15 := through14234 pref14
  have pref16 := through15002 pref15
  have pref17 := through15770 pref16
  have pref18 := through16538 pref17
  have pref19 := through17306 pref18
  have pref20 := through18074 pref19
  have pref21 := through18842 pref20
  have pref22 := through19610 pref21
  have pref23 := through20378 pref22
  have pref24 := through21146 pref23
  have pref25 := through21914 pref24
  have pref26 := through22682 pref25
  have pref27 := through23450 pref26
  have pref28 := through24218 pref27
  have pref29 := through24986 pref28
  have pref30 := through25754 pref29
  have pref31 := through26522 pref30
  have pref32 := through27290 pref31
  have pref33 := through28058 pref32
  have pref34 := through28826 pref33
  have pref35 := through29594 pref34
  have pref36 := through30362 pref35
  have pref37 := through31130 pref36
  have pref38 := through31898 pref37
  have pref39 := through32666 pref38
  have pref40 := through33434 pref39
  have pref41 := through34202 pref40
  have pref42 := through34970 pref41
  have pref43 := through35738 pref42
  have pref44 := through36506 pref43
  have pref45 := through37274 pref44
  have pref46 := through38042 pref45
  have pref47 := through38810 pref46
  have pref48 := through39578 pref47
  have pref49 := through40346 pref48
  have pref50 := through41114 pref49
  have pref51 := through41882 pref50
  have pref52 := through42650 pref51
  have pref53 := through43418 pref52
  have pref54 := through44186 pref53
  have pref55 := through44954 pref54
  have pref56 := through45722 pref55
  have pref57 := through46490 pref56
  have pref58 := through47258 pref57
  have pref59 := through48026 pref58
  have pref60 := through48794 pref59
  have pref61 := through49562 pref60
  have pref62 := through50330 pref61
  have pref63 := through51098 pref62
  have pref64 := through51866 pref63
  have pref65 := through52634 pref64
  have pref66 := through53402 pref65
  have pref67 := through54170 pref66
  have pref68 := through54938 pref67
  have pref69 := through55706 pref68
  have pref70 := through56474 pref69
  have pref71 := through57242 pref70
  have pref72 := through58010 pref71
  have pref73 := through58778 pref72
  have pref74 := through59546 pref73
  have pref75 := through60314 pref74
  have pref76 := through61082 pref75
  have pref77 := through61850 pref76
  have pref78 := through62618 pref77
  have pref79 := through63386 pref78
  have pref80 := through64154 pref79
  have pref81 := through64922 pref80
  have pref82 := through65690 pref81
  have pref83 := through66458 pref82
  have pref84 := through67226 pref83
  have pref85 := through67994 pref84
  have pref86 := through68762 pref85
  have pref87 := through69530 pref86
  have pref88 := through70298 pref87
  have pref89 := through71066 pref88
  have pref90 := through71834 pref89
  have pref91 := through72602 pref90
  have pref92 := through73370 pref91
  have pref93 := through74138 pref92
  have pref94 := through74906 pref93
  have pref95 := through75674 pref94
  have pref96 := through76442 pref95
  have pref97 := through77210 pref96
  have pref98 := through77978 pref97
  have pref99 := through78746 pref98
  have pref100 := through79514 pref99
  have pref101 := through80282 pref100
  have pref102 := through81050 pref101
  have pref103 := through81818 pref102
  have pref104 := through82586 pref103
  have pref105 := through83354 pref104
  have pref106 := through84122 pref105
  have pref107 := through84890 pref106
  have pref108 := through85658 pref107
  have pref109 := through86426 pref108
  have pref110 := through87194 pref109
  have pref111 := through87962 pref110
  have pref112 := through88730 pref111
  have pref113 := through89498 pref112
  have pref114 := through90266 pref113
  have pref115 := through91034 pref114
  have pref116 := through91802 pref115
  have pref117 := through92570 pref116
  have pref118 := through93338 pref117
  have pref119 := through94106 pref118
  have pref120 := through94874 pref119
  have pref121 := through95642 pref120
  have pref122 := through96410 pref121
  have pref123 := through97178 pref122
  have pref124 := through97946 pref123
  have pref125 := through98714 pref124
  have pref126 := through99482 pref125
  have pref127 := through100250 pref126
  have pref128 := through101018 pref127
  have pref129 := through101786 pref128
  have pref130 := through102554 pref129
  have pref131 := through103322 pref130
  have pref132 := through104090 pref131
  have pref133 := through104858 pref132
  have pref134 := through105626 pref133
  have pref135 := through106394 pref134
  have pref136 := through107162 pref135
  have pref137 := through107930 pref136
  have pref138 := through108698 pref137
  have pref139 := through109466 pref138
  have pref140 := through110234 pref139
  have pref141 := through111002 pref140
  have pref142 := through111770 pref141
  have pref143 := through112538 pref142
  have pref144 := through113306 pref143
  have pref145 := through114074 pref144
  have pref146 := through114842 pref145
  have pref147 := through115610 pref146
  have pref148 := through116378 pref147
  have pref149 := through117146 pref148
  have pref150 := through117914 pref149
  have pref151 := through118682 pref150
  have pref152 := through119450 pref151
  have pref153 := through120218 pref152
  have pref154 := through120986 pref153
  have pref155 := through121754 pref154
  have pref156 := through122522 pref155
  have pref157 := through123290 pref156
  have pref158 := through124058 pref157
  have pref159 := through124826 pref158
  have pref160 := through125594 pref159
  have pref161 := through126362 pref160
  have pref162 := through127130 pref161
  have pref163 := through127898 pref162
  have pref164 := through128666 pref163
  have pref165 := through128994 pref164
  exact pref165

end Erdos142Kernel.Wave4R75B48

#print axioms Erdos142Kernel.Wave4R75B48.unsat
