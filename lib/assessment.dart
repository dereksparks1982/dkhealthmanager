import 'dart:async';
import 'dart:ui' show FontFeature;
import 'audio_cue.dart';
import 'package:flutter/material.dart';
import 'store.dart';
import 'training.dart';
import 'graphics.dart';

class AssessmentItem {
 final String id,name,kind,cue;
 final bool loaded;
 const AssessmentItem(this.id,this.name,this.kind,this.cue,{this.loaded=false});
}
const assessmentItems=[
 AssessmentItem('wall','Wall push-up','reps','Hands at chest height; keep body straight.'),
 AssessmentItem('incline','Incline push-up','reps','Use a stable counter; keep trunk straight.'),
 AssessmentItem('pushup','Floor push-up','reps','Only if comfortable; keep trunk straight.'),
 AssessmentItem('row','Supported row','reps','Support one hand; pull light weight toward hip.',loaded:true),
 AssessmentItem('curl','Biceps curl','reps','Elbow still; curl and lower slowly.',loaded:true),
 AssessmentItem('hammer','Hammer curl','reps','Palm inward; no swinging.',loaded:true),
 AssessmentItem('press','Floor press','reps','Light weight; position safely with both hands.',loaded:true),
 AssessmentItem('raise','Lateral raise','reps','Lift arms only to a comfortable height.',loaded:true),
 AssessmentItem('triceps','Triceps kickback','reps','Support torso; gently straighten elbow.',loaded:true),
 AssessmentItem('squat','Chair stand','reps','Stable chair; stand and sit slowly.'),
 AssessmentItem('hinge','Hip hinge','reps','Push hips back; neutral spine.'),
 AssessmentItem('calf','Calf raise','reps','Hold counter; lift heels and lower slowly.'),
 AssessmentItem('toe','Toe raise','reps','Keep heels down; lift toes.'),
 AssessmentItem('hip','Side leg raise','reps','Hold counter; avoid leaning.'),
 AssessmentItem('bridge','Glute bridge','reps','Lift hips gently without arching back.'),
 AssessmentItem('heel','Heel slide','reps','Keep trunk steady; slide heel away.'),
 AssessmentItem('crunch','Modified crunch','reps','Small comfortable lift; no pulling neck. Skip if back hurts.'),
 AssessmentItem('situp','Sit-up (optional)','reps','Only if already comfortable; skip with back discomfort.'),
 AssessmentItem('bird','Supported bird dog','reps','Support on counter; reach one limb at a time.'),
 AssessmentItem('brace','Standing side brace','hold','Gently press forearm into wall; breathe normally.'),
 AssessmentItem('plank','Incline plank','hold','Hands on sturdy counter; keep trunk steady.'),
 AssessmentItem('balance','Supported single-leg balance','hold','Keep stable support within reach; no unsupported challenge.'),
 AssessmentItem('standing','Comfortable standing','hold','Stop at first discomfort; do not deliberately provoke pain.'),
 AssessmentItem('walking','Comfortable walk','distance','Walk an easy familiar route; stop before symptoms.')
];
const unilateralTests={'row','curl','hammer','press','triceps','hip','heel','bird','brace','balance'};
class AssessmentScreen extends StatefulWidget {
 final Store store;
 const AssessmentScreen(this.store,{super.key});
 @override State<AssessmentScreen> createState()=>_AssessmentState();
}
class _AssessmentState extends State<AssessmentScreen>{
 final clock=Stopwatch(), countdownClock=Stopwatch();
 Timer? ticker;
 int index=0, preparation=5, remaining=0, restRemaining=0, restLength=60;
 bool stopped=false, preparing=false, resting=false, sound=true;
 final result=TextEditingController(),weight=TextEditingController();
 String side='Both / alternating',feel='Comfortable';
 String? error;
 Store get s=>widget.store;
 AssessmentItem get item=>assessmentItems[index];
 bool get ready=>s.get('ready')=='yes';
 bool get busy=>clock.isRunning||preparing;
 @override void initState(){
  super.initState();
  index=(int.tryParse(s.get('assessment_index'))??0).clamp(0,assessmentItems.length-1).toInt();
  preparation=(int.tryParse(s.get('assessment_prep','5'))??5).clamp(0,10).toInt();
  sound=s.get('assessment_sound','yes')=='yes';
  weight.text=s.get('dumbbell');
  side=unilateralTests.contains(item.id)?s.get('assessment_side','Left'):'Both / alternating';
  if(!['Left','Right','Both / alternating'].contains(side))side='Left';
 }
 @override void dispose(){
  ticker?.cancel();clock.stop();countdownClock.stop();
  result.dispose();weight.dispose();super.dispose();
 }
 void cue(bool finish){if(sound)unawaited(playAssessmentCue(finish));}
 void tick(){
  ticker?.cancel();
  ticker=Timer.periodic(const Duration(milliseconds:100),(_){
   if(!mounted)return;
   if(preparing){
    final left=preparation-countdownClock.elapsed.inSeconds;
    if(left<=0){beginTiming();return;}
    setState(()=>remaining=left);
   }else if(resting){
    final left=restLength-countdownClock.elapsed.inSeconds;
    if(left<=0){cancelRest();cue(true);return;}
    setState(()=>restRemaining=left);
   }else if(clock.isRunning){setState((){});}
  });
 }
 void start(){
  if(!ready){setState(()=>error='Please review the readiness statement above first.');return;}
  if(busy||stopped)return;
  cancelRest();error=null;
  if(preparation==0){beginTiming();return;}
  countdownClock..reset()..start();
  setState((){preparing=true;remaining=preparation;});
  tick();
 }
 void beginTiming(){
  countdownClock.stop();clock..reset()..start();
  setState((){preparing=false;remaining=0;stopped=false;});
  cue(false);tick();
 }
 void stop(){
  if(preparing){countdownClock.stop();ticker?.cancel();setState((){preparing=false;remaining=0;});return;}
  clock.stop();ticker?.cancel();setState(()=>stopped=true);cue(true);
 }
 void startRest(){
  if(busy)return;
  countdownClock..reset()..start();
  setState((){resting=true;restRemaining=restLength;});
  tick();
 }
 void cancelRest(){
  if(!resting)return;
  countdownClock.stop();ticker?.cancel();
  setState((){resting=false;restRemaining=0;});
 }
 void reset(){
  if(busy)return;
  clock.reset();result.clear();
  setState((){stopped=false;error=null;feel='Comfortable';});
 }
 void advance(bool skip,{bool otherSide=false}){
  if(busy)return;
  final n=double.tryParse(result.text.trim()),load=double.tryParse(weight.text.trim());
  final symptoms=feel=='Pain or unusual symptoms';
  if(!skip&&!symptoms&&(!stopped||(item.kind=='reps'&&(n==null||!n.isFinite||n<0||n!=n.roundToDouble()))||(item.kind=='distance'&&result.text.trim().isNotEmpty&&(n==null||!n.isFinite||n<0))||(item.loaded&&(load==null||!load.isFinite||load<=0)))){
   setState(()=>error='Stop the timer, then enter valid repetitions or weight where required.');return;
  }
  final repeat=otherSide&&!skip&&!symptoms&&unilateralTests.contains(item.id)&&side!='Both / alternating';
  final last=index==assessmentItems.length-1&&!repeat;
  s.db.execute('BEGIN');
  try{
   final recordedResult=n!=null&&n.isFinite&&n>=0&&(item.kind!='reps'||n==n.roundToDouble())?n:null;
   final recordedLoad=load!=null&&load.isFinite&&load>0?load:null;
   s.assessment(dayKey(DateTime.now()),item.id,item.kind,skip&&!symptoms||!stopped?null:clock.elapsedMilliseconds,skip||item.kind=='hold'?null:recordedResult,skip||!item.loaded?null:recordedLoad,side,symptoms?feel:skip?'Skipped':feel);
   s.set('assessment_index',repeat?index.toString():last?'0':(index+1).toString());
   s.set('assessment_side',repeat?(side=='Left'?'Right':'Left'):last?'Both / alternating':unilateralTests.contains(assessmentItems[index+1].id)?'Left':'Both / alternating');
   if(last){s.set('assessment_done',dayKey(DateTime.now()));if(s.get('programme_anchor').isEmpty)s.set('programme_anchor',dayKey(sundayOf(DateTime.now())));}
   if(symptoms)s.set('ready','no');
   s.db.execute('COMMIT');
  }catch(e){
   s.db.execute('ROLLBACK');setState(()=>error='Could not save the test. Your previous records are unchanged. Try again.');return;
  }
  ticker?.cancel();clock.reset();countdownClock.stop();
  if(symptoms){Navigator.pop(context);return;}
  if(last){Navigator.pop(context);return;}
  result.clear();
  setState((){
   if(repeat){side=side=='Left'?'Right':'Left';}
   else{index++;side=unilateralTests.contains(item.id)?'Left':'Both / alternating';}
   stopped=false;error=null;feel='Comfortable';resting=false;restRemaining=0;
  });
  startRest();
 }
 String time(int seconds)=> (seconds~/60).toString().padLeft(2,'0')+':'+(seconds%60).toString().padLeft(2,'0');
 @override Widget build(BuildContext context){
  final timerText=preparing?'Ready in $remaining':time(clock.elapsed.inSeconds);
  final big=Theme.of(context).textTheme.displayLarge;
  final buttonStyle=FilledButton.styleFrom(minimumSize:const Size(144,56),textStyle:const TextStyle(fontSize:20));
  final outlineStyle=OutlinedButton.styleFrom(minimumSize:const Size(144,56),textStyle:const TextStyle(fontSize:20));
  return Scaffold(appBar:AppBar(title:const Text('Operation 50 · Fitness assessment')),body:ListView(padding:const EdgeInsets.all(24),children:[
   LinearProgressIndicator(value:index/assessmentItems.length),
   Text('Test ${index+1} of ${assessmentItems.length}'),
   Text(item.name,style:Theme.of(context).textTheme.headlineMedium),
   Text(item.cue),
   if(!ready)Card(child:Padding(padding:const EdgeInsets.all(12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    const Text('Before the first test',style:TextStyle(fontSize:20)),
    CheckboxListTile(contentPadding:EdgeInsets.zero,value:ready,title:const Text('I am ready for gentle activity and have addressed unexplained pain or breathlessness with a clinician if applicable.'),onChanged:(v){s.set('ready',v==true?'yes':'no');setState(()=>error=null);}),
    const Text('Review the safety guidance below. You can skip or leave the assessment without starting.')
   ]))),
   if(ExerciseMotion.supports(item.id))ExerciseMotion(item.id,key:ValueKey(item.id)),
   const Text('One controlled set. No time limit or rep target. Stop before form deteriorates, pain or unusual symptoms. Rest between tests; continue another day whenever needed.'),
   const SizedBox(height:12),
   if(resting)Card(child:ListTile(title:Text('Rest · ${time(restRemaining)}',style:const TextStyle(fontSize:24)),subtitle:const Text('Rest longer if needed. Start when ready.'),trailing:TextButton(onPressed:cancelRest,child:const Text('End timer')))),
   Text(timerText,style:big?.copyWith(fontSize:76,fontFeatures:const [FontFeature.tabularFigures()])),
   Wrap(spacing:12,runSpacing:8,children:[
    FilledButton(style:buttonStyle,onPressed:busy||stopped||!ready||feel=='Pain or unusual symptoms'?null:start,child:Text(resting?'Start next':'Start')),
    OutlinedButton(style:outlineStyle,onPressed:busy?stop:null,child:Text(preparing?'Cancel':'Stop')),
    TextButton(onPressed:busy?null:reset,child:const Text('Reset')),
    OutlinedButton(onPressed:busy||resting?null:startRest,child:const Text('Rest timer'))
   ]),
   Wrap(spacing:18,crossAxisAlignment:WrapCrossAlignment.center,children:[
    const Text('Preparation:'),
    DropdownButton<int>(value:[0,5,10].contains(preparation)?preparation:5,items:const [DropdownMenuItem(value:0,child:Text('Off')),DropdownMenuItem(value:5,child:Text('5 sec')),DropdownMenuItem(value:10,child:Text('10 sec'))],onChanged:busy?null:(v){if(v!=null){s.set('assessment_prep',v.toString());setState(()=>preparation=v);}}),
    const Text('Rest:'),
    DropdownButton<int>(value:restLength,items:const [DropdownMenuItem(value:30,child:Text('30 sec')),DropdownMenuItem(value:60,child:Text('60 sec')),DropdownMenuItem(value:120,child:Text('120 sec'))],onChanged:busy||resting?null:(v){if(v!=null)setState(()=>restLength=v);}),
    Row(mainAxisSize:MainAxisSize.min,children:[const Text('Sound cues'),Switch(value:sound,onChanged:(v){s.set('assessment_sound',v?'yes':'no');setState(()=>sound=v);})])
   ]),
   if(item.kind!='hold')TextField(controller:result,enabled:!busy,keyboardType:TextInputType.numberWithOptions(decimal:item.kind=='distance'),decoration:InputDecoration(labelText:item.kind=='reps'?'Completed repetitions':'Distance in miles (optional)')),
   if(item.loaded)TextField(controller:weight,enabled:!busy,keyboardType:const TextInputType.numberWithOptions(decimal:true),decoration:const InputDecoration(labelText:'Dumbbell weight (lb, each)')),
   if(unilateralTests.contains(item.id))DropdownButton<String>(value:side,items:['Both / alternating','Left','Right'].map((v)=>DropdownMenuItem(value:v,child:Text(v))).toList(),onChanged:busy||stopped?null:(v)=>setState(()=>side=v!)),
   if(unilateralTests.contains(item.id))const Text('For separate sides, use Save and test other side. For alternating repetitions, enter the total across both sides.'),
   DropdownButton<String>(value:feel,items:['Comfortable','Fatigue','Pain or unusual symptoms'].map((v)=>DropdownMenuItem(value:v,child:Text(v))).toList(),onChanged:(v){if(v==null)return;if(v=='Pain or unusual symptoms'&&busy)stop();setState(()=>feel=v);}),
   if(feel=='Pain or unusual symptoms')const Text(safety),
   if(error!=null)Text(error!,style:TextStyle(color:Theme.of(context).colorScheme.error)),
   const SizedBox(height:10),
   FilledButton(style:buttonStyle,onPressed:!busy&&(stopped||feel=='Pain or unusual symptoms')?()=>advance(false):null,child:Text(feel=='Pain or unusual symptoms'?'Save and stop assessment':'Save result and next')),
   if(unilateralTests.contains(item.id)&&side!='Both / alternating')OutlinedButton(onPressed:stopped&&feel!='Pain or unusual symptoms'?()=>advance(false,otherSide:true):null,child:const Text('Save and test other side')),
   OutlinedButton(onPressed:busy?null:()=>advance(true),child:const Text('Skip test')),
   TextButton(onPressed:busy?null:()=>Navigator.pop(context),child:const Text('Finish for today (saved tests retained)')),
   const Text(safety)
  ]));
 }
}
