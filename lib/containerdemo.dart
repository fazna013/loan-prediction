import 'package:material_ui/material_ui.dart';

class ContainerDemo extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(width: 300, height:80,
          decoration:
          BoxDecoration(borderRadius: 
          BorderRadius.circular(10),
          color: Colors.green),
          child: Center(child: Text("Green",style: TextStyle(color: Colors.white,),
          textAlign: TextAlign.center,
          ),
          )),
          const SizedBox(height:12),
         
        ],
      ),
    );
  }
}

