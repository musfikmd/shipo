import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage();
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 35, 8, 00),
          child: ListView(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 140,
                    width: 140,

                    child: CircleAvatar(
                      child: Image.network(
                        "https://avatars.githubusercontent.com/u/14101776?s=280&v=4",
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 60, 300, 5),
                        child: Text("Email"),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 00, 20, 20),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "enter your email",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 20, 300, 5),
                        child: Text("Password"),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 00, 20, 20),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "enter your password",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(250, 00, 20, 00),
                        child: Text("Forgot Password?"),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 50,
                          width: 380,

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.red,
                          ),
                          child: Center(
                            child: Text(
                              "Login",
                              style: TextStyle(
                                fontSize: 23,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 00),
                        child: Text(
                          '---------Or Login With---------',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight(600),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 50,
                          width: 380,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.black,
                          ),
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(6),
                                child: CircleAvatar(
                                  child: Image.network(
                                    "https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/3840px-Google_%22G%22_logo.svg.png",
                                  ),
                                ),
                              ),
                              Text(
                                "Signup with Google",
                                style: TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight(500),
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(50, 5, 0, 0),
                            child: Text(
                              "Dont have an account? ",
                              style: TextStyle(fontSize: 15),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(00, 5, 10, 0),
                            child: TextButton(
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => signupbutton(),
                                  ),
                                );
                              },
                              child: Text(
                                "Sign up",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight(500),
                                  color: Colors.lightBlue,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class signupbutton extends StatelessWidget {
  const signupbutton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(00, 40, 00, 00),
          child: ListView(
            children: [
              Container(
                height: 100,
                width: 100,

                child: CircleAvatar(
                  child: Image.network(
                    "https://avatars.githubusercontent.com/u/14101776?s=280&v=4",
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(85, 20, 60, 00),
                child: Text(
                  "Create an account",
                  style: TextStyle(fontSize: 30),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 300, 5),
                child: Text("Name"),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 02, 20, 20),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Enter your Name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 300, 5),
                child: Text("Email"),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 02, 20, 20),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "enter your email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 300, 5),
                child: Text("Password"),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 02, 20, 20),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "enter your password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 270, 5),
                child: Text("Confirm Password"),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 02, 20, 20),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "enter your confirm password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 50,
                  width: 380,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.red,
                  ),
                  child: Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => otpbutton()),
                        );
                      },
                      child: Text(
                        "Sign Up",
                        style: TextStyle(fontSize: 23, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(50, 5, 0, 0),
                    child: Text(
                      "Already have an account? ",
                      style: TextStyle(fontSize: 15),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(00, 5, 10, 0),
                    child: TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => loginbutton(),
                          ),
                        );
                      },
                      child: Text(
                        "Login",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight(500),
                          color: Colors.lightBlue,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class loginbutton extends StatelessWidget {
  const loginbutton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 35, 8, 00),
          child: ListView(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 140,
                    width: 140,

                    child: CircleAvatar(
                      child: Image.network(
                        "https://avatars.githubusercontent.com/u/14101776?s=280&v=4",
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 60, 300, 5),
                        child: Text("Email"),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 00, 20, 20),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "enter your email",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 20, 300, 5),
                        child: Text("Password"),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 00, 20, 20),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "enter your password",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(250, 00, 20, 00),
                        child: Text("Forgot Password?"),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 50,
                          width: 380,

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.red,
                          ),
                          child: Center(
                            child: Text(
                              "Login",
                              style: TextStyle(
                                fontSize: 23,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 00),
                        child: Text(
                          '---------Or Login With---------',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight(600),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 50,
                          width: 380,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.black,
                          ),
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(6),
                                child: CircleAvatar(
                                  child: Image.network(
                                    "https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/3840px-Google_%22G%22_logo.svg.png",
                                  ),
                                ),
                              ),
                              Text(
                                "Signup with Google",
                                style: TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight(500),
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(50, 5, 0, 0),
                            child: Text(
                              "Dont have an account? ",
                              style: TextStyle(fontSize: 15),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(00, 5, 10, 0),
                            child: TextButton(
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => signupbutton(),
                                  ),
                                );
                              },
                              child: Text(
                                "Sign up",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight(500),
                                  color: Colors.lightBlue,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class otpbutton extends StatelessWidget {
  const otpbutton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(40, 100, 40, 10),
              child: Container(
                height: 100,
                width: 200,
                child: Icon(Icons.mail, size: 80),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Verify your Email", style: TextStyle(fontSize: 40)),
            ),
            Text('we sent 4-digit code to ', style: TextStyle(fontSize: 20)),
            Text('shipomd00@gmail.com', style: TextStyle(fontSize: 20)),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Pinput(length: 4, autofocus: true),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 60,
                width: 380,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.redAccent,
                ),
                child: TextButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return Container(
                          child: AlertDialog(
                            backgroundColor: Colors.green,
                            icon: Icon(
                              Icons.check_circle_rounded,
                              size: 80,
                              color: Colors.white,
                            ),
                            title: Text("Email successfully Verified"),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Center(
                                  child: Container(
                                    height:30,
                                    width: 300,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                    borderRadius: BorderRadius.circular(20)),

                                    child: Center(child: Text("Done",style: TextStyle(fontSize: 26,fontWeight: FontWeight(500)),)),
                                  ),
                                )
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                  child: Text(
                    "Verify Now",
                    style: TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight(500),
                      color: Colors.white70,
                    ),
                  ),
                ),
              ),
            ),

            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(50, 00, 00, 00),
                  child: Text(
                    "Didnt receive code?",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return Container(
                          child: AlertDialog(
                            title: Text("Email sent successfully"),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Text("ok"),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                  child: Text(
                    'Resend',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight(500),
                      color: Colors.cyan,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
