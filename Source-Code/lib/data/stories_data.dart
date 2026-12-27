import '../models/lesson.dart';

const List<StoryItem> allStories = [
  StoryItem(
    id: 'blue-sketchbook',
    day: 1,
    title: 'The Lost Blue Sketchbook',
    level: DifficultyLevel.beginner,
    duration: '1 min',
    summary: 'A student forgets her sketchbook at a café on a rainy evening.',
    text:
        "On a cool Saturday evening, a college student named Meera drew the sunset at Hilltop Park in her blue sketchbook. "
        "Later, she stopped at Maple Street Cafe for hot chocolate and accidentally left the notebook on the wooden bench. "
        "When she reached home, her heart sank and she rushed back through the rain. "
        "Tara, the cheerful waitress, told her a regular customer had taken it to keep it dry at his shop, Riverview Books. "
        "Just before closing at eight o'clock, kind Mr. Das handed back the dry sketchbook. "
        "He had recognized his own bookshop window on the last page! "
        "The next morning, Meera brought him a framed drawing as a thank-you gift.",
    vocab: [
      VocabItem(
        word: 'sketchbook',
        meaning: 'A notebook with blank pages used for drawing.',
        example: 'Meera carried her blue sketchbook to the park.',
      ),
      VocabItem(
        word: 'rushed',
        meaning: 'Moved or went somewhere very quickly.',
        example: 'She rushed back to the cafe when it started raining.',
      ),
      VocabItem(
        word: 'relieved',
        meaning: 'Happy and calm after worrying about something.',
        example: 'Meera felt relieved when Mr. Das returned her drawings.',
      ),
      VocabItem(
        word: 'framed',
        meaning: 'Put inside a border to display nicely.',
        example: 'She gave him a framed sketch of his bookshop.',
      ),
    ],
    questions: [
      QuizQuestion(
        question: 'Where did Meera leave her blue sketchbook?',
        options: ['Hilltop Park', 'Maple Street Cafe', 'Her library', 'On the bus'],
        correctIndex: 1,
        explanation: 'She left it on the wooden bench at Maple Street Cafe.',
      ),
      QuizQuestion(
        question: 'How did Mr. Das know the sketchbook belonged nearby?',
        options: ['Phone number inside', 'Tara called him', 'Drawing of his shop window on last page', 'He saw her drop it'],
        correctIndex: 2,
        explanation: 'He recognized his own bookshop window drawn on the last page.',
      ),
      QuizQuestion(
        question: 'What did Meera bring him the next morning?',
        options: ['Hot chocolate', 'An umbrella', 'A framed drawing of his shop', 'Pencils'],
        correctIndex: 2,
        explanation: 'She brought a framed sketch as a thank-you gift.',
      ),
    ],
  ),
  StoryItem(
    id: 'gate-three',
    day: 2,
    title: 'The Puppy at Gate Three',
    level: DifficultyLevel.beginner,
    duration: '1 min',
    summary: 'Two siblings help reunite a tiny lost puppy with its owner.',
    text:
        "Every morning, Ravi and his sister Mina walked to school past Gate Three. "
        "One Tuesday, they heard a soft whimper coming from under a shady mango tree. "
        "There sat a tiny brown puppy wearing a shiny red collar with no address tag. "
        "Mina shared a little clean water from her bottle, while Ravi asked the friendly security guard if anyone had lost a dog. "
        "Ten minutes later, a worried woman hurried up calling the name Peanut. "
        "The puppy wagged its tail and jumped into her arms! She smiled gratefully and thanked the children.",
    vocab: [
      VocabItem(word: 'whimper', meaning: 'A soft, sad cry made by an animal or child.', example: 'They heard a soft whimper under the tree.'),
      VocabItem(word: 'collar', meaning: 'A strap worn around a pet’s neck.', example: 'The puppy wore a shiny red collar.'),
      VocabItem(word: 'worried', meaning: 'Feeling nervous that something bad happened.', example: 'A worried woman hurried toward the gate.'),
      VocabItem(word: 'gratefully', meaning: 'In a thankful and appreciative way.', example: 'She smiled gratefully at both children.'),
    ],
    questions: [
      QuizQuestion(
        question: 'Where did Ravi and Mina find the puppy?',
        options: ['Inside class', 'Under a mango tree near Gate Three', 'At the bus stand', 'Behind their home'],
        correctIndex: 1,
        explanation: 'The puppy sat under a shady mango tree near Gate Three.',
      ),
      QuizQuestion(
        question: 'What was the puppy’s name?',
        options: ['Bruno', 'Peanut', 'Coco', 'Sunny'],
        correctIndex: 1,
        explanation: 'The woman called out the name Peanut.',
      ),
      QuizQuestion(
        question: 'What did Mina share with the puppy?',
        options: ['A sandwich', 'Her umbrella', 'Clean water from her bottle', 'A ribbon'],
        correctIndex: 2,
        explanation: 'Mina shared clean water from her bottle.',
      ),
    ],
  ),
  StoryItem(
    id: 'secret-recipe',
    day: 3,
    title: 'Grandmother’s Secret Recipe',
    level: DifficultyLevel.intermediate,
    duration: '1 min',
    summary: 'A teenager learns that great cooking requires patience.',
    text:
        "On Sunday afternoon, Kabir asked his grandmother how her lentil soup always tasted better than everyone else’s. "
        "She chuckled and tied an apron around his waist. "
        "First, she told him to rinse the yellow lentils three times and soak them for twenty minutes. "
        "While they simmered gently with turmeric, garlic, and fresh ginger, Kabir grew impatient and asked if they could turn up the heat. "
        "His grandmother shook her head. Good flavor takes patience, Kabir, she said warmly. "
        "Finally, she added a spoonful of warm butter and a squeeze of fresh lemon.",
    vocab: [
      VocabItem(word: 'chuckled', meaning: 'Laughed softly and gently.', example: 'His grandmother chuckled when he asked her secret.'),
      VocabItem(word: 'rinse', meaning: 'Wash lightly with clean water.', example: 'She asked him to rinse the lentils three times.'),
      VocabItem(word: 'simmered', meaning: 'Cooked slowly just below boiling.', example: 'The soup simmered gently with ginger.'),
      VocabItem(word: 'patience', meaning: 'Staying calm while waiting.', example: 'Good flavor takes patience, not high heat.'),
    ],
    questions: [
      QuizQuestion(
        question: 'How long did Kabir soak the yellow lentils?',
        options: ['5 minutes', '10 minutes', '20 minutes', '60 minutes'],
        correctIndex: 2,
        explanation: 'She told him to soak them for twenty minutes.',
      ),
      QuizQuestion(
        question: 'What did Kabir impatiently ask to do?',
        options: ['Add extra salt', 'Turn up the heat', 'Serve cold', 'Order pizza'],
        correctIndex: 1,
        explanation: 'He asked if they could turn up the heat.',
      ),
      QuizQuestion(
        question: 'What was added at the very end?',
        options: ['Cold milk', 'Warm butter and fresh lemon', 'Black olives', 'Soy sauce'],
        correctIndex: 1,
        explanation: 'A spoonful of warm butter and a squeeze of fresh lemon.',
      ),
    ],
  ),
  StoryItem(
    id: 'broken-bicycle',
    day: 4,
    title: 'The Borrowed Bicycle',
    level: DifficultyLevel.intermediate,
    duration: '1 min',
    summary: 'Honesty turns an uncomfortable mistake into a stronger friendship.',
    text:
        "Arjun borrowed his friend Sameer’s green bicycle to ride to the bookstore on Friday evening. "
        "On the way back, a stray cat suddenly dashed across the lane. Arjun braked sharply, slipped on some loose gravel, and bent the front mudguard. "
        "For a moment, he thought about hiding the damage. Instead, he rode straight to Sameer’s house, explained honestly, and offered to pay for the repair from his pocket money. "
        "Sameer smiled. Accidents happen, Arjun. I am just glad you are okay—and even happier that you told me the truth.",
    vocab: [
      VocabItem(word: 'dashed', meaning: 'Ran or moved very fast suddenly.', example: 'A stray cat dashed across the lane.'),
      VocabItem(word: 'gravel', meaning: 'Small loose stones on a path.', example: 'The bike slipped on loose gravel.'),
      VocabItem(word: 'damage', meaning: 'Harm or a broken part on an object.', example: 'He chose not to hide the damage.'),
      VocabItem(word: 'honestly', meaning: 'Truthfully without hiding facts.', example: 'He explained honestly what happened.'),
    ],
    questions: [
      QuizQuestion(
        question: 'Why did Arjun brake sharply?',
        options: ['Red light', 'A stray cat dashed across the lane', 'Phone rang', 'Rain started'],
        correctIndex: 1,
        explanation: 'A stray cat suddenly dashed across the lane.',
      ),
      QuizQuestion(
        question: 'Which part of the bicycle was bent?',
        options: ['Back wheel', 'Seat', 'Front mudguard', 'Bell'],
        correctIndex: 2,
        explanation: 'He bent the front mudguard.',
      ),
      QuizQuestion(
        question: 'How did Sameer react?',
        options: ['Shouted angrily', 'Ignored him', 'Appreciated Arjun’s honesty', 'Asked for a new bike'],
        correctIndex: 2,
        explanation: 'Sameer was glad he was safe and told the truth.',
      ),
    ],
  ),
  StoryItem(
    id: 'old-lighthouse',
    day: 5,
    title: 'Lantern at the Old Lighthouse',
    level: DifficultyLevel.advanced,
    duration: '1.5 min',
    summary: 'Calm thinking during a coastal storm guides a fishing boat home.',
    text:
        "During a fierce October storm along the coast, twenty-year-old Nora helped her uncle inspect the old white lighthouse above the harbor. "
        "At nine-thirty that evening, howling winds knocked out the town’s electricity, and the main beacon went dark. "
        "Offshore, a small fishing boat was still trying to find the narrow harbor entrance through heavy mist. "
        "Without panicking, Nora remembered the backup generator tucked inside the basement. "
        "Working by flashlight, she switched on the spare battery bank and flipped the emergency lever. "
        "Within two minutes, a bright golden beam swept safely across the black waves, guiding the boat home.",
    vocab: [
      VocabItem(word: 'fierce', meaning: 'Very strong or intense.', example: 'A fierce October storm swept the coast.'),
      VocabItem(word: 'beacon', meaning: 'A bright guiding light or signal.', example: 'The main beacon suddenly went dark.'),
      VocabItem(word: 'backup generator', meaning: 'A spare machine that makes electricity.', example: 'She turned on the backup generator.'),
      VocabItem(word: 'swept', meaning: 'Moved steadily across a wide area.', example: 'A golden beam swept across the waves.'),
    ],
    questions: [
      QuizQuestion(
        question: 'What caused the main beacon to go dark?',
        options: ['Broken glass', 'Winds knocked out town electricity', 'Wrong switch', 'Thick birds'],
        correctIndex: 1,
        explanation: 'Howling winds knocked out the town’s electricity at nine-thirty.',
      ),
      QuizQuestion(
        question: 'Who needed the light to find the harbor?',
        options: ['A cruise ship', 'A small fishing boat', 'A helicopter', 'A train'],
        correctIndex: 1,
        explanation: 'A small fishing boat was searching for the narrow entrance.',
      ),
      QuizQuestion(
        question: 'How fast did Nora restore the beam?',
        options: ['Within two minutes', 'Fifteen minutes', 'Half an hour', 'One hour'],
        correctIndex: 0,
        explanation: 'Within two minutes, the bright golden beam shone again.',
      ),
    ],
  ),
];
