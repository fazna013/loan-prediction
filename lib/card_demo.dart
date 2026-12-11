import 'package:material_ui/material_ui.dart';

class CardDemo extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(width:200,height: 85,
          child: Card(
            color:Colors.blueAccent,
            child: Row(children: [Text("heart shaker"),
            Icon(Icons.home)],)
          ),),
          SizedBox(width: 200,height: 85,
          child: Card(
            color: Colors.amberAccent,
            child: Row(children: [                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              Text("heart shaker"),
            Icon(Icons.camera)],)
          ),),
            SizedBox(width: 200,height: 85,
            child: Card(
              color: Colors.deepOrange,
              child: Row(children: [
                Icon(Icons.wifi)],)
            ),)
        ],
    )
    );
  }
}