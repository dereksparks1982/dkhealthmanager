import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';
class Store {
 final Database db;
 Store(this.db){
  db.execute('CREATE TABLE IF NOT EXISTS assessments (id INTEGER PRIMARY KEY,day TEXT,exercise TEXT,kind TEXT,elapsed_ms INTEGER,result REAL,load_lb REAL,side TEXT,feel TEXT)');
  db.execute('CREATE TABLE IF NOT EXISTS settings (key TEXT PRIMARY KEY,value TEXT NOT NULL)');
  db.execute('CREATE TABLE IF NOT EXISTS walks (id INTEGER PRIMARY KEY,day TEXT,laps REAL,minutes REAL,steps INTEGER,miles REAL,feel TEXT)');
  db.execute('CREATE TABLE IF NOT EXISTS sessions (id INTEGER PRIMARY KEY,day TEXT,name TEXT,muscle_group TEXT,phase TEXT,status TEXT,completed INTEGER,short INTEGER,effort TEXT)');
  db.execute('CREATE TABLE IF NOT EXISTS measurements (id INTEGER PRIMARY KEY,day TEXT,weight REAL,waist REAL)');
 }
 static Future<Store> open() async {
  final dir=await getApplicationSupportDirectory();await dir.create(recursive:true);
  return Store(sqlite3.open(dir.path+Platform.pathSeparator+'health.sqlite'));
 }
 String get(String key,[String fallback='']){final r=db.select('SELECT value FROM settings WHERE key=?',[key]);return r.isEmpty?fallback:r.first['value'] as String;}
 void set(String key,String value)=>db.execute('INSERT OR REPLACE INTO settings VALUES (?,?)',[key,value]);
 double? number(String key)=>double.tryParse(get(key));
 List<Map<String,Object?>> rows(String table){
  if(!['walks','sessions','measurements','assessments'].contains(table))throw ArgumentError('Invalid table');
  return db.select('SELECT * FROM '+table+' ORDER BY day,id').map((r)=>Map<String,Object?>.from(r)).toList();
 }
 void walk(String day,double laps,double minutes,int? steps,double? miles,String feel)=>db.execute('INSERT INTO walks(day,laps,minutes,steps,miles,feel) VALUES (?,?,?,?,?,?)',[day,laps,minutes,steps,miles,feel]);
 void session(String day,String name,String group,String phase,String status,int completed,bool short,String effort)=>db.execute('INSERT INTO sessions(day,name,muscle_group,phase,status,completed,short,effort) VALUES (?,?,?,?,?,?,?,?)',[day,name,group,phase,status,completed,short?1:0,effort]);
 void assessment(String day,String exercise,String kind,int? elapsed,double? result,double? load,String side,String feel)=>db.execute('INSERT INTO assessments(day,exercise,kind,elapsed_ms,result,load_lb,side,feel) VALUES (?,?,?,?,?,?,?,?)',[day,exercise,kind,elapsed,result,load,side,feel]);
 void measure(String day,double weight,double waist)=>db.execute('INSERT INTO measurements(day,weight,waist) VALUES (?,?,?)',[day,weight,waist]);
}
