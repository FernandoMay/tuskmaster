import 'package:flutter_test/flutter_test.dart';
import 'package:tuskmaster/models/tusk.dart';

void main() {
  group('Tusk', () {
    test('fromJson creates Tusk instance', () {
      final json = {
        'colors': ['#22577E', '#5584AC'],
        'questions': [
          {
            'total': 10,
            'text': 'Question 1',
            'chartData': [
              {'text': 'Option A', 'percetnage': 60},
              {'text': 'Option B', 'percetnage': 40},
            ],
          },
        ],
      };

      final tusk = Tusk.fromJson(json);

      expect(tusk.colors, hasLength(2));
      expect(tusk.colors[0], '#22577E');
      expect(tusk.questions, hasLength(1));
      expect(tusk.questions[0].text, 'Question 1');
      expect(tusk.questions[0].total, 10);
    });

    test('toJson produces correct map', () {
      final tusk = Tusk(
        colors: ['#22577E'],
        questions: [
          Question(
            total: 5,
            text: 'Test',
            chartData: [
              ChartDatum(text: 'Yes', percetnage: 80),
            ],
          ),
        ],
      );

      final json = tusk.toJson();

      expect(json['colors'], ['#22577E']);
      expect(json['questions'], hasLength(1));
    });

    test('tuskFromJson/tuskToJson round-trip', () {
      final jsonStr =
          '{"colors":["#22577E"],"questions":[{"total":3,"text":"Q","chartData":[{"text":"A","percetnage":100}]}]}';

      final tusk = tuskFromJson(jsonStr);
      final output = tuskToJson(tusk);

      expect(output, jsonStr);
    });
  });

  group('Question', () {
    test('fromJson creates Question with chart data', () {
      final json = {
        'total': 42,
        'text': 'Sample question?',
        'chartData': [],
      };

      final question = Question.fromJson(json);

      expect(question.total, 42);
      expect(question.text, 'Sample question?');
      expect(question.chartData, isEmpty);
    });
  });

  group('ChartDatum', () {
    test('fromJson creates ChartDatum', () {
      final json = {'text': 'Option 1', 'percetnage': 75};

      final datum = ChartDatum.fromJson(json);

      expect(datum.text, 'Option 1');
      expect(datum.percetnage, 75);
    });

    test('toJson produces correct map', () {
      final datum = ChartDatum(text: 'Option 1', percetnage: 75);

      final json = datum.toJson();

      expect(json['text'], 'Option 1');
      expect(json['percetnage'], 75);
    });
  });
}
