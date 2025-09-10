// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part "task_model.g.dart";

@HiveType(typeId: 1)
class Task extends HiveObject{
  @HiveField(0)
   String id;

   @HiveField(1)
   String gorev;

   @HiveField(2)
   DateTime atTime;

   @HiveField(3)
   bool atCreated;

  Task({
    required this.id,
    required this.gorev,
    required this.atTime,
    required this.atCreated,
  });

  factory Task.create({required String gorev, required DateTime atTime}){
    return Task(id: Uuid().v1(), gorev: gorev, atTime: atTime, atCreated: false);
  }
}
