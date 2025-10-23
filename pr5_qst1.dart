import 'dart:io';

void main() {
  File file = File('hello.txt');
  file.writeAsStringSync('Name: Mahjabin Akthar Anika');
  
  print('MY name has been written to hello.txt');
}