import 'package:flutter_test/flutter_test.dart';
import 'package:dk_health_manager/training.dart';
import 'package:dk_health_manager/store.dart';
import 'package:sqlite3/sqlite3.dart';
void main(){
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
