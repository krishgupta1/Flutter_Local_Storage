import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Hive Database"),
        backgroundColor: Colors.blue,
      ),

      body: Column(
        children: [
          FutureBuilder(
            future: Hive.openBox('Krish'),
            builder: (context, snapshot) {
              return Column(
                children: [
                  ListTile(
                    title: Text(snapshot.data!.get('name').toString()),
                    subtitle: Text(
                      snapshot.data!.get('details')['prof'].toString(),
                    ),

                    trailing: IconButton(
                      onPressed: () {
                        snapshot.data!.put("name", 'Sahil');
                        setState(() {});
                      },
                      icon: Icon(Icons.edit),
                    ),
                    leading: IconButton(
                      onPressed: () {
                        setState(() {});
                        snapshot.data!.delete("name");
                      },
                      icon: Icon(Icons.delete),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          var box = await Hive.openBox('Krish');
          box.put('name', 'Krish Gupta');
          box.put('age', 19);
          box.put('details', {'prof': 'Developer', 'college': 'TIET'});
          setState(() {});
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
