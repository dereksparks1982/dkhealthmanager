import 'package:flutter/material.dart';
import 'training.dart';
import 'store.dart';
import 'graphics.dart';
import 'session.dart';
import 'assessment.dart';
Future<void> main() async {
 WidgetsFlutterBinding.ensureInitialized();
 try {final store=await Store.open();runApp(HealthApp(store));}
 catch(e){runApp(const MaterialApp(home:Scaffold(body:Center(child:Text('Unable to open local health database. Existing data has not been reset.')))));}
}
class HealthApp extends StatelessWidget {
 final Store store;const HealthApp(this.store,{super.key});
 @override Widget build(BuildContext context)=>MaterialApp(title:'DK Health Manager',debugShowCheckedModeBanner:false,theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:const Color(0xff75b88b),brightness:Brightness.dark),useMaterial3:true),home:Home(store));
}
class Home extends StatefulWidget {
 final Store store;const Home(this.store,{super.key});
 @override State<Home> createState()=>_HomeState();
}
class _HomeState extends State<Home>{
 Store get s=>widget.store;int tab=0;String search='';
 bool get advanced=>s.get('phase')=='Foundation';
 String get phase=>advanced?'Foundation':'Reawakening';
 List<Map<String,Object?>> get assessmentRows=>s.rows('assessments');
 DayPlan get plan=>personalizedPlan(DateTime.now().weekday,advanced,assessmentRows,s.number('dumbbell'));
 String dose(String id)=>workoutDose(id,assessmentRows,s.number('dumbbell'))??'Deferred until reassessed';
 @override void initState(){super.initState();WidgetsBinding.instance.addPostFrameCallback((_){if(mounted&&s.get('assessment_done').isEmpty)openAssessment();});}
 Future<void> openAssessment()async{await Navigator.of(context).push(MaterialPageRoute<void>(builder:(_)=>AssessmentScreen(s)));refresh();}
 String get today=>dayKey(DateTime.now());
 void refresh(){if(mounted)setState((){});}
 void message(String text){if(mounted)ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(text)));}
 Widget panel(String title,List<Widget> children)=>Card(child:Padding(padding:const EdgeInsets.all(18),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:Theme.of(context).textTheme.titleLarge),const SizedBox(height:10),...children])));
 Widget warning()=>panel('Safety',[const Text(safety)]);
 @override Widget build(BuildContext context){
  final pages=[dashboard,programme,library,walking,progress,settings];
  final names=['Today','Programme','Exercises','Walking','Progress','Settings'];
  return Scaffold(appBar:AppBar(title:const Text('DK Health Manager · Operation 50'),actions:const [Padding(padding:EdgeInsets.all(16),child:Text(version))]),body:Column(children:[
   SingleChildScrollView(scrollDirection:Axis.horizontal,child:Row(children:[for(var i=0;i<names.length;i++)Padding(padding:const EdgeInsets.all(4),child:ChoiceChip(label:Text(names[i]),selected:tab==i,onSelected:(_)=>setState(()=>tab=i)))])),
   Expanded(child:ListView(padding:const EdgeInsets.all(16),children:[Center(child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:950),child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:pages[tab]()))) ]))
  ]));
 }
 List<Widget> dashboard()=>[
  panel('Fitness assessment',[Text(s.get('assessment_done').isEmpty?'Establish your starting baseline. Readiness and timing are available inside the assessment.':'Last assessment completed: '+s.get('assessment_done')),if(reassessmentDue(s.get('assessment_done'),DateTime.now()))const Text('Your 28-day reassessment is due. Repeat when rested.'),FilledButton(onPressed:openAssessment,child:Text(s.get('assessment_done').isEmpty?'Start or resume assessment':'Start or resume reassessment'))]),
  panel('Today · '+plan.name,[Text(phase),Text(plan.why),const SizedBox(height:8),Text(advanced?'Walking: 5–10 comfortable minutes or less.':'Walking: 2–5 comfortable minutes or less.'),for(final id in plan.ids)ListTile(title:Text(exercises[id]!.name),subtitle:Text(dose(id))),Wrap(spacing:8,runSpacing:8,children:[FilledButton(onPressed:()=>start(false),child:const Text('Begin scheduled session')),OutlinedButton(onPressed:()=>start(true),child:const Text('Light workout')),OutlinedButton(onPressed:()=>setState(()=>tab=3),child:const Text('Log walk'))])]),
  panel('Daily habit',[Text(s.rows('sessions').where((x)=>x['status']=='completed').length.toString()+' completed sessions. No streak penalties.')]),warning()
 ];
 Future<void> start(bool short)async{
  if(s.get('ready')!='yes'){message('Review readiness in Settings first.');setState(()=>tab=5);return;}
  final p=plan;
  if(p.ids.isEmpty){message('No suitable exercises for this session. Rest or reassess when ready.');return;}
  if(p.strength&&assessmentRecoveryNeeded(assessmentRows,DateTime.now())){message('Allow recovery after strength testing. Choose gentle walking or rest.');return;}
  if(recentlyTrained(p,s.rows('sessions'),DateTime.now())){message('This muscle group was trained recently. Choose easy walking or recovery today.');return;}
  await Navigator.of(context).push(MaterialPageRoute<void>(builder:(_)=>SessionScreen(store:s,plan:p,phase:phase,short:short)));
  refresh();
 }
 DateTime get programmeStart=>cycleStart(s.get('programme_anchor',s.get('assessment_done')),DateTime.now());
 DateTime calendarDate(int week,int d)=>DateTime(programmeStart.year,programmeStart.month,programmeStart.day+week*7+d%7);
 List<Widget> programme()=>[
  panel('28-day training calendar',[Text('Current phase: '+phase),const Text('Four Sunday-first weeks. Full or light options; rest when needed. Targets use matching assessment results when available.'),for(var week=0;week<4;week++)ExpansionTile(initiallyExpanded:calendarDays(DateTime.now(),programmeStart)~/7==week,title:Text('Week ${week+1} · ${dayKey(calendarDate(week,7))}'),children:[for(final d in [7,1,2,3,4,5,6])ListTile(title:Text(['Mon','Tue','Wed','Thu','Fri','Sat','Sun'][d-1]+' · '+personalizedPlan(d,advanced,assessmentRows,s.number('dumbbell')).name),subtitle:Text(personalizedPlan(d,advanced,assessmentRows,s.number('dumbbell')).ids.map((id)=>exercises[id]!.name).join(', ')),trailing:dayKey(calendarDate(week,d))==today?const Text('Today'):null)])]),
  panel('Progression',[const Text('Reawakening: two light strength days. Foundation: four light alternating upper/lower days. Six comfortable full strength days are the minimum before selecting Foundation; not medical clearance.'),Text(canAdvance(s.rows('sessions'))?'Minimum log requirement met. Review recovery before changing phase.':'Continue the current foundation habit.')])
 ];
 List<Widget> library()=>[
  TextFormField(initialValue:search,decoration:const InputDecoration(labelText:'Search exercises or muscles',prefixIcon:Icon(Icons.search)),onChanged:(v)=>setState(()=>search=v.toLowerCase())),
  for(final entry in exercises.entries.where((e)=>(e.value.name+' '+e.value.muscles).toLowerCase().contains(search)))panel(entry.value.name,[Text(entry.value.muscles),Text(entry.value.loaded?'Suitable light dumbbell':'Bodyweight / support'),if(ExerciseMotion.supports(entry.key))ExerciseMotion(entry.key,key:ValueKey(entry.key)),Text(entry.value.why),Text(entry.value.how),Text('Easier: '+entry.value.easier)])
 ];
 List<Widget> walking()=>[
  panel('Personal walking circuit',[Text(s.number('loop')==null?'Loop not measured. Estimated quarter-mile is not counted as actual distance.':'Measured loop: '+s.get('loop')+' miles.'),FilledButton(onPressed:editWalk,child:const Text('Record walk'))]),
  panel('Walking history',[for(final w in s.rows('walks').reversed)ListTile(title:Text(w['day'].toString()+' · '+w['laps'].toString()+' laps'),subtitle:Text((w['miles']==null?'Distance pending':(w['miles'] as num).toStringAsFixed(2)+' mi')+' · '+w['minutes'].toString()+' min · '+w['feel'].toString()))]),warning()
 ];
 Future<void> editWalk()async{
  final v=await fields('Record walk',['Laps','Minutes','Steps (optional)','Tracker miles (optional)'],['1','','',''],(v)=>positive(v[0])&&positive(v[1])&&(v[2].isEmpty||(int.tryParse(v[2])??-1)>=0)&&(v[3].isEmpty||positive(v[3])),feel:true);
  if(v==null)return;final laps=double.parse(v[0]);s.walk(today,laps,double.parse(v[1]),int.tryParse(v[2]),walkDistance(laps,s.number('loop'),double.tryParse(v[3])),v[4]);refresh();
  if(v[4]=='Unusual symptoms')message('Stop activity and seek appropriate medical assessment.');
 }
 String assessmentSummary(Map<String,Object?> row){final seconds=(((row['elapsed_ms'] as num?)??0)/1000).toStringAsFixed(1);final result=row['result'];return '${result==null?'':row['kind']=='distance'?'$result mi · ':'$result reps · '}$seconds sec';}
 List<Widget> progress(){
  final walks=s.rows('walks'),measures=s.rows('measurements'),sessions=s.rows('sessions');
  final mileage=walks.fold<double>(0,(sum,w)=>sum+((w['miles'] as num?)?.toDouble()??0));
  return [panel('Assessment comparisons',[const Text('First and latest matching results for the same movement, side and weight. Time is shown separately from repetitions.'),for(final item in assessmentItems)if(comparableAssessments(item.id,assessmentRows).length>=2)ListTile(title:Text(item.name),subtitle:Text('First: '+assessmentSummary(comparableAssessments(item.id,assessmentRows).first)+' · Latest: '+assessmentSummary(comparableAssessments(item.id,assessmentRows).last))),if(!assessmentItems.any((item)=>comparableAssessments(item.id,assessmentRows).length>=2))const Text('Repeat a comparable test to see your progress here.')]),panel('Assessment history',[for(final a in s.rows('assessments').reversed)ListTile(title:Text(a['day'].toString()+' · '+assessmentItems.firstWhere((x)=>x.id==a['exercise'],orElse:()=>AssessmentItem(a['exercise'].toString(),a['exercise'].toString(),'','')).name),subtitle:Text(a['feel']=='Skipped'?'Skipped':(a['result']==null?'Hold':a['result'].toString()+' '+(a['kind']=='distance'?'mi':'reps'))+' · '+(((a['elapsed_ms'] as num?)??0)/1000).toStringAsFixed(1)+' sec · '+a['side'].toString()+(a['load_lb']==null?'':' · '+a['load_lb'].toString()+' lb')+' · '+a['feel'].toString()))]),panel('Progress overview',[Text('Measured mileage: '+mileage.toStringAsFixed(2)+' mi'),Text('Walking records: '+walks.length.toString()),FilledButton(onPressed:editMeasure,child:const Text('Record weight and waist'))]),
   panel('Body weight',[HistoryChart(measures.map((m)=>(m['weight'] as num).toDouble()).toList(),'lb')]),
   panel('Waist circumference',[HistoryChart(measures.map((m)=>(m['waist'] as num).toDouble()).toList(),'in')]),
   panel('Walking distance per entry',[HistoryChart(walks.where((w)=>w['miles']!=null).map((w)=>(w['miles'] as num).toDouble()).toList(),'mi')]),
   panel('Session history',[for(final row in sessions.reversed)ListTile(title:Text(row['day'].toString()+' · '+row['name'].toString()),subtitle:Text(row['status'].toString()+' · '+row['completed'].toString()+' movements · '+row['effort'].toString()))])];
 }
 Future<void> editMeasure()async{
  final v=await fields('Body measurements',['Weight (lb)','Waist (in)'],['',''],(v)=>positive(v[0])&&positive(v[1]));
  if(v!=null){s.measure(today,double.parse(v[0]),double.parse(v[1]));refresh();}
 }
 List<Widget> settings()=>[
  panel('Private profile',[const Text('Optional fields. No personal values are built into public source.'),for(final e in {'age':'Age (years)','height':'Height (in)','dumbbell':'Suitable light dumbbell (lb)','loop':'Measured loop (mi)'}.entries)ListTile(title:Text(e.value),subtitle:Text(s.get(e.key).isEmpty?'Not set':s.get(e.key)),trailing:const Icon(Icons.edit),onTap:()async{final v=await fields(e.value,[e.value],[s.get(e.key)],(v)=>v[0].isEmpty||positive(v[0]));if(v!=null){s.set(e.key,v[0]);refresh();}}),SwitchListTile(title:const Text('Readiness reviewed'),subtitle:const Text('I have addressed unexplained pain or breathlessness with a clinician if applicable and am ready for gentle activity.'),value:s.get('ready')=='yes',onChanged:(v){s.set('ready',v?'yes':'no');refresh();})]),
  panel('Training phase',[Text(phase),OutlinedButton(onPressed:advanced||canAdvance(s.rows('sessions'))?(){s.set('phase',advanced?'Reawakening':'Foundation');refresh();}:null,child:Text(advanced?'Return to Reawakening':'Select Foundation'))]),
  panel('Local data',[const Text('SQLite on this device. No sign-in or network requests. Database is not encrypted. Legacy browser backup import and in-app backup/export are pending; retain old exports.')]),warning()
 ];
 bool positive(String x){final n=double.tryParse(x);return n!=null&&n.isFinite&&n>0;}
 Future<List<String>?> fields(String title,List<String> labels,List<String> defaults,bool Function(List<String>) validate,{bool feel=false})async{
  final controllers=defaults.map((v)=>TextEditingController(text:v)).toList();String feeling='Comfortable';String? error;
  final result=await showDialog<List<String>>(context:context,builder:(ctx)=>StatefulBuilder(builder:(ctx,update)=>AlertDialog(title:Text(title),content:SingleChildScrollView(child:Column(mainAxisSize:MainAxisSize.min,children:[for(var i=0;i<labels.length;i++)TextField(controller:controllers[i],keyboardType:const TextInputType.numberWithOptions(decimal:true),decoration:InputDecoration(labelText:labels[i])),if(feel)DropdownButton<String>(value:feeling,items:['Comfortable','Tiring','Stopped early','Unusual symptoms'].map((v)=>DropdownMenuItem(value:v,child:Text(v))).toList(),onChanged:(v)=>update(()=>feeling=v!)),if(error!=null)Text(error!)])),actions:[TextButton(onPressed:()=>Navigator.pop(ctx),child:const Text('Cancel')),FilledButton(onPressed:(){final v=controllers.map((c)=>c.text.trim()).toList();if(!validate(v)){update(()=>error='Enter valid positive measurements.');return;}Navigator.pop(ctx,[...v,if(feel)feeling]);},child:const Text('Save'))])));
  WidgetsBinding.instance.addPostFrameCallback((_){for(final c in controllers){c.dispose();}});return result;
 }
}
