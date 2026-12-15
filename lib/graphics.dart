import 'dart:math' as math;
import 'package:flutter/material.dart';
class ExerciseMotion extends StatefulWidget {
 final String id;
 const ExerciseMotion(this.id,{super.key});
 static bool supports(String id)=>{'wall','curl','hammer','calf','squat','incline','pushup','row','press','raise','triceps','hinge','toe','hip','bridge','heel','crunch','situp','bird','brace','plank','balance','standing','walking','march','shoulder','ankle','reach'}.contains(id);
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
   Text({'brace','plank','balance','standing'}.contains(widget.id)?'Hold the demonstrated position comfortably. The sketch shows setup, not a repetition.':'Draft movement sketch, not validated anatomy.'),
   TextButton(onPressed:(){setState((){running=!running;if(running){motion.repeat(reverse:true);}else{motion.stop();}});},child:Text(running?'Pause demonstration':'Play demonstration'))
  ]);
 }
}
class PosePainter extends CustomPainter{
 final String id;final double t;
 PosePainter(this.id,this.t);
 @override void paint(Canvas canvas,Size size){
  if(!['wall','curl','hammer','calf','squat'].contains(id)){ExtendedPosePainter(id,t).paint(canvas,size);return;}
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

// Simple side/front-view instructional sketches, not anatomical or form-validation models.
class ExtendedPosePainter extends CustomPainter{
 final String id;final double t;
 ExtendedPosePainter(this.id,this.t);
 @override void paint(Canvas c,Size size){
  final s=math.min(size.width/280,size.height/200);
  c.save();c.translate((size.width-280*s)/2,(size.height-200*s)/2);c.scale(s);
  final body=Paint()..color=const Color(0xffdbe9e2)..strokeWidth=7..strokeCap=StrokeCap.round;
  final active=Paint()..color=const Color(0xff93d6a4)..strokeWidth=5..strokeCap=StrokeCap.round;
  final muted=Paint()..color=const Color(0xff779088)..strokeWidth=4..strokeCap=StrokeCap.round;
  final support=Paint()..color=Colors.blueGrey..strokeWidth=3;
  final f=(1-math.cos(t*math.pi))/2;
  void line(Offset a,Offset b,Paint p)=>c.drawLine(a,b,p);
  void chain(Offset a,Offset b,Offset d,Paint p){line(a,b,p);line(b,d,p);}
  void head(Offset at)=>c.drawCircle(at,11,body);
  void weight(Offset at){
   line(at-const Offset(12,0),at+const Offset(12,0),body);
   line(at-const Offset(12,6),at+const Offset(-12,6),body);
   line(at+const Offset(12,-6),at+const Offset(12,6),body);
  }
  void table(double x,double y){line(Offset(x,y),Offset(x+48,y),support);line(Offset(x+40,y),Offset(x+40,180),support);}
  line(const Offset(18,180),const Offset(262,180),support);
  if({'incline','pushup','plank'}.contains(id)){
   final elevated=id!='pushup',hold=id=='plank';
   final bend=hold?0.0:f;
   final foot=const Offset(48,176);
   final hand=Offset(elevated?222:218,elevated?92:176);
   final neck=Offset(elevated?183-10*bend:184+9*bend,elevated?38+25*bend:104+39*bend);
   final hip=Offset(116,elevated?108+14*bend:142+20*bend);
   final elbow=Offset(201-26*bend,(neck.dy+hand.dy)/2+6*bend);
   if(elevated)table(212,96);
   head(neck+const Offset(13,-9));line(neck,hip,body);line(hip,foot,body);
   chain(neck,elbow,hand,active);line(foot,foot+const Offset(-8,3),body);
  }else if({'bridge','heel','crunch','situp','press'}.contains(id)){
   final lift=id=='bridge'?30*f:0.0;
   final torsoLift=id=='crunch'?22*f:id=='situp'?58*f:0.0;
   final shoulder=Offset(82+torsoLift*.35,161-torsoLift);
   final hip=Offset(151,169-lift);
   final knee=Offset(192+ (id=='heel'?22*f:0),120+(id=='heel'?31*f:0));
   final foot=Offset(225+(id=='heel'?26*f:0),176);
   head(shoulder+const Offset(-17,-4));line(shoulder,hip,body);
   chain(hip,const Offset(188,124),const Offset(224,177),muted);
   chain(hip,knee,foot,active);
   if(id=='press'){
    final elbow=Offset(72+10*f,150-36*f);
    final hand=Offset(89,128-44*f);
    chain(shoulder,elbow,hand,active);weight(hand);
   }else if(id=='crunch'||id=='situp'){
    chain(shoulder,shoulder+const Offset(22,3),shoulder+const Offset(13,-12),active);
   }else{line(shoulder,shoulder+const Offset(45,8),body);}
  }else if({'row','triceps','hinge','bird'}.contains(id)){
   final neck=Offset(143+(id=='hinge'?43*f:25),id=='hinge'?45+43*f:82);
   final hip=const Offset(104,112);
   final knee=const Offset(112,145);
   final foot=const Offset(116,178);
   if(id!='hinge'){table(206,123);line(neck,const Offset(217,123),muted);}
   head(neck+const Offset(14,-11));line(neck,hip,body);chain(hip,knee,foot,body);
   if(id=='row'){
    final elbow=Offset(159-39*f,109-8*f),hand=Offset(163-26*f,145-25*f);
    chain(neck,elbow,hand,active);weight(hand);
   }else if(id=='triceps'){
    final elbow=const Offset(126,99),hand=Offset(134-46*f,136-32*f);
    chain(neck,elbow,hand,active);weight(hand);
   }else if(id=='bird'){
    line(hip,Offset(108-60*f,145-20*f),active);
    line(neck,Offset(193+35*f,100-25*f),active);
   }else{line(neck,Offset(neck.dx-10,neck.dy+47),active);}
  }else{
   final front={'raise','hip','balance','brace','shoulder','reach'}.contains(id);
   final neck=Offset(140,id=='toe'?48-2*f:48);
   final hip=const Offset(140,112);
   head(neck-const Offset(0,17));line(neck,hip,body);
   if(front){
    final left=const Offset(115,178),right=Offset(165+((id=='hip')?38*f:0),178-((id=='hip'||id=='balance')?22*f:0));
    chain(hip,const Offset(126,146),left,body);
    chain(hip,Offset((140+right.dx)/2,145),right,id=='hip'||id=='balance'?active:body);
    if(id=='raise'||id=='reach'){
     final ang=f*(id=='reach'?2.6:math.pi/2);
     for(final side in [-1.0,1.0]){
      final shoulder=neck+Offset(side*15,7);
      final elbow=shoulder+Offset(side*math.sin(ang)*27,math.cos(ang)*27);
      final hand=elbow+Offset(side*math.sin(ang)*25,math.cos(ang)*25);
      chain(shoulder,elbow,hand,active);if(id=='raise')weight(hand);
     }
    }else if(id=='brace'){
     chain(neck+const Offset(14,5),const Offset(202,85),const Offset(238,85),active);
     line(const Offset(241,35),const Offset(241,180),support);
     line(neck+const Offset(-14,5),const Offset(113,106),body);
    }else{
     chain(neck+const Offset(14,6),const Offset(184,86),const Offset(212,86),muted);
     line(const Offset(217,86),const Offset(217,180),support);
     line(neck+const Offset(-14,5),Offset(111,105-((id=='shoulder')?8*f:0)),active);
    }
   }else if(id=='walking'||id=='march'){
    final swing=(f-.5)*2;
    chain(hip,Offset(140+23*swing,144),Offset(140+44*swing,177-8*swing.abs()),active);
    chain(hip,Offset(140-23*swing,144),Offset(140-44*swing,177-8*swing.abs()),muted);
    chain(neck,Offset(140-21*swing,82),Offset(140-30*swing,105),body);
    chain(neck,Offset(140+21*swing,82),Offset(140+30*swing,105),muted);
    if(id=='march')line(const Offset(206,90),const Offset(206,180),support);
   }else if(id=='ankle'){
    line(const Offset(98,112),const Offset(143,112),support);line(const Offset(100,112),const Offset(100,180),support);
    chain(hip,const Offset(177,113),const Offset(177,174),body);
    line(const Offset(177,174),Offset(198,177-18*f),active);
    chain(neck,const Offset(161,89),const Offset(173,109),body);
   }else{
    line(hip,const Offset(140,175),body);
    line(const Offset(140,175),Offset(164,178-(id=='toe'?15*f:0)),active);
    chain(neck,const Offset(155,82),const Offset(174,105),body);
    if(id=='toe'){line(const Offset(200,91),const Offset(200,180),support);line(const Offset(174,105),const Offset(198,91),muted);}
   }
  }
  c.restore();
 }
 @override bool shouldRepaint(covariant ExtendedPosePainter old)=>old.id!=id||old.t!=t;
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
