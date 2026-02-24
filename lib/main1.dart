import 'package:flutter/material.dart';

void main() => runApp(TabBarDemo());

class TabBarDemo extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: AlertDialog(
        title: Text('Welcome'),
        content: Text(
          'This is an alert'
        ),
        // Action widget which will provide the user to acknowladge the choice
        actions: [
          // FlatButton widget is used to make a text to work like a button
          TextButton(
            // Function used to perform after pressing the button
            onPressed: () {},
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {},
            child: Text('Accept'),
          ),
        ],
      ),
    );
  }
}


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 5,
        child: Scaffold(
          appBar: AppBar(
            bottom: TabBar(
              tabs: [
                Tab(icon: Icon(Icons.music_note)),
                Tab(icon: Icon(Icons.music_video)),
                Tab(icon: Icon(Icons.camera_alt)),
                Tab(icon: Icon(Icons.grade)),
                Tab(icon: Icon(Icons.email)),
              ],
            ),
            title: Text('Icon Class Test'),
            backgroundColor: Colors.green,
          ),
          body: TabBarView(           
            children: [
              Icon(Icons.music_note, size: 100),
              Icon(Icons.music_video, color: Colors.blue, size: 100),
              Icon(Icons.camera_alt, semanticLabel: 'Camera', size: 100),
              Icon(Icons.grade, color: Colors.red, size: 100, semanticLabel: 'Star'),
              Icon(Icons.email),
            ],
          ),
        ),
      ),
    ); 
  }

/*class MyApp extends StatelessWidget {
    // THis widget is the root of your app
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: HelloFlutter(),
    );
  } 
}

class HelloFlutter extends StatelessWidget{
  const HelloFlutter({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.grey,
        alignment: Alignment.center,
        child: const Text('Hello\nMario\nMakwakwa'),
      ),
    );
  }
}*/
