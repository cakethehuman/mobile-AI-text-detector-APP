import 'package:http/http.dart' as http;
import 'dart:convert';

Future<String> fetchHello() async {
  final response = await http.get(
    Uri.parse('http://10.0.2.2:8000/hello'),
  );

  if (response.statusCode == 200) {
    // If the server did return a 200 OK response,
    // then parse the JSON.
    final output = jsonDecode(response.body);
    return output['hasil'];
  } else {
    // If the server did not return a 200 OK response,
    // then throw an exception.
    throw Exception('Failed to load hello');
  }
}

Future<double> fetchPredict(String text, bool probs) async {
  final response = await http.post(
    Uri.parse('http://10.0.2.2:8000/y_pred'),
    headers: {
      "Content-Type": "application/json",
    },
    body: jsonEncode({
      "text": text,
      "want_prob" : probs
    }),
  );

  if (response.statusCode == 200) {
    // If the server did return a 200 OK response,
    // then parse the JSON.
    final output = jsonDecode(response.body);

    if (probs == false){
      return output['Hasil prediksi'].toDouble();
    } else {
      return output['Probabilitas prediksi'].toDouble();
    }
    
  } else {
    // If the server did not return a 200 OK response,
    // then throw an exception.
    throw Exception('Failed to load hello');
  }
}