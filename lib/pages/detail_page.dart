import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final dynamic animal;

  const DetailPage({super.key, required this.animal});

  Widget activityChip(String text) {
    return Container(
      margin: const EdgeInsets.only(right: 10, top: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(text),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(animal.name)),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  animal.image,
                  width: double.infinity,
                  height: 500,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Animal Details:",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Text("Height : ${animal.height}"),
              Text("Weight : ${animal.weight}"),

              const SizedBox(height: 20),

              const Text(
                "Animal Activites",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Wrap(
                children: animal.activities
                    .map<Widget>((activity) => activityChip(activity))
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
