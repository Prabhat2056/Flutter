import 'package:flutter/material.dart';

class GoldSilverRow extends StatelessWidget {
  const GoldSilverRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: const [
            Flexible(
              child: Text(
                "सुन",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFFFD700),
                ),
              ),
            ),
            SizedBox(width: 10),

            Column(
              children: [
                Image(
                  image: AssetImage('image/jjewellery.jpeg'),
                  width: 80,
                  height: 80,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: 2),
                Text(
                  "J-Jewellery Software",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 36, 112, 104),
                  ),
                ),
              ],
            ),
            SizedBox(width: 10),
            Flexible(
              child: Text(
                "चाँदी",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFC0C0C0),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 20), // Spacer between sections
        // 🟨 Gold & Silver Price Info (Now Bottom Section)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Gold Column
            Column(
              children: const [
                Image(
                  image: AssetImage(
                    'image/goldbar.jpg',
                  ), // Replace with correct path
                  width: 120,
                  height: 120,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: 8),
                Text(
                  '193600',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFFFD700), // Golden color
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '▲ (0)',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),

            // Vertical Divider
            Container(
              height: 220,
              width: 2,
              color: Color.fromARGB(255, 3, 102, 92),
            ),

            // Silver Column
            Column(
              children: const [
                Image(
                  image: AssetImage(
                    'image/silverbar.jpg',
                  ), // Replace with correct path
                  width: 120,
                  height: 120,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: 8),
                Text(
                  '2295',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFC0C0C0), // Silver color
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '▲ (5)',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
        // Horizontal Divider Line
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Divider(thickness: 2, color: Color.fromARGB(255, 3, 102, 92)),
        ),
      ],

      //
      //🔹 Horizontal Line
    );
  }
}
