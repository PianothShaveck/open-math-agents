import RotData
namespace A271775.Geometry
set_option maxRecDepth 32000
set_option maxHeartbeats 0
private theorem cross0 : cross classes3 classes7 classes11 252201579132747776 = true := by decide +kernel
private theorem cross1 : cross classes3 classes7 classes11 7969209665401568112739 = true := by decide +kernel
private theorem cross2 : cross classes3 classes7 classes11 7969209665402071429219 = true := by decide +kernel
private theorem cross3 : cross classes3 classes7 classes11 159084937117231792005155 = true := by decide +kernel
private theorem cross4 : cross classes3 classes7 classes11 164721161196903293618553880 = true := by decide +kernel
private theorem cross5 : cross classes3 classes7 classes11 203099537875450080136399128 = true := by decide +kernel
private theorem cross6 : cross classes3 classes7 classes11 203099537875590817616365848 = true := by decide +kernel
private theorem cross7 : cross classes3 classes7 classes11 203099538452051569919789080 = true := by decide +kernel
private theorem cross8 : cross classes3 classes7 classes11 222442350989284131752378368 = true := by decide +kernel
private theorem cross9 : cross classes3 classes7 classes11 783467753295811300892477704 = true := by decide +kernel
private theorem cross10 : cross classes3 classes7 classes11 9903546582662828722212839587 = true := by decide +kernel
private theorem cross11 : cross classes3 classes7 classes11 9903846497033739061171102753 = true := by decide +kernel
private theorem cross12 : cross classes3 classes7 classes11 79702066162715004681003863064 = true := by decide +kernel
private theorem cross13 : cross classes3 classes7 classes11 99509106823560639537542728720 = true := by decide +kernel
private theorem cross14 : cross classes3 classes7 classes11 41873118962620658943966004422115433 = true := by decide +kernel
private theorem cross15 : cross classes3 classes7 classes11 41873435875270718302656063028068449 = true := by decide +kernel
private theorem cross16 : cross classes3 classes7 classes11 42349800154156732682465453822574639 = true := by decide +kernel
private theorem cross17 : cross classes3 classes7 classes11 42349800154808419256538256002646571 = true := by decide +kernel
private theorem cross18 : cross classes3 classes7 classes11 42349800157367941893063939327541803 = true := by decide +kernel
private theorem cross19 : cross classes3 classes7 classes11 52085322101597879232212803476521773 = true := by decide +kernel
private theorem cross20 : cross classes3 classes7 classes11 52085641490109127695731383578792032 = true := by decide +kernel
private theorem cross21 : cross classes3 classes7 classes11 52409840655237416493064489506177385 = true := by decide +kernel
private theorem cross22 : cross classes3 classes7 classes11 52735626861932814864758653738549768 = true := by decide +kernel
private theorem cross23 : cross classes3 classes7 classes11 54681789919376541509996631743270944 = true := by decide +kernel
private theorem cross24 : cross classes3 classes7 classes11 743472616975269496061340097220706403 = true := by decide +kernel
private theorem cross25 : cross classes3 classes7 classes11 1329065711983843706055686099814318336 = true := by decide +kernel
private theorem cross26 : cross classes3 classes7 classes11 1329227995784915872903807060280344576 = true := by decide +kernel
theorem all_cross : angles.all (fun tm => cross classes3 classes7 classes11 tm.2) = true := by
  simp only [angles,List.all_cons,List.all_nil,cross0,cross1,cross2,cross3,cross4,cross5,cross6,cross7,cross8,cross9,cross10,cross11,cross12,cross13,cross14,cross15,cross16,cross17,cross18,cross19,cross20,cross21,cross22,cross23,cross24,cross25,cross26,Bool.and_self]
end A271775.Geometry
