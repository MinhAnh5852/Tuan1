import 'package:flutter/material.dart';

class UTHHeaderWidget extends StatelessWidget {
  const UTHHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    const String logoUrl = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTXzraCp2hbE9_h68nd0QiHIDnvtg1ffJxAXg&s';
    return Center(
      child: Column(
        children: [
          Container(
           margin: const EdgeInsets.only(bottom: 16.0),
            width: 150, 
            height: 150, 
            child: Image.network(
              logoUrl,
              fit: BoxFit.contain
            ),
          ),
          const SizedBox(height: 8),

          Text(
            'SMARTTASKS', 
            style: TextStyle(
              color: Theme.of(context).primaryColor, 
              fontSize: 24, 
              fontWeight: FontWeight.bold
            )
          ),
        ],
      ),
    );
  }
}
