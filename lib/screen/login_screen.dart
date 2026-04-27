import "package:flutter/material.dart";
import "package:flutter_01/screen/create_account.dart";
import "package:flutter_01/screen/forgot_password.dart";
import "package:flutter_01/screen/home_screen.dart";
import "package:flutter_01/screen/root_screen.dart";

class LoginScreen extends StatefulWidget {
    LoginScreen ({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final login_key = GlobalKey<FormState>();
  bool isClick = true;
  final TextEditingController emailController=TextEditingController();
  final TextEditingController passController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
          padding: EdgeInsets.all(15),
          child: Form(
            key: login_key,
            child: Column(
              spacing: 15,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Title(
                  color: Colors.blue,
                  child: Text(
                    "facebook",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold, // Makes text bold
                      color: Colors.blue,          // Sets text color
                    ),
                  ),
                ),

                TextFormField(
                  controller: emailController,
                  validator: (String? value){
                    if(value!.isEmpty){
                      return "Email is required";
                    }
                    },
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blue),
                      borderRadius: BorderRadius.circular(7)
                    ),
                    hintText: "Email",
                      hintStyle: TextStyle(color: Colors.blue),
                    prefixIcon: Icon(Icons.email_outlined),
                    prefixIconColor: Colors.blue
                  ),
                ),

                TextFormField(
                  controller: passController,
                  obscureText: isClick,//to hide typing password
                  validator: (String? value){
                    if(value!.isEmpty){
                      return "Password is required";
                    }
                  },
                  decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.blue),
                          borderRadius: BorderRadius.circular(7)
                      ),
                      hintText: "Password",
                      hintStyle: TextStyle(color: Colors.blue),
                      prefixIcon: Icon(Icons.lock_outline_rounded),
                      prefixIconColor: Colors.blue,
                      suffixIcon: IconButton(onPressed: (){
                        setState(() {
                          isClick=!isClick;
                        });
                      },
                          icon: Icon(isClick?Icons.visibility_outlined:Icons.visibility_off_outlined)),
                      suffixIconColor:Colors.blue,
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>ForgotPassword()));
                      },
                      child: Text(
                        "Forgot Password",
                        style: TextStyle(color: Colors.blue),
                      ),
                    ),

                    TextButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>CreateAccount()));
                      },
                      child: Text(
                        "Create Account",
                        style: TextStyle(color: Colors.blue),
                      ),
                    ),
                  ],
                ),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor:Colors.blue,
                        foregroundColor:Colors.white
                     ),
                    onPressed:(){
                      if(login_key.currentState!.validate()){
                        print("email: ${emailController.text} and password: ${passController.text}");
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>RootScreen()));
                      }
                    }, child: Text("Login")
                )
                )

              ],
            ),
          ),

      ),
    );
  }
}
