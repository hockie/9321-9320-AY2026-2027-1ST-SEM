void main() {
  var num = [10, 19, 25, 1003, 178];

  for (var x = 0; x < num.length; x++) {
    if (num[x] % 2 == 0) {
      print('${num[x]} is Even');
    } else {
      print('${num[x]} is Odd');
    }
  }
}