void main() {
  var num = [10, 19, 25, 1003, 178];

  for (var n in num) {
    if (n % 2 == 0) {
      print("$n is even");
    } else {
      print("$n is odd");
    }
  }
}
