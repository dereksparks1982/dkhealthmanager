const version='0.2.0';
const safety='Persistent pain or unexplained breathlessness: seek medical assessment before starting. Stop for sharp pain, dizziness or unusual breathlessness. Chest pain, fainting or severe breathlessness require emergency care. Rest when ill or injured.';
class Exercise {
 final String name,muscles,dose,why,how,easier;
 final bool loaded;
 const Exercise(this.name,this.muscles,this.dose,this.why,this.how,this.easier,{this.loaded=false});
}
const exercises=<String,Exercise>{
 'wall':Exercise('Wall push-up','Chest, shoulders, triceps','5 reps','Build pushing strength.','Hands at chest height on wall; bend elbows slowly, push away.','Stand closer.'),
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
 DayPlan('Upper body A','upper','Push and pull while legs recover.',['wall','row','curl']),
 DayPlan('Lower body A','lower','Train legs and core.',['squat','calf','march','brace']),
 DayPlan('Mobility and walking','recovery','Recover between strength days.',['shoulder','ankle','reach']),
 DayPlan('Upper body B','upper','Repeat upper body after recovery.',['wall','row','hammer']),
 DayPlan('Lower body B','lower','Practice hip hinge and stability.',['hinge','hip','squat','toe']),
 DayPlan('Walking and balance','recovery','Develop endurance gently.',['ankle','march']),
 DayPlan('Active recovery','recovery','Easy movement or rest.',['shoulder','ankle'])
];
const alternatives={'row':'shoulder','curl':'shoulder','hammer':'shoulder'};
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
