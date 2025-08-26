abstract class Animal {
  String _name;

  Animal(this._name);

  void makeSound();

  String getName() => _name;
}

class Lion extends Animal {
  double _maneSize;

  Lion(String name, double maneSize)
    : _maneSize = maneSize < 0 ? 0 : maneSize,
      super(name);

  double get maneSize => _maneSize;

  set maneSize(double size) {
    if (size < 0) {
      print("Mane Size is negative, must be female. we set it to 0");
      _maneSize = 0;
    } else {
      _maneSize = size;
    }
  }

  @override
  void makeSound() {
    print("Roar!");
  }
}

class Elephent extends Animal {
  double _trunkLength;

  // Elephent(String name, this._trunkLength) : super(name);
  Elephent(String name, double trunkLength)
    : _trunkLength = trunkLength < 0.0 ? 0.0 : trunkLength,
      super(name);

  double get trunkLength => _trunkLength;

  set trunkLength(double size) {
    if (size < 0) {
      print("Gadha, Naak chara ki Hatti hoy!");
      _trunkLength = 0;
    } else {
      _trunkLength = size;
    }
  }

  @override
  void makeSound() {
    print("Trumpet!");
  }
}

class Parrot extends Animal {
  int _vocabularySize;

  Parrot(String name, int vocabularySize)
    : _vocabularySize = vocabularySize < 0 ? 0 : vocabularySize,
      super(name);

  int get vocabularySize => _vocabularySize;

  set vocabularySize(int size) {
    if (size < 0) {
      print("Boba kauwa hoy naki!");
      _vocabularySize = 0;
    } else {
      _vocabularySize = size;
    }
  }

  @override
  void makeSound() {
    print("Squawks! Kene Cholor");
  }
}

void main() {
  Lion lion = Lion("Simba", 30);
  // Lion kutta = Lion("Kutta", 12);

  List<Animal> zoo = [
    Lion("Mufasa", 20),
    Elephent("Horton", 7),
    Parrot("Blue", -6),
  ];

  for (Animal each in zoo) {
    print("Animal: ${each.getName()}");
    if (each is Lion) {
      print("Mane size is: ${each.maneSize} inch");
      //       print("");
    }
    if (each is Elephent) {
      print("Trunk size is: ${each.trunkLength} Feet");
      //       print("");
    }
    if (each is Parrot) {
      print("Vocabulary size is: ${each.vocabularySize} count");
    }
    print("Sound:");
    each.makeSound();
    print("");
  }

  print("Another Animal for testing setter...");
  print("Name: ${lion.getName()}");
  print("before setter, Mane Size: ${lion.maneSize}");
  //setter
  lion.maneSize = -23;
  print("Lion Mane Size: ${lion.maneSize} inch");
  print("Sound:");
  lion.makeSound();
}
