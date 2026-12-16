import 'package:flutter/material.dart';
 
class EditPage extends StatelessWidget{
  final String id;
  final String password;
  const EditPage({super.key, 
    required this.id,
    required this.password,});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('登録情報の編集'),
      ),
      body: Padding(
        padding :const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                labelText: 'ID',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              obscureText: true,
              decoration:InputDecoration(
                labelText: 'パスワード',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}