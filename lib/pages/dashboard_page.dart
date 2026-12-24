import 'package:material_ui/material_ui.dart';
import 'package:semester_project/pages/bookings_page.dart';
import 'package:semester_project/pages/home_page.dart';
import 'package:semester_project/pages/profile_page.dart';
import 'package:semester_project/pages/search_page.dart';
// import 'package:semester_project/widgets/productcard_widget.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  int myIndex = 0;

  final List<Widget> firstbottomscreen= [
    const HomePage(),
    const SearchPage(),
    const BookingsPage(),
    const ProfilePage()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      

      body: firstbottomscreen[myIndex],
      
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