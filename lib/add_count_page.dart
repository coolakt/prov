
import 'package:flutter/material.dart';
import 'package:prov/counter_provider.dart';
import 'package:provider/provider.dart';

class AddCountPage extends StatelessWidget {
  const AddCountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Count Page"),
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(onPressed: (){
              //Provider.of<CounterProvider>(context, listen: false).incriment();
              context.read<CounterProvider>().incriment();
            }, icon: Icon(Icons.add)),
            SizedBox(width: 10,),
            IconButton(onPressed: (){
              //Provider.of<CounterProvider>(context, listen: false).decriment();
              context.read<CounterProvider>().decriment();
            }, icon: Icon(Icons.remove))
          ],
        ),
      ),
    );
  }
}
