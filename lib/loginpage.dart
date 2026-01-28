
import 'package:flutter/material.dart';
import 'package:my_app_mobile/contactList.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final controllerLogin = TextEditingController();
  final controllerPassword = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column( 
        children: [ 
          Text("welcome to login page"),
          TextField(
            controller: controllerLogin,
            decoration: InputDecoration(
              label: Text("LOGIN"),
              hintText: "entrez votre nom",
            ),
          ),
          SizedBox(height: 10),
          TextField(
            obscureText: true,
            controller: controllerPassword,
            decoration: InputDecoration(
              label: Text("PASSWORD"),
              hintText: "entrez un mot de passe",
              
              
            )
            ,
          ),
          SizedBox(height: 10),
          ElevatedButton(onPressed: ()  {
            if((controllerLogin.text =="3ii" 
                && controllerPassword.text == "P@asser.3ii2025") ||
                (controllerLogin.text =="admin" 
                && controllerPassword.text == "Gestion@123.2025") ||
                 (controllerLogin.text =="gerant" 
                && controllerPassword.text == "gerant.3ii@2025")){
              Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (context) => Contactlist(),
          ),
        );
            }else{
            
              ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text('Login ou mot de passe incorrect')));

            }
              
          },child: Text('connexion'),),
        ],
      ),
    );
  }
}