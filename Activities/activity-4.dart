void main() {
    var num = [10, 19, 25, 1003, 178];

    for (var x = 0; x < num.length; x++) {
        if (num[x] % 2 == 0) {
            print("${num[x]} is even");
        } else {
            print("${num[x]} is odd");
        }
    }
}