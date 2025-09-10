import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import 'package:flutter_todo_app/data/local_storage.dart';
import 'package:flutter_todo_app/helper/translations_helper.dart';
import 'package:flutter_todo_app/main.dart';
//import 'package:flutter_todo_app/main.dart';
import 'package:flutter_todo_app/model/task_model.dart';
import 'package:flutter_todo_app/widgets/search_delegate.dart';
import 'package:flutter_todo_app/widgets/task_list_item.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late  List<Task>_allTasks;
  late  LocalStorage _localStorage;

  @override
  void initState() {
    super.initState();
    _localStorage=getIt<LocalStorage>();
    _allTasks=<Task>[];
    getitAllTasks();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title:  Text("title").tr(),
          actions: [
            IconButton(onPressed: (){
              _showSearchButton();
            }, icon: Icon(Icons.search)),
            IconButton(onPressed: (){
              _showAddTaskButtomSheet(context);
            }, icon: Icon(Icons.add)),
          ],
        ),
        body: _allTasks.isNotEmpty ? ListView.builder(itemBuilder: (context,index){
          var oankiEleman=_allTasks[index];
          return Dismissible(
            background: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.delete),
                SizedBox(width: 8,),
                Text("remove_task").tr()
              ],
            ),
            key: Key(oankiEleman.id),//uuid sürekli farklı değerler verir.
            onDismissed: (direction) async{
              _allTasks.removeAt(index);
              await  _localStorage.deleteTask(task: oankiEleman);
              setState(() {
                
              });
            },
            child: TaskListItem(task: oankiEleman),
          );
        },
        
        itemCount: _allTasks.length,):Center(
          child: Text("empty_task_list").tr(),
        ),
      );
    
  }

  void _showAddTaskButtomSheet(BuildContext context) {
    showModalBottomSheet(context: context, builder: (context){
      return Container(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),//görev nedir yazısının klavye üstüne gelmesi için
        width: MediaQuery.of(context).size.width,
        child: ListTile(//daha iyi gözüksün diye yapıyoruz.
          title:  TextField(
            style: TextStyle(fontSize: 20),
            decoration: InputDecoration(
              hintText: "add_task".tr(),
              border: InputBorder.none
            ),
            onSubmitted: (value) {
              Navigator.of(context).pop();
             if(value.length>3){
              DatePicker.showTimePicker(context,
              locale: TranslationsHelper.getDeviceLanguage(context),
              showSecondsColumn: false,
              onConfirm: (time) async {
                var yeniEklenecekGorev=Task.create(gorev: value, atTime: time);//geriye task constructor return ediyor.
                _allTasks.insert(0, yeniEklenecekGorev);//artık eklenen eleman en başta göstreriliyor.
                await  _localStorage.addTask(task: yeniEklenecekGorev);//veritabanına da ekliyoruz.
                setState(() {
                  
                });
              },);
              
             }
              
              
            },
          ),
        ),
      );
    });
  }
  

Future<void> getitAllTasks() async{
  _allTasks=await _localStorage.getAllTasks();
  setState(() {
    
  });
  }
  
  void _showSearchButton() async{
  await  showSearch(context: context, delegate:CustomSearchDelegate(_allTasks) );
  getitAllTasks();
  }
}