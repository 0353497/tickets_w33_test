import 'dart:math';

enum TicketType { openingCeremony, closingCeremony }

class Ticket {
  final String id;
  String title;
  TicketType type;
  DateTime date;
  int order;
  final String seat;

  Ticket({
    required this.id,
    required this.title,
    required this.type,
    required this.date,
    required this.order,
    String? seat,
  }) : seat = seat ?? _generateSeat();

  static String _generateSeat() {
    const String letters = "ABC";

    final random = Random();
    final letter = letters[random.nextInt(letters.length)];
    final number = random.nextInt(10) + 1;
    final number1 = random.nextInt(10) + 1;
    final number2 = random.nextInt(10) + 1;

    return "$letter$number Row $number1 Column $number2";
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'type': type.name,
    'date': date.toIso8601String(),
    'order': order,
    'seat': seat,
  };

  factory Ticket.fromJson(Map<String, dynamic> json) => Ticket(
    id: json['id'] as String,
    title: json['title'] as String,
    type: TicketType.values.firstWhere((e) => e.name == json['type']),
    date: DateTime.parse(json['date'] as String),
    order: json['order'] as int,
    seat: json['seat'] as String,
  );
}
