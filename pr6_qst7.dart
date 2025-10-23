import 'dart:io';

class Question {
String text;
List<String> options;
int answer;

Question(this.text, this.options, this.answer);

bool checkAnswer(int choice) {
return choice == answer;
}
}

class Quiz {
List<Question> questions;
int score = 0;

Quiz(this.questions);

void play() {
for (var q in questions) {
print('\n${q.text}');
for (int i = 0; i < q.options.length; i++) {
print('${i + 1}. ${q.options[i]}');
}
print('Enter your choice (1-${q.options.length}): ');
int choice = int.parse(stdin.readLineSync()!);
if (q.checkAnswer(choice)) {
print('Correct!');
score++;
} else {
print('Wrong! Correct answer: ${q.options[q.answer - 1]}');
}
}
print('\nYour final score is: $score/${questions.length}');
}
}

void main() {
print('Enter your name: ');
String name = stdin.readLineSync()!;
print("\nHello, $name! Let's start the quiz.");

List<Question> qs = [
Question('What is the capital of Bangladesh?', ['Dhaka', 'Chittagong', 'Khulna'], 1),
Question('Which language is used for Flutter?', ['Java', 'Dart', 'Python'], 2),
Question('2 + 2 = ?', ['3', '4', '5'], 2)
];

Quiz quiz = Quiz(qs);
quiz.play();
}
