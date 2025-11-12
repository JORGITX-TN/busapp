class Driver {
  final String id;
  final String firstName;
  final String lastName;
  final String phone;
  final String idCard;
  final String email;
  final String vehiclePlate;
  final String route;
  final String? busCode; 

  Driver({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.idCard,
    required this.email,
    required this.vehiclePlate,
    required this.route,
    this.busCode, // Inicializa como opcional
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'phone': phone,
      'idCard': idCard,
      'email': email,
      'vehiclePlate': vehiclePlate,
      'route': route,
      if (busCode != null) 'busCode': busCode, 
    };
  }

  static Driver fromMap(Map<String, dynamic> map) {
    return Driver(
      id: map['id'],
      firstName: map['firstName'],
      lastName: map['lastName'],
      phone: map['phone'],
      idCard: map['idCard'],
      email: map['email'],
      vehiclePlate: map['vehiclePlate'],
      route: map['route'],
      busCode: map['busCode'], 
    );
  }
}
