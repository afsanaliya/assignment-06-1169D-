class Laptop {
  int id;
  String name;
  int ram;

  Laptop(this.id, this.name, this.ram);

  void display() {
    print('ID: $id, Name: $name, RAM: ${ram}GB');
  }
}

void main() {
  Laptop obj1 = Laptop(101, 'Dell XPS', 8);
  Laptop obj2 = Laptop(102, 'MacBook Pro', 32);
  Laptop obj3 = Laptop(103, 'Asus', 16);

  obj1.display();
  obj2.display();
  obj3.display();
}