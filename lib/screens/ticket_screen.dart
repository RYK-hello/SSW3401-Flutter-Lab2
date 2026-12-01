
import 'package:flutter/material.dart';
import 'package:barcode_widget/barcode_widget.dart';
import '../widgets/app_ticket_tabs.dart';
import '../widgets/ticket_view.dart';
import '../utils/all_json.dart';

class TicketScreen extends StatefulWidget {
  final Map<String, dynamic>? ticket;

  const TicketScreen({super.key, this.ticket});

  @override
  State<TicketScreen> createState() =>
      _TicketScreenState();
}

class _TicketScreenState extends State<TicketScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final ticket = selectedIndex == 0
        ? (widget.ticket ?? ticketList[0])
        : ticketList[1];

    final ticketNumber = selectedIndex == 0
        ? '005544477147'
        : '005544477148';

    return Container(
      color: const Color(0xFFF4F6FD),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(20),
        children: [
            const SizedBox(height: 20),

            const Text(
              'Tickets',
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            AppTicketTabs(
              firstTab: 'Upcoming',
              secondTab: 'Previous',
              selectedIndex: selectedIndex,
              onChanged: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
            ),

            const SizedBox(height: 25),

            TicketView(ticket: ticket),

            const SizedBox(height: 15),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  const Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      TicketInfo(
                        title: 'John Doe',
                        subtitle: 'Passenger',
                      ),
                      TicketInfo(
                        title: '5221 364869',
                        subtitle: 'Passport',
                        rightAlign: true,
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),
                  const Divider(),
                  const SizedBox(height: 15),

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      TicketInfo(
                        title: ticketNumber,
                        subtitle: 'E-ticket number',
                      ),
                      const TicketInfo(
                        title: 'B2SG28',
                        subtitle: 'Booking code',
                        rightAlign: true,
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),
                  const Divider(),
                  const SizedBox(height: 15),

                  const Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      TicketInfo(
                        title: 'VISA *** 2462',
                        subtitle: 'Payment method',
                      ),
                      TicketInfo(
                        title: '\$249.99',
                        subtitle: 'Price',
                        rightAlign: true,
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),
                  const Divider(),
                  const SizedBox(height: 20),

                  BarcodeWidget(
                    barcode: Barcode.code128(),
                    data: ticketNumber,
                    height: 70,
                    width: 250,
                    drawText: false,
                  ),

                  const SizedBox(height: 10),

                  Text(
                    ticketNumber,
                    style: const TextStyle(
                      color: Colors.grey,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 25),
        ],
      ),
    );
  }
}

class TicketInfo extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool rightAlign;

  const TicketInfo({
    super.key,
    required this.title,
    required this.subtitle,
    this.rightAlign = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: rightAlign
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          subtitle,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}
