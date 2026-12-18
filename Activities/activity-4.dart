void main() {
  var numbers = [7, 12, 33, 48, 91, 100];

  for (var i = 0; i < numbers.length; i++) {
    if (numbers[i] % 2 == 0) {
      print("${numbers[i]} is even");
    } else {
      print("${numbers[i]} is odd");
    }
  }
}