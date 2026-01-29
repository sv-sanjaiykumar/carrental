import 'package:carrental/data/models/car.dart';
import 'package:carrental/presentation/pages/car_details_page.dart';
import 'package:flutter/material.dart';

class CarCard extends StatelessWidget {
  final Car car;

  const CarCard({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => CarDetailsPage(car: car,),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              'assets/car_image.png',
              height: 120,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 10),
      
            // Car Model
            Text(
              car.model,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
      
            // Price per hour
            const SizedBox(height: 6),
            Text(
              '₹ ${car.pricePerHour.toStringAsFixed(0)} / hour',
              style: TextStyle(
                fontSize: 16,
                color: Colors.green.shade700,
                fontWeight: FontWeight.w600,
              ),
            ),
      
            const SizedBox(height: 12),
      
            Row(
              children: [
                Image.asset('assets/gps.png', height: 18),
                const SizedBox(width: 5),
                Text('${car.distance.toStringAsFixed(0)} km'),
                const SizedBox(width: 20),
                Image.asset('assets/pump.png', height: 18),
                const SizedBox(width: 5),
                Text('${car.fuelCapacity.toStringAsFixed(0)} L'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
