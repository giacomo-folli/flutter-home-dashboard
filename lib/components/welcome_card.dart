import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WelcomeCard extends StatefulWidget {
  bool showCard;

  WelcomeCard({super.key, required this.showCard});

  @override
  State<WelcomeCard> createState() => _WelcomeCardState();
}

class _WelcomeCardState extends State<WelcomeCard> {
  @override
  Widget build(BuildContext context) {
    if (!widget.showCard) {
      return SizedBox(height: 0);
    }

    return Card(
      color: Colors.blue[200],
      child: Padding(
        padding: const EdgeInsets.only(top: 8, left: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Welcome Home",
                  style: TextStyle(fontSize: 20, color: Colors.grey[700]),
                ),
                Text("Giacomo", style: GoogleFonts.bebasNeue(fontSize: 72)),
              ],
            ),
            IconButton(
              icon: Icon(Icons.close, size: 20),
              onPressed: () {
                setState(() {
                  widget.showCard = false;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
