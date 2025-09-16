import 'package:first_app/CounterApp/add_data.dart';
import 'package:first_app/CounterApp/list_map_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ListPage extends StatelessWidget{
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('List Page'),
      ),
      body: Consumer<ListMapProvider>(
        builder: (_, provider, __){
          return provider.getData().isEmpty
              ? const Center(child: Text('No data available'))
              : ListView.builder(
                  itemCount: provider.getData().length,
                  itemBuilder: (context, index) {
                    final item = provider.getData()[index];
                    return ListTile(
                      title: Text(item['name'] ?? 'No Name'),
                      subtitle: Text(item['phone'] ?? 'No Phone'),
                      trailing: SizedBox(
                        width: 120,
                        child: Row(
                          children: [
                            IconButton(
                              
                              onPressed: () {
                                context.read<ListMapProvider>().updateData(index, {
                                  'name': 'Updated Name',
                                   'phone': '9847563266',
                                 });
                                // Navigate to edit page or show dialog
                                //  For simplicity, we will just update the data directly
                                // provider.updateData(index, {
                                //   'name': 'Updated Name',
                                //   'phone': 'Updated Phone',
                                // });
                              },
                              icon: const Icon(Icons.edit),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red,),
                              onPressed: () {
                                context.read<ListMapProvider>().deleteData(index);
                                //provider.deleteData(index);
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
        }
      
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {

          Navigator.push(context, MaterialPageRoute(
            builder: (context) => AddData(),
          ));
          //Default action to add data
          // context.read<ListMapProvider>().addData({
          //   'name': "Contact Name",
          //   'phone': "1234567890",
          // });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}