void main() {
  var num = [10, 19, 25, 1003, 178];

  for (int i = 0; i < num.length; i++) {
    if (num[i] % 2 == 0) {
      print('${num[i]} is even');
    } else {
      print('${num[i]} is odd');
    }
  }
}