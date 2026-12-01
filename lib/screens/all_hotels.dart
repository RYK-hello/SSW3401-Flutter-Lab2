
import 'package:flutter/material.dart';
import '../utils/all_json.dart';
import '../widgets/hotel_view.dart';

class AllHotels extends StatelessWidget {
  const AllHotels({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FD),
      appBar: AppBar(
        title: const Text('All Hotels'),
        backgroundColor: const Color(0xFFF4F6FD),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: hotelList.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: HotelView(
              hotel: hotelList[index],
            ),
          );
        },
      ),
    );
  }
}
