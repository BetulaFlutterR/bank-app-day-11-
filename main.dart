import 'package:flutter/material.dart';

void main() {
  runApp(BankApp());
}

class BankApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Betula Bank',
      theme: ThemeData.dark(),
      home: BankHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class BankHomePage extends StatefulWidget {
  @override
  _BankHomePageState createState() => _BankHomePageState();
}

class _BankHomePageState extends State<BankHomePage> {
  double balance = 53000;
  List<String> transactions = ['Opened account: +₦53,000'];

  void _deposit() {
    setState(() {
      balance += 5000;
      transactions.insert(0, 'Deposit: +₦5,000');
    });
  }

  void _withdraw() {
    setState(() {
      if (balance >= 2000) {
        balance -= 2000;
        transactions.insert(0, 'Withdraw: -₦2,000');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Betula Bank'), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Available Balance', style: TextStyle(fontSize: 16)),
                    SizedBox(height: 8),
                    Text('₦${balance.toStringAsFixed(0)}', 
                      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: ElevatedButton(onPressed: _deposit, child: Text('Deposit ₦5,000'))),
                SizedBox(width: 10),
                Expanded(child: ElevatedButton(onPressed: _withdraw, child: Text('Withdraw ₦2,000'))),
              ],
            ),
            SizedBox(height: 20),
            Text('Transaction History', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: transactions.length,
                itemBuilder: (context, index) => ListTile(
                  leading: Icon(Icons.monetization_on),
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
