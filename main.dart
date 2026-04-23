import 'package:flutter/material.dart';

void main() {
  runApp(Day11App());
}

class Day11App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BankScreen(),
    );
  }
}

class BankScreen extends StatefulWidget {
  @override
  _BankScreenState createState() => _BankScreenState();
}

class _BankScreenState extends State<BankScreen> {
  double balance = 53000.0;
  List<String> transactions = ["Day 11: Complete"];

  void deposit() {
    setState(() {
      balance += 5000;
      transactions.insert(0, "Deposit: 5000");
    });
  }

  void withdraw() {
    setState(() {
      balance -= 2000;
      transactions.insert(0, "Withdraw: 2000");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Betula Bank"), backgroundColor: Colors.green),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text("NGN${balance.toStringAsFixed(0)}", style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: deposit, child: Text("Deposit")),
                ElevatedButton(onPressed: withdraw, child: Text("Withdraw")),
              ],
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: transactions.length,
                itemBuilder: (context, index) => ListTile(
                  leading: Icon(Icons.check, color: Colors.green),
                  title: Text(transactions[index]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}