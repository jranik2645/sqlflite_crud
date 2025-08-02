import 'package:flutter/material.dart';
import 'package:local_database/Model/model.dart';
import 'package:local_database/constant/dbHander.dart';
import 'package:local_database/constant/dbHandler2.dart';
import 'package:local_database/fetch_data.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final nameController = TextEditingController();
  final ageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextFormField(
              controller: nameController,

              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: "Name",
              ),
            ),

            TextFormField(
              controller: ageController,

              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: "Age",
              ),
            ),

            ElevatedButton(
              onPressed: () async {
                await DBHandler2().insertData(
                  ModelClass(
                    name: nameController.text,
                    age: int.parse(ageController.text),
                  ),
                );
              },

              child: Text("Insert"),
            ),
            ElevatedButton(
              onPressed: () async {
                final data = await DBHandler2().readData();
                print(data[0].age);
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
                await DBHandler2().updateData(
                  ModelClass(id: 2, name: 'PRO', age: 33),
                );
                print('UPDATED DATA');
              },

              child: Text("Updated"),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => FetchData()),
          );
        },
      ),
    );
  }
}
