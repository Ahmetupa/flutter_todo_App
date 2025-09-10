

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_todo_app/data/local_storage.dart';
import 'package:flutter_todo_app/model/task_model.dart';
import 'package:flutter_todo_app/pages/myhome_page.dart';
import 'package:get_it/get_it.dart';

import 'package:hive_flutter/adapters.dart';

final getIt=GetIt.instance;

void setup(){
  getIt.registerSingleton<LocalStorage>(HiveLocalStorage());

}

Future<void> setupHive()async{
  await  Hive.initFlutter();
  Hive.registerAdapter(TaskAdapter());
  var taskBox=await Hive.openBox<Task>("tasks");
  for (var task in taskBox.values) {
    if(task.atTime.day != DateTime.now().day){
      taskBox.delete(task.id);
    }
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await setupHive();
   setup();
  runApp(EasyLocalization(
      supportedLocales: [Locale('en', 'US'), Locale('tr', 'TR')],
      path: 'assets/translations', // <-- change the path of the translation files 
      fallbackLocale: Locale('en', 'US'),
      child: MyApp()
    ),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.deviceLocale,
      home:  MyHomePage(),
    );
  }
}



