List<String> generateClues(int number) {
  return [
    number % 2 == 0
        ? 'The number is even.'
        : 'The number is odd.',

    number % 3 == 0
        ? 'The number is divisible by 3.'
        : 'The number is not divisible by 3.',

    number > 25
        ? 'The number is greater than 25.'
        : 'The number is 25 or less.',

    number % 5 == 0
        ? 'The number is divisible by 5.'
        : 'The number is not divisible by 5.',

    'The number is between '
        '${((number - 1) ~/ 10) * 10 + 1} and '
        '${((number - 1) ~/ 10) * 10 + 10}.',

    'The sum of the digits is ${number ~/ 10 + number % 10}.',
  ];
}