import 'dart:async';
import 'package:flutter/material.dart';
import 'training.dart';
import 'store.dart';
import 'graphics.dart';
class SessionScreen extends StatefulWidget {
 final Store store;final DayPlan plan;final String phase;final bool short;
 const SessionScreen({required this.store,required this.plan,required this.phase,required this.short,super.key});
 @override State<SessionScreen> createState()=>_SessionState();
}
class _SessionState extends State<SessionScreen>{
 late final List<String> ids;late final Map<String,String> doses;int i=0,completed=0,seconds=0;String effort='comfortable',overall='comfortable';Timer? timer;bool saved=false;
 @override void initState(){super.initState();ids=widget.plan.ids;final rows=widget.store.rows('assessments');doses={for(final id in ids)id:workoutDose(id,rows,widget.store.number('dumbbell'),light:widget.short)??'Defer this movement'};}
 @override void dispose(){timer?.cancel();super.dispose();}
 void rest(){timer?.cancel();setState(()=>seconds=60);timer=Timer.periodic(const Duration(seconds:1),(t){if(!mounted){t.cancel();return;}setState(()=>seconds--);if(seconds<=0)t.cancel();});}
 void save(String status){if(saved)return;if(effort!='comfortable')overall=effort;widget.store.session(dayKey(DateTime.now()),widget.plan.name,widget.plan.group,widget.phase,status,completed,widget.short,overall);saved=true;}
 void finish(String status){save(status);setState((){});WidgetsBinding.instance.addPostFrameCallback((_){if(mounted)Navigator.pop(context);});}
 void next(bool done){if(effort!='comfortable'){finish('partial');return;}if(done&&doses[ids[i]]!='Defer this movement')completed++;if(i+1==ids.length){finish(completed==ids.length?'completed':completed>0?'partial':'skipped');return;}timer?.cancel();setState((){i++;seconds=0;effort='comfortable';});}
 @override Widget build(BuildContext context){
 final e=exercises[ids[i]]!;
 return PopScope(canPop:saved,onPopInvokedWithResult:(didPop,result){if(!didPop&&!saved)finish('partial');},child:Scaffold(appBar:AppBar(title:Text(widget.plan.name)),body:ListView(padding:const EdgeInsets.all(24),children:[
  LinearProgressIndicator(value:i/ids.length),Text('Movement '+(i+1).toString()+' of '+ids.length.toString()),Text(e.name,style:Theme.of(context).textTheme.headlineMedium),Text(e.muscles),ExerciseMotion(ids[i],key:ValueKey(ids[i])),Text(doses[ids[i]]!),Text('Why: '+e.why),Text('How: '+e.how),Text('Easier: '+e.easier),const Text('Breathe normally. Stop well before fatigue.'),OutlinedButton(onPressed:rest,child:Text(seconds>0?'Rest: '+seconds.toString()+' sec':'Start 60-second rest (or rest longer)')),DropdownButton<String>(value:effort,items:const [DropdownMenuItem(value:'comfortable',child:Text('Comfortable')),DropdownMenuItem(value:'hard',child:Text('Too tiring')),DropdownMenuItem(value:'pain',child:Text('Pain or unusual symptoms'))],onChanged:(v)=>setState(()=>effort=v!)),if(effort=='pain')const Text(safety),FilledButton(onPressed:saved?null:()=>next(true),child:Text(effort!='comfortable'?'Stop and log partial session':doses[ids[i]]=='Defer this movement'?'Continue without exercise':'Complete movement')),OutlinedButton(onPressed:saved?null:()=>next(false),child:const Text('Skip movement')),TextButton(onPressed:saved?null:()=>finish('partial'),child:const Text('Stop and log session')),const Text(safety)
 ])));
 }
}
