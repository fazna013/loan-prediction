
import 'package:flutter_demo/register.dart';
import 'package:material_ui/material_ui.dart';

class TxtfileDemo extends StatefulWidget {
  const new({super.key});

  @override
  State<TxtfileDemo> createState() => TxtfileDemoState();
}
final emailController = TextEditingController();
final passwordController = TextEditingController();
final formkey = GlobalKey<FormState>();

class TxtfileDemoState extends State<TxtfileDemo> {
  @override
  Widget build(BuildContext context) {
  
    return Scaffold(body: Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage('assets/Nature_Images_Free_Download_(172096539).jpeg'), fit: BoxFit.cover)

      ),
      child: Padding(
      padding: const EdgeInsets.all(10),
      child: Form(
        key: formkey,
      child: Column(
      children: [
      Image.asset('assets/images-removebg-preview.png',
      width:200,height:200) ,
    
          TextFormField(
            controller: emailController,
            decoration:  InputDecoration(labelText: 'Username',
          border: OutlineInputBorder()
          ),

          validator: (value) {
            if(emailController.text.isEmpty) {
              return "Please enter your email or username";
            }
            else  {
              return null;
            }
          },         
           ),
        
         SizedBox(height: 20,),
        
         TextFormField(
          controller: passwordController,
            decoration:  InputDecoration(labelText: 'password',
          border: OutlineInputBorder()),
          obscureText: true,

          validator: (value) {
            if(passwordController.text.isEmpty){
              return "Please enter your password";
            }
            return null;
          },         
           ),
        
       
        SizedBox(height: 20,),
      GestureDetector(
        onTap: () {
          if(formkey.currentState!.validate()){
          emailController.text;
          passwordController.text;
          }
        },
        child: Container(
          height: 60,
          width: double.infinity,
          color: Colors.blue,
          child: Center(child: Text('Login')),
        )),
      
      
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: .center,
          children:[
          Text('already have an account?', style: TextStyle(fontSize: 20,),),
          SizedBox(width: 8,),
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) =>Registernds()));

            },
            child:  Text('Register', style: TextStyle(color: Colors.cyan),
            ),
            ),
            
            ],
          ),
      ],
      ),
    ),
    
    ),
    ),
    );
    
  }
}