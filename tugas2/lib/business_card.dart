import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class BusinessCard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(backgroundImage: NetworkImage(''), radius: 70.0),
              SizedBox(height: 50),

              Text("Mochamad Rasya Arkana"),
              Text("Informatics Engineer Student"),
              Container(
                margin: EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: Column(
                  children: [
                    Card(
                      child: ListTile(
                        leading: Icon(Icons.call),
                        title: Text("+62 812 345 6789"),
                      ),
                    ),
                    Card(
                      child: ListTile(
                        leading: Icon(Icons.email),
                        title: Text("mrasyaarkana@gmail.com"),
                      ),
                    ),
                    Card(
                      child: ListTile(
                        leading: FaIcon(FontAwesomeIcons.instagram),
                        title: Text("instagram.com/mochrasyaarkana_"),
                      ),
                    ),
                    Card(
                      child: ListTile(
                        leading: FaIcon(FontAwesomeIcons.github),
                        title: Text("github.com/rasya-lgtm"),
                      ),
                    ),
                    Card(
                      child: ListTile(
                        leading: FaIcon(FontAwesomeIcons.linkedin),
                        title: Text("linkedin.com/rasya_arkana222"),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
