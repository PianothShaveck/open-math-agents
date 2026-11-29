module

public import Wave4R75B48Data1
public import Wave4R75B48Data2
public import Wave4R75B48Data3
public import Wave4R75B48Data4
public import Wave4R75B48Data5
public import Wave4R75B48Data6
public import Wave4R75B48Data7
public import Wave4R75B48Data8
public import Wave4R75B48Data9
public import Wave4R75B48Data10
public import Wave4R75B48Data11
public import Wave4R75B48Data12
public import Wave4R75B48Data13
public import Wave4R75B48Data14
public import Wave4R75B48Data15
public import Wave4R75B48Data16
public import Wave4R75B48Data17
public import Wave4R75B48Data18
public import Wave4R75B48Data19
public import Wave4R75B48Data20
public import Wave4R75B48Data21
public import Wave4R75B48Data22
public import Wave4R75B48Data23
public import Wave4R75B48Data24
public import Wave4R75B48Data25
public import Wave4R75B48Data26
public import Wave4R75B48Data27
public import Wave4R75B48Data28
public import Wave4R75B48Data29
public import Wave4R75B48Data30
public import Wave4R75B48Data31
public import Wave4R75B48Data32
public import Wave4R75B48Data33
public import Wave4R75B48Data34
public import Wave4R75B48Data35
public import Wave4R75B48Data36
public import Wave4R75B48Data37
public import Wave4R75B48Data38
public import Wave4R75B48Data39
public import Wave4R75B48Data40
public import Wave4R75B48Data41
public import Wave4R75B48Data42
public import Wave4R75B48Data43
public import Wave4R75B48Data44
public import Wave4R75B48Data45
public import Wave4R75B48Data46
public import Wave4R75B48Data47
public import Wave4R75B48Data48
public import Wave4R75B48Data49
public import Wave4R75B48Data50
public import Wave4R75B48Data51
public import Wave4R75B48Data52
public import Wave4R75B48Data53
public import Wave4R75B48Data54
public import Wave4R75B48Data55
public import Wave4R75B48Data56
public import Wave4R75B48Data57
public import Wave4R75B48Data58
public import Wave4R75B48Data59
public import Wave4R75B48Data60
public import Wave4R75B48Data61
public import Wave4R75B48Data62
public import Wave4R75B48Data63

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave4R75B48

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

noncomputable def database (i : Nat) : Clause :=
  (bif i.blt 63488 then (bif i.blt 30720 then (bif i.blt 14336 then (bif i.blt 6144 then (bif i.blt 2048 then Wave4R75B48Data1.database i else (bif i.blt 4096 then Wave4R75B48Data2.database (i - 2048) else Wave4R75B48Data3.database (i - 4096))) else (bif i.blt 10240 then (bif i.blt 8192 then Wave4R75B48Data4.database (i - 6144) else Wave4R75B48Data5.database (i - 8192)) else (bif i.blt 12288 then Wave4R75B48Data6.database (i - 10240) else Wave4R75B48Data7.database (i - 12288)))) else (bif i.blt 22528 then (bif i.blt 18432 then (bif i.blt 16384 then Wave4R75B48Data8.database (i - 14336) else Wave4R75B48Data9.database (i - 16384)) else (bif i.blt 20480 then Wave4R75B48Data10.database (i - 18432) else Wave4R75B48Data11.database (i - 20480))) else (bif i.blt 26624 then (bif i.blt 24576 then Wave4R75B48Data12.database (i - 22528) else Wave4R75B48Data13.database (i - 24576)) else (bif i.blt 28672 then Wave4R75B48Data14.database (i - 26624) else Wave4R75B48Data15.database (i - 28672))))) else (bif i.blt 47104 then (bif i.blt 38912 then (bif i.blt 34816 then (bif i.blt 32768 then Wave4R75B48Data16.database (i - 30720) else Wave4R75B48Data17.database (i - 32768)) else (bif i.blt 36864 then Wave4R75B48Data18.database (i - 34816) else Wave4R75B48Data19.database (i - 36864))) else (bif i.blt 43008 then (bif i.blt 40960 then Wave4R75B48Data20.database (i - 38912) else Wave4R75B48Data21.database (i - 40960)) else (bif i.blt 45056 then Wave4R75B48Data22.database (i - 43008) else Wave4R75B48Data23.database (i - 45056)))) else (bif i.blt 55296 then (bif i.blt 51200 then (bif i.blt 49152 then Wave4R75B48Data24.database (i - 47104) else Wave4R75B48Data25.database (i - 49152)) else (bif i.blt 53248 then Wave4R75B48Data26.database (i - 51200) else Wave4R75B48Data27.database (i - 53248))) else (bif i.blt 59392 then (bif i.blt 57344 then Wave4R75B48Data28.database (i - 55296) else Wave4R75B48Data29.database (i - 57344)) else (bif i.blt 61440 then Wave4R75B48Data30.database (i - 59392) else Wave4R75B48Data31.database (i - 61440)))))) else (bif i.blt 96256 then (bif i.blt 79872 then (bif i.blt 71680 then (bif i.blt 67584 then (bif i.blt 65536 then Wave4R75B48Data32.database (i - 63488) else Wave4R75B48Data33.database (i - 65536)) else (bif i.blt 69632 then Wave4R75B48Data34.database (i - 67584) else Wave4R75B48Data35.database (i - 69632))) else (bif i.blt 75776 then (bif i.blt 73728 then Wave4R75B48Data36.database (i - 71680) else Wave4R75B48Data37.database (i - 73728)) else (bif i.blt 77824 then Wave4R75B48Data38.database (i - 75776) else Wave4R75B48Data39.database (i - 77824)))) else (bif i.blt 88064 then (bif i.blt 83968 then (bif i.blt 81920 then Wave4R75B48Data40.database (i - 79872) else Wave4R75B48Data41.database (i - 81920)) else (bif i.blt 86016 then Wave4R75B48Data42.database (i - 83968) else Wave4R75B48Data43.database (i - 86016))) else (bif i.blt 92160 then (bif i.blt 90112 then Wave4R75B48Data44.database (i - 88064) else Wave4R75B48Data45.database (i - 90112)) else (bif i.blt 94208 then Wave4R75B48Data46.database (i - 92160) else Wave4R75B48Data47.database (i - 94208))))) else (bif i.blt 112640 then (bif i.blt 104448 then (bif i.blt 100352 then (bif i.blt 98304 then Wave4R75B48Data48.database (i - 96256) else Wave4R75B48Data49.database (i - 98304)) else (bif i.blt 102400 then Wave4R75B48Data50.database (i - 100352) else Wave4R75B48Data51.database (i - 102400))) else (bif i.blt 108544 then (bif i.blt 106496 then Wave4R75B48Data52.database (i - 104448) else Wave4R75B48Data53.database (i - 106496)) else (bif i.blt 110592 then Wave4R75B48Data54.database (i - 108544) else Wave4R75B48Data55.database (i - 110592)))) else (bif i.blt 120832 then (bif i.blt 116736 then (bif i.blt 114688 then Wave4R75B48Data56.database (i - 112640) else Wave4R75B48Data57.database (i - 114688)) else (bif i.blt 118784 then Wave4R75B48Data58.database (i - 116736) else Wave4R75B48Data59.database (i - 118784))) else (bif i.blt 124928 then (bif i.blt 122880 then Wave4R75B48Data60.database (i - 120832) else Wave4R75B48Data61.database (i - 122880)) else (bif i.blt 126976 then Wave4R75B48Data62.database (i - 124928) else Wave4R75B48Data63.database (i - 126976)))))))

end Erdos142Kernel.Wave4R75B48
