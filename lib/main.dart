import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MyHomePage());
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool loading = false;
  final link = "https://jsonplaceholder.typicode.com/posts";

  void postData() async {
    setState(() {
      loading = true;
    });

    try {
      var response = await http.post(
        Uri.parse(link),
        body: jsonEncode({
          'title': 'this is my own object title ',
          'body': 'This is our Method body etccccc  ',
          'userId': '100',
        }),
        headers: {'Content-type': 'application/json; charset =UTF-8'},
      );
      if (response.statusCode == 201) {
        print("Data Create Sucessfully ");
        print("Data is ========> ${response.body} ");
      }
      // ignore: empty_catches
    } catch (e) {
      print(e);
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: loading
            ? CircularProgressIndicator()
            : Center(
                child: ElevatedButton(
                  onPressed: postData,
                  child: Text("Post Api"),
                ),
              ),
      ),
    );
  }
}
