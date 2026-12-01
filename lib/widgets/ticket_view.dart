
import 'package:flutter/material.dart';

class TicketView extends StatelessWidget {
  final Map<String, dynamic> ticket;

  const TicketView({
    super.key,
    required this.ticket,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Color(0xFF526799),
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(21),
            ),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    ticket['from']['code'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(child: TicketDash()),
                  const Icon(
                    Icons.flight_takeoff,
                    color: Colors.white,
                  ),
                  const Expanded(child: TicketDash()),
                  const SizedBox(width: 10),
                  Text(
                    ticket['to']['code'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    ticket['from']['name'],
                    style: const TextStyle(color: Colors.white),
                  ),
                  Text(
                    ticket['flying_time'],
                    style: const TextStyle(color: Colors.white),
                  ),
                  Text(
                    ticket['to']['name'],
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          color: const Color(0xFFF37B67),
          child: Row(
            children: [
              Container(
                width: 10,
                height: 20,
                decoration: const BoxDecoration(
                  color: Color(0xFFF4F6FD),
                  borderRadius: BorderRadius.horizontal(
                    right: Radius.circular(10),
                  ),
                ),
              ),
              const Expanded(child: TicketDash()),
              Container(
                width: 10,
                height: 20,
                decoration: const BoxDecoration(
                  color: Color(0xFFF4F6FD),
                  borderRadius: BorderRadius.horizontal(
                    left: Radius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Color(0xFFF37B67),
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(21),
            ),
          ),
          child: Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
            children: [
              TicketText(
                title: ticket['date'],
                subtitle: 'Date',
              ),
              TicketText(
                title: ticket['departure_time'],
                subtitle: 'Departure time',
              ),
              TicketText(
                title: ticket['number'].toString(),
                subtitle: 'Number',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class TicketDash extends StatelessWidget {
  const TicketDash({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Row(
          mainAxisAlignment:
          MainAxisAlignment.spaceBetween,
          children: List.generate(
            (constraints.maxWidth / 10).floor(),
                (index) => const SizedBox(
              width: 5,
              height: 1,
              child: ColoredBox(color: Colors.white),
            ),
          ),
        );
      },
    );
  }
}

class TicketText extends StatelessWidget {
  final String title;
  final String subtitle;

  const TicketText({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          subtitle,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
