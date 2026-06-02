import 'package:flutter/material.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Contact List", style: TextStyle(fontWeight: FontWeight.w500),),
        centerTitle: true,),
      body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                Form(
                    child: Column(
                      spacing: 12,
                      children: [
                        TextFormField(
                          decoration:InputDecoration(
                              border: OutlineInputBorder( borderRadius: BorderRadius.all(Radius.circular(4)),),
                              label: Text("Contact Name"),
                              hintText: "Hasan"
                          ),
                        ),

                        TextFormField(
                          decoration:InputDecoration(
                              border: OutlineInputBorder( borderRadius: BorderRadius.all(Radius.circular(4)),),
                              label: Text("Contact Number"),
                              hintText: "01745-777777"
                          ),
                        ),
                        
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton(onPressed: (){},
                              style: ButtonStyle(

                              ),
                              child: Text("Add", style: TextStyle(fontSize: 16),)),
                        )
                      ],
                    ))
              ],
            ),
          )),
    );
  }
}
