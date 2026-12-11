import 'package:material_ui/material_ui.dart';

class ListDemo extends StatefulWidget {
  const new({super.key});

  @override
  State<ListDemo> createState() => _ListDemoState();
}

class _ListDemoState extends State<ListDemo> {

  List <String> images =["https://images.unsplash.com/photo-1589048996338-04c7910c7502?fm=jpg&q=60&w=3000&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D",
  "https://images.unsplash.com/photo-1589048996338-04c7910c7502?fm=jpg&q=60&w=3000&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D",
  "https://images.unsplash.com/photo-1589048996338-04c7910c7502?fm=jpg&q=60&w=3000&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D",
  "https://images.unsplash.com/photo-1589048996338-04c7910c7502?fm=jpg&q=60&w=3000&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D",
  "https://images.unsplash.com/photo-1589048996338-04c7910c7502?fm=jpg&q=60&w=3000&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D"];
    
    List <String> name = ["ammu","minnu","appu","anu","kichu"];

    List <String> messages = ["hello","good morning","hai","how are you?","bye bye"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.green,
      title: Text("Whatsapp",style: TextStyle(color: Colors.white,
      fontSize: 16, fontWeight: .bold),),
      actions: [
        Icon(Icons.camera, color: Colors.white,),
        SizedBox(width: 20),
        Icon(Icons.search, color: Colors.white,),
        SizedBox(width: 20),
        Icon(Icons.more_vert, color: Colors.white,),
        SizedBox(width: 20),

      ],
      
      ),

      body: ListView.builder(itemCount:5, itemBuilder: (context,index){
        return ListTile(
          leading: Image.network(images[index]),
          title: Text(name[index]),
          subtitle: Text(messages[index]),
        );
      }),
    );
  }
}