
import 'package:flutter/material.dart';
import '../utils/all_json.dart';
import '../widgets/ticket_view.dart';
import 'ticket_screen.dart';

class AllTickets extends StatelessWidget {
  const AllTickets({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FD),
      appBar: AppBar(
        title: const Text('All Tickets'),
        backgroundColor: const Color(0xFFF4F6FD),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: ticketList.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Scaffold(
                      appBar: AppBar(
                        title: const Text('Ticket Details'),
                      ),
                      body: TicketScreen(
                        ticket: ticketList[index],
                      ),
                    ),
                  ),
                );
              },
              child: TicketView(
                ticket: ticketList[index],
              ),
            ),
          );
        },
      ),
    );
  }
}
