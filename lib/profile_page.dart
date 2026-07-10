import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Card(
          color: Colors.pink.shade100,

          child: const Padding(
            padding: EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,

              children: [

                Text(
                  "Nama : Mohfira Juani Putri",
                  style: TextStyle(fontSize: 18),
                ),

                SizedBox(height: 10),

                Text(
                  "NIM : 2303311416",
                  style: TextStyle(fontSize: 18),
                ),

                SizedBox(height: 10),

                Text(
                  "Prodi : Informatika",
                  style: TextStyle(fontSize: 18),
                ),

                SizedBox(height: 10),

                Text(
                  "Universitas Satya Terra Bhinneka",
                  style: TextStyle(fontSize: 18),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}