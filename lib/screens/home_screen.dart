
import 'package:flutter/material.dart';
import '../utils/app_styles.dart';
import '../widgets/search_box.dart';
import '../widgets/app_double_text.dart';
import '../widgets/ticket_view.dart';
import '../utils/all_json.dart';
import '../utils/app_routes.dart';
import '../widgets/hotel_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 15,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Good morning",
                        style: AppStyles.headLineStyle3,
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Book Tickets",
                        style: AppStyles.headLineStyle1,
                      ),
                    ],
                  ),
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const SearchBox(),
              const SizedBox(height: 30),


              const SizedBox(height: 30),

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

              const SizedBox(height: 15),


              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: ticketList.map((ticket) {
                    return Container(
                      width: 300,
                      margin: const EdgeInsets.only(right: 15),
                      child: TicketView(ticket: ticket),
                    );
                  }).toList(),
                ),
              ),


              const SizedBox(height: 30),


              AppDoubleText(
                bigText: 'Hotels',
                smallText: 'View all',
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.allHotels,
                  );
                },
              ),


              const SizedBox(height: 15),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: hotelList.map((hotel) {
                    return HotelView(hotel: hotel);
                  }).toList(),
                ),
              ),

              const SizedBox(height: 20),

            ],
          ),
        ),
      ],
    );
  }
}
