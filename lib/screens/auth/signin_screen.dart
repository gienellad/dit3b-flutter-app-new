// ignore: depend_on_referenced_packages
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:ecommerce_app/screens/shop_screen.dart';
import 'package:flutter/material.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  // function
  void login() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => ShopScreen()));
    // const snackBar = SnackBar(
    //   /// need to set following properties for best effect of awesome_snackbar_content
    //   elevation: 0,
    //   behavior: SnackBarBehavior.floating,
    //   backgroundColor: Colors.transparent,
    //   content: AwesomeSnackbarContent(
    //     title: 'On Snap!',
    //     message:
    //         'This is an example error message that will be shown in the body of snackbar!',

    //     /// change contentType to ContentType.success, ContentType.warning or ContentType.help for variants
    //     contentType: ContentType.failure,
    //   ),
    // );

    // ScaffoldMessenger.of(context)
    //   ..hideCurrentSnackBar()
    //   ..showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo
            Image.network(
              "https://miro.medium.com/1*ZKED4R-Cc5Ae1dIGSvCjyw.jpeg",
            ),
            SizedBox(height: 10),

            // welcome Message
            Text("welcome!"),
            SizedBox(height: 20),

            // user Textfield
            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.person),
                labelText: "User",
                enabledBorder: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            // password textfield
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.lock),
                labelText: "Password",
                enabledBorder: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            // sign in button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: login, child: Text("Sign IN")),
            ),
          ],
        ),
      ),
    );
  }
}
