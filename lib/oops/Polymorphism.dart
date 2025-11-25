class Animal1 {
  void eat() {
    print("eating");
  }

  void sleep() {
    print('Sleeping');
  }
}

class Dog1 extends Animal1 {
  @override
  void eat() {
    super.eat();
    print("dog barking");
  }
}

class Animalsedtg434wes {
  void sound() => print("Animal sound");
}

class sdawesgd extends Animalsedtg434wes {
  @override
  void sound() {
    print("Dog barks");
  }
}
