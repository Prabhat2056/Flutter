import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'list_map_provider.dart';

class AddData extends StatelessWidget{
  

  @override 
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Data'),
      ),
      body: Center(
        child: IconButton(
          onPressed: () {
            context.read<ListMapProvider>().addData({
              'name': "Contact Name",
              'phone': "1234567890",
            });
          }
        , icon: Icon(Icons.add) 
        ),
      ),

    );
  }
}