import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


void main() =>
  runApp(const TabBarDemo());

  class TabBarDemo extends StatelessWidget {
    const TabBarDemo({Key? key}) : super(key: key);

    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: DefaultTabController(
          length: 5,
          child: Scaffold(
            appBar: AppBar(
              bottom: const TabBar(
                tabs: [
                  Tab(icon: Icon(Icons.music_note)),
                  Tab(icon: Icon(Icons.music_video)),
                  Tab(icon: Icon(Icons.camera_alt)),
                  Tab(icon: Icon(Icons.grade)),
                  Tab(icon: Icon(Icons.email)),
                ],
              ),
              title: const Text(''),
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
  }




























// Clip Oval
/*
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ClipOval',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePAGE(),
      
    );
  }
}

class MyHomePAGE extends StatefulWidget {
  const MyHomePAGE({Key? key}) : super(key: key);

  @override
  _MyHomePAGEState createState() => _MyHomePAGEState();
}
class _MyHomePAGEState extends State<MyHomePAGE> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RichText Test'),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: RichText(
          // Controls visual overFlow
          overflow: TextOverflow.clip,
          // Controls how the text should be aligned horizontally
          textAlign: TextAlign.end,
          // Control the test direction
          textDirection: TextDirection.rtl,
          // whether the should break at soft line breaks
          softWrap: true,
          // Maximum number of lines for text span
          maxLines: 1,
          // The number of font pixels for each logical pixel
          textScaleFactor: 1,
          text: TextSpan(
            text: 'Rich',
            style: DefaultTextStyle.of(context).style,
            children: const <TextSpan>[
              TextSpan(
                text: 'Text', style: TextStyle(fontWeight: FontWeight.bold)
              ),
            ],
          ),
        ),
      ),
      backgroundColor: Colors.red[50],
    );
  }
}
class MyClip extends CustomClipper<Rect> {

  @override
  Rect getClip(Size size) {
    return const Rect.fromLTWH(0, 0, 100, 100);
  }

  @override
  bool shouldReclip(oldClipper) {
    return false;
  }
}
*/


//Widgets
/*
MaterialApp gfgApp() {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('AppBar Test'),
        actions: <Widget> [
          IconButton(
            icon: const Icon(Icons.comment),
            tooltip: 'Comment Icon',
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Setting',
            onPressed: () {},
          ),
        ],
        backgroundColor: Colors.greenAccent[400],
        elevation: 50.0,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          tooltip: 'Menu Icon',
          onPressed: () {},
        ),
        systemOverlayStyle: SystemUiOverlayStyle.light, 
      ),
      body: const Center(
        child: Text('Using AppBar Widget', )
      ),
    ),
  );
}


// Drawer
/*
class MyApp extends StatelessWidget {
  final appTitle = 'Flutter Drawer Demo';

  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
      return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'apptitle',
      home: MyHomePage(title: appTitle),
    );
  }
}
*/

class MyHomePage extends StatelessWidget {
  final String title;

  const MyHomePage({Key? key, required this.title}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.green,
      ),
      body: const Center(
        child: Text('A Drawer is an invisible side green', style: TextStyle(fontSize: 20.0),
        
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: const EdgeInsets.all(0),
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.green,
              ),
              child: UserAccountsDrawerHeader(
                decoration: BoxDecoration(color: Colors.green),
                accountName: Text('Mario Makwakwa',
                style: TextStyle(fontSize: 18),
                ),
                accountEmail: Text('marion@gmail.com'),
                currentAccountPictureSize: Size.square(50),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Color.fromARGB(255, 165, 255, 000),
                  child: Text('A', style: TextStyle(fontSize: 30.0, color: Colors.blue),
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text(' My Profile'),
              onTap: () {Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.book),
              title: const Text(' My Course'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.workspace_premium),
              title: const Text('Go Premium'),
              onTap: () {Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.video_label),
              title: const Text('Saved videos'),
              onTap: () {Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
*/



// Material Test
/*class GFGapp extends StatelessWidget {
  const GFGapp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
     return MaterialApp(      
      title: 'Flutter Test',
      theme: ThemeData(primarySwatch: Colors.green),
      darkTheme: ThemeData(primarySwatch: Colors.red),
      color: Colors.amberAccent,
      supportedLocales: {const Locale('en', ' ')},
      debugShowCheckedModeBanner: false,
      home:  Scaffold(
        appBar: AppBar(title: const Text('MaterialApp Test')),
      ),
    );
  }
}
*/



// Scaffold Test
/*class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scaffold Test')
      ),
      body: const Center(
        child: Text('Scaffold is created!',
          style: TextStyle( color: Colors.black, fontSize: 40.0,
          ),        
        ),
      ),
      floatingActionButton: FloatingActionButton(
        elevation: 10.0,
        child: const Icon(Icons.add),
        onPressed: () {          
        },
      ),
    );
  }*/

  /*Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Container example'),
        ),
        body: Container(
           height: 200,
           width: double.infinity,
           color: Colors.purple,
           alignment: Alignment.center,
           margin: const EdgeInsets.all(20),
           padding: const EdgeInsets.all(30),
           transform: Matrix4.rotationZ(0.1),
           child: const Text('This is a container', style: TextStyle(fontSize: 20),),
          ),
        ),
      );
      
  }


 @override
  // ignore: library private typess in public api
  _MyAppState createState() => _MyAppState();
*/

/*class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey,
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: const Text('Flutter Test'),
        ),
        body: const Center(
          child: Text('Hello World'),
        ),
      ),
    );
  }
}
*/


 /* class MyApp extends StatelessWidget {
    const MyApp({Key? key}) : super(key: key);

  

    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          appBar: AppBar(
            title: const Text('CustomFonts'),
            backgroundColor: Colors.green,
          ),
          body: const SafeArea(         
            child: Center(
              child: Text('New Fonts',
                style: TextStyle(
                  fontSize: 40.0,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      );
    }
  }*/

  /*class MyApp extends StatelessWidget {
    const MyApp({Key? key}) : super(key: key);

    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Loader(),
      );
    }
  }

  class Loader extends StatelessWidget {

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: Text('ProgressIndicators'),
          backgroundColor: Color(0xFF4CAF50),
          centerTitle: true,
        ),
        body:  Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                backgroundColor: Colors.redAccent,
                valueColor: AlwaysStoppedAnimation(Colors.green),
                strokeWidth: 10,               
              ), 
              SizedBox(
                  height: 15,
              ),
              LinearProgressIndicator(
                backgroundColor: Colors.redAccent,
                valueColor: AlwaysStoppedAnimation(Colors.green),
                minHeight: 0.5,
              )
            ],
          ),
        ),
      );
    }
  }*/