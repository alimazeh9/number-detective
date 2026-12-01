class Trivia {
  String question;
  List<String> options;
  int correctIndex;

  Trivia(this.question, this.options, this.correctIndex);
}

List<Trivia> triviaList = [
  // 1
  Trivia(
    'Which planet is known as the Red Planet?',
    ['Earth', 'Mars', 'Venus', 'Jupiter'],
    1,
  ),

  // 2
  Trivia(
    'What is the largest ocean on Earth?',
    ['Atlantic', 'Indian', 'Pacific', 'Arctic'],
    2,
  ),

  // 3
  Trivia(
    'How many hearts does an octopus have?',
    ['One', 'Two', 'Three', 'Four'],
    2,
  ),

  // 4
  Trivia(
    'Which of these animals is a mammal?',
    ['Shark', 'Octopus', 'Dolphin', 'Crocodile'],
    2,
  ),

  // 5
  Trivia(
    'What is the fastest land animal?',
    ['Lion', 'Cheetah', 'Tiger', 'Horse'],
    1,
  ),

  // 6
  Trivia(
    'Which superhero is known as the Dark Knight?',
    ['Superman', 'Iron Man', 'Batman', 'Spider-Man'],
    2,
  ),

  // 7
  Trivia(
    'How many sides does a hexagon have?',
    ['Five', 'Six', 'Seven', 'Eight'],
    1,
  ),

  // 8
  Trivia(
    'Which fruit has visible seed-like structures on its outside?',
    ['Apple', 'Watermelon', 'Strawberry', 'Orange'],
    2,
  ),

  // 9
  Trivia(
    'Which country is shaped like a boot?',
    ['Portugal', 'Greece', 'Italy', 'Spain'],
    2,
  ),

  // 10
  Trivia(
    'What is the smallest prime number?',
    ['One', 'Two', 'Three', 'Five'],
    1,
  ),

  // 11
  Trivia(
    'Which animal produces cube-shaped poop?',
    ['Panda', 'Wombat', 'Koala', 'Kangaroo'],
    1,
  ),

  // 12
  Trivia(
    'Which animal can sleep while standing?',
    ['Horse', 'Crocodile', 'Dolphin', 'Gorilla'],
    0,
  ),

  // 13
  Trivia(
    'What was bubble wrap originally invented for?',
    ['Packaging', 'Wallpaper', 'Clothing', 'Toys'],
    1,
  ),

  // 14
  Trivia(
    'Which animal has fingerprints remarkably similar to humans?',
    ['Cat', 'Panda', 'Koala', 'Elephant'],
    2,
  ),

  // 15
  Trivia(
    'What happens to an astronaut’s height in space?',
    ['Decreases', 'Increases', 'Stays the same', 'Doubles'],
    1,
  ),

  // 16
  Trivia(
    'Which insect can taste food with its feet?',
    ['Grasshopper', 'Beetle', 'Butterfly', 'Dragonfly'],
    2,
  ),

  // 17
  Trivia(
    'Which of these existed before dinosaurs?',
    ['Grass', 'Humans', 'Chickens', 'Sharks'],
    3,
  ),

  // 18
  Trivia(
    'What color is a polar bear’s skin?',
    ['White', 'Pink', 'Black', 'Gray'],
    2,
  ),

  // 19
  Trivia(
    'Which animal cannot stick its tongue out?',
    ['Lion', 'Crocodile', 'Dog', 'Giraffe'],
    1,
  ),

  // 20
  Trivia(
    'What was the first toy advertised on television in the US?',
    ['Barbie', 'LEGO', 'Mr. Potato Head', 'Teddy bear'],
    2,
  ),

  // 21
  Trivia(
    'Which animal cannot jump?',
    ['Kangaroo', 'Elephant', 'Rabbit', 'Zebra'],
    1,
  ),

  // 22
  Trivia(
    'Which popular drink was originally sold as a medicinal tonic?',
    ['Sprite', 'Coca-Cola', 'Fanta', '7 Up'],
    1,
  ),

  // 23
  Trivia(
    'Which planet is less dense than water?',
    ['Mars', 'Jupiter', 'Saturn', 'Neptune'],
    2,
  ),

  // 24
  Trivia(
    'Which animal has blue blood?',
    ['Shark', 'Octopus', 'Whale', 'Penguin'],
    1,
  ),

  // 25
  Trivia(
    'Which country has a national flag that is not rectangular?',
    ['Japan', 'India', 'Nepal', 'China'],
    2,
  ),

  // 26
  Trivia(
    'What is the fear of spiders called?',
    ['Claustrophobia', 'Arachnophobia', 'Acrophobia', 'Hydrophobia'],
    1,
  ),

  // 27
  Trivia(
    'Which animal has demonstrated self-recognition in a mirror?',
    ['Chicken', 'Dolphin', 'Sheep', 'Rabbit'],
    1,
  ),

  // 28
  Trivia(
    'Which of these is actually a fruit, despite being treated as a vegetable?',
    ['Potato', 'Carrot', 'Cucumber', 'Onion'],
    2,
  ),

  // 29
  Trivia(
    'Which fruit floats in water because about 25% of its volume is air?',
    ['Mango', 'Apple', 'Grape', 'Peach'],
    1,
  ),

  // 30
  Trivia(
    'Which body part contains the smallest bone?',
    ['Nose', 'Finger', 'Foot', 'Ear'],
    3,
  ),

  // 31
  Trivia(
    'Which country gave the Statue of Liberty to the United States?',
    ['Germany', 'Italy', 'France', 'Spain'],
    2,
  ),

  // 32
  Trivia(
    'What color are airplane black boxes usually?',
    ['Black', 'White', 'Yellow', 'Orange'],
    3,
  ),

  // 33
  Trivia(
    'Which country is credited with inventing paper?',
    ['Egypt', 'China', 'Italy', 'Japan'],
    1,
  ),

  // 34
  Trivia(
    'In which of these animals does the male give birth?',
    ['Dolphin', 'Seahorse', 'Shark', 'Jellyfish'],
    1,
  ),

  // 35
  Trivia(
    'Which famous video game character was originally called Jumpman?',
    ['Sonic', 'Mario', 'Pac-Man', 'Luigi'],
    1,
  ),

  // 36
  Trivia(
    'Which of these foods was eaten by Buzz Aldrin on the Moon during a private communion?',
    ['Pizza', 'Chocolate', 'Bread', 'Rice'],
    2,
  ),

  // 37
  Trivia(
    'What is a group of crows called?',
    ['Army', 'Gang', 'Murder', 'Pack'],
    2,
  ),

  // 38
  Trivia(
    'Which bird can fly backward?',
    ['Eagle', 'Hummingbird', 'Owl', 'Pigeon'],
    1,
  ),

  // 39
  Trivia(
    'Which popular snack was enjoyed by the Aztecs long before modern cinemas existed?',
    ['Nachos', 'Potato chips', 'Popcorn', 'Pretzels'],
    2,
  ),

  // 40
  Trivia(
    'What unique feature can be used to identify individual zebras?',
    ['Nose prints', 'Paw prints', 'Ear shapes', 'Stripe patterns'],
    3,
  ),

  // 41
  Trivia(
    'Which company originally started by selling playing cards?',
    ['Sony', 'Samsung', 'Apple', 'Nintendo'],
    3,
  ),

  // 42
  Trivia(
    'Which everyday appliance was inspired by chocolate melting near radar equipment?',
    ['Refrigerator', 'Toaster', 'Microwave oven', 'Electric kettle'],
    2,
  ),

  // 43
  Trivia(
    'Which country has the most ancient pyramids?',
    ['Egypt', 'Mexico', 'Sudan', 'Iraq'],
    2,
  ),

  // 44
  Trivia(
    'Which animal can extend its tongue farther than its body length?',
    ['Lion', 'Chameleon', 'Elephant', 'Horse'],
    1,
  ),

  // 45
  Trivia(
    'What was the first animal to orbit Earth?',
    ['Monkey', 'Cat', 'Dog', 'Mouse'],
    2,
  ),

  // 46
  Trivia(
    'Which animal is featured in the Lamborghini logo?',
    ['Horse', 'Lion', 'Bull', 'Eagle'],
    2,
  ),

  // 47
  Trivia(
    'What happens to the Eiffel Tower during hot weather?',
    ['Shrinks', 'Grows taller', 'Changes color', 'Nothing'],
    1,
  ),

  // 48
  Trivia(
    'Which animal can survive being partially frozen during winter?',
    ['Rabbit', 'Wood frog', 'Penguin', 'Polar bear'],
    1,
  ),

  // 49
  Trivia(
    'Which company’s origins are linked to manufacturing automatic weaving looms?',
    ['Apple', 'Toyota', 'Nokia', 'Sony'],
    1,
  ),

  // 50
  Trivia(
    'Which animal has rectangular pupils?',
    ['Lion', 'Wolf', 'Goat', 'Panda'],
    2,
  ),
];