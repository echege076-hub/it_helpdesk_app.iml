import 'dart:convert';
import 'package:http/http.dart' as http;
import '../Model/ticket.dart';

class ApiService {
  final String baseUrl = "http://10.0.2.2:3000/api"; // Use 10.0.2.2 for Emulator

  Future<List<Ticket>> fetchTickets() async {
    final response = await http.get(Uri.parse('$baseUrl/tickets'));

    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((ticket) => Ticket.fromJson(ticket)).toList();
    } else {
      throw Exception('Failed to load tickets');
    }
  }
}