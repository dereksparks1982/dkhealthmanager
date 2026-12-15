const version='0.4.1';
const safety='Persistent pain or unexplained breathlessness: seek medical assessment before starting. Stop for sharp pain, dizziness or unusual breathlessness. Chest pain, fainting or severe breathlessness require emergency care. Rest when ill or injured.';
class Exercise {
 final String name,muscles,dose,why,how,easier;
 final bool loaded;
 const Exercise(this.name,this.muscles,this.dose,this.why,this.how,this.easier,{this.loaded=false});
}
const exercises=<String,Exercise>{
 'wall':Exercise('Wall push-up','Chest, shoulders, triceps','5 reps','Build pushing strength.','Hands at chest height on wall; bend elbows slowly, push away.','Stand closer.'),
 'incline':Exercise('Incline push-up','Chest, shoulders, triceps','4 reps','Develop pushing strength.','Hands on a sturdy counter, body straight, bend elbows and push away.','Wall push-up.'),
 'pushup':Exercise('Floor push-up','Chest, shoulders, triceps, core','3 reps','Build whole-body pushing strength.','Hands under shoulders, trunk steady; lower and press in a comfortable range.','Incline push-up.'),
 'raise':Exercise('Dumbbell lateral raise','Side shoulders, stabilisers','4 reps','Build shoulder control.','Light weights, soft elbows, lift only to a comfortable height.','Practice unloaded.',loaded:true),
 'triceps':Exercise('Supported triceps kickback','Triceps, shoulder stabilisers','4 per side','Train elbow extension.','Support torso, keep upper arm steady, straighten elbow without swinging.','Practice unloaded.',loaded:true),
 'plank':Exercise('Incline plank','Core, shoulders','10 sec','Build trunk endurance.','Hands on sturdy counter, maintain a straight trunk and breathe normally.','Stand closer to counter.'),
 'bird':Exercise('Supported bird dog','Core, glutes, back stabilisers','4 per side','Build trunk stability.','Use sturdy counter; reach one limb at a time without twisting.','Small range.'),
 'balance':Exercise('Supported single-leg balance','Hips, ankles, stabilisers','10 sec per side','Practice balance.','Keep stable support within reach, lift one foot slightly.','Keep toes touching floor.'),
 'row':Exercise('Supported dumbbell row','Back, biceps, grip','5 per side','Balance pushing with pulling.','Support one hand on sturdy counter; hinge slightly and pull light weight toward hip.','Practice without weight.',loaded:true),
 'curl':Exercise('Dumbbell curl','Biceps, forearms','5 per side','Develop lifting strength.','Keep elbow near side, curl slowly without swinging.','Practice without weight.',loaded:true),
 'squat':Exercise('Chair sit-to-stand','Thighs, glutes, core','5 reps','Improve everyday leg strength.','Stable chair against wall; feet flat, stand, sit slowly.','Use hands or higher seat.'),
 'calf':Exercise('Supported calf raise','Calves, ankles','5 reps','Support walking.','Hold counter, raise heels gently, lower.','Seated or smaller range.'),
 'hinge':Exercise('Hip hinge','Glutes, hamstrings','5 reps','Learn controlled hip movement.','Soften knees, push hips back with neutral spine, return upright.','Small range.'),
 'march':Exercise('Supported march','Hips, balance, core','5 per side','Develop walking stability.','Hold counter and lift alternate knees comfortably.','Lift only slightly.'),
 'shoulder':Exercise('Shoulder blade squeeze','Upper back, stabilisers','5 reps','Practice posture.','Gently draw blades together, release.','Smaller range.'),
 'ankle':Exercise('Seated ankle movement','Ankles, calves, shins','5 each way','Maintain mobility.','Sit securely, point toes away and draw toward you.','Smaller range.'),
 'brace':Exercise('Standing side brace','Obliques, core','10 sec per side','Build trunk stability.','Press forearm gently into wall without leaning or holding breath.','Light pressure.'),
 'toe':Exercise('Supported toe raise','Shins, ankles','5 reps','Strengthen foot lift.','Hold counter, heels down, raise toes.','Seated.'),
 'hip':Exercise('Supported side leg raise','Outer hips, glutes','5 per side','Build lateral stability.','Hold counter; move leg gently sideways without leaning.','Small range.'),
 'reach':Exercise('Wall slide','Shoulders, upper back','5 reps','Practice shoulder mobility.','Slide hands up wall in comfortable range.','Short range.'),
 'hammer':Exercise('Hammer curl','Biceps, forearms','5 per side','Train neutral-grip lifting.','Palm inward, elbow still, curl and lower.','Without weight.',loaded:true),
 'carry':Exercise('Suitcase carry','Grip, obliques, core','10 sec per side','Train posture while carrying.','Hold light weight securely beside you, walk upright in clear space.','Walk unweighted.',loaded:true),
 'goblet':Exercise('Goblet squat','Legs, glutes, core','5 reps','Kettlebell-inspired squat.','Hold suitable weight securely at chest; squat comfortably.','Chair squat.',loaded:true),
 'rdl':Exercise('Romanian deadlift','Hamstrings, glutes, back stabilisers','5 reps','Develop loaded hip hinge.','Keep light weight close, push hips back, stop before rounding.','Unweighted hinge.',loaded:true),
 'bridge':Exercise('Glute bridge','Glutes, hamstrings','5 reps','Train hip extension.','Lie with knees bent; lift hips gently without arching back.','Standing hinge.'),
 'heel':Exercise('Heel slide','Abdominals, hips','4 per side','Train trunk control.','Lie with knees bent, slide one heel away and return, breathing normally.','Short range.'),
 'press':Exercise('Single dumbbell floor press','Chest, shoulders, triceps','5 per side','Train horizontal pushing.','Lie with feet flat; position light weight safely with both hands, press and lower slowly.','Wall push-up.',loaded:true)
};
class DayPlan {
 final String name,group,why;final List<String> ids;
 const DayPlan(this.name,this.group,this.why,this.ids);
 bool get strength=>group=='upper'||group=='lower';
}
const easy=[
 DayPlan('Upper body practice','upper','One easy set with ample recovery.',['wall','row','curl']),
 DayPlan('Walking and mobility','recovery','Recover from strength practice.',['ankle','march']),
 DayPlan('Mobility and walking','recovery','Practice comfortable range.',['shoulder','reach']),
 DayPlan('Balance and walking','recovery','Build the daily habit.',['ankle','march']),
 DayPlan('Lower body and core','lower','Practice leg and trunk movement.',['squat','hinge','calf','brace']),
 DayPlan('Walking and balance','recovery','Build walking tolerance.',['ankle','march']),
 DayPlan('Active recovery','recovery','Rest or move gently.',['shoulder','ankle'])
];
const foundation=[
 DayPlan('Upper body A','upper','Push and pull while legs recover.',['wall','row','curl','raise']),
 DayPlan('Lower body A','lower','Train legs and core.',['squat','calf','march','brace','bridge']),
 DayPlan('Mobility and walking','recovery','Recover between strength days.',['shoulder','ankle','reach']),
 DayPlan('Upper body B','upper','Repeat upper body after recovery.',['wall','row','hammer','triceps']),
 DayPlan('Lower body B','lower','Practice hip hinge and stability.',['hinge','hip','squat','toe','bird']),
 DayPlan('Walking and balance','recovery','Develop endurance gently.',['ankle','march']),
 DayPlan('Active recovery','recovery','Easy movement or rest.',['shoulder','ankle'])
];
const alternatives={'row':'shoulder','curl':'shoulder','hammer':'shoulder','raise':'reach','triceps':'wall','press':'wall'};
DayPlan planFor(int weekday,bool advanced,bool hasWeight){
 final p=(advanced?foundation:easy)[weekday-1];
 return DayPlan(p.name,p.group,p.why,p.ids.map((id)=>hasWeight?id:(alternatives[id]??id)).toSet().toList());
}
String dayKey(DateTime d)=>d.year.toString().padLeft(4,'0')+'-'+d.month.toString().padLeft(2,'0')+'-'+d.day.toString().padLeft(2,'0');
double? walkDistance(double laps,double? loop,double? tracker)=>tracker??(loop==null?null:laps*loop);
bool canAdvance(Iterable<Map<String,Object?>> rows)=>rows.where((r)=>r['phase']=='Reawakening'&&r['status']=='completed'&&r['short']==0&&r['effort']=='comfortable'&&['upper','lower'].contains(r['muscle_group'])).map((r)=>r['day']).toSet().length>=6;
bool recentlyTrained(DayPlan p,Iterable<Map<String,Object?>> rows,DateTime now){
 if(!p.strength)return false;
 return rows.any((r){
  if(r['muscle_group']!=p.group||((r['completed'] as int?)??0)<=0)return false;
  final d=DateTime.tryParse(r['day'].toString());if(d==null)return false;
  final days=DateTime.utc(now.year,now.month,now.day).difference(DateTime.utc(d.year,d.month,d.day)).inDays;
  return days>=0&&days<2;
 });
}

