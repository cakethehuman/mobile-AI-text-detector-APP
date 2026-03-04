import 'package:flutter/material.dart';
import '../services/api_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _MyWidgetState();

}

class _MyWidgetState extends State<HomeScreen> {
  String _displayHasil = 'Input tulisan untuk mendapatkan hasil';
  String _displayChance = '0%';
  Color _displayResultColor = Colors.white;
  Color _displayChanceColor = Colors.white;

  final myController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2C2F33),
      appBar: AppBar(
        backgroundColor: const Color(0xFF5865F2),
        title: const Text(
          "AI detector",
          style: TextStyle(color: Color.fromARGB(255, 0, 0, 0), fontSize: 35),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 180),
          child: Column(
            children: [
              Text(
                "Cakes AI detector",
                style: TextStyle(color: Colors.white, fontSize: 50),
              ),
              const SizedBox(height: 10),
              Container(
                width: 350,
                height: 150,
                child: TextField(
                controller: myController,
                decoration: InputDecoration(
                  fillColor: const Color.fromARGB(255, 255, 255, 255),
                  filled: true,
                  hintText: "Umamusume",
                  labelStyle: TextStyle(
                    color: const Color.fromARGB(255, 0, 0, 0),
                    fontSize: 25,
                  ),
                ),
                style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0), fontSize: 20),
                expands: true,
                maxLines: null,
              ),
              ),
              
              const SizedBox(height: 30),
              Text(
                _displayHasil,
                style: TextStyle(color: _displayResultColor, fontSize: 40),
              ),
              Text(_displayChance,
              style: TextStyle(color: _displayChanceColor, fontSize: 40)),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () async{

                  final inputText = myController.text;
                  debugPrint("Input: $inputText");
                  double preds = await fetchPredict(inputText, false);
                  double proba = await fetchPredict(inputText, true);
                  debugPrint("Response: $preds");
                  debugPrint("Response proba: $proba");

                  String predResult;

                  if (preds == 1.0){
                    predResult = 'AI generated text';
                  } else{
                    predResult= "Human text";
                  }

                  if(preds == 0){
                    _displayResultColor = const Color.fromARGB(255, 65, 235, 18);
                  } else{
                    _displayResultColor = const Color.fromARGB(255, 255, 0, 0);
                  }

                  if (proba > 0.5){
                    _displayChanceColor = const Color.fromARGB(255, 173, 255, 59);
                  } else{
                    _displayChanceColor = const Color.fromARGB(255, 254, 161, 0);
                  }

      
                  proba = proba * 100;
                  setState((){
                    _displayHasil = "Result : $predResult";
                    _displayChance = "Chance : $proba%";
                    _displayResultColor = _displayResultColor;
                    _displayChanceColor = _displayChanceColor;
                  });
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(300, 50),
                  backgroundColor: Colors.green,
                ),
                child: const Text(
                  "Check",
                  style: TextStyle(color: Colors.black, fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomSheet: Container(
        height: 55,
        color: const Color(0xFF5865F2),
        child: const Center(
          child: Text("Made by cake", style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),
          fontSize: 20)),
        ),
      ),
    );
  }
}
