import 'dart:math';

import 'package:flutter/material.dart';

class BasicFlutter extends StatefulWidget {
  @override
  State<BasicFlutter> createState() => _BasicFlutterState();
}

class _BasicFlutterState extends State<BasicFlutter> {
  bool isHidden = true;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  // const BasicFlutter({super.key});
  List<SquareColor> allList = List.generate(
      10,
      (index) => SquareColor(
          color: Color.fromARGB(255, 100 + Random().nextInt(256),
              100 + Random().nextInt(256), 100 + Random().nextInt(256))));

  // list map(data)
  List<Map<String, dynamic>> data = List.generate(
      10,
      (index) => {
            "color": Color.fromARGB(255, 100 + Random().nextInt(256),
                100 + Random().nextInt(256), 100 + Random().nextInt(256))
          });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text(
            'Basic Flutter',
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: Column(
          children: [
            CustomDialog(),
            CustomSnackbar(),
            Container(
              padding: EdgeInsets.all(10.0),
              child: TextField(
                autocorrect: false,
                controller: emailController,
                textInputAction: TextInputAction.next, //agar next langsung
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 25.0, vertical: 20),
                  label: Text('Email'),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0)),
                  prefixIcon: Icon(Icons.email),
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.all(10.0),
              child: TextField(
                controller: passwordController,
                autocorrect: false,
                obscureText: isHidden,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 25.0, vertical: 20),
                    label: Text('Password'),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0)),
                    suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isHidden = !isHidden;
                          });
                        },
                        icon: Icon(isHidden == true
                            ? Icons.visibility_off_outlined
                            : Icons.visibility))),
              ),
            ),
          ],
        )

        // SingleChildScrollView(
        //     child: Column(
        //   children: data.map((e) => SquareColor(color: e["color"])).toList(),
        // )),
        );
  }
}

class CustomSnackbar extends StatelessWidget {
  const CustomSnackbar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: () => {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                backgroundColor: Colors.red,
                content: const Text('snack'),
                duration: const Duration(seconds: 1),
                action: SnackBarAction(
                  label: 'ACTION',
                  onPressed: () {},
                ),
              ))
            },
        child: Text('show snackbar'));
  }
}

class LatihanLisview extends StatelessWidget {
  const LatihanLisview({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: 3,
        itemBuilder: ((context, index) => SquareColor(
            color: Color.fromARGB(255, 100 + Random().nextInt(256),
                100 + Random().nextInt(256), 100 + Random().nextInt(256)))));
  }
}

class CustomDialog extends StatelessWidget {
  const CustomDialog({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
          onPressed: () => {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: Text('Dialog'),
                      content: Text('Alert!'),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(2))),
                    );
                  },
                )
              },
          child: Text('Show Dialog')),
    );
  }
}

class SquareColor extends StatelessWidget {
  SquareColor({
    required this.color,
  });
  final Color color;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: 100,
        height: 100,
        color: color,
      ),
    );
  }
}
