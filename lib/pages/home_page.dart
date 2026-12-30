import 'package:material_ui/material_ui.dart';
import 'package:semester_project/widgets/productcard_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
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

      body: Column(
        children: [
          Container(
            margin: EdgeInsets.only(top: 30, left: 20),
            alignment: Alignment.centerLeft,
            child: Text("Browse ",style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),

          Container(
            margin: EdgeInsets.only(top: 10, left: 20, right: 20),
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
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
                filled: true,
                fillColor: Colors.white,

                contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide.none,
                )
              ),
            ),
          ),

           Container(
            margin: EdgeInsets.only(top: 30, left: 20),
            alignment: Alignment.centerLeft,
            child: Text("Popular Items Near You",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)
            ,),
          ),

          Padding(
            padding: const EdgeInsets.all(20.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
               child: Row(
                children: [
                  ProductcardWidget(name: "Cannon", price: 69, location: "location", image: "assets/images/cannon.jpg"),
                  ProductcardWidget(name: "Cycle", price: 69, location: "location", image: "assets/images/cycle.jpg"),
                  ProductcardWidget(name: "bbqset", price: 69, location: "location", image: "assets/images/bbqset.jpg"),
                ],
               ),
             ),
          )
        ],
      ),

      // body: Padding(
      //   padding: const EdgeInsets.only(top: 35,left: 20),
      //   child: Column(
      //     children: [

      //      SingleChildScrollView(
      //       scrollDirection: Axis.horizontal,
      //        child: Row(
      //         children: [
      //           ProductcardWidget(name: "Cannon", price: 69, location: "location", image: "assets/images/cannon.jpg"),
      //           ProductcardWidget(name: "Cycle", price: 69, location: "location", image: "assets/images/cycle.jpg"),
      //           ProductcardWidget(name: "bbqset", price: 69, location: "location", image: "assets/images/bbqset.jpg"),
      //         ],
      //        ),
      //      )

      //     ],
      //   ),
      // )
    );
  }
}
