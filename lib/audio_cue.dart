import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'package:flutter/services.dart';

// Optional local audio, no network or additional app dependency.
Future<void> playAssessmentCue(bool finish) async {
 if(Platform.isLinux){
  Directory? dir;
  try{
   dir=await Directory.systemTemp.createTemp('dk_health_cue_');
   final wav=File('${dir.path}/cue.wav');
   const rate=22050;
   final count=finish?6615:4410;
   final bytes=ByteData(44+count*2);
   void ascii(int offset,String s){for(var i=0;i<s.length;i++){bytes.setUint8(offset+i,s.codeUnitAt(i));}}
   ascii(0,'RIFF');bytes.setUint32(4,36+count*2,Endian.little);ascii(8,'WAVE');
   ascii(12,'fmt ');bytes.setUint32(16,16,Endian.little);bytes.setUint16(20,1,Endian.little);
   bytes.setUint16(22,1,Endian.little);bytes.setUint32(24,rate,Endian.little);
   bytes.setUint32(28,rate*2,Endian.little);bytes.setUint16(32,2,Endian.little);bytes.setUint16(34,16,Endian.little);
   ascii(36,'data');bytes.setUint32(40,count*2,Endian.little);
   for(var i=0;i<count;i++){
    final fade=math.min(1.0,math.min(i/200,(count-i)/350));
    final hz=finish?440.0:880.0;
    bytes.setInt16(44+i*2,(9000*fade*math.sin(2*math.pi*hz*i/rate)).round(),Endian.little);
   }
   await wav.writeAsBytes(bytes.buffer.asUint8List());
   for(final player in ['paplay','pw-play','aplay']){
    try{final result=await Process.run(player,[wav.path]);if(result.exitCode==0)return;}catch(_){}
   }
  }catch(_){}finally{try{await dir?.delete(recursive:true);}catch(_){}}
 }
 try{await SystemSound.play(SystemSoundType.click);}catch(_){}
}
