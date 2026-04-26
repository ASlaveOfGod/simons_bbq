import 'package:uuid/uuid.dart';

var uuid = Uuid();

class Food {
  Food({
    required this.name,
    required this.weight,
    required this.price,
    required this.imageUrl,
    String? id
  }) : id = id ?? uuid.v5(Namespace.url.value, 'www.google.com');
// Weight in grams as a double value
  final String name;
  final double weight;
  final double price;
  final String imageUrl;
  final String? id;

  static final List<Food> foodList = [
    Food(
      name: 'Grilled Corn',
      weight: 150,
      price: 1.75,
      imageUrl: 'https://www.vindulge.com/wp-content/uploads/2024/09/Grilled-Corn-Ribs.jpg',
    ),
    Food(
      name: 'Ranch Burgers',
      weight: 150,
      price: 7.75,
      imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd',
    ),
    Food(
      name: 'Bacon pizza',
      weight: 150,
      price: 7.00,
      imageUrl: 'https://images.unsplash.com/photo-1513104890138-7c749659a591',
    ),
    Food(
      name: 'Fettuccine pasta',
      weight: 150,
      price: 7.75,
      imageUrl: 'https://www.sharmispassions.com/wp-content/uploads/2015/12/alfredopasta5.jpg',
    ),
    Food(
      name: 'Stuffed Flank Steak',
      weight: 150,
      price: 13.50,
      imageUrl: 'https://images.unsplash.com/photo-1558030006-450675393462',
    ),
    Food(
      name: 'Tortillas',
      weight: 150,
      price: 7.75,
      imageUrl: 'https://images.unsplash.com/photo-1552332386-f8dd00dc2f85',
    ),
    Food(
      name: 'Original Burgers',
      weight: 150,
      price: 7.00,
      imageUrl: 'https://images.unsplash.com/photo-1551782450-a2132b4ba21d',
    ),
    Food(
      name: 'Pancakes',
      weight: 150,
      price: 1.75,
      imageUrl: 'https://media.istockphoto.com/id/161170090/photo/pancakes-with-berries-and-maple-syrup.jpg?s=612x612&w=0&k=20&c=8EctScsN7q5UmxeXPNBnYN1eFmJmgmp2bE0OIq_czwM=',
    ),
    Food(
      name: 'Pepperoni pizza',
      weight: 150,
      price: 13.50,
      imageUrl: 'https://images.unsplash.com/photo-1628840042765-356cda07504e',
    ),
  ];
}
