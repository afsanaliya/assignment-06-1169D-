class Question {
  String questionText;
  List<String> options;
  int correctAnswer;

  Question(this.questionText, this.options, this.correctAnswer);

  bool isCorrect(int choice) => choice == correctAnswer;
}

class Quiz {
  List<Question> questions;
  int score = 0;

  Quiz(this.questions);

  void play() {
    for (int i = 0; i < questions.length; i++) {
      var Que = questions[i];
      print('\nQ${i + 1}: ${Que.questionText}');
      for (int j = 0; j < Que.options.length; j++) {
        print('${j + 1}. ${Que.options[j]}');
      }

      
      int userChoice = Que.correctAnswer + 1; 
      if (Que.isCorrect(userChoice - 1)) {
        print('Correct!');
        score++;
      } else {
        print('Wrong!');
      }
    }

    print('\nYour final score is: $score/${questions.length}');
  }
}

void main() {
  List<Question> questions = [
    Question('What is the smallest prime number?', ['0', '1', '2', '3'], 2),
    Question('How many legs does a spider have?', ['6', '8', '10', '12'], 1),
    Question('What is the currency of Japan?', ['Yuan', 'Won', 'Yen', 'Dollar'], 2),

    
  ];

  Quiz quiz = Quiz(questions);
  quiz.play();
}