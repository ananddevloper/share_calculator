import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Container(
          child: Center(
            child: Text(
              'SHARE MARKET CALCULATOR',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Card(
              color: Colors.lightBlue,
              child: Column(
                children: [
                  Container(
                    child: TextField(
                      controller: TextEditingController(),
                      decoration: InputDecoration(
                        label: Text('SHARE NAME',style: TextStyle(fontWeight: FontWeight.bold),),
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ),
                  
                  Row(
                    children: [
                      TextField(
                        controller: TextEditingController(),
                        decoration: InputDecoration(
                          label: Text('BUYING PRICE',style: TextStyle(fontWeight: FontWeight.bold),),
                          border: OutlineInputBorder()
                        ),
                      ),
                      
                    ],
                  )
                ],
              ),
              
            ),
          ],
        ),
      ),
    );
  }
}
