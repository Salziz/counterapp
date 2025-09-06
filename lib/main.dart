import 'package:counterapp/counter_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(
    ChangeNotifierProvider(create:(context) => CounterModel(),
   child: MyApp(),
    )
    );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter app Snippet',
      
      home: const MyHomePage(title: 'Flutter App Snippet'),
    );
  }
}
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key,required this.title});
  final String title ;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
  
}


class _MyHomePageState extends State<MyHomePage> {
  int counter=0;
  void counterman(){
  setState(() {
    counter++;
  });
  
}
  @override
  Widget build(BuildContext context) {
    return   Scaffold(
      appBar:AppBar(backgroundColor:Colors.indigo,centerTitle: true,title:Text('Counter App',style: TextStyle(color:Colors.white,),),),
      body:
      Stack(
        children: [
       Padding(
         padding: const EdgeInsets.only(left: 80, top: 40),
         child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.0),
                  color: Colors.indigo,
                ),  
                child: 
                Center(child: Text('$counter',style: TextStyle(fontSize: 80,color: Colors.white),)),
              ),
       ),
       Padding(
         padding: const EdgeInsets.only(top: 300.0, left: 130),
         child: 
         IconButton(
          
          onPressed: counterman, 

         icon: Icon(Icons.add),iconSize: 80,),
       )
          
        ],
      )
    );
  }
}
