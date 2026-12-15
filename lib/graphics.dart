import 'dart:math' as math;
import 'package:flutter/material.dart';
class ExerciseMotion extends StatefulWidget {
 final String id;
 const ExerciseMotion(this.id,{super.key});
 static bool supports(String id)=>['wall','curl','hammer','calf','squat'].contains(id);
 @override State<ExerciseMotion> createState()=>_MotionState();
}
class _MotionState extends State<ExerciseMotion> with SingleTickerProviderStateMixin {
 late final AnimationController motion;
 bool running=true;
 @override void initState(){super.initState();motion=AnimationController(vsync:this,duration:const Duration(seconds:4))..repeat(reverse:true);}
 @override void dispose(){motion.dispose();super.dispose();}
 @override Widget build(BuildContext context){
  if(!ExerciseMotion.supports(widget.id))return const Text('Animation pending. Follow written cues.');
  return Column(children:[
   SizedBox(height:180,width:double.infinity,child:AnimatedBuilder(animation:motion,builder:(_,__)=>CustomPaint(painter:PosePainter(widget.id,MediaQuery.disableAnimationsOf(context)?0:motion.value)))),
   const Text('Draft movement sketch, not validated anatomy.'),
   TextButton(onPressed:(){setState((){running=!running;if(running){motion.repeat(reverse:true);}else{motion.stop();}});},child:Text(running?'Pause demonstration':'Play demonstration'))
  ]);
 }
}
class PosePainter extends CustomPainter{
 final String id;final double t;
 PosePainter(this.id,this.t);
 @override void paint(Canvas canvas,Size size){
  final scale=math.min(size.width/280,size.height/200);
  canvas.save();canvas.translate((size.width-280*scale)/2,(size.height-200*scale)/2);canvas.scale(scale);
  final p=Paint()..color=const Color(0xffdbe9e2)..strokeWidth=7..strokeCap=StrokeCap.round;
  final a=Paint()..color=const Color(0xff93d6a4)..strokeWidth=5..strokeCap=StrokeCap.round;
  final support=Paint()..color=Colors.blueGrey..strokeWidth=3;
  void limb(Offset x,Offset y,Offset z,Paint pen){canvas.drawLine(x,y,pen);canvas.drawLine(y,z,pen);}
  canvas.drawLine(const Offset(20,180),const Offset(260,180),support);
  final f=(1-math.cos(t*math.pi))/2;
  Offset neck=const Offset(120,45),hip=const Offset(120,105),knee=const Offset(125,145),foot=const Offset(125,178),elbow=const Offset(137,88),hand=const Offset(137,115);
  if(id=='wall'){neck=Offset(150+30*f,50);hip=Offset(130+15*f,105);knee=const Offset(110,145);foot=const Offset(95,178);elbow=Offset(195-12*f,70+25*f);hand=const Offset(233,63);canvas.drawLine(const Offset(239,15),const Offset(239,180),support);}
  if(id=='curl'||id=='hammer'){hand=Offset(elbow.dx+26*math.sin(f*math.pi*.8),elbow.dy+29*math.cos(f*math.pi*.8));}
  if(id=='calf'){neck=Offset(120,45-10*f);hip=Offset(120,105-10*f);knee=Offset(125,145-8*f);foot=Offset(125,178-8*f);elbow=const Offset(159,72);hand=const Offset(190,72);canvas.drawLine(const Offset(195,72),const Offset(195,180),support);}
  if(id=='squat'){neck=Offset(120+20*f,45+35*f);hip=Offset(120-25*f,105+30*f);knee=Offset(125+24*f,145-12*f);elbow=Offset(150+20*f,72+35*f);hand=Offset(177+20*f,73+35*f);canvas.drawLine(const Offset(50,140),const Offset(105,140),support);canvas.drawLine(const Offset(50,140),const Offset(50,180),support);}
  canvas.drawCircle(neck-const Offset(0,17),12,p);canvas.drawLine(neck,hip,p);limb(hip,knee,foot,p);canvas.drawLine(foot,Offset(foot.dx+18,178),p);limb(neck,elbow,hand,a);
  if(id=='curl'||id=='hammer'){canvas.drawLine(hand-const Offset(13,0),hand+const Offset(13,0),p);canvas.drawLine(hand-const Offset(13,7),hand-const Offset(13,-7),p);canvas.drawLine(hand+const Offset(13,-7),hand+const Offset(13,7),p);}
  canvas.restore();
 }
 @override bool shouldRepaint(covariant PosePainter old)=>old.id!=id||old.t!=t;
}
class HistoryChart extends StatelessWidget{
 final List<double> values;final String unit;
 const HistoryChart(this.values,this.unit,{super.key});
 @override Widget build(BuildContext context)=>values.isEmpty?const Text('No recorded data yet.'):Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
  Text('Latest: '+values.last.toStringAsFixed(1)+' '+unit+' · '+values.length.toString()+' entries'),
  SizedBox(height:150,width:double.infinity,child:CustomPaint(painter:TrendPainter(values,Theme.of(context).colorScheme.primary))),
  const Text('Chronological entries; spacing is by entry, not elapsed time.')
 ]);
}
class TrendPainter extends CustomPainter{
 final List<double> values;final Color color;TrendPainter(this.values,this.color);
 @override void paint(Canvas canvas,Size size){
  if(values.isEmpty)return;
  final lo=values.reduce(math.min),hi=values.reduce(math.max),span=math.max(hi-lo,1.0);
  final pen=Paint()..color=color..strokeWidth=2.5..style=PaintingStyle.stroke;
  final grid=Paint()..color=Colors.blueGrey.withAlpha(85)..strokeWidth=1;
  final w=size.width-24,h=size.height-24;
  for(var i=0;i<5;i++){final y=12+h*i/4;canvas.drawLine(Offset(12,y),Offset(size.width-12,y),grid);}
  final points=<Offset>[for(var i=0;i<values.length;i++)Offset(12+(values.length==1?w/2:w*i/(values.length-1)),12+h*(1-(values[i]-lo)/span))];
  final path=Path()..moveTo(points.first.dx,points.first.dy);
  for(final point in points.skip(1)){path.lineTo(point.dx,point.dy);}canvas.drawPath(path,pen);
  for(final point in points){canvas.drawCircle(point,3,Paint()..color=color);}
 }
 @override bool shouldRepaint(covariant TrendPainter old)=>true;
}
