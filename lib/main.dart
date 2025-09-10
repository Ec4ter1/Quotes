import 'dart:ffi';
import 'quote.dart';
import 'package:flutter/material.dart';
import 'quote_card.dart';

void main() {
  runApp(MaterialApp(
    home: QuoteList()
  ));
}

class QuoteList extends StatefulWidget {
  const QuoteList({super.key});

  @override
  State<QuoteList> createState() => _QuoteListState();
}

class _QuoteListState extends State<QuoteList> {
  List<Quote> quotes = [Quote("author", "text1"), Quote("author", "text2")];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.blue[400],
        title: Text("Quotes"),
        centerTitle: true,
      ),
      body: Column(
        //children: quotes.map((a) => Text("$a")).toList(), //sau { return Text("$a");} in loc de =>
        children:
          quotes.map((a) => QuoteCard(a, () {
            setState(() {
              quotes.remove(a);
            });
          })).toList(),
      ),
    );
  }
}