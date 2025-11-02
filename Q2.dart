class House {
  int id;
  String name;
  double price;

  House(this.id, this.name, this.price);

  void display() {
    print('Id: $id, Name: $name, Price: \$${price}');
  }
}

void main() {
  List<House> houses = [
    House(101, 'Cottage', 510000),
    House(102, 'Apartment', 50000),
    House(103, 'Villa', 100000),
  ];

  for (var house in houses) {
    house.display();
  }
}