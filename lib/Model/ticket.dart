class Ticket {
  final int id;
  final String subject;
  final String status;

  Ticket({required this.id, required this.subject, required this.status});

  factory Ticket.fromJson(Map<String, dynamic> json) {
    return Ticket(
      id: json['id'],
      subject: json['name'], // Ensure this matches your API JSON key
      status: json['course'],
    );
  }
}