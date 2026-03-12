import 'package:flutter/material.dart';
import 'screens/rest_screen.dart';
import 'screens/graphql_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      title: "REST GraphQL Anime",

      home: const HomeScreen(),

    );

  }

}

class HomeScreen extends StatelessWidget {

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Anime Explorer"),
      ),

      body: Center(

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            ElevatedButton(

              child: const Text("API REST Anime"),

              onPressed: (){

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RestScreen()
                  )
                );

              },

            ),

            const SizedBox(height:20),

            ElevatedButton(

              child: const Text("API GraphQL Anime"),

              onPressed: (){

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => GraphQLScreen()
                  )
                );

              },

            )

          ],

        ),

      ),

    );

  }

}