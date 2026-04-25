import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: AppCode());
  }
}

class AppCode extends StatefulWidget {
  const AppCode({super.key});

  @override
  State<AppCode> createState() => _AppCodeState();
}

class _AppCodeState extends State<AppCode> {
  var arrNames = [
    'Shafique',
    'Shafqat',
    'Usman',
    'Shani',
    'Umair',
    'Merri',
    'Basit',
    'Ahmed',
    'Hassan',
    'Nazim',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 25, 33, 41),
        title: Text(
          'ChatMe',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      backgroundColor: const Color.fromARGB(255, 25, 33, 41),
      body: ListView.builder(
        itemCount: arrNames.length,
        itemBuilder: (context, int index) {
          return Column(
            children: [
              ListTile(
                contentPadding: EdgeInsets.only(left: 5),
                leading: CircleAvatar(
                  backgroundColor: Colors.blueGrey[500],
                  radius: 30,
                  child: Text(arrNames[index][0]),
                ),
                title: Text(
                  arrNames[index],
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),
                ),
                subtitle: Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: Text(
                    'Hi! How are you?',
                    style: TextStyle(
                      color: const Color.fromARGB(101, 114, 107, 107),
                    ),
                  ),
                ),
                onTap: () {
                  print('${arrNames[index]} is tapped');
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
