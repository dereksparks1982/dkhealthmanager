import 'package:flutter_test/flutter_test.dart';
import 'package:dk_health_manager/training.dart';
import 'package:dk_health_manager/store.dart';
import 'package:sqlite3/sqlite3.dart';
void main(){
 test('assessment targets use reps, not repetition speed',(){
  final rows=<Map<String,Object?>>[{'exercise':'wall','kind':'reps','result':20.0,'elapsed_ms':60000,'feel':'Fatigue','side':'Both / alternating','day':'2026-12-01'}];
  expect(baselineDose('wall',rows,null)?.quantity,8);
  expect(baselineDose('wall',rows,null,light:true)?.quantity,5);
  rows.add({'exercise':'wall','kind':'reps','result':0.0,'elapsed_ms':1000,'feel':'Comfortable','side':'Both / alternating'});
  expect(workoutDose('wall',rows,null),isNull);
 });
 test('separate sides require matching load and use lower result',(){
  final rows=<Map<String,Object?>>[
   {'exercise':'curl','kind':'reps','result':20.0,'elapsed_ms':60000,'load_lb':5.0,'feel':'Fatigue','side':'Left','day':'2026-12-01'},
   {'exercise':'curl','kind':'reps','result':10.0,'elapsed_ms':40000,'load_lb':5.0,'feel':'Fatigue','side':'Right','day':'2026-12-01'}
  ];
  expect(baselineDose('curl',rows,null)?.quantity,4);
  expect(baselineDose('curl',rows,10),isNull);
  expect(baselineDose('curl',rows.take(1),null),isNull);
 });
 test('reassessment is due at 28 days',(){
  expect(reassessmentDue('2026-12-01',DateTime(2026,12,28)),false);
  expect(reassessmentDue('2026-12-01',DateTime(2026,12,29)),true);
 });

 test('fixed week and supported equipment',(){
  expect([for(var i=1;i<=7;i++)planFor(i,false,false)].where((p)=>p.strength).length,2);
  expect([for(var i=1;i<=7;i++)planFor(i,true,true)].where((p)=>p.strength).length,4);
  for(final phase in [false,true]){for(var i=1;i<=7;i++){expect(planFor(i,phase,false).ids.every((id)=>!exercises[id]!.loaded),true);}}
 });
 test('unmeasured loop does not count as distance',(){expect(walkDistance(1,null,null),isNull);expect(walkDistance(2,.25,null),.5);expect(walkDistance(2,.25,.6),.6);});
 test('short sessions do not advance phase',(){expect(canAdvance(List.generate(6,(i)=>{'day':'2026-01-0'+(i+1).toString(),'phase':'Reawakening','status':'completed','effort':'comfortable','short':1,'muscle_group':'upper'})),false);});
 test('same muscle group recovers',(){expect(recentlyTrained(foundation.first,[{'day':'2026-01-01','muscle_group':'upper','completed':1}],DateTime(2026,1,2)),true);expect(recentlyTrained(foundation.first,[{'day':'2026-01-01','muscle_group':'upper','completed':1}],DateTime(2026,1,3)),false);});
 test('sqlite records local data',(){final db=sqlite3.openInMemory();final s=Store(db);try{s.walk('2026-01-01',1,5,null,null,'Comfortable');expect(s.rows('walks').single['miles'],isNull);s.set('phase','Foundation');expect(s.get('phase'),'Foundation');}finally{db.close();}});
}
