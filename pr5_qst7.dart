import 'dart:io';

void main() {
File file = File('students.csv');

List<List<String>> students = [
['Name', 'Age', 'Address'],
['Anika', '22', 'Sylhet'],
['Rafi', '23', 'Dhaka'],
['Mina', '21', 'Chittagong']
];

String csvContent = students.map((row) => row.join(',')).join('\n');
file.writeAsStringSync(csvContent);

String readContent = file.readAsStringSync();
print('CSV file content:\n$readContent');
}
