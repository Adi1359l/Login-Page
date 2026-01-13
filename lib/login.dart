import 'package:flutter/material.dart';
import 'package:task1loginpage/homepage.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  

  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();
    final TextEditingController _passwordController = TextEditingController();
    
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.purple],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              margin: EdgeInsets.symmetric(horizontal: 30),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                child: Column(
                  children: [
                    Text(
                      'Login',

                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    //
                    Padding(
                      padding: const EdgeInsets.only(right: 300),
                      child: Text('Username'),
                    ),
                    Container(
                      padding: EdgeInsets.all(12),
                      margin: EdgeInsets.all(12),

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Colors.white,
                      ),
                      child: TextFormField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.person),
                          hintText: 'Type your username',
                        ),
                          validator: (value) {
                if (value != null && value.contains('@')) {
                  // email valid
                  return null;
                }
                return "invalid email";
              },
                      ),
                    ),
                    //
                    Padding(
                      padding: const EdgeInsets.only(right: 300),
                      child: Text('Password'),
                    ),
                    Container(
                      padding: EdgeInsets.all(12),
                      margin: EdgeInsets.all(12),

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Colors.white,
                      ),
                      child: TextFormField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.password),
                          hintText: 'Type your password',
                        ),
                         validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Password cannot be empty';
                            }
                            return null;
                          },
                        
                      ),
                    ),

                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text('Forget password'),
                      ),
                    ),
                    SizedBox(height: 20),
                    //
                    Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: LinearGradient(
                          colors: [Colors.cyan, Colors.purpleAccent],
                        ),
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const Homepage()));
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),

                        child: Text('Login',  style: TextStyle(fontSize: 20),),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'or signup using',
                      style: TextStyle(fontSize: 15, color: Colors.black87),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.facebook, color: Colors.blue),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.alternate_email,
                            color: Colors.lightBlue,
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.g_mobiledata, color: Colors.red),
                        ),
                      ],
                    ),
                  ],
                ),
              )
              ),

              //
            ),
          ),
        ),
      ),
    );
  }
}