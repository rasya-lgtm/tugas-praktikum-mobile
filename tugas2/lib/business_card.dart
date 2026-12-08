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
              CircleAvatar(
                backgroundImage: AssetImage('assets/images/rifa.jpeg'),
                radius: 70.0,
              ),
              SizedBox(height: 50),

              Text("Muhammad Rifa Maulana Aziz"),
              Text("Software Engineer | Informatics Engineer Student"),
              Container(
                margin: EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: Column(
                  children: [
                    Card(
                      child: ListTile(
                        leading: Icon(Icons.call),
                        title: Text("+62 895 3261 43968"),
                      ),
                    ),
                    Card(
                      child: ListTile(
                        leading: Icon(Icons.email),
                        title: Text("rifamaulana243@gmail.com"),
                      ),
                    ),
                    Card(
                      child: ListTile(
                        leading: FaIcon(FontAwesomeIcons.instagram),
                        title: Text("instagram.com/ivaraz_"),
                      ),
                    ),
                    Card(
                      child: ListTile(
                        leading: FaIcon(FontAwesomeIcons.github),
                        title: Text("github.com/ivaraz"),
                      ),
                    ),
                    Card(
                      child: ListTile(
                        leading: FaIcon(FontAwesomeIcons.linkedin),
                        title: Text("linkedin.com/rifaaziz23"),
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
