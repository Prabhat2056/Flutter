import 'package:flutter/material.dart';
import '../widgets/gold_silver.dart';
import '../widgets/unit_box.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //appBar: AppBar(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80), //height of the app bar
        child: Container(
          color: Colors.teal.shade800,
          //height: 50,
          //color: Colors.red,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "J-Jewellery App",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.notifications,
                            color: Colors.white,
                          ),
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.more_vert,
                            color: Colors.white,
                          ),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),

      body: Container(
        //color: Colors.red,
        color: Colors.teal.shade800, // whole body color
        // <-- This colors the side gaps
        child: Column(
          children: [
            SizedBox(
              height:
                  10, // gap between AppBar and this container verticle space as it is inside column
            ),
            // 🔷 First Container (e.g. Units row)
            Container(
              //padding: const EdgeInsets.symmetric(vertical: 100),// gap between AppBar and this container
              //padding: const EdgeInsets.all(10),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                //color: Colors.white,
                //color: Colors.red,
                color: Colors.teal.shade800, //first container color
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(0),
                ),

                // For boxShadow widget we must have borderRadius
                boxShadow: const [
                  //to add shadow to the box

                  // BoxShadow(
                  //   color: Colors.black12,
                  //   blurRadius: 0,
                  //   offset: Offset(0, 0),
                  // ),
                ],
              ),
              child: const Row(
                //Row widget to align the boxes horizontally
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  UnitBox(
                    label: '',
                    subtext: 'Gram',
                  ), // subtext to write text under the label
                  Icon(Icons.swap_horiz, color: Colors.white),
                  UnitBox(label: '', subtext: 'Tola'),
                  UnitBox(label: '', subtext: 'Lal'),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // 🔷 Second Container (e.g. Gold/Silver Info)
            Expanded(
              //to color the entire remaining space wrap container with Expanded widget
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white, //second container color
                  borderRadius: BorderRadius.vertical(top: Radius.circular(60)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, -2),
                    ),
                  ],
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 10,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Expanded(
                          child: Text(
                            "आजको \nसुन चाँदीको भाउ",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 20,
                              color: Color.fromARGB(255, 3, 102, 92),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 5),
                        // Text("सुन चाँदीको भाउ",
                        //     textAlign: TextAlign.center,
                        //     style: TextStyle(
                        //       fontSize: 20,
                        //       color: Colors.teal,
                        //       fontWeight: FontWeight.bold,
                        //     ),
                        // ),
                        const SizedBox(width: 5),
                        const Icon(Icons.refresh, color: Colors.teal, size: 25),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Expanded(
                          child: Text(
                            "2082 - Shrawan - 12",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              color: Color.fromARGB(255, 36, 112, 104),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Icon(Icons.share, color: Colors.teal, size: 25),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Price(Per Tola)",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color.fromARGB(255, 3, 102, 92),
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    
                    // const Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   crossAxisAlignment: CrossAxisAlignment.center,
                    //   children: [
                    //     Text(
                    //       "Gold",
                    //       style: TextStyle(
                    //         fontSize: 14,
                    //         fontWeight: FontWeight.bold,
                    //         color: Colors.teal,
                    //       ),
                    //     ),
                    //     Image(
                    //       image: AssetImage(
                    //         'image/jjewellery.jpeg',
                    //       ), // ✅ make sure this path exists
                    //       width: 40,
                    //       height: 40,
                    //     ),
                    //     Text(
                    //       "Silver",
                    //       style: TextStyle(
                    //         fontSize: 14,
                    //         fontWeight: FontWeight.bold,
                    //         color: Colors.teal,
                    //       ),
                    //     ),
                    //   ],
                    // ),
                    //const SizedBox(height: 10),
                    const GoldSilverRow(),
                  ],
                ),
              ),
            ),

            // Add more widgets below...
          ],
        ),
      ),
    );
  }
}
