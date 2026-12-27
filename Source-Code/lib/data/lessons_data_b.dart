import '../models/lesson.dart';
import 'lessons_data_a.dart';

const List<Lesson> lessonsPartB = [
  Lesson(
    id: 'hospital',
    title: 'Doctor’s Consultation',
    category: 'Hospital Conversation',
    level: DifficultyLevel.intermediate,
    duration: '1 min',
    icon: '🏥',
    summary: 'Understanding symptoms, medicine schedules, advice, and follow-up visits.',
    script:
        "Doctor: Good morning, I am Dr. Anita Sen. What brings you in today? "
        "Patient: My name is Kiran Patel. For three days I have had a sore throat, dry cough, and mild fever at night, with no chest pain or breathing trouble. "
        "Doctor: Are you allergic to any medicines? "
        "Patient: No known allergies. "
        "Doctor: It looks like a common viral throat infection. Take one fever tablet after dinner for three days if your fever goes up, and two teaspoons of cough syrup twice a day for five days. Drink warm water and clear soups, avoid cold drinks and oily food, and rest well. "
        "Please come back for a follow-up on Friday, January 1 at 11:00 AM in Room 204 on the second floor.",
    vocab: [
      VocabItem(word: 'sore throat', meaning: 'Pain or scratchiness inside the throat.'),
      VocabItem(word: 'prescribe', meaning: 'Officially recommend a medicine.'),
      VocabItem(word: 'follow-up', meaning: 'A return visit to check recovery.'),
    ],
    questions: [
      QuizQuestion(
        question: 'How long has Kiran had these symptoms?',
        options: ['One day', 'Two days', 'Three days', 'One week'],
        correctIndex: 2,
        explanation: 'Kiran has had them for the past three days.',
      ),
      QuizQuestion(
        question: 'What is the cough syrup dosage?',
        options: ['Once daily for 3 days', 'Two teaspoons twice daily for 5 days', 'One teaspoon at night', 'Only after breakfast'],
        correctIndex: 1,
        explanation: 'Two teaspoons twice a day (after breakfast and dinner) for five days.',
      ),
      QuizQuestion(
        question: 'Where is the follow-up appointment?',
        options: ['Room 104', 'Room 204, second floor', 'Pharmacy', 'Room 304'],
        correctIndex: 1,
        explanation: 'Friday, January 1 at 11:00 AM in Room 204 on the second floor.',
      ),
    ],
  ),
  Lesson(
    id: 'travel-announcement',
    title: 'Airport Flight Updates',
    category: 'Travel Announcement',
    level: DifficultyLevel.advanced,
    duration: '1.5 min',
    icon: '✈️',
    summary: 'Catching flight numbers, gate changes, delays, arrivals, and luggage belts.',
    script:
        "Good afternoon, ladies and gentlemen. Two important flight announcements. "
        "First, SkyLine Airways Flight SL 408 to Singapore is delayed by twenty-five minutes due to the late arrival of the incoming aircraft. Originally scheduled for 4:20 PM, it will now depart at 4:45 PM from Gate 19 in Terminal 2 instead of Gate 12. Boarding starts at 4:05 PM, beginning with families with young children, seniors, and passengers needing assistance. Arrival in Singapore is estimated at 11:15 PM local time. "
        "Second, AeroJet Flight AJ 215 from Dubai is on time, landing at 3:50 PM at Arrival Gate 6, with checked luggage at Baggage Claim Belt 3.",
    vocab: [
      VocabItem(word: 'gate change', meaning: 'When a flight boards from a different gate.'),
      VocabItem(word: 'on time', meaning: 'Departing or arriving exactly as scheduled.'),
      VocabItem(word: 'baggage claim belt', meaning: 'The conveyor track where luggage is collected.'),
    ],
    questions: [
      QuizQuestion(
        question: 'Why is Flight SL 408 delayed?',
        options: ['Heavy fog', 'Late arrival of incoming aircraft', 'Security line', 'Fueling delay'],
        correctIndex: 1,
        explanation: 'The incoming aircraft arrived late.',
      ),
      QuizQuestion(
        question: 'What is the new departure gate for Flight SL 408?',
        options: ['Gate 6', 'Gate 12', 'Gate 19', 'Belt 3'],
        correctIndex: 2,
        explanation: 'It moved from Gate 12 to Gate 19 in Terminal 2.',
      ),
      QuizQuestion(
        question: 'Where is checked luggage for Flight AJ 215?',
        options: ['Gate 6', 'Gate 19', 'Baggage Claim Belt 3', 'Terminal 2'],
        correctIndex: 2,
        explanation: 'Checked luggage is available at Baggage Claim Belt 3.',
      ),
    ],
  ),
  Lesson(
    id: 'motivational-speech',
    title: 'Small Steps, Big Future',
    category: 'Motivational Speech',
    level: DifficultyLevel.advanced,
    duration: '1.5 min',
    icon: '🌟',
    summary: 'Main ideas, personal stories, and advice on confidence, hard work, and goals.',
    script:
        "Good morning! I am Farah Ahmed. Many think success belongs only to the smartest people in the room—that is not true. Success grows from consistent hard work and curiosity. "
        "In my first year of college, I failed my very first programming test and almost gave up. A professor advised me: stop trying to be perfect overnight—practice one focused hour every day. "
        "Here are three suggestions: first, value education beyond exam marks and ask questions. Second, choose daily effort over last-minute rushing—even thirty focused minutes a day beats all-night cramming. Third, build confidence through small wins and never compare your beginning to someone else’s success. Remember, confidence grows from action.",
    vocab: [
      VocabItem(word: 'consistent', meaning: 'Doing something steadily over time.'),
      VocabItem(word: 'overnight', meaning: 'Happening suddenly or very quickly.'),
      VocabItem(word: 'small wins', meaning: 'Little successes that build confidence.'),
    ],
    questions: [
      QuizQuestion(
        question: 'What setback did Farah face in her first year?',
        options: ['Missed graduation', 'Failed her first programming test', 'Lost her notes', 'Switched schools'],
        correctIndex: 1,
        explanation: 'She failed her very first programming test.',
      ),
      QuizQuestion(
        question: 'What advice did her professor give her?',
        options: ['Quit programming', 'Practice one focused hour every day', 'Only study weekends', 'Memorize definitions'],
        correctIndex: 1,
        explanation: 'Her professor urged one focused hour of daily practice.',
      ),
      QuizQuestion(
        question: 'According to Farah, where does confidence grow from?',
        options: ['Luck', 'Action and small wins', 'Comparing yourself to others', 'Avoiding mistakes'],
        correctIndex: 1,
        explanation: 'She states confidence does not come before action—it grows from action.',
      ),
    ],
  ),
  Lesson(
    id: 'time-management',
    title: 'Planning a Better Routine',
    category: 'Time Management',
    level: DifficultyLevel.intermediate,
    duration: '1 min',
    icon: '⏰',
    summary: 'Two classmates share study blocks, breaks, timetables, and assignment tips.',
    script:
        "Nisha: How do you finish all your assignments on time and still look relaxed? "
        "Rahul: By following a simple daily timetable! I have classes from 9:00 AM to 1:00 PM and take short neat notes right in class. "
        "From 1:00 to 2:30 PM I eat lunch and rest completely. Then I write a top-three to-do list starting with the most urgent assignment. "
        "I use the 45-minute rule: study for forty-five minutes with my phone on silent in another room, then take a ten-minute break to stretch or walk. "
        "I keep 4:00 to 6:00 PM strictly for assignments so everything finishes before dinner. Each night I spend ten minutes planning tomorrow and sleep by 10:30 PM.",
    vocab: [
      VocabItem(word: 'daily timetable', meaning: 'A schedule assigning times for each task.'),
      VocabItem(word: 'urgent', meaning: 'Needing immediate attention.'),
      VocabItem(word: 'sticking to', meaning: 'Continuing to follow a plan.'),
    ],
    questions: [
      QuizQuestion(
        question: 'How long are Rahul’s study sessions and breaks?',
        options: ['30 min / 5 min', '45 min / 10 min', '60 min / 15 min', '2 hrs / 30 min'],
        correctIndex: 1,
        explanation: 'He studies for 45 minutes and takes a 10-minute break.',
      ),
      QuizQuestion(
        question: 'When does Rahul strictly finish assignments?',
        options: ['9:00 AM–1:00 PM', '1:00 PM–2:30 PM', '4:00 PM–6:00 PM', 'After 10:30 PM'],
        correctIndex: 2,
        explanation: 'He keeps 4:00 PM to 6:00 PM strictly for assignments before dinner.',
      ),
      QuizQuestion(
        question: 'Where does Rahul put his phone while studying?',
        options: ['On his desk', 'On silent in another room', 'Under his pillow', 'In his pocket'],
        correctIndex: 1,
        explanation: 'He puts it on silent in another room to prevent distractions.',
      ),
    ],
  ),
  Lesson(
    id: 'healthy-lifestyle',
    title: 'Building Healthy Habits',
    category: 'Healthy Lifestyle',
    level: DifficultyLevel.beginner,
    duration: '1 min',
    icon: '🥗',
    summary: 'Food, water, exercise, sleep, and everyday cleanliness habits.',
    script:
        "Vikram: Lately I feel tired every afternoon. How do you stay so energetic, Sneha? "
        "Sneha: Just five simple habits! First, never skip breakfast and eat home-cooked meals with vegetables instead of sugary snacks. "
        "Second, drink about eight glasses of water daily—carry a reusable water bottle everywhere. "
        "Third, move for thirty minutes, five days a week, like a brisk walk or yoga at home. "
        "Fourth, get seven to eight hours of sleep and turn off screens thirty minutes before bed. "
        "Finally, maintain cleanliness: wash hands before meals, brush twice a day, keep your desk tidy, and change bedsheets weekly. "
        "Vikram: I will start small today by carrying a water bottle and taking a thirty-minute walk!",
    vocab: [
      VocabItem(word: 'cut back on', meaning: 'Eat or do less of something unhealthy.'),
      VocabItem(word: 'brisk walk', meaning: 'Walking at a fast, energizing pace.'),
      VocabItem(word: 'personal hygiene', meaning: 'Habits that keep your body clean and healthy.'),
    ],
    questions: [
      QuizQuestion(
        question: 'How many glasses of water does Sneha drink daily?',
        options: ['Four', 'Six', 'Eight', 'Twelve'],
        correctIndex: 2,
        explanation: 'She aims for about eight glasses of water a day.',
      ),
      QuizQuestion(
        question: 'How often does Sneha exercise?',
        options: ['15 min, 3 days', '30 min, 5 days a week', '1 hour daily', 'Weekends only'],
        correctIndex: 1,
        explanation: 'She recommends 30 minutes of movement, five days a week.',
      ),
      QuizQuestion(
        question: 'How long before bed does she turn off screens?',
        options: ['10 minutes', '15 minutes', '30 minutes', '2 hours'],
        correctIndex: 2,
        explanation: 'She switches off all screens 30 minutes before bedtime.',
      ),
    ],
  ),
  Lesson(
    id: 'technology',
    title: 'Staying Connected Today',
    category: 'Technology & Communication',
    level: DifficultyLevel.advanced,
    duration: '1 min',
    icon: '💻',
    summary: 'How phones, computers, emails, social media, and video calls connect us.',
    script:
        "Dev: I just finished a video call with my cousin Kabir in Canada—seeing someone’s face makes long distances feel small! "
        "Anjali: Mobile phones let us send texts, voice notes, and photos instantly. But each tool has its own role. "
        "Dev: Exactly! For formal college and work messages—like attaching resumes or assignments—emails are best because they leave a clear written record. "
        "Computers let group members edit the same presentation together online. "
        "And social media helps share creative work and club events, like our photography club’s weekend walks. "
        "Anjali: I just make sure to use voice or video calls for important talks so nobody misunderstands text tone, and I mute notifications during dinners and study time.",
    vocab: [
      VocabItem(word: 'stay in touch', meaning: 'Keep communicating regularly.'),
      VocabItem(word: 'written record', meaning: 'Saved text you can review later.'),
      VocabItem(word: 'mute notifications', meaning: 'Temporarily silence alerts and pop-ups.'),
    ],
    questions: [
      QuizQuestion(
        question: 'Which tool is best for formal college and work messages?',
        options: ['Voice notes', 'Emails', 'Photo posts', 'Chat stickers'],
        correctIndex: 1,
        explanation: 'Emails are best for attaching documents and keeping written records.',
      ),
      QuizQuestion(
        question: 'Why does Anjali prefer calls for important talks?',
        options: ['Cheaper data', 'Nobody misunderstands the tone of a short text', 'Longer battery', 'No internet needed'],
        correctIndex: 1,
        explanation: 'Tone can be misunderstood in short text messages.',
      ),
      QuizQuestion(
        question: 'How does the photography club use social media?',
        options: ['Grading exams', 'Announcing weekend walks', 'Sending resumes', 'Replacing email'],
        correctIndex: 1,
        explanation: 'They announce weekend photography walks on social media.',
      ),
    ],
  ),
  Lesson(
    id: 'environment',
    title: 'Protecting Our Planet',
    category: 'Environmental Awareness',
    level: DifficultyLevel.advanced,
    duration: '1 min',
    icon: '🌱',
    summary: 'Five practical ways to plant trees, save water, cut plastic, and stop pollution.',
    script:
        "Good morning! Today is World Environment Day, June fifth. I am Suresh Menon from the Green Earth Club. "
        "Here are five ways we can all help protect the Earth: "
        "First, plant more trees—this weekend we are planting two hundred saplings along the riverbank road. "
        "Second, save water by turning off taps while brushing, fixing leaks, and reusing rainwater for plants. "
        "Third, keep surroundings clean and separate wet food waste from dry recyclable waste. "
        "Fourth, reduce single-use plastic by carrying cloth bags and reusable water bottles. "
        "Fifth, prevent pollution by walking, cycling, or taking public transport for short trips, and never burning dry leaves or plastic. "
        "Start one green habit today and invite one friend to join you!",
    vocab: [
      VocabItem(word: 'saplings', meaning: 'Young trees ready to be planted.'),
      VocabItem(word: 'single-use plastic', meaning: 'Plastic thrown away after one use.'),
      VocabItem(word: 'landfills', meaning: 'Large sites where garbage is buried.'),
    ],
    questions: [
      QuizQuestion(
        question: 'How many saplings is the club planting this weekend?',
        options: ['50', '100', '200', '500'],
        correctIndex: 2,
        explanation: 'The club plans to plant 200 saplings along the riverbank road.',
      ),
      QuizQuestion(
        question: 'How can people reduce plastic usage?',
        options: ['Burn plastic bags', 'Carry cloth bags and reusable bottles', 'Use double bags', 'Buy bottled water'],
        correctIndex: 1,
        explanation: 'Cloth shopping bags and reusable water bottles cut single-use plastic.',
      ),
      QuizQuestion(
        question: 'What special day is marked in the speech?',
        options: ['Earth Hour', 'World Environment Day (June 5)', 'Clean Air Day', 'Water Festival'],
        correctIndex: 1,
        explanation: 'The speech celebrates World Environment Day on June 5.',
      ),
    ],
  ),
  Lesson(
    id: 'college-life',
    title: 'Exams, Sports & Fest',
    category: 'College Life',
    level: DifficultyLevel.intermediate,
    duration: '1 min',
    icon: '🎓',
    summary: 'Two students chat about lectures, assignments, exams, sports, and Horizon Fest.',
    script:
        "Kavya: Did you attend Professor Rao’s Data Structures lecture this morning? "
        "Aditya: Yes! He moved fast, so I will review my notes tonight. "
        "Kavya: Isn’t your group database assignment due this Thursday? Let us meet at the computer lab after lunch tomorrow to check your diagrams. "
        "Aditya: That helps so much—mid-semester exams start Monday, January 11! "
        "Kavya: Zoya and I are starting a library study group next week. Are you still practicing basketball Monday, Wednesday, and Friday from 5:00 to 6:30 PM? "
        "Aditya: Yes, for next month’s inter-college tournament! "
        "Kavya: Cool! Horizon Fest is January 29 and 30—I am on stage decoration, and Zoya is performing with the music club band. Let us meet her at the canteen at 4:00 PM!",
    vocab: [
      VocabItem(word: 'mid-semester exams', meaning: 'Tests halfway through the term.'),
      VocabItem(word: 'count me in', meaning: 'I definitely want to join.'),
      VocabItem(word: 'campus canteen', meaning: 'The student cafeteria for snacks and meals.'),
    ],
    questions: [
      QuizQuestion(
        question: 'When do mid-semester exams start?',
        options: ['This Thursday', 'Monday, January 11', 'January 29', 'January 30'],
        correctIndex: 1,
        explanation: 'Mid-semester exams begin Monday, January 11.',
      ),
      QuizQuestion(
        question: 'What sport does Kavya play on Saturday mornings?',
        options: ['Basketball', 'Badminton', 'Football', 'Cricket'],
        correctIndex: 1,
        explanation: 'Kavya plays badminton (Aditya plays basketball).',
      ),
      QuizQuestion(
        question: 'What is Zoya’s role in Horizon Fest?',
        options: ['Stage decoration', 'Basketball captain', 'Music club band', 'Lab helper'],
        correctIndex: 2,
        explanation: 'Zoya is performing with the music club band.',
      ),
    ],
  ),
  Lesson(
    id: 'pronunciation',
    title: 'Word Stress & Minimal Pairs',
    category: 'English Pronunciation',
    level: DifficultyLevel.advanced,
    duration: '1 min',
    icon: '🗣️',
    summary: 'Practicing syllables, silent letters, stress shifts, and similar-sounding words.',
    script:
        "Welcome to your pronunciation drill. First, listen to word stress: im-POR-tant, com-PU-ter, de-CI-sion, and op-por-TU-ni-ty. "
        "Notice how stress changes meaning: a birthday PRE-sent is a noun, while to pre-SENT a talk is a verb. "
        "Next, silent letters you do not pronounce: listen has a silent T, Wednesday has a silent D, honest has a silent H, doubt has a silent B, and know has a silent K. "
        "Now minimal pairs: ship with a short I versus sheep with a long EE; live versus leave; right versus light; and very versus berry. "
        "Finally, intonation: Yes/No questions rise at the end—Are you ready? Statements and WH-questions fall at the end—Where is the library located?",
    vocab: [
      VocabItem(word: 'important', meaning: 'im-POR-tant (3 syllables, stress on 2nd).'),
      VocabItem(word: 'Wednesday', meaning: 'WENZ-day (silent letter D).'),
      VocabItem(word: 'decision', meaning: 'de-CI-sion (3 syllables, stress on 2nd).'),
    ],
    questions: [
      QuizQuestion(
        question: 'Which letter is silent in Wednesday?',
        options: ['W', 'N', 'D', 'S'],
        correctIndex: 2,
        explanation: 'Wednesday is pronounced WENZ-day, with a silent D.',
      ),
      QuizQuestion(
        question: 'Which stress pattern is used for the VERB “record”?',
        options: ['REC-ord', 're-CORD', 'Equal stress', 'RE-cor-ded'],
        correctIndex: 1,
        explanation: 'Two-syllable verbs stress the second syllable: re-CORD.',
      ),
      QuizQuestion(
        question: 'How does intonation move at the end of WH-questions?',
        options: ['Rises sharply', 'Falls downward', 'Stays flat', 'Whispers'],
        correctIndex: 1,
        explanation: 'Statements and WH-questions normally use falling intonation.',
      ),
    ],
  ),
  Lesson(
    id: 'emotions',
    title: 'Recognizing Tone & Feelings',
    category: 'Understanding Emotions',
    level: DifficultyLevel.advanced,
    duration: '1 min',
    icon: '😊',
    summary: 'Identifying happiness, sadness, excitement, anger, surprise, and disappointment.',
    script:
        "Listen carefully to how words and voice show emotions. "
        "Dialogue one: Honestly, it could not be better! My grandma finally came home from the hospital, and I feel so peaceful and grateful today. "
        "Dialogue two: No, I practiced for three weeks and missed the debate finals by just two points. Right now I feel really let down. "
        "Dialogue three: Guess what! We just got front-row tickets to the music festival! I literally cannot wait! "
        "Dialogue four: I stood in line for nearly two hours and nobody told me the form was rejected—that is completely unfair! "
        "Dialogue five: My best friend moved away yesterday, and today everything just feels empty and lonely. "
        "Dialogue six: Wait—what? You flew in secretly for my birthday? I had no idea! I am speechless!",
    vocab: [
      VocabItem(word: 'let down', meaning: 'Disappointed when hopes are not met.'),
      VocabItem(word: 'speechless', meaning: 'So surprised you cannot find words.'),
      VocabItem(word: 'grateful', meaning: 'Warmly thankful for something good.'),
    ],
    questions: [
      QuizQuestion(
        question: 'What emotion is expressed in Dialogue two?',
        options: ['Excitement', 'Disappointment', 'Anger', 'Surprise'],
        correctIndex: 1,
        explanation: 'Missing the finals by two points and feeling let down shows disappointment.',
      ),
      QuizQuestion(
        question: 'Which emotion fits Dialogue four (“completely unfair”)?',
        options: ['Happiness', 'Sadness', 'Anger', 'Surprise'],
        correctIndex: 2,
        explanation: 'Strong frustration over waiting two hours expresses anger.',
      ),
      QuizQuestion(
        question: 'Which voice clue usually signals sadness?',
        options: ['Loud and sharp', 'Soft, quiet, and slow', 'Fast and bright', 'Sudden gasp'],
        correctIndex: 1,
        explanation: 'Sadness typically sounds soft, quiet, and slow.',
      ),
    ],
  ),
  Lesson(
    id: 'instructions',
    title: 'Steps for Everyday Tasks',
    category: 'Following Instructions',
    level: DifficultyLevel.beginner,
    duration: '1 min',
    icon: '✅',
    summary: 'Following exact sequence words for cooking and submitting assignments.',
    script:
        "Task one—vegetable sandwich: First, wash one cucumber and one tomato, then slice them thinly. "
        "Next, spread one teaspoon of butter evenly on two slices of whole-wheat bread. "
        "Then arrange three cucumber slices and three tomato slices on the bottom slice, and sprinkle salt and pepper. "
        "Before closing, add one slice of cheese. Finally, cover with the top slice and cut diagonally in half. "
        "Task two—submitting homework: First, run a spell check on your essay. "
        "Next, save it as a PDF named YourName_RollNumber_Essay.pdf inside your Documents folder. "
        "Then log in to the Class Portal, attach the PDF under Week 4 Assignment, double-check the file name, and finally click Submit and take a screenshot.",
    vocab: [
      VocabItem(word: 'diagonally', meaning: 'From one corner to the opposite corner.'),
      VocabItem(word: 'evenly', meaning: 'Smoothly across the entire surface.'),
      VocabItem(word: 'for your records', meaning: 'Saved as proof for later.'),
    ],
    questions: [
      QuizQuestion(
        question: 'How many cucumber and tomato slices go on the sandwich?',
        options: ['Two each', 'Three each', 'Four each', 'Five each'],
        correctIndex: 1,
        explanation: 'Arrange three cucumber slices and three tomato slices.',
      ),
      QuizQuestion(
        question: 'Which folder should the essay PDF be saved in?',
        options: ['Desktop', 'Downloads', 'Documents', 'Music'],
        correctIndex: 2,
        explanation: 'Save it in the Documents folder so it is easy to find.',
      ),
      QuizQuestion(
        question: 'Under which portal section is the file uploaded?',
        options: ['Week 2 Quiz', 'Week 4 Assignment', 'Syllabus', 'Grades'],
        correctIndex: 1,
        explanation: 'Attach it under the Week 4 Assignment section.',
      ),
    ],
  ),
  Lesson(
    id: 'real-life',
    title: 'Everyday People & Places',
    category: 'Real-Life Communication',
    level: DifficultyLevel.intermediate,
    duration: '1 min',
    icon: '🌍',
    summary: 'Quick real-life exchanges with friends, family, teachers, and shop staff.',
    script:
        "One, friends: Omar needs his blue physics textbook back. Sara will drop it off at 6:00 PM after her bus reaches Park Gate, and text ten minutes before arriving. "
        "Two, family: Mom asks Diya to buy one liter of milk and a dozen eggs on her way home. Dinner is vegetable pulao and yogurt when Dad returns at 7:30 PM. "
        "Three, teacher: Nikhil lost two marks on Question 5—his answer was right, but he skipped the calculation steps. Ms. Joseph invites him during lunch tomorrow at 12:30 PM. "
        "Four, bakery: A customer picks up Order 208, a one-kilogram chocolate cake saying Happy Birthday Aarav, already paid online, and pays two dollars cash for ten candles.",
    vocab: [
      VocabItem(word: 'drop off', meaning: 'Deliver or leave something quickly.'),
      VocabItem(word: 'drop by', meaning: 'Make a short informal visit.'),
      VocabItem(word: 'show your steps', meaning: 'Write out how you solved a problem.'),
    ],
    questions: [
      QuizQuestion(
        question: 'Why did Nikhil lose two marks on Question 5?',
        options: ['Wrong answer', 'Late submission', 'Forgot calculation steps', 'Skipped question'],
        correctIndex: 2,
        explanation: 'His final answer was right, but he forgot to show calculation steps.',
      ),
      QuizQuestion(
        question: 'What items did Mom ask Diya to buy?',
        options: ['Bread and butter', 'Milk and a dozen eggs', 'Rice and yogurt', 'Fruit'],
        correctIndex: 1,
        explanation: 'Mom asked for one liter of milk and a dozen eggs.',
      ),
      QuizQuestion(
        question: 'What message is written on Bakery Order 208?',
        options: ['Happy Birthday Meenal', 'Happy Birthday Aarav', 'Best Wishes', 'Congrats'],
        correctIndex: 1,
        explanation: 'The 1 kg chocolate cake says Happy Birthday Aarav.',
      ),
    ],
  ),
];

final List<Lesson> allLessons = [...lessonsPartA, ...lessonsPartB];
