
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:first_app/CounterApp/count_provider.dart';
import 'package:first_app/CounterApp/list_map_provider.dart';
import 'package:first_app/CounterApp/list_page.dart';


void main() {
  //runApp(CountApp());
  runApp(MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => CountProvider()),
          ChangeNotifierProvider(create: (context) => ListMapProvider(),
          ),
        ],
      child: CountApp(),
  ));
}

class CountApp extends StatelessWidget {
  const CountApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, 
      title: 'Count App',
      home: ListPage(), 
      

      // home: MultiProvider(
      //   providers: [
      //     ChangeNotifierProvider(create: (context) => CountProvider()),
      //     ChangeNotifierProvider(create: (context) => ListMapProvider(),
      //     ),
      //   ],
      
      // //child: CountApp(),

      // ),

      // Using ChangeNotifierProvider to provide CountProvider to the widget tree single provider
      // home: ChangeNotifierProvider(
      //   create: (_) => CountProvider(),
      // child: CountScreen(),
      //)
    );
  }
}

class CountScreen extends StatelessWidget {
  


  // void _increment() {
  //   setState(() {
  //     _count++;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simple Counter')),
      body: Center(
        child: Consumer<CountProvider>(
          builder: (ctx, _, __){
            return Text(
              'Count: ${Provider.of<CountProvider>(ctx, listen: true).getCount()}', style: const TextStyle(fontSize: 24));
              //'Count: ${ctx.watch<CountProvider>().getCount()}', style: const TextStyle(fontSize: 24));  //watch for listen: true

          }
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FloatingActionButton(
            //onPressed: _increment,
            onPressed: () {
              Provider.of<CountProvider>(context, listen: false).increment();
              //listen: false means we don't want to rebuild the widget when the value changes
              //context.read<CountProvider>().increment(); //alternative to Provider.of with listen: false
              //context.watch<CountProvider>().increment(); //alternative to listen: true
              //context.read<CountProvider>().increment(); //alternative to listen: false
            },
            child: const Icon(Icons.add),
          ),

          FloatingActionButton(
            //onPressed: _decrement,
            onPressed: () {
              Provider.of<CountProvider>(context, listen: false).decrement();
              
            },
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}

// import 'package:first_app/count_provider.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart'; // ✅ important


// void main() {
//   runApp(const CountApp());
// }

// class CountApp extends StatelessWidget {
//   const CountApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => CountProvider(),
//       child: MaterialApp(
//         debugShowCheckedModeBanner: false,
//         title: 'Count App',
//         home: const CountScreen(),
//       ),
//     );
//   }
// }

// class CountScreen extends StatelessWidget {
//   const CountScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Simple Counter')),
//       body: Center(
//         child: Text(
//           'Count: ${Provider.of<CountProvider>(context, listen: true).getCount()}',
//           style: const TextStyle(fontSize: 24),
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Provider.of<CountProvider>(context, listen: false).increment();
//         },
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }

