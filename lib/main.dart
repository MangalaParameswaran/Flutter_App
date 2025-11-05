import 'package:flutter/material.dart';

void main() {
  runApp(const ExpenseApp());
}

class ExpenseApp extends StatelessWidget {
  const ExpenseApp({super.key});

  @override //one method
  Widget build(BuildContext context) {
    //widget(type), buildcontext(param)
    return MaterialApp(home: ExpenseHome());
  }
}

class ExpenseHome extends StatelessWidget {
  const ExpenseHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Expense Properties🙌')),
      body: Column(children: [ExpensePro(title: "Grocery Bill", date: "Oct 10 2025", amount: 350), ExpensePro(title: "Electrycity Bill", date: "Nov 1 2025", amount: 850)]),
    );
  }
}

class ExpensePro extends StatelessWidget {
  final String title;
  final String date;
  final double amount;
  const ExpensePro({required this.title,required this.date,required this.amount,super.key});
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(20.0),
      elevation: 5,
      child: Padding(
        padding: EdgeInsetsGeometry.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  date,
                  style: TextStyle(fontSize: 15, color: Colors.grey[700]),
                ),
              ],
            ),
            Container(
              child: Text(
                "\$ ${amount.toStringAsFixed(2)}" ,
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              decoration: BoxDecoration(
                border: Border.all(
                  color: const Color.fromARGB(255, 28, 54, 206),
                ),
                borderRadius: BorderRadius.circular(5.0),
              ),
              padding: EdgeInsets.all(8.0),
            ),
          ],
        ),
      ),
    );
  }
}
