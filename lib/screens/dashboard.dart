import 'package:flutter/material.dart';

class Dashboard extends StatelessWidget {
   Dashboard({super.key});

  // contact name and phone as the task
  final List<Map<String, String>> contacts =  [
    {'name': 'Jawad', 'phone': '01877-777777'},
    {'name': 'Ferdous', 'phone': '01673-777777'},
    {'name': 'Hasan', 'phone': '01745-777777'},
    {'name': 'Hasan', 'phone': '01745-777777'},
    {'name': 'Hasan', 'phone': '01745-777777'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          "Contact List",
          style: TextStyle(fontWeight: FontWeight.w500, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFF5E7A8A),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(12.0),
          child: Column(
            children: [
              Form(
                child: Column(
                  spacing: 12,
                  children: [
                    TextFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(4)),
                        ),
                        label: Text("Contact Name"),
                        hintText: "Hasan",
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                    TextFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(4)),
                        ),
                        label: Text("Contact Number"),
                        hintText: "01745-777777",
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF5E7A8A),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: Text("Add", style: TextStyle(fontSize: 16)),
                      ),
                    ),
                  ],
                ),
              ),
            // Spacing between the form and the list
              SizedBox(height: 16),

              // contact tile list

              Expanded(
                child: ListView.builder(
                  itemCount: contacts.length,
                  itemBuilder: (context, index) {
                    return Card(
                      elevation: 0.1,
                      margin: EdgeInsets.symmetric(vertical: 4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      color: Colors.grey[90],
                      //contact cards using listitle
                      child: ListTile(
                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        leading: Icon(
                          Icons.person,
                          color: Color(0xFF6E5D53),
                          size: 36,
                        ),
                        title: Text(
                          contacts[index]['name']!,
                          style: TextStyle(
                            color: Color(0xFFE05345),
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                        ),
                        subtitle: Padding(
                          padding: EdgeInsets.only(top: 4.0),
                          child: Text(
                            contacts[index]['phone']!,
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        trailing: IconButton(
                          icon: Icon(Icons.phone, color: Colors.blue),
                          onPressed: () {},
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}