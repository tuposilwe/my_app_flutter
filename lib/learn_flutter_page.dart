import 'package:flutter/material.dart';

class LearnFlutterPage extends StatefulWidget {
  const LearnFlutterPage({super.key});

  @override
  State<LearnFlutterPage> createState() => _LearnFlutterPageState();
}

class _LearnFlutterPageState extends State<LearnFlutterPage> {
  bool isSwitch = false;
  bool? isCheckBox = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary, // ← green
        title: Text('Learn Flutter'),
        iconTheme: const IconThemeData(color: Colors.white),
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.info_outline)),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset('images/thug.jpg'),
            const SizedBox(height: 50),
            const Divider(color: Colors.black),
            Container(
              margin: const EdgeInsets.all(10),
              padding: EdgeInsets.all(10),
              color: Colors.green,
              width: double.infinity,
              child: Center(
                child: const Text(
                  'This is Text Widget',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: isSwitch ? Colors.pink : Colors.blue,
              ),
              onPressed: () {
                debugPrint('Elevated Button');
              },
              child: Text('Elevated Button'),
            ),
            OutlinedButton(
              onPressed: () {
                debugPrint('Elevated Button');
              },
              child: Text('OutlinedButton'),
            ),
            TextButton(
              onPressed: () {
                debugPrint('Elevated Button');
              },
              child: Text('TextButton'),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                debugPrint('This is Row');
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(Icons.local_fire_department, color: Colors.green),
                  Text('mhhs'),
                  Icon(Icons.local_fire_department, color: Colors.green),
                ],
              ),
            ),
            Switch(
              value: isSwitch,
              onChanged: (bool newvalue) {
                setState(() {
                  isSwitch = newvalue;
                });
              },
            ),
            Checkbox(
              value: isCheckBox,
              onChanged: (bool? newvalue) {
                setState(() {
                  isCheckBox = newvalue;
                });
              },
            ),
             Image.asset('images/thug.jpg'),
          ],
        ),
      ),
    );
  }
}
