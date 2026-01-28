

import 'package:flutter/material.dart';
import 'package:my_app_mobile/contact.details.dart';
import 'package:my_app_mobile/model/contact.dart';

class Contactlist extends StatefulWidget {
  const Contactlist({super.key});

  @override
  State<Contactlist> createState() => _ContactlistState();
}

class _ContactlistState extends State<Contactlist> {
 List<Contact> contacts = [
      Contact("Seydou kone", "77777777", "https://upload.wikimedia.org/wikipedia/commons/9/99/Sample_User_Icon.png"),
      Contact("Oumar Doumbia", "00 00 00 00", "https://upload.wikimedia.org/wikipedia/commons/9/99/Sample_User_Icon.png"),
      Contact("moulaye Samske", "00 00 00 01", "https://upload.wikimedia.org/wikipedia/commons/9/99/Sample_User_Icon.png"),
      Contact("Ramata Tall", "00 00 00 02", "https://upload.wikimedia.org/wikipedia/commons/9/99/Sample_User_Icon.png"),
      Contact("Sekou traore", "00 00 00 03", "https://upload.wikimedia.org/wikipedia/commons/9/99/Sample_User_Icon.png"),
      Contact("Allassane Bouare", "00 00 00 04", "https://upload.wikimedia.org/wikipedia/commons/9/99/Sample_User_Icon.png"),
      Contact("Harouna traore", "00 00 00 05", "https://upload.wikimedia.org/wikipedia/commons/9/99/Sample_User_Icon.png"),
      Contact("Mubarack Tiedre", "00 00 00 06", "https://upload.wikimedia.org/wikipedia/commons/9/99/Sample_User_Icon.png"),
      Contact("Abba Shy and nonchalant", "00 00 00 07", "https://upload.wikimedia.org/wikipedia/commons/9/99/Sample_User_Icon.png"),
      Contact("Aly Wayne", "00 00 00 08", "https://upload.wikimedia.org/wikipedia/commons/9/99/Sample_User_Icon.png"),

  ];
  var variable= false;
   TextEditingController nom= TextEditingController();
   TextEditingController prenom= TextEditingController();
   TextEditingController numero= TextEditingController();
   TextEditingController image= TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Liste de contact"),
        actions: [
          InkWell(
            onTap: (){
              variable= false;
              setState(() {
                
              });
              print("affichage du formulaire $variable");
            },
            child: Icon(Icons.add, ))
        ],
      ),
      body:variable? showlistview():Column(
        children: [
       Text("formulaire"),

         TextField(
          controller:nom,
          decoration: InputDecoration(
            labelText:"non",
            hintText: "entrer votre nom",
          )
          ),

        SizedBox(height:10,),
        TextField(
          controller:prenom,
          decoration: InputDecoration(
            labelText:"prenon",
            hintText: "entrer votre prenom",
          )
          ),

        SizedBox(height:10,),
        TextField(
          controller:numero,
          decoration: InputDecoration(
            labelText:"numero de téléphone",
            hintText: "entrer un numero de télephone",
          )
          ),
          SizedBox(height:10,),
          TextField(
            controller:image,
          decoration: InputDecoration(
            labelText:"Image url",
            hintText: "le lien"
          )
          ),
          ElevatedButton(onPressed:(){
            print("Enregistrement en cours......");

            print("nom:${nom.text}");
            if(nom.text.isEmpty  || prenom.text.isEmpty  || numero.text.isEmpty || image.text.isEmpty ){
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("veuillez remplir tous les champs"),));

                print("veuillez remplir tous les champs");

            }else{
              variable=true;
              Contact c = Contact(nom.text, numero.text, image.text);
              contacts.add(c);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("enregistrement effectué"),));
            }
            setState(() {
              
            });            
            
          }, child: Text("Enregistrer"))
          ],
      )
    );
  }
  Widget showlistview(){
     return ListView.builder(
      itemCount: contacts.length,
      itemBuilder: (context, index){
        return InkWell(
          onDoubleTap: () {
            contacts.remove(contacts[index]);
            setState(() {
              
            });
          },
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) => ContactDetails(contact: contacts[index]),
              ),
            );
            
          },
          child: Card(
            elevation: 10,
            child: ListTile(
           leading: Image.network(contacts[index].urlUrl),
            title: Text(contacts[index].nom),
            subtitle: Text(contacts[index].phoneNumber),
                  ),
          ),
        );
      });
      }
    }