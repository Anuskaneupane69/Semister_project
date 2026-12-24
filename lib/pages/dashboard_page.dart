import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int myIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard")),
      
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        onTap: (index){
          setState(() {
            myIndex=index;
          });
          
        },
        currentIndex: myIndex,
        
        items: const[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "home",
            ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "search",
            ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book),
            label: "bookings",
            ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_box),
            label: "profile",
            ),
              
        ]),

    );
  }
}