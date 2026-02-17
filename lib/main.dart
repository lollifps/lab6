import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // Named routes
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreen(),
        '/second': (context) => SecondScreen(),
        '/third': (context) => ThirdScreen(),
      },
    );
  }
}


class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Screen")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [

            ElevatedButton(
              onPressed: () {
                // PUSH
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SecondScreen()),
                );
              },
              child: Text("Push → Second"),
            ),

            ElevatedButton(
              onPressed: () {
                // PUSH NAMED
                Navigator.pushNamed(context, '/second');
              },
              child: Text("PushNamed → Second"),
            ),

            ElevatedButton(
              onPressed: () {
                // PUSH REPLACEMENT
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => SecondScreen()),
                );
              },
              child: Text("PushReplacement → Second"),
            ),

            ElevatedButton(
              onPressed: () {
                // PUSH AND REMOVE UNTIL
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => SecondScreen()),
                  (route) => false,
                );
              },
              child: Text("PushAndRemoveUntil → Second"),
            ),

            ElevatedButton(
              onPressed: () {
                // PUSH NAMED AND REMOVE UNTIL
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/second',
                  (route) => false,
                );
              },
              child: Text("PushNamedAndRemoveUntil → Second"),
            ),
          ],
        ),
      ),
    );
  }
}


class SecondScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Second Screen")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [

            ElevatedButton(
              onPressed: () {
                // POP
                Navigator.pop(context);
              },
              child: Text("Pop → Go Back"),
            ),

            ElevatedButton(
              onPressed: () {
                // POP AND PUSH NAMED
                Navigator.popAndPushNamed(context, '/third');
              },
              child: Text("PopAndPushNamed → Third"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/third');
              },
              child: Text("PushNamed → Third"),
            ),
          ],
        ),
      ),
    );
  }
}


class ThirdScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Third Screen")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text("Pop → Go Back"),
        ),
      ),
    );
  }
}
