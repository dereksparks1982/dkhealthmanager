import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dk_health_manager/assessment.dart';
import 'package:dk_health_manager/graphics.dart';
import 'package:dk_health_manager/store.dart';
import 'package:dk_health_manager/training.dart';
import 'package:sqlite3/sqlite3.dart';

void main(){
 test('all assessment tests have distinct supported sketch IDs',(){
  expect(assessmentItems.length,24);
  expect(assessmentItems.map((item)=>item.id).toSet().length,24);
  expect(assessmentItems.every((item)=>ExerciseMotion.supports(item.id)),true);
 });
 test('calendar stays Sunday-first for full 28-day cycles',(){
  expect(dayKey(cycleStart('2026-12-13',DateTime(2027,1,9))),'2026-12-13');
  expect(dayKey(cycleStart('2026-12-13',DateTime(2027,1,10))),'2027-01-10');
 });
 testWidgets('inline readiness unlocks the assessment start control',(tester)async{
  final db=sqlite3.openInMemory();
  final s=Store(db);
  try{
   // ListView lazily creates children; use a desktop-sized viewport so
   // the readiness checkbox and both timer controls are mounted together.
   await tester.binding.setSurfaceSize(const Size(1280,1400));
   s.set('assessment_prep','0');s.set('assessment_sound','no');
   await tester.pumpWidget(MaterialApp(home:AssessmentScreen(s)));
   final start=find.widgetWithText(FilledButton,'Start');
   expect(tester.widget<FilledButton>(start).onPressed,isNull);
   await tester.tap(find.byType(CheckboxListTile));
   await tester.pump();
   expect(s.get('ready'),'yes');
   expect(tester.widget<FilledButton>(start).onPressed,isNotNull);
   await tester.ensureVisible(start);
   await tester.pump();
   await tester.tap(start);
   await tester.pump();
   expect(tester.widget<OutlinedButton>(find.widgetWithText(OutlinedButton,'Stop')).onPressed,isNotNull);
   await tester.tap(find.widgetWithText(OutlinedButton,'Stop'));
   await tester.pump();
   expect(tester.widget<OutlinedButton>(find.widgetWithText(OutlinedButton,'Stop')).onPressed,isNull);
   expect(tester.widget<FilledButton>(find.widgetWithText(FilledButton,'Save result and next')).onPressed,isNotNull);
  }finally{
   await tester.pumpWidget(const SizedBox.shrink());
   await tester.binding.setSurfaceSize(null);
   db.close();
  }
 });
}
