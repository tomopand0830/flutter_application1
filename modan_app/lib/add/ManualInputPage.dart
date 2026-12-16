import 'package:flutter/material.dart';

class ManualInputPage extends StatefulWidget {
  const ManualInputPage({super.key});

  @override
  State<ManualInputPage> createState() => _ManualInputPageState();
}
class _ManualInputPageState extends State<ManualInputPage> {
  final titleController = TextEditingController();
  final idController = TextEditingController();
  final passwordController = TextEditingController();
    @override
void dispose() {
  titleController.dispose();
  idController.dispose();
  passwordController.dispose();
  super.dispose();
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('手入力で登録'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
TextField(
    controller: titleController,
    decoration: InputDecoration(
    labelText: 'サイト名',
    border: OutlineInputBorder(),
  ),
),

const SizedBox(height: 20),

TextField(
    controller: idController,
    decoration: InputDecoration(
    labelText: 'ID',
    border: OutlineInputBorder(),
  ),
),

const SizedBox(height: 20),

TextField(
    controller: passwordController,
    obscureText: true,
    decoration: InputDecoration(
    labelText: 'パスワード',
    border: OutlineInputBorder(),
  ),
  ),
  const SizedBox(height: 20),

ElevatedButton(
  onPressed: () {
    Navigator.pop(context, {
      'title': titleController.text,
      'id': idController.text,
      'password': passwordController.text,
    });
  },
  child: const Text('登録する'),
),
          ],
        ),
      ),
    );
  }
}