import 'package:carrental/data/models/car.dart';
import 'package:carrental/presentation/widgets/car_card.dart';
import 'package:flutter/material.dart';

class CarListScreen extends StatelessWidget {
  CarListScreen({super.key});

  final List<Car> cars = [
    Car(model: 'Fortuner', distance: 870, fuelCapacity: 50, pricePerHour: 45),
    Car(model: 'BMW X5', distance: 650, fuelCapacity: 55, pricePerHour: 60),
    Car(model: 'Audi A6', distance: 720, fuelCapacity: 52, pricePerHour: 55),
    Car(model: 'Range Rover', distance: 500, fuelCapacity: 60, pricePerHour: 80),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Choose your car'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: ListView.builder(
        itemCount: cars.length,
        itemBuilder: (context, index) {
          return CarCard(car: cars[index]); // ✅ RETURN added
        },
      ),
    );
  }
}
