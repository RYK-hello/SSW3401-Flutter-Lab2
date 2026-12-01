
import 'package:flutter/material.dart';
import '../widgets/app_ticket_tabs.dart';
import '../widgets/app_text_icon.dart';
import '../widgets/app_double_text.dart';
import '../utils/app_routes.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() =>
      _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF4F6FD),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            const Text(
              'What are\nyou looking for?',
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            AppTicketTabs(
              firstTab: 'Airline Tickets',
              secondTab: 'Hotels',
              selectedIndex: selectedIndex,
              onChanged: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
            ),

            const SizedBox(height: 25),

            AppTextIcon(
              key: ValueKey('first-$selectedIndex'),
              icon: selectedIndex == 0
                  ? Icons.flight_takeoff
                  : Icons.location_on,
              text: selectedIndex == 0
                  ? 'Departure'
                  : 'Destination',
            ),

            const SizedBox(height: 15),

            AppTextIcon(
              key: ValueKey('second-$selectedIndex'),
              icon: selectedIndex == 0
                  ? Icons.flight_land
                  : Icons.calendar_month,
              text: selectedIndex == 0
                  ? 'Arrival'
                  : 'Check-in date',
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                  const Color(0xFF526799),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  if (selectedIndex == 0) {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.allTickets,
                    );
                  } else {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.allHotels,
                    );
                  }
                },
                child: Text(
                  selectedIndex == 0
                      ? 'Find Tickets'
                      : 'Find Hotels',
                  style: const TextStyle(fontSize: 17),
                ),
              ),
            ),

            const SizedBox(height: 35),

            AppDoubleText(
              bigText: 'Upcoming Flights',
              smallText: 'View all',
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.allTickets,
                );
              },
            ),

            const SizedBox(height: 20),

            Row(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    height: 310,
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(18),
                    ),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 130,
                          decoration: BoxDecoration(
                            color:
                            const Color(0xFFE2E5EF),
                            borderRadius:
                            BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.airline_seat_recline_extra,
                              size: 80,
                              color: Color(0xFF526799),
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),
                        const Text(
                          '20% discount on business '
                              'class tickets',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            width: double.infinity,
                            height: 165,
                            padding:
                            const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color:
                              const Color(0xFF3AB8B8),
                              borderRadius:
                              BorderRadius.circular(18),
                            ),
                            child: const Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Discount\nfor survey',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  'Get a discount for '
                                      'your next flight.',
                                  style: TextStyle(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            right: 6,
                            bottom: 6,
                            child: Icon(
                              Icons.local_offer,
                              size: 35,
                              color: Colors.white54,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      Container(
                        width: double.infinity,
                        height: 130,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF37B67),
                          borderRadius:
                          BorderRadius.circular(18),
                        ),
                        child: const Column(
                          mainAxisAlignment:
                          MainAxisAlignment.center,
                          children: [
                            Text(
                              'Take love',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              '🥰 😍 😘',
                              style: TextStyle(fontSize: 24),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
