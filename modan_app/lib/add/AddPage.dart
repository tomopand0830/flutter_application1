import 'package:flutter/material.dart';
import 'ManualInputPage.dart';

class AddPage extends StatelessWidget {
  const AddPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('登録方法を選択'),
      ),
      body: Center(
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      ElevatedButton(
        onPressed: () {},
        child: const Text('写真から読み取る'),
      ),

      const SizedBox(height: 20),

      ElevatedButton(
        onPressed: () async {
  final result = await Navigator.push(
      context,
      MaterialPageRoute(
      builder: (context) => const ManualInputPage(),
    ),
   );

    if (result != null && context.mounted) {
       Navigator.pop(context, result);
      }},
        child: const Text('手入力で登録する'),
        ),
       ],
      ),
     ),
    );
  }
}