import 'package:flutter/material.dart';
import 'package:local_database/constant/dbHander.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () async {
                await DBHandler().insertData(1, 'dream', 30);
                final data = await DBHandler().insertData(2, "ani", 33);
                print(data);
              },

              child: Text("Insert"),
            ),
            ElevatedButton(
              onPressed: () async {
                final data = await DBHandler().readData();
                print(data);
              },

              child: Text("Read"),
            ),

            ElevatedButton(
              onPressed: () async {
                await DBHandler().deleteData(4);
                print("data deleted");
              },

              child: Text("Read"),
            ),

            ElevatedButton(
              onPressed: () async {
                await DBHandler().updatedData(3, {
                  'id': 3,
                  "name": "ani",
                  "age": 30,
                });
                print("UPDATED DATA");
              },

              child: Text("Updated"),
            ),
          ],
        ),
      ),
    );
  }
}