// Conservative initial prescription from recorded performance, not maximal effort.
const perSideIds={'row','curl','hammer','press','triceps','hip','heel','bird','brace','balance'};
Map<String,Object?>? latestAssessment(String id,Iterable<Map<String,Object?>> rows){
 for(final row in rows.toList().reversed){if(row['exercise']==id)return row;}
 return null;
}
bool usableAssessment(Map<String,Object?>? row)=>row!=null&&
 ['Comfortable','Fatigue'].contains(row['feel'])&&
 ((row['elapsed_ms'] as num?)??0)>0;
bool hasTestedWeight(Iterable<Map<String,Object?>> rows)=>rows.any((r)=>usableAssessment(r)&&((r['load_lb'] as num?)??0)>0);
int calendarDays(DateTime a,DateTime b)=>DateTime.utc(a.year,a.month,a.day).difference(DateTime.utc(b.year,b.month,b.day)).inDays;
bool reassessmentDue(String previous,DateTime now){
 final date=DateTime.tryParse(previous);return date!=null&&calendarDays(now,date)>=28;
}
bool assessmentRecoveryNeeded(Iterable<Map<String,Object?>> rows,DateTime now)=>rows.any((r){
 if(r['feel']=='Skipped'||((r['elapsed_ms'] as num?)??0)<=0||r['kind']!='reps')return false;
 final date=DateTime.tryParse(r['day'].toString());
 return date!=null&&calendarDays(now,date)>=0&&calendarDays(now,date)<2;
});
class StartingDose{
 final int quantity;final bool hold,perSide;final double? load;
 const StartingDose(this.quantity,{this.hold=false,this.perSide=false,this.load});
 String get label=>'$quantity ${hold?'sec':'reps'}${perSide?' per side':''}${load==null?'':' · ${load!.toStringAsFixed(load!%1==0?0:1)} lb each'} · one easy set';
}
StartingDose? baselineDose(String id,Iterable<Map<String,Object?>> rows,double? availableWeight,{bool light=false}){
 final e=exercises[id]!;
 final latest=latestAssessment(id,rows);
 if(latest==null||!usableAssessment(latest))return null;
 final hold=latest['kind']=='hold',perSide=perSideIds.contains(id);
 double? value(Map<String,Object?> r)=>hold?((r['elapsed_ms'] as num?)?.toDouble()??0)/1000:(r['result'] as num?)?.toDouble();
 var amount=value(latest)??0;
 final load=(latest['load_lb'] as num?)?.toDouble();
 if(e.loaded&&(load==null||!load.isFinite||load<=0||(availableWeight!=null&&load!=availableWeight)))return null;
 if(perSide){
  if(latest['side']=='Both / alternating'){
   if(hold)return null;
   amount=amount/2;
  }else{
   final other=latest['side']=='Left'?'Right':'Left';
   Map<String,Object?>? counterpart;
   for(final r in rows.toList().reversed){
    if(r['exercise']==id&&r['side']==other){counterpart=r;break;}
   }
   if(counterpart==null||!usableAssessment(counterpart)||counterpart['day']!=latest['day']||counterpart['load_lb']!=latest['load_lb'])return null;
   final otherAmount=value(counterpart)??0;
   if(otherAmount<amount)amount=otherAmount;
  }
 }
 if(!amount.isFinite||amount<=0)return null;
 final cap=hold?15:8;
 final q=(amount*(light ? 0.25 : 0.4)).floor();
 if(q<1)return null;
 return StartingDose(q.clamp(1,cap).toInt(),hold:hold,perSide:perSide,load:e.loaded?load:null);
}
String? workoutDose(String id,Iterable<Map<String,Object?>> rows,double? availableWeight,{bool light=false}){
 final e=exercises[id]!;
 final latest=latestAssessment(id,rows);
 final personalized=baselineDose(id,rows,availableWeight,light:light);
 if(personalized!=null)return personalized.label;
 if(latest!=null&&latest['feel']!='Skipped')return null;
 if(e.loaded&&(availableWeight==null||!availableWeight.isFinite||availableWeight<=0))return null;
 if(light)return e.loaded?'2 comfortable reps${perSideIds.contains(id)?' per side':''} · $availableWeight lb each · one easy set':'A few comfortable repetitions or a brief hold';
 return e.dose+(e.loaded?' · $availableWeight lb each':'')+' · one easy set';
}
DayPlan personalizedPlan(int weekday,bool advanced,Iterable<Map<String,Object?>> rows,double? availableWeight){
 final p=planFor(weekday,advanced,availableWeight!=null||hasTestedWeight(rows));
 final ids=<String>[];
 for(var id in p.ids){
  if(id=='wall'&&advanced&&latestAssessment('wall',rows)?['feel']!='Pain or unusual symptoms'){
   for(final candidate in ['pushup','incline']){
    final dose=baselineDose(candidate,rows,availableWeight);
    if(dose!=null&&dose.quantity>=3){id=candidate;break;}
   }
  }
  if(workoutDose(id,rows,availableWeight)!=null){if(!ids.contains(id))ids.add(id);}
  else if(exercises[id]!.loaded&&alternatives.containsKey(id)&&latestAssessment(id,rows)?['feel']!='Pain or unusual symptoms'){
   final alt=alternatives[id]!;
   if(!ids.contains(alt)&&workoutDose(alt,rows,availableWeight)!=null)ids.add(alt);
  }
 }
 return DayPlan(p.name,p.group,p.why,ids);
}

DateTime sundayOf(DateTime date)=>DateTime(date.year,date.month,date.day-date.weekday%7);
DateTime cycleStart(String anchor,DateTime now){
 final parsed=DateTime.tryParse(anchor);
 final start=parsed==null?sundayOf(now):sundayOf(parsed);
 final days=calendarDays(now,start);
 return days<0?sundayOf(now):DateTime(start.year,start.month,start.day+(days~/28)*28);
}
List<Map<String,Object?>> comparableAssessments(String id,Iterable<Map<String,Object?>> rows){
 final latest=latestAssessment(id,rows);
 if(latest==null||!usableAssessment(latest))return [];
 return rows.where((row)=>row['exercise']==id&&usableAssessment(row)&&row['kind']==latest['kind']&&row['side']==latest['side']&&row['load_lb']==latest['load_lb']).toList();
}
