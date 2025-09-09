import 'package:flutter/material.dart';

class CalculatorUI extends StatefulWidget {
  const CalculatorUI({super.key});

  @override
  State<CalculatorUI> createState() => _CalculatorUIState();
}

class _CalculatorUIState extends State<CalculatorUI> {
  String expression = "";

  void onClickBtn(String exp) {
    setState(() {
      if (exp == "C") {
        expression = "";
      } else if (exp == "=") {
        double result = _evaluatePostfix(_inFixToPostFix(expression));
        expression = result.toString();
      } else {
        expression += exp;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final buttonLayout = [
      ["7", "8", "9", "/"],
      ["4", "5", "6", "*"],
      ["1", "2", "3", "+"],
      ["C", "0", "=", "-"],
    ];

    return Container(
      decoration: BoxDecoration(
        color: const Color.fromARGB(228, 255, 247, 224),
      ),
      child: Column(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white70, width: 2),
                gradient: LinearGradient(
                  colors: [Colors.black38, Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  stops: [0.01, 0.05],
                ),
              ),
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.all(20),
              child: Text(
                expression,
                style: const TextStyle(fontSize: 36, color: Colors.black87),
              ),
            ),
          ),

          Expanded(
            flex: 5,
            child: Column(
              children:
                  buttonLayout.map((row) {
                    return Expanded(
                      child: Row(
                        children:
                            row.map((btn) {
                              return Expanded(
                                child: CalcButton(
                                  text: btn,
                                  onTap: () => onClickBtn(btn),
                                  color: _getButtonColor(btn),
                                  textColor: _getTextColor(btn),
                                ),
                              );
                            }).toList(),
                      ),
                    );
                  }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Color _getButtonColor(String text) {
    if (text == "=") return Colors.green;
    if (text == "C") return Colors.redAccent;
    if (["+", "-", "*", "/"].contains(text)) return Colors.orange;
    return const Color.fromARGB(228, 255, 247, 224);
  }

  Color _getTextColor(String text) {
    if (["=", "C", "+", "-", "*", "/"].contains(text)) {
      return Colors.white;
    }
    return Colors.deepOrange;
  }

  String _inFixToPostFix(String expression) {
    int precedence(String op) {
      if (op == '+' || op == '-') return 1;
      if (op == '*' || op == '/') return 2;
      return 0;
    }

    bool isOperator(String c) {
      return ['+', '-', '*', '/'].contains(c);
    }

    List<String> result = [];
    List<String> stack = [];
    String number = "";

    for (int i = 0; i < expression.length; i++) {
      String c = expression[i];

      if (isOperator(c)) {
        if (number.isNotEmpty) {
          result.add(number);
          number = "";
        }
        while (stack.isNotEmpty && precedence(stack.last) >= precedence(c)) {
          result.add(stack.removeLast());
        }
        stack.add(c);
      } else {
        number += c;
      }
    }

    if (number.isNotEmpty) {
      result.add(number);
    }

    while (stack.isNotEmpty) {
      result.add(stack.removeLast());
    }

    return result.join(' ');
  }

  double _evaluatePostfix(String postfix) {
    List<double> stack = [];
    String number = "";

    for (int i = 0; i < postfix.length; i++) {
      String c = postfix[i];

      if (c == ' ') {
        if (number.isNotEmpty) {
          stack.add(double.parse(number));
          number = "";
        }
      } else if ('+-*/'.contains(c)) {
        double b = stack.removeLast();
        double a = stack.removeLast();

        switch (c) {
          case '+':
            stack.add(a + b);
            break;
          case '-':
            stack.add(a - b);
            break;
          case '*':
            stack.add(a * b);
            break;
          case '/':
            stack.add(a / b);
            break;
        }
      } else {
        number += c;
      }
    }

    if (number.isNotEmpty) {
      stack.add(double.parse(number));
    }

    return stack.last;
  }
}

class CalcButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final Color color;
  final Color textColor;

  const CalcButton({
    super.key,
    required this.text,
    required this.onTap,
    required this.color,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(100),
        elevation: 4,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(100),
          splashColor: Colors.white24,
          highlightColor: Colors.orange.withOpacity(0.2),
          child: Container(
            alignment: Alignment.center,
            child: Text(
              text,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
