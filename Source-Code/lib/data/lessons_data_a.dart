import '../models/lesson.dart';

const List<Lesson> lessonsPartA = [
  Lesson(
    id: 'daily-conversation',
    title: 'Catching Up After Class',
    category: 'Daily Conversation',
    level: DifficultyLevel.beginner,
    duration: '1 min',
    icon: '💬',
    summary: 'Two friends chat about daily routines, studies, hobbies, and weekend plans.',
    script:
        "Maya: Hey Rohan! How is your day going? "
        "Rohan: Pretty busy. I woke up at six-thirty, went for a quick jog in the park, and rushed to my morning lecture. What about you? "
        "Maya: I slept in a little because my first class was canceled. I finally made a proper breakfast. "
        "Rohan: Lucky you! Did you finish your slides for our computer science project? "
        "Maya: Almost. How about we practice together tomorrow afternoon at four o'clock at the library? "
        "Rohan: That would be awesome. To unwind after studying, I play guitar and listen to history podcasts. Last Sunday I cooked vegetable pasta and it turned out really good! "
        "Maya: Nice! My main hobby is photography. "
        "Rohan: I love your photos—the street market sunset one is my favorite! "
        "Maya: Thanks! We are visiting the botanical garden on Saturday morning around nine. I will text you the meeting spot tonight.",
    vocab: [
      VocabItem(word: 'slept in', meaning: 'Woke up later than usual.'),
      VocabItem(word: 'unwind', meaning: 'Relax after studying or working.'),
      VocabItem(word: 'turned out good', meaning: 'Ended up having a nice result.'),
    ],
    questions: [
      QuizQuestion(
        question: 'Why did Maya sleep in today?',
        options: ['She felt sick', 'Her first class was canceled', 'She went jogging', 'She stayed up cooking'],
        correctIndex: 1,
        explanation: 'Maya says her first class was canceled, so she slept in.',
      ),
      QuizQuestion(
        question: 'When and where will they practice their presentation?',
        options: ['Tonight at the park', 'Tomorrow at 4:00 PM at the library', 'Saturday at 9:00 AM', 'Friday at the cafe'],
        correctIndex: 1,
        explanation: 'They agreed to practice tomorrow at four o’clock at the library.',
      ),
      QuizQuestion(
        question: 'Which photo of Maya’s is Rohan’s favorite?',
        options: ['The park photo', 'The street market photo', 'The library photo', 'The garden photo'],
        correctIndex: 1,
        explanation: 'Rohan praises her street market sunset photo as his favorite.',
      ),
    ],
  ),
  Lesson(
    id: 'self-introduction',
    title: 'Introducing Myself',
    category: 'Self-Introduction',
    level: DifficultyLevel.beginner,
    duration: '1 min',
    icon: '👋',
    summary: 'Sharing name, age, education, workplace, and future goals confidently.',
    script:
        "Good morning, everyone. Thank you for giving me this opportunity to introduce myself. "
        "My name is Ananya Verma, and I am twenty-two years old. I am originally from Pune, though I recently moved to Bengaluru for my career. "
        "I completed my Bachelor of Technology in Computer Science from Vishwakarma Institute of Technology, graduating with first-class honors. "
        "During college, I built a student project that helped local libraries manage book borrowing easily. "
        "Currently, I work as a Junior Software Developer at BrightPath Solutions. "
        "In my free time, I enjoy reading technology blogs and volunteering at weekend coding workshops. "
        "In the long term, I hope to become a Senior Mobile Architect and build accessible learning apps.",
    vocab: [
      VocabItem(word: 'originally from', meaning: 'Your hometown or where you grew up.'),
      VocabItem(word: 'currently', meaning: 'At the present time.'),
      VocabItem(word: 'accessible', meaning: 'Easy for everyone to reach and use.'),
    ],
    questions: [
      QuizQuestion(
        question: 'How old is Ananya Verma?',
        options: ['20', '21', '22', '24'],
        correctIndex: 2,
        explanation: 'She clearly introduces herself as twenty-two years old.',
      ),
      QuizQuestion(
        question: 'Where did she complete her degree?',
        options: ['BrightPath Solutions', 'Bengaluru University', 'Vishwakarma Institute of Technology', 'Pune High School'],
        correctIndex: 2,
        explanation: 'She graduated from Vishwakarma Institute of Technology.',
      ),
      QuizQuestion(
        question: 'What is her current job title?',
        options: ['Senior Mobile Architect', 'Junior Software Developer', 'Project Manager', 'Data Analyst'],
        correctIndex: 1,
        explanation: 'She currently works as a Junior Software Developer.',
      ),
    ],
  ),
  Lesson(
    id: 'restaurant',
    title: 'Ordering Dinner for Two',
    category: 'At the Restaurant',
    level: DifficultyLevel.beginner,
    duration: '1 min',
    icon: '🍽️',
    summary: 'Asking about the menu, ordering food and drinks, quantities, and prices.',
    script:
        "Waiter: Good evening! Welcome to Green Leaf Bistro. Can I answer any questions about our menu? "
        "Customer: Yes, what is popular on your starters menu? "
        "Waiter: Our Vegetable Spring Rolls are very popular at five dollars and fifty cents per plate. "
        "Customer: Great, let us get two plates of Vegetable Spring Rolls to share. For mains, one Grilled Chicken Pasta for fourteen dollars and one medium Margherita Pizza for twelve dollars and fifty cents. "
        "Waiter: Would you like any drinks? "
        "Customer: Two glasses of Fresh Mint Lemonade with less sugar at three dollars and fifty cents each, and one bottle of Sparkling Water for two dollars and fifty cents. "
        "Waiter: Let me confirm—your subtotal is forty-seven dollars before tax. Your food will be ready in fifteen minutes.",
    vocab: [
      VocabItem(word: 'starters', meaning: 'Small dishes served before the main meal.'),
      VocabItem(word: 'subtotal', meaning: 'The total price before tax or tip.'),
      VocabItem(word: 'to share', meaning: 'Ordered for more than one person to eat.'),
    ],
    questions: [
      QuizQuestion(
        question: 'How many plates of Vegetable Spring Rolls were ordered?',
        options: ['One', 'Two', 'Three', 'Four'],
        correctIndex: 1,
        explanation: 'The customer ordered two plates to share.',
      ),
      QuizQuestion(
        question: 'How did the customer customize the lemonade?',
        options: ['No ice', 'Extra mint', 'Less sugar', 'Warm water'],
        correctIndex: 2,
        explanation: 'The customer asked for less sugar in the lemonade.',
      ),
      QuizQuestion(
        question: 'What is the subtotal before tax?',
        options: ['\$37.50', '\$44.50', '\$47.00', '\$52.00'],
        correctIndex: 2,
        explanation: '\$11.00 + \$14.00 + \$12.50 + \$7.00 + \$2.50 = \$47.00.',
      ),
    ],
  ),
  Lesson(
    id: 'railway-station',
    title: 'Train Departure Update',
    category: 'At the Railway Station',
    level: DifficultyLevel.intermediate,
    duration: '1 min',
    icon: '🚆',
    summary: 'Understanding train numbers, platform changes, delays, and boarding times.',
    script:
        "May I have your attention, please? Passengers traveling on Train Number 12648, the Sunrise Express, bound for Hyderabad, are requested to note an important update. "
        "The train was originally scheduled to depart at 6:15 PM, but due to light track maintenance it is delayed by fifteen minutes and will now depart at 6:30 PM. "
        "Please note that it will depart from Platform Number 4 instead of Platform Number 2. "
        "The train will make scheduled stops at Nellore and Vijayawada before reaching Hyderabad. "
        "Unreserved coaches are at the rear, and boarding closes five minutes before departure at 6:25 PM.",
    vocab: [
      VocabItem(word: 'bound for', meaning: 'Traveling toward a destination.'),
      VocabItem(word: 'delayed by', meaning: 'Running late by a certain amount of time.'),
      VocabItem(word: 'at the rear', meaning: 'At the back end of the train.'),
    ],
    questions: [
      QuizQuestion(
        question: 'What is the train number of the Sunrise Express?',
        options: ['12468', '12648', '16248', '12684'],
        correctIndex: 1,
        explanation: 'The announcement states Train Number 12648.',
      ),
      QuizQuestion(
        question: 'Which platform will the train now depart from?',
        options: ['Platform 1', 'Platform 2', 'Platform 3', 'Platform 4'],
        correctIndex: 3,
        explanation: 'It changed from Platform 2 to Platform 4.',
      ),
      QuizQuestion(
        question: 'At what time does boarding close?',
        options: ['6:15 PM', '6:20 PM', '6:25 PM', '6:30 PM'],
        correctIndex: 2,
        explanation: 'Boarding closes five minutes before departure, at 6:25 PM.',
      ),
    ],
  ),
  Lesson(
    id: 'shopping',
    title: 'Shirts, Sizes & Discounts',
    category: 'Shopping Conversation',
    level: DifficultyLevel.intermediate,
    duration: '1 min',
    icon: '🛍️',
    summary: 'Asking about products, sizes, colors, discounts, and exchange policies.',
    script:
        "Shopkeeper: Hello! Looking for anything in particular? "
        "Customer: Yes, a casual cotton shirt. How much is the navy blue one? "
        "Shopkeeper: Regularly forty dollars, and twenty-five percent off for our weekend sale—so it comes to thirty dollars. Would you like a Medium? "
        "Customer: Yes, thank you! Also, how much is that denim jacket? "
        "Shopkeeper: Seventy dollars with no discount, and we only have Large and Extra Large left. "
        "Customer: I will skip the jacket and buy the navy blue Medium shirt plus the dark grey canvas backpack for thirty-five dollars. "
        "Shopkeeper: Great! Your total is sixty-five dollars. You can exchange any item within fourteen days with the receipt and tags attached.",
    vocab: [
      VocabItem(word: 'regular price', meaning: 'The normal price before a discount.'),
      VocabItem(word: 'in stock', meaning: 'Currently available to buy.'),
      VocabItem(word: 'exchange policy', meaning: 'Rules for swapping an item later.'),
    ],
    questions: [
      QuizQuestion(
        question: 'How much does the cotton shirt cost after the discount?',
        options: ['\$25.00', '\$30.00', '\$35.00', '\$40.00'],
        correctIndex: 1,
        explanation: '25% off \$40.00 saves \$10.00, making it \$30.00.',
      ),
      QuizQuestion(
        question: 'Why did the customer skip the denim jacket?',
        options: ['Wrong color', 'Not on sale and only Large/XL left', 'No pockets', 'Too cheap'],
        correctIndex: 1,
        explanation: 'Only Large and Extra Large were left, which were too big.',
      ),
      QuizQuestion(
        question: 'How many days do customers have to exchange items?',
        options: ['7 days', '10 days', '14 days', '30 days'],
        correctIndex: 2,
        explanation: 'Exchanges are allowed within fourteen days with receipt and tags.',
      ),
    ],
  ),
  Lesson(
    id: 'job-interview',
    title: 'Junior Data Analyst Interview',
    category: 'Job Interview',
    level: DifficultyLevel.advanced,
    duration: '1.5 min',
    icon: '💼',
    summary: 'Answering questions about education, skills, strengths, weaknesses, and goals.',
    script:
        "Interviewer: Could you tell me your name, education, and relevant skills? "
        "Candidate: My name is Arjun Mehta. I completed my Bachelor of Science in Mathematics from National College in Chennai, graduating with distinction. I work with Excel, SQL, and basic Python, and my final project analyzed monthly sales data for a local bookstore. "
        "Interviewer: What is your biggest strength and one weakness? "
        "Candidate: My biggest strength is attention to detail—I double-check numbers and formulas carefully. For a weakness, I used to feel nervous speaking to large groups, so I now volunteer to present short club updates and practice aloud beforehand. "
        "Interviewer: Where do you see yourself in five years? "
        "Candidate: As a Senior Data Analyst who mentors new team members. "
        "Interviewer: Thank you, Arjun. Our HR team will contact you by Friday.",
    vocab: [
      VocabItem(word: 'attention to detail', meaning: 'Checking small details carefully to avoid mistakes.'),
      VocabItem(word: 'mentor', meaning: 'Guide and teach less experienced colleagues.'),
      VocabItem(word: 'distinction', meaning: 'Graduating with very high academic grades.'),
    ],
    questions: [
      QuizQuestion(
        question: 'What was Arjun’s final-semester project about?',
        options: ['Building a game', 'Analyzing monthly sales data for a bookstore', 'Designing a logo', 'Teaching English'],
        correctIndex: 1,
        explanation: 'His project analyzed monthly sales data for a local bookstore.',
      ),
      QuizQuestion(
        question: 'How is Arjun working on his weakness?',
        options: ['Skipping meetings', 'Presenting short club updates and practicing aloud', 'Avoiding group work', 'Only sending emails'],
        correctIndex: 1,
        explanation: 'He volunteers to present short club updates and practices aloud.',
      ),
      QuizQuestion(
        question: 'When will HR contact Arjun?',
        options: ['Tomorrow', 'Wednesday', 'By Friday', 'Next month'],
        correctIndex: 2,
        explanation: 'The interviewer says HR will contact him by Friday.',
      ),
    ],
  ),
  Lesson(
    id: 'classroom',
    title: 'Science Class & Exam Info',
    category: 'Classroom Conversation',
    level: DifficultyLevel.beginner,
    duration: '1 min',
    icon: '🏫',
    summary: 'Following a teacher’s lesson, Q&A, pair activity, assignment, and test dates.',
    script:
        "Teacher: Good morning, class! Please turn to page twenty-four. Today’s lesson is about the water cycle: evaporation, condensation, precipitation, and collection. "
        "Aisha, what causes evaporation? "
        "Aisha: The heat from the sun turns liquid water into vapor. "
        "Teacher: Spot on! And Karthik, what is condensation? "
        "Karthik: Water vapor rises, cools down, and turns into tiny droplets to form clouds. "
        "Teacher: Excellent! Now spend ten minutes drawing a labeled diagram with your partner. "
        "Two reminders: upload a one-page PDF summary on human impact to the class portal by next Wednesday before five PM. Our Unit Test is next Friday covering Chapters 1 and 2, lasting forty-five minutes.",
    vocab: [
      VocabItem(word: 'spot on', meaning: 'Completely correct.'),
      VocabItem(word: 'labeled diagram', meaning: 'A drawing with names pointing to each part.'),
      VocabItem(word: 'upload', meaning: 'Send a file from your device to an online portal.'),
    ],
    questions: [
      QuizQuestion(
        question: 'What is the topic of today’s lesson?',
        options: ['Plant growth', 'The water cycle', 'Air travel', 'Nutrition'],
        correctIndex: 1,
        explanation: 'Mr. Verma explains the four stages of the water cycle.',
      ),
      QuizQuestion(
        question: 'What file format is required for the assignment?',
        options: ['Photo', 'Handwritten paper', 'PDF', 'Spreadsheet'],
        correctIndex: 2,
        explanation: 'He instructs students to type and save it as a PDF.',
      ),
      QuizQuestion(
        question: 'Which chapters are on next Friday’s Unit Test?',
        options: ['Chapter 1 only', 'Chapters 1 and 2', 'Chapters 2 and 3', 'Chapters 1 to 4'],
        correctIndex: 1,
        explanation: 'The Unit Test covers Chapters 1 and 2.',
      ),
    ],
  ),
  Lesson(
    id: 'telephone',
    title: 'Rescheduling an Appointment',
    category: 'Telephone Conversation',
    level: DifficultyLevel.intermediate,
    duration: '1 min',
    icon: '📞',
    summary: 'Calling a clinic to reschedule, asking questions, and confirming key details.',
    script:
        "Receptionist: Good morning, BrightSmile Dental Clinic, David speaking. "
        "Caller: Hi, this is Riya Kapoor. I need to reschedule my appointment with Dr. Sharma from Tuesday at 10:30 AM because of an urgent work meeting. "
        "Receptionist: I have Thursday at 2:00 PM or Friday at 11:00 AM open. "
        "Caller: Thursday at 2:00 PM works great. Should I bring anything? "
        "Receptionist: Yes, a photo ID and your previous X-ray report if you have it. Please arrive ten minutes early to update your form. There is free patient parking behind the building off Oak Street. I will text confirmation to your number ending in 4821.",
    vocab: [
      VocabItem(word: 'reschedule', meaning: 'Move an appointment to a new time or date.'),
      VocabItem(word: 'open slots', meaning: 'Available times on a schedule.'),
      VocabItem(word: 'confirmation text', meaning: 'An SMS message verifying your booking.'),
    ],
    questions: [
      QuizQuestion(
        question: 'Why did Riya call the dental clinic?',
        options: ['To cancel permanently', 'To reschedule her appointment', 'To ask prices', 'To speak to a nurse'],
        correctIndex: 1,
        explanation: 'She needed to reschedule because of an urgent work meeting.',
      ),
      QuizQuestion(
        question: 'Which new time slot did Riya choose?',
        options: ['Tuesday 10:30 AM', 'Thursday 2:00 PM', 'Friday 11:00 AM', 'Monday 9:00 AM'],
        correctIndex: 1,
        explanation: 'She picked Thursday at 2:00 PM with Dr. Sharma.',
      ),
      QuizQuestion(
        question: 'Where is free patient parking located?',
        options: ['Across the road', 'Behind the building off Oak Street', 'Next to the mall', 'No parking available'],
        correctIndex: 1,
        explanation: 'David directs her to free parking behind the building off Oak Street.',
      ),
    ],
  ),
  Lesson(
    id: 'directions',
    title: 'Finding the City Library',
    category: 'Asking for Directions',
    level: DifficultyLevel.beginner,
    duration: '1 min',
    icon: '🗺️',
    summary: 'Listening for roads, turns, nearby landmarks, and walking times.',
    script:
        "Sam: Excuse me, could you help me find the City Public Library? "
        "Neha: Of course! It is about a ten-minute walk. Start by walking straight down Main Street for two blocks, past the bakery on your right. "
        "When you reach the traffic lights, turn left onto Park Avenue. Keep walking past Greenfield Park on your left until you see a post office. "
        "Right after the post office, turn right onto Elm Road. The City Public Library is the large glass building on your left, across from a small coffee shop, with a blue sign out front. Bus 14 stops near the park, though walking is faster during rush hour.",
    vocab: [
      VocabItem(word: 'two blocks', meaning: 'Two street sections between intersections.'),
      VocabItem(word: 'across from', meaning: 'Directly on the opposite side of the road.'),
      VocabItem(word: 'rush hour', meaning: 'The busiest time of day for traffic.'),
    ],
    questions: [
      QuizQuestion(
        question: 'Which turn should Sam make at the traffic lights?',
        options: ['Left onto Park Avenue', 'Right onto Park Avenue', 'Left onto Elm Road', 'Go straight'],
        correctIndex: 0,
        explanation: 'Neha tells him to turn left onto Park Avenue at the traffic lights.',
      ),
      QuizQuestion(
        question: 'Which landmark comes right before turning onto Elm Road?',
        options: ['The bakery', 'The post office', 'The coffee shop', 'The bus stop'],
        correctIndex: 1,
        explanation: 'He turns right onto Elm Road right after the post office.',
      ),
      QuizQuestion(
        question: 'How long does it take to walk there?',
        options: ['5 minutes', '10 minutes', '20 minutes', '30 minutes'],
        correctIndex: 1,
        explanation: 'Neha says it is about a ten-minute walk.',
      ),
    ],
  ),
  Lesson(
    id: 'weather',
    title: 'Today & Tomorrow’s Forecast',
    category: 'Weather Report',
    level: DifficultyLevel.beginner,
    duration: '1 min',
    icon: '🌤️',
    summary: 'Identifying temperatures, wind speed, rain chances, and sky conditions.',
    script:
        "Good morning! Here is the weather update for Metro City. Currently, it is partly cloudy and twenty-four degrees Celsius, with a light breeze from the east at twelve kilometers per hour. "
        "By afternoon, skies will clear to bright sunshine, climbing to a high of thirty-one degrees around 3:00 PM, with winds picking up to eighteen kilometers per hour. Remember to drink water and wear sunscreen. "
        "After 7:00 PM, skies turn mostly cloudy with a sixty percent chance of light rain showers between 8:00 PM and 11:00 PM—so carry an umbrella tonight! Overnight low will be twenty-one degrees. "
        "Tomorrow brings clear, sunny skies, a cooler high of twenty-eight, low of nineteen, and gentle winds at ten kilometers per hour.",
    vocab: [
      VocabItem(word: 'light breeze', meaning: 'A soft, gentle wind.'),
      VocabItem(word: 'clear up', meaning: 'When clouds move away and sunshine appears.'),
      VocabItem(word: 'rain showers', meaning: 'Short periods of light to moderate rain.'),
    ],
    questions: [
      QuizQuestion(
        question: 'What is the current morning temperature?',
        options: ['19°C', '21°C', '24°C', '31°C'],
        correctIndex: 2,
        explanation: 'Current temperature this morning is 24°C.',
      ),
      QuizQuestion(
        question: 'When is there a 60% chance of rain showers?',
        options: ['8:00 AM–11:00 AM', 'Around 3:00 PM', '8:00 PM–11:00 PM', 'Tomorrow afternoon'],
        correctIndex: 2,
        explanation: 'Light rain showers are expected tonight between 8:00 PM and 11:00 PM.',
      ),
      QuizQuestion(
        question: 'What will tomorrow’s high temperature be?',
        options: ['24°C', '28°C', '31°C', '34°C'],
        correctIndex: 1,
        explanation: 'Tomorrow will be slightly cooler with a high of 28°C.',
      ),
    ],
  ),
  Lesson(
    id: 'story-listening-intro',
    title: 'The Lost Blue Sketchbook',
    category: 'Story Listening',
    level: DifficultyLevel.intermediate,
    duration: '1 min',
    icon: '📖',
    summary: 'Following characters, places, and beginning-middle-ending story events.',
    script:
        "On a cool Saturday evening, Meera sketched the orange sunset at Hilltop Park in her blue sketchbook. "
        "Later she stopped at Maple Street Cafe for hot chocolate and accidentally left the notebook on the wooden bench. "
        "When she realized it was missing back home, she rushed back through the rain. Tara, the cheerful waitress, told her a regular customer had taken it to keep it dry at his shop, Riverview Books. "
        "Meera reached Riverview Books at 7:50 PM, ten minutes before closing. Kind Mr. Das handed back the dry sketchbook—he had recognized his own bookshop window on the last page! "
        "The next morning, Meera gifted him a framed sketch, and he proudly hung it by the front door.",
    vocab: [
      VocabItem(word: 'her heart sank', meaning: 'She suddenly felt worried or disappointed.'),
      VocabItem(word: 'hold onto', meaning: 'Keep something safe for someone.'),
      VocabItem(word: 'relieved', meaning: 'Calm and happy after worrying.'),
    ],
    questions: [
      QuizQuestion(
        question: 'Where did Meera leave her blue sketchbook?',
        options: ['Hilltop Park', 'Maple Street Cafe', 'Riverview Books', 'On the bus'],
        correctIndex: 1,
        explanation: 'She left it on the wooden bench at Maple Street Cafe.',
      ),
      QuizQuestion(
        question: 'What time did Meera reach Riverview Books?',
        options: ['7:30 PM', '7:50 PM', '8:00 PM', '8:15 PM'],
        correctIndex: 1,
        explanation: 'She arrived at 7:50 PM, ten minutes before closing at 8:00 PM.',
      ),
      QuizQuestion(
        question: 'How did Mr. Das know the sketchbook belonged nearby?',
        options: ['A phone number was on it', 'He saw a drawing of his shop window', 'He watched her drop it', 'Tara texted him'],
        correctIndex: 1,
        explanation: 'Her drawing of his bookshop window was on the very last page.',
      ),
    ],
  ),
  Lesson(
    id: 'news-listening',
    title: 'Evening News Bulletin',
    category: 'News Listening',
    level: DifficultyLevel.advanced,
    duration: '1.5 min',
    icon: '📰',
    summary: 'Catching key people, places, dates, and scores across education, sports, and weather.',
    script:
        "Good evening, I am Rohan Kulkarni with the Evening News Update for Sunday, December 27. "
        "In Education: Greenfield University in Pune announced a new Digital Learning and Robotics Lab. Dean of Engineering Dr. Kavita Rao said it features forty new workstations and robotics kits. It opens to university students on Monday, January 4, and will offer free weekend workshops for high schoolers. "
        "In Sports: nineteen-year-old Vikram Singh won the National Youth Badminton Championship final in Bengaluru on Saturday, defeating Aravind Nair in straight sets, 21-17 and 21-18, qualifying for the Asian Youth Open in March. "
        "In Weather: coastal regions will see light to moderate rain Monday morning before clearing up by afternoon, with a high of 26 and low of 18 degrees. Fishermen are advised to stay close to shore due to gusty winds.",
    vocab: [
      VocabItem(word: 'hands-on training', meaning: 'Learning by practical doing.'),
      VocabItem(word: 'straight sets', meaning: 'Winning without losing a single set.'),
      VocabItem(word: 'gusty winds', meaning: 'Sudden, strong bursts of wind.'),
    ],
    questions: [
      QuizQuestion(
        question: 'When does the new robotics lab open to students?',
        options: ['December 27', 'January 4', 'March 1', 'Saturday evening'],
        correctIndex: 1,
        explanation: 'It officially opens on Monday, January 4.',
      ),
      QuizQuestion(
        question: 'Who did Vikram Singh defeat in the final?',
        options: ['Rohan Kulkarni', 'Aravind Nair', 'Kavita Rao', 'Ananya Verma'],
        correctIndex: 1,
        explanation: 'He defeated rival Aravind Nair 21-17 and 21-18.',
      ),
      QuizQuestion(
        question: 'Who was advised to stay close to shore?',
        options: ['Tourists', 'Local fishermen', 'Students', 'Runners'],
        correctIndex: 1,
        explanation: 'Gusty winds prompted an advisory for local fishermen.',
      ),
    ],
  ),
];
