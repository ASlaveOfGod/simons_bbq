class User {
  final String name;
  final String email;
  final String profilePictureUrl;
  final String phoneNumber;
  final double cashlessCredit;
  final double balanceDue;

  static List<User> demoUsers = [
    User(
      name: 'Eleanor Russell',
      email: 'eleanor@example.com',
      profilePictureUrl: 'https://static.vecteezy.com/system/resources/thumbnails/056/532/108/small/a-young-woman-in-a-black-shirt-and-white-shorts-photo.jpg',
      phoneNumber: '123-456-7890',
    ),
  ];

  double calculateBalanceDue(double totalPrice) {
    double remainingBalance = totalPrice - cashlessCredit;
    return remainingBalance > 0 ? remainingBalance : 0.0;
  }

  User({
    required this.name,
    required this.email,
    required this.profilePictureUrl,
    required this.phoneNumber,
  }) : cashlessCredit = 32.50, balanceDue = 0.0;

}
