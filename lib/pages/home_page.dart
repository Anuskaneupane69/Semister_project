import 'package:material_ui/material_ui.dart';
import 'package:semester_project/widgets/productcard_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    // Dummy Product Data
    final List<Map<String, dynamic>> products = [
      {
        "name": "Canon Camera",
        "price": 69,
        "location": "Kathmandu",
        "image": "assets/images/cannon.jpg",
      },
      {
        "name": "Mountain Bike",
        "price": 120,
        "location": "Lalitpur",
        "image": "assets/images/cycle.jpg",
      },
      {
        "name": "BBQ Set",
        "price": 45,
        "location": "Bhaktapur",
        "image": "assets/images/bbqset.jpg",
      },
      {
        "name": "DSLR Camera",
        "price": 150,
        "location": "Patan",
        "image": "assets/images/cannon.jpg",
      },
      {
        "name": "Sports Bicycle",
        "price": 90,
        "location": "Thamel",
        "image": "assets/images/cycle.jpg",
      },
      {
        "name": "Grill Equipment",
        "price": 60,
        "location": "Baneshwor",
        "image": "assets/images/bbqset.jpg",
      },
      {
        "name": "Professional Camera",
        "price": 200,
        "location": "New Road",
        "image": "assets/images/cannon.jpg",
      },
      {
        "name": "Mountain Cycle",
        "price": 110,
        "location": "Kirtipur",
        "image": "assets/images/cycle.jpg",
      },
      {
        "name": "Outdoor BBQ Kit",
        "price": 75,
        "location": "Koteshwor",
        "image": "assets/images/bbqset.jpg",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: "Saman",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: "Hub",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ],
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            // Browse Heading
            Container(
              margin: EdgeInsets.only(top: 30, left: 20),
              alignment: Alignment.centerLeft,
              child: Text(
                "Browse",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Search Bar
            Container(
              margin: EdgeInsets.only(top: 10, left: 20, right: 20),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                    spreadRadius: 2,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search for items...",
                  prefixIcon: Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            // Popular Items Heading
            Container(
              margin: EdgeInsets.only(top: 30, left: 20),
              alignment: Alignment.centerLeft,
              child: Text(
                "Popular Items Near You",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Product Cards
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: products.map((product) {
                    return ProductcardWidget(
                      name: product["name"],
                      price: product["price"],
                      location: product["location"],
                      image: product["image"],
                    );
                  }).toList(),
                ),
              ),
            ),

            // Recently Added Heading
            Container(
              margin: EdgeInsets.only(top: 10, left: 20),
              alignment: Alignment.centerLeft,
              child: Text(
                "Recently Added",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Recently Added Description
            Container(
              margin: EdgeInsets.only(top: 5, left: 20),
              alignment: Alignment.centerLeft,
              child: Text(
                "Check out the latest items available.",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ),

            // Recently Added Products
            Padding(
              padding: EdgeInsets.all(20),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: products.reversed.map((product) {
                    return ProductcardWidget(
                      name: product["name"],
                      price: product["price"],
                      location: product["location"],
                      image: product["image"],
                    );
                  }).toList(),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}