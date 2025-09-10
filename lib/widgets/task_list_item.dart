import 'package:flutter/material.dart';
import 'package:flutter_todo_app/data/local_storage.dart';
import 'package:flutter_todo_app/main.dart';
import 'package:flutter_todo_app/model/task_model.dart';
import 'package:intl/intl.dart';

// ignore: must_be_immutable
class TaskListItem extends StatefulWidget {
    Task task;
    TaskListItem({super.key,required this.task});

  @override
  State<TaskListItem> createState() => _TaskListItemState();
}

class _TaskListItemState extends State<TaskListItem> {
  final  TextEditingController _taskNameController=TextEditingController();
  late LocalStorage _localStorage;
  @override
  void initState() {
    super.initState();
    _localStorage=getIt<LocalStorage>();
    
  }
  @override
  Widget build(BuildContext context) {
    _taskNameController.text=widget.task.gorev;
    return Container(
      margin: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(blurRadius: 10,color: Colors.black)
        ]
      ),
      child: ListTile(
       leading: GestureDetector(
          onTap: () {
            widget.task.atCreated= !widget.task.atCreated;
            _localStorage.updateTask(task: widget.task);
            setState(() {
              
            });
          },
          child:CircleAvatar(
            backgroundColor: widget.task.atCreated ? Colors.green : Colors.white,
            child: Icon(Icons.check),
            ),
          ),
          title:widget.task.atCreated ? 
          Text(widget.task.gorev,style: TextStyle(decoration: TextDecoration.lineThrough),) 
          : TextField(
            controller: _taskNameController,
            decoration: InputDecoration(
              border: InputBorder.none,
            ),
            onSubmitted: (yenideger) {
              if(yenideger.length>3){
                widget.task.gorev=yenideger;
                _localStorage.updateTask(task: widget.task);

              }
            },
          ),
          trailing: Text(
            DateFormat("hh:mm a").format(widget.task.atTime),//intl ile kullanılıyor.
            style: TextStyle(
              fontSize: 14
            ),
          ),
        )
      
    );
  }
}