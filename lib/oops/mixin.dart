mixin run {
  void dogrun() => print("dog run away");
}
mixin bark {
  void dogbark() => print("dog dark");
}

class dogactivitys with run, bark {}

void main() {
  dogactivitys Dogactivity = dogactivitys();

  Dogactivity.dogbark();
}
