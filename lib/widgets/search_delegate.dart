import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_todo_app/data/local_storage.dart';
import 'package:flutter_todo_app/main.dart';
import 'package:flutter_todo_app/model/task_model.dart';
import 'package:flutter_todo_app/widgets/task_list_item.dart';

class CustomSearchDelegate extends SearchDelegate{

  final List<Task> allTasks;
  CustomSearchDelegate(this.allTasks);

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(onPressed: (){
        query.isEmpty ? null :  query= "";
      }, icon: Icon(Icons.clear))
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return  IconButton(onPressed: () {
      close(context, null);},
    icon: Icon(Icons.arrow_back_ios),
    );
  }
  @override
  Widget buildResults(BuildContext context) {//bir şeyler yazıp arama butonuna tıklayınca çıkmasını istediğimiz şeyler.
    List<Task> filteredList=
    allTasks.where((task) =>task.gorev.toLowerCase().contains(query.toLowerCase()),).toList();
    return filteredList.length>0 ? ListView.builder(
      itemBuilder: (context, index) {
        var oankiTask=filteredList[index];
        return Dismissible(
          background: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(onPressed: (){}, icon: Icon(Icons.delete)),
              SizedBox(
                width: 8,),
              Text("remove_task").tr(),
            ],
          ),
         key: Key(oankiTask.id),
          onDismissed: (direction) async{
            filteredList.removeAt(index);
            await getIt<LocalStorage>().deleteTask(task: oankiTask);
            
          },


          child:TaskListItem(task:oankiTask ) );
      
    },
    itemCount: filteredList.length,
    ):Center(
      child: Text("search_not_found").tr(),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
   return Container();
  }

}