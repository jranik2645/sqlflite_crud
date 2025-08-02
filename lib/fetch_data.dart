import 'package:flutter/material.dart';
import 'package:local_database/Model/model.dart';
import 'package:local_database/constant/dbHandler2.dart';

class FetchData extends StatefulWidget {
  const FetchData({super.key});

  @override
  State<FetchData> createState() => _FetchDataState();
}

class _FetchDataState extends State<FetchData> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("FetchData"), centerTitle: true),
      body: FutureBuilder(
        future: DBHandler2().readData(),
        builder: (context, AsyncSnapshot<List<ModelClass>> snapshot) {
          if (snapshot.hasData) {
            print(snapshot);
          }
          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(snapshot.data![index].name),
                subtitle: Text(snapshot.data![index].age.toString()),
              );
            },
          );
        },
      ),
    );
  }
}
