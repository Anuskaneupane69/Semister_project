import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class ProductcardWidget extends StatelessWidget {
  const ProductcardWidget({
    super.key,
    required this.name, 
    required this.price, 
    required this.location, 
    required this.image,
    });

    final String name;
    final int price;
    final String location;
    final String image;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start  ,
        children: [
          
          Image.asset(
            image,
            height: 120,
            width: 140,
            fit: BoxFit.cover,
          ),
      
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontSize: 15,fontWeight: FontWeight.bold)),
                  
                Text(location),
      
                Text("Rs $price per day")
              ],
      
            ),
          )
        ],
      
        
      ),
    );
  }
}