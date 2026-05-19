class Increment {
  int counter;

  // Constructor with a default value of 0
  Increment({this.counter = 0});

  // Method to increment the counter
  int increment() {
    counter++;
    return counter;
  }

  // Method to decrement the counter
  int decrement() {
    if (counter <= 0) {
      return 0;
    } else {
      counter--;
    }
    return counter;
  }
}
