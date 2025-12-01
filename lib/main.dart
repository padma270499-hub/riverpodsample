import 'package:flutter/material.dart';
// import 'package:novstart/oops/constructor.dart';
// import 'package:novstart/oops/encapsulation.dart';

// import 'oops/Inheritance.dart';
// import 'oops/Polymorphism.dart';
// import 'oops/class_object.example.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:novstart/VIDEO6/counter_screen.dart';
import 'package:novstart/VIDEO6/todo_eg/todo_screen.dart';
// import 'package:novstart/VIDEO1/video1.dart';
// import 'package:novstart/VIDEO2/video2.dart';
// import 'package:novstart/VIDEO3/video3.dart';
// import 'package:novstart/VIDEO3/video3_animation_eg.dart';
// import 'package:novstart/VIDEO4/video4.dart';
// import 'package:novstart/VIDEO5/video5.dart';

void main() {
  runApp(ProviderScope(child: MaterialApp(home: const TodoScreen())));
}

// void main() {
// // ====
//   Person currentUser = Person(40, 'aru'); //  object and constructor
//   User3 user3 = User3.guest();
//   print(user3.userName);
// // =====
//   bankAccount vasanAccount = bankAccount(); // encapsulation
//   print("oldbal ${vasanAccount.currentbalance}");
//   vasanAccount.deposit(10000);
//   print("newbal ${vasanAccount.currentbalance}");
// // ===
//   // Animal newanimal = Animal(); // without Inherit,
//   // newanimal.eat();
//   // newanimal.sleep();

//   // Dog newdog = Dog(); // with Inherit
//   // newdog.bark();
//   // newdog.sleep();
//   // newdog.eat();
// // =======
//   // Animal1 new2animal = Animal1(); //Polymorphism
//   // new2animal.eat();

//   Dog1 new2dog = Dog1();

//   new2dog.eat();
// }
