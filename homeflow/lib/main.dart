import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: const MyHomePage(),
    );
  }
}

int _currentIndex = 0; // Bortoman page track korar jonno

// Navigation bar-er protiti item-er jonno alada screen
final List<Widget> _pages = [
  Center(child: Text("Home Page")),
  Center(child: Text("likes Page")),
  Center(child: Text("chat Page")),
  Center(child: Text("Profile Page")),
];

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Stack(
        children: [
          Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSSAL9Xv8XSU4FF35Aq8zaMqG0N2z5-gsscRg&s",
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Center(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Welcome to",
                    style: TextStyle(
                      fontSize: 30,
                      color: Colors.white,
                      fontWeight: FontWeight(700),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 2, 1, 0),
                  child: Text(
                    "Seeking forever ",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.redAccent,
                      fontWeight: FontWeight(700),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 00, 20, 00),
                  child: Text(
                    "Its time to experience doing in a way you never have before-prepare to find the extraordinary",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight(700),
                    ),
                  ),
                ),
                SizedBox(height: 450, width: 100),
                Container(
                  height: 50,
                  width: 350,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => homepages()),
                      );
                    },
                    child: Text(
                      "Start seeking Forever",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight(600),
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class homepages extends StatelessWidget {
  const homepages({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff111111),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(08, 30, 08, 08),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
          Container(
          height: 50, // 50-60 standard height
          width: 335,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white24), // Halka shada border
            borderRadius: BorderRadius.circular(25),   // Pill shape
          ),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  height: double.infinity, // Puru height nibe
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05), // Dark background-e sundor lage
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: Colors.white70, size: 20),
                      SizedBox(width: 10),
                      Expanded(
                        child: TextField( // Real app-e Text-er bodole TextField use hoy
                          style: TextStyle(color: Colors.white, fontSize: 15),
                          decoration: InputDecoration(
                            hintText: "Search products...",
                            hintStyle: TextStyle(color: Colors.white54),
                            border: InputBorder.none, // Default border bad dewa
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 15),
                child: Icon(Icons.tune, color: Colors.blue, size: 25), // Face icon-er bodole filter icon-o dite paren
              ),
            ],
          ),
        ),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                childAspectRatio: 0.57,
                padding: EdgeInsets.only(top: 03),

                children: [
                  Container(
                    height: 279,
                    width: 161.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,

                      children: [
                        Container(
                          height: 243,
                          width: 161,
                          child: InkWell( onTap: (){
                            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Amber()));
                          },
                            child: Image.asset(
                              "assets/images/Container.png",
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Container(
                          height: 36,
                          width: 161.5,
                          color: Colors.grey,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Icon(Icons.message),
                              Icon(Icons.favorite),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    height: 279,
                    width: 161.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,

                      children: [
                        Container(
                          height: 243,
                          width: 161,
                          child: Image.asset(
                            "assets/images/2nd.png",
                            fit: BoxFit.cover,
                          ),
                        ),
                        Container(
                          height: 36,
                          width: 161.5,
                          color: Colors.grey,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Icon(Icons.message),
                              Icon(Icons.favorite),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    height: 279,
                    width: 161.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,

                      children: [
                        Container(
                          height: 243,
                          width: 161,
                          child: Image.asset(
                            "assets/images/3rd.png",
                            fit: BoxFit.cover,
                          ),
                        ),
                        Container(
                          height: 36,
                          width: 161.5,
                          color: Colors.grey,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Icon(Icons.message),
                              Icon(Icons.favorite),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 279,
                    width: 161.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,

                      children: [
                        Container(
                          height: 243,
                          width: 161,
                          child: Image.asset(
                            "assets/images/4th.png",
                            fit: BoxFit.cover,
                          ),
                        ),
                        Container(
                          height: 36,
                          width: 161.5,
                          color: Colors.grey,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Icon(Icons.message),
                              Icon(Icons.favorite),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 279,
                    width: 161.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,

                      children: [
                        Container(
                          height: 243,
                          width: 161,
                          child: Image.asset(
                            "assets/images/5th.png",
                            fit: BoxFit.cover,
                          ),
                        ),
                        Container(
                          height: 36,
                          width: 161.5,
                          color: Colors.grey,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Icon(Icons.message),
                              Icon(Icons.favorite),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 279,
                    width: 161.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,

                      children: [
                        Container(
                          height: 243,
                          width: 161,
                          child: Image.asset(
                            "assets/images/6th.png",
                            fit: BoxFit.cover,
                          ),
                        ),
                        Container(
                          height: 36,
                          width: 161.5,
                          color: Colors.grey,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Icon(Icons.message),
                              Icon(Icons.favorite),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black,
        currentIndex: _currentIndex, // Konsa select kora ache
        onTap: (index) {},
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "likes"),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: "chat"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
        // Styling
        selectedItemColor: Colors.red, // Select korle lal rong hobe
        unselectedItemColor: Colors.grey,
      ),
    );
  }
}
class Amber extends StatelessWidget {
  const Amber({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff111111),
      body:   ListView(
                 children:[  Padding(
                padding: const EdgeInsets.fromLTRB(08, 30, 08, 08),
                child: Container(
                  height: 50, // 50-60 standard height
                  width: 335,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white24), // Halka shada border
                    borderRadius: BorderRadius.circular(25),   // Pill shape
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: double.infinity, // Puru height nibe
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.05), // Dark background-e sundor lage
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.arrow_back_ios, color: Colors.white70, size: 20),
                              SizedBox(width: 10),
                              Expanded(
                                child: TextField( // Real app-e Text-er bodole TextField use hoy
                                  style: TextStyle(color: Colors.white, fontSize: 15),
                                  decoration: InputDecoration(
                                    hintText: "Amber Heard,  24",
                                    hintStyle: TextStyle(color: Colors.white54),
                                    border: InputBorder.none, // Default border bad dewa
                                  ),
                                ),
                              ),
                              Icon(Icons.verified,color: Colors.red,),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
                   Image.asset('assets/images/Container.png')
                 ]
      ),




    );
  }
}
