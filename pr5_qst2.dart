import 'dart:io';

void main() {
  var file = File('hello.txt');
  var friendName = 'Sara';
  file.writeAsStringSync('\nFriend: $friendName', mode: FileMode.append);
  print('Friend name added to hello.txt');
}
