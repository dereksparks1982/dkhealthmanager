import 'dart:async';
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
class AssessmentScreen extends StatefulWidget {
 final Store store;const AssessmentScreen(this.store,{super.key});
 @override State<AssessmentScreen> createState()=>_AssessmentState();
}
class _AssessmentState extends State<AssessmentScreen>{
 final clock=Stopwatch();Timer? ticker;int index=0;bool stopped=false;
 final result=TextEditingController(),weight=TextEditingController();
 String side='Both / alternating',feel='Comfortable';String? error;
 Store get s=>widget.store;
 @override void initState(){super.initState();index=(int.tryParse(s.get('assessment_index'))??0).clamp(0,assessmentItems.length-1).toInt();weight.text=s.get('dumbbell');}
 @override void dispose(){ticker?.cancel();clock.stop();result.dispose();weight.dispose();super.dispose();}
 void start(){if(s.get('ready')!='yes'){setState(()=>error='Review readiness in Settings before testing.');return;}clock.reset();clock.start();setState(()=>error=null);ticker?.cancel();ticker=Timer.periodic(const Duration(milliseconds:200),(_){if(mounted)setState((){});});}
 void stop(){clock.stop();ticker?.cancel();setState(()=>stopped=true);}
 void advance(bool skip){
 final item=assessmentItems[index];final n=double.tryParse(result.text);final load=double.tryParse(weight.text);
 if(!skip&&(!stopped|| (item.kind!='hold'&&(n==null||!n.isFinite||n<0||(item.kind=='reps'&&n!=n.roundToDouble())))||(item.loaded&&(load==null||!load.isFinite||load<=0)))){setState(()=>error='Stop the timer and enter a valid result and weight where required.');return;}
 s.assessment(dayKey(DateTime.now()),item.id,item.kind,skip?null:clock.elapsedMilliseconds,skip||item.kind=='hold'?null:n,skip||!item.loaded?null:load,side,skip?'Skipped':feel);
 final last=index==assessmentItems.length-1;
 s.set('assessment_index',last?'0':(index+1).toString());
 if(last){s.set('assessment_done',dayKey(DateTime.now()));Navigator.pop(context);return;}
 clock.reset();ticker?.cancel();result.clear();setState((){index++;stopped=false;error=null;feel='Comfortable';side='Both / alternating';});
 }
 @override Widget build(BuildContext context){
 final item=assessmentItems[index];final sec=clock.elapsed.inSeconds;
 return Scaffold(appBar:AppBar(title:const Text('Operation 50 · Fitness assessment')),body:ListView(padding:const EdgeInsets.all(24),children:[
 LinearProgressIndicator(value:index/assessmentItems.length),Text('Test '+(index+1).toString()+' of '+assessmentItems.length.toString()),
 Text(item.name,style:Theme.of(context).textTheme.headlineMedium),Text(item.cue),
 if(ExerciseMotion.supports(item.id))ExerciseMotion(item.id,key:ValueKey(item.id)),
 const Text('One controlled set. No time limit or rep target. Stop before form deteriorates, pain or unusual symptoms. Rest between tests; you may continue another day.'),
 Text((sec~/60).toString().padLeft(2,'0')+':'+(sec%60).toString().padLeft(2,'0'),style:Theme.of(context).textTheme.displayLarge),
 Wrap(spacing:12,children:[FilledButton(onPressed:clock.isRunning||stopped?null:start,child:const Text('Start')),OutlinedButton(onPressed:clock.isRunning?stop:null,child:const Text('Stop')),TextButton(onPressed:clock.isRunning?null:(){clock.reset();setState(()=>stopped=false);},child:const Text('Reset'))]),
 if(item.kind!='hold')TextField(controller:result,keyboardType:const TextInputType.numberWithOptions(decimal:true),decoration:InputDecoration(labelText:item.kind=='reps'?'Completed repetitions':'Distance (miles)')),
 if(item.loaded)TextField(controller:weight,keyboardType:const TextInputType.numberWithOptions(decimal:true),decoration:const InputDecoration(labelText:'Dumbbell weight (lb)')),
 DropdownButton<String>(value:side,items:['Both / alternating','Left','Right'].map((v)=>DropdownMenuItem(value:v,child:Text(v))).toList(),onChanged:clock.isRunning?null:(v)=>setState(()=>side=v!)),
 DropdownButton<String>(value:feel,items:['Comfortable','Fatigue','Pain or unusual symptoms'].map((v)=>DropdownMenuItem(value:v,child:Text(v))).toList(),onChanged:(v)=>setState(()=>feel=v!)),
 if(error!=null)Text(error!),
 FilledButton(onPressed:stopped?()=>advance(false):null,child:const Text('Save result and next')),
 OutlinedButton(onPressed:clock.isRunning?null:()=>advance(true),child:const Text('Skip test')),
 TextButton(onPressed:clock.isRunning?null:()=>Navigator.pop(context),child:const Text('Finish for today')),
 const Text(safety)
 ]));
 }
}
