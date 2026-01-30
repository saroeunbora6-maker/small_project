import 'package:flutter/cupertino.dart';
import 'package:project_small_app/app.dart';
import 'package:project_small_app/core/injection/injection.dart';

void main(List<String> args) async{
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  runApp(Myapp());
}