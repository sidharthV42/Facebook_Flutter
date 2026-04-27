import 'package:flutter/material.dart';
import 'root_screen.dart';
import 'login_screen.dart';

class CreateAccount extends StatefulWidget {
   CreateAccount({super.key});

  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {
  final create_key = GlobalKey<FormState>();
  bool isEnter = true;
  bool isConform = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
            padding:EdgeInsets.all(15),
            child: SingleChildScrollView(
              child: Form(
                key: create_key,
                child: Column(
                spacing: 15,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Title(
                      color: Colors.blue,
                      child: Text(
                        "Welcome to facebook :)",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold, // Makes text bold
                          color: Colors.blue,          // Sets text color
                        ),
                      ),
                    ),
                      
                    Row(
                      spacing: 15,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: TextFormField(
                            validator: (String? value) {
                              if (value == null || value.isEmpty) {
                                return "First Name is required";
                              }
                              return null; //  Must return null when valid
                            },
                            decoration: InputDecoration(
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.blue),
                                borderRadius: BorderRadius.circular(7)
                              ),
                              hintText: "First Name",
                              hintStyle: TextStyle(color: Colors.blue),
                                prefixIcon: Icon(Icons.person_outline),
                                prefixIconColor: Colors.blue
                            ),
                          ),
                        ),
                      
                        Expanded(
                          child: TextFormField(
                            validator: (String? value) {
                              if (value == null || value.isEmpty) {
                                return "Last Name is required";
                              }
                              return null; //  Must return null when valid
                            },
                            decoration: InputDecoration(
                              enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.blue),
                                  borderRadius: BorderRadius.circular(7)
                              ),
                              hintText: "Last Name",
                              hintStyle: TextStyle(color: Colors.blue),
                                prefixIcon: Icon(Icons.person_outline),
                                prefixIconColor: Colors.blue
                            ),
                          ),
                        ),
                      ],
                    ),
                    TextFormField(
                        validator: (String? value) {
                          if (value == null || value.isEmpty) {
                            return "Email is required";
                          }
                          return null; //  Must return null when valid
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
                    )
                    ),
                      
                    TextFormField(
                        validator: (String? value) {
                          if (value == null || value.isEmpty) {
                            return "Password is required";
                          }
                          return null; //  Must return null when valid
                        },
                      obscureText: isEnter,//to hide typing password
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.blue),
                              borderRadius: BorderRadius.circular(7)
                          ),
                          hintText: "Password",
                            prefixIcon: Icon(Icons.lock_outline_rounded),
                            prefixIconColor: Colors.blue,
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                isEnter = !isEnter;
                              });
                            },
                            icon: Icon(isEnter
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined),
                          ),
                           suffixIconColor: Colors.blue,
                          hintStyle: TextStyle(color: Colors.blue),
                        )
                    ),
                      
                    TextFormField(
                        validator: (String? value) {
                          if (value == null || value.isEmpty) {
                            return "Confirm Password is required";
                          }
                          return null; //  Must return null when valid
                        },
                        obscureText: isConform,//to hide typing password
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.blue),
                              borderRadius: BorderRadius.circular(7)
                          ),
                          hintText: "Confirm Password",
                          hintStyle: TextStyle(color: Colors.blue),
                            prefixIcon: Icon(Icons.security_outlined),
                            prefixIconColor: Colors.blue,
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                isConform = !isConform;
                              });
                            },
                            icon: Icon(isConform
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined),
                          ),
                      suffixIconColor: Colors.blue,
                        )
                    ),
                      
                    // Align(
                    //   alignment: Alignment.centerRight,
                    //   child: TextButton(
                    //     onPressed: () {},
                    //     child: Text(
                    //       "Already have Account? Log in",
                    //       style: TextStyle(color: Colors.blue),
                    //     ),
                    //   ),
                    // ),
                    Row(
                      children: [
                        Text("Already have Account?",style: TextStyle(color: Colors.blue)),
                        TextButton(onPressed:(){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                        }, child:Text("Log In",style: TextStyle(color: Colors.blueGrey))
                        )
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
                              if(create_key.currentState!.validate()){
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>RootScreen()));
                              }
                            }, child: Text("Create Account")
                        )
                    ),
                      
                    Text("OR CONTINUE WITH", style: TextStyle(color: Colors.blueGrey),
                    ),
                      
                    Row(
                      spacing: 15,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image(image: AssetImage("assests/icons/icons8-google-240.png"),height: 60,),
                        Image(image: AssetImage("assests/icons/icons8-x-250.png"),height: 60,),
                        Image(image: AssetImage("assests/icons/icons8-apple-250.png"),height: 60,),
                        Image(image: AssetImage("assests/icons/icons8-instagram-240.png"),height: 60,),
                      
                      ],
                      
                    ),
                  ],
                      ),
              ),
            ),
        ),
      ),
    );
  }
}
