const LISTENLY_LESSONS = [
  {
    "id": "daily-conversation",
    "title": "Catching Up After Class",
    "category": "Daily Conversation",
    "level": "beginner",
    "duration": "1 min",
    "icon": "💬",
    "summary": "Two friends chat about daily routines, studies, hobbies, and weekend plans.",
    "script": "Maya: Hey Rohan! How is your day going? Rohan: Pretty busy. I woke up at six-thirty, went for a quick jog in the park, and rushed to my morning lecture. What about you? Maya: I slept in a little because my first class was canceled. I finally made a proper breakfast. Rohan: Lucky you! Did you finish your slides for our computer science project? Maya: Almost. How about we practice together tomorrow afternoon at four o'clock at the library? Rohan: That would be awesome. To unwind after studying, I play guitar and listen to history podcasts. Last Sunday I cooked vegetable pasta and it turned out really good! Maya: Nice! My main hobby is photography. Rohan: I love your photos—the street market sunset one is my favorite! Maya: Thanks! We are visiting the botanical garden on Saturday morning around nine. I will text you the meeting spot tonight.",
    "vocab": [
      {
        "word": "slept in",
        "meaning": "Woke up later than usual.",
        "example": ""
      },
      {
        "word": "unwind",
        "meaning": "Relax after studying or working.",
        "example": ""
      },
      {
        "word": "turned out good",
        "meaning": "Ended up having a nice result.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "Why did Maya sleep in today?",
        "options": [
          "She felt sick",
          "Her first class was canceled",
          "She went jogging",
          "She stayed up cooking"
        ],
        "correctIndex": 1,
        "explanation": "Maya says her first class was canceled, so she slept in."
      },
      {
        "question": "When and where will they practice their presentation?",
        "options": [
          "Tonight at the park",
          "Tomorrow at 4:00 PM at the library",
          "Saturday at 9:00 AM",
          "Friday at the cafe"
        ],
        "correctIndex": 1,
        "explanation": "They agreed to practice tomorrow at four o’clock at the library."
      },
      {
        "question": "Which photo of Maya’s is Rohan’s favorite?",
        "options": [
          "The park photo",
          "The street market photo",
          "The library photo",
          "The garden photo"
        ],
        "correctIndex": 1,
        "explanation": "Rohan praises her street market sunset photo as his favorite."
      }
    ]
  },
  {
    "id": "self-introduction",
    "title": "Introducing Myself",
    "category": "Self-Introduction",
    "level": "beginner",
    "duration": "1 min",
    "icon": "👋",
    "summary": "Sharing name, age, education, workplace, and future goals confidently.",
    "script": "Good morning, everyone. Thank you for giving me this opportunity to introduce myself. My name is Ananya Verma, and I am twenty-two years old. I am originally from Pune, though I recently moved to Bengaluru for my career. I completed my Bachelor of Technology in Computer Science from Vishwakarma Institute of Technology, graduating with first-class honors. During college, I built a student project that helped local libraries manage book borrowing easily. Currently, I work as a Junior Software Developer at BrightPath Solutions. In my free time, I enjoy reading technology blogs and volunteering at weekend coding workshops. In the long term, I hope to become a Senior Mobile Architect and build accessible learning apps.",
    "vocab": [
      {
        "word": "originally from",
        "meaning": "Your hometown or where you grew up.",
        "example": ""
      },
      {
        "word": "currently",
        "meaning": "At the present time.",
        "example": ""
      },
      {
        "word": "accessible",
        "meaning": "Easy for everyone to reach and use.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "How old is Ananya Verma?",
        "options": [
          "20",
          "21",
          "22",
          "24"
        ],
        "correctIndex": 2,
        "explanation": "She clearly introduces herself as twenty-two years old."
      },
      {
        "question": "Where did she complete her degree?",
        "options": [
          "BrightPath Solutions",
          "Bengaluru University",
          "Vishwakarma Institute of Technology",
          "Pune High School"
        ],
        "correctIndex": 2,
        "explanation": "She graduated from Vishwakarma Institute of Technology."
      },
      {
        "question": "What is her current job title?",
        "options": [
          "Senior Mobile Architect",
          "Junior Software Developer",
          "Project Manager",
          "Data Analyst"
        ],
        "correctIndex": 1,
        "explanation": "She currently works as a Junior Software Developer."
      }
    ]
  },
  {
    "id": "restaurant",
    "title": "Ordering Dinner for Two",
    "category": "At the Restaurant",
    "level": "beginner",
    "duration": "1 min",
    "icon": "🍽️",
    "summary": "Asking about the menu, ordering food and drinks, quantities, and prices.",
    "script": "Waiter: Good evening! Welcome to Green Leaf Bistro. Can I answer any questions about our menu? Customer: Yes, what is popular on your starters menu? Waiter: Our Vegetable Spring Rolls are very popular at five dollars and fifty cents per plate. Customer: Great, let us get two plates of Vegetable Spring Rolls to share. For mains, one Grilled Chicken Pasta for fourteen dollars and one medium Margherita Pizza for twelve dollars and fifty cents. Waiter: Would you like any drinks? Customer: Two glasses of Fresh Mint Lemonade with less sugar at three dollars and fifty cents each, and one bottle of Sparkling Water for two dollars and fifty cents. Waiter: Let me confirm—your subtotal is forty-seven dollars before tax. Your food will be ready in fifteen minutes.",
    "vocab": [
      {
        "word": "starters",
        "meaning": "Small dishes served before the main meal.",
        "example": ""
      },
      {
        "word": "subtotal",
        "meaning": "The total price before tax or tip.",
        "example": ""
      },
      {
        "word": "to share",
        "meaning": "Ordered for more than one person to eat.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "How many plates of Vegetable Spring Rolls were ordered?",
        "options": [
          "One",
          "Two",
          "Three",
          "Four"
        ],
        "correctIndex": 1,
        "explanation": "The customer ordered two plates to share."
      },
      {
        "question": "How did the customer customize the lemonade?",
        "options": [
          "No ice",
          "Extra mint",
          "Less sugar",
          "Warm water"
        ],
        "correctIndex": 2,
        "explanation": "The customer asked for less sugar in the lemonade."
      },
      {
        "question": "What is the subtotal before tax?",
        "options": [
          "$37.50",
          "$44.50",
          "$47.00",
          "$52.00"
        ],
        "correctIndex": 2,
        "explanation": "$11.00 + $14.00 + $12.50 + $7.00 + $2.50 = $47.00."
      }
    ]
  },
  {
    "id": "railway-station",
    "title": "Train Departure Update",
    "category": "At the Railway Station",
    "level": "intermediate",
    "duration": "1 min",
    "icon": "🚆",
    "summary": "Understanding train numbers, platform changes, delays, and boarding times.",
    "script": "May I have your attention, please? Passengers traveling on Train Number 12648, the Sunrise Express, bound for Hyderabad, are requested to note an important update. The train was originally scheduled to depart at 6:15 PM, but due to light track maintenance it is delayed by fifteen minutes and will now depart at 6:30 PM. Please note that it will depart from Platform Number 4 instead of Platform Number 2. The train will make scheduled stops at Nellore and Vijayawada before reaching Hyderabad. Unreserved coaches are at the rear, and boarding closes five minutes before departure at 6:25 PM.",
    "vocab": [
      {
        "word": "bound for",
        "meaning": "Traveling toward a destination.",
        "example": ""
      },
      {
        "word": "delayed by",
        "meaning": "Running late by a certain amount of time.",
        "example": ""
      },
      {
        "word": "at the rear",
        "meaning": "At the back end of the train.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "What is the train number of the Sunrise Express?",
        "options": [
          "12468",
          "12648",
          "16248",
          "12684"
        ],
        "correctIndex": 1,
        "explanation": "The announcement states Train Number 12648."
      },
      {
        "question": "Which platform will the train now depart from?",
        "options": [
          "Platform 1",
          "Platform 2",
          "Platform 3",
          "Platform 4"
        ],
        "correctIndex": 3,
        "explanation": "It changed from Platform 2 to Platform 4."
      },
      {
        "question": "At what time does boarding close?",
        "options": [
          "6:15 PM",
          "6:20 PM",
          "6:25 PM",
          "6:30 PM"
        ],
        "correctIndex": 2,
        "explanation": "Boarding closes five minutes before departure, at 6:25 PM."
      }
    ]
  },
  {
    "id": "shopping",
    "title": "Shirts, Sizes & Discounts",
    "category": "Shopping Conversation",
    "level": "intermediate",
    "duration": "1 min",
    "icon": "🛍️",
    "summary": "Asking about products, sizes, colors, discounts, and exchange policies.",
    "script": "Shopkeeper: Hello! Looking for anything in particular? Customer: Yes, a casual cotton shirt. How much is the navy blue one? Shopkeeper: Regularly forty dollars, and twenty-five percent off for our weekend sale—so it comes to thirty dollars. Would you like a Medium? Customer: Yes, thank you! Also, how much is that denim jacket? Shopkeeper: Seventy dollars with no discount, and we only have Large and Extra Large left. Customer: I will skip the jacket and buy the navy blue Medium shirt plus the dark grey canvas backpack for thirty-five dollars. Shopkeeper: Great! Your total is sixty-five dollars. You can exchange any item within fourteen days with the receipt and tags attached.",
    "vocab": [
      {
        "word": "regular price",
        "meaning": "The normal price before a discount.",
        "example": ""
      },
      {
        "word": "in stock",
        "meaning": "Currently available to buy.",
        "example": ""
      },
      {
        "word": "exchange policy",
        "meaning": "Rules for swapping an item later.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "How much does the cotton shirt cost after the discount?",
        "options": [
          "$25.00",
          "$30.00",
          "$35.00",
          "$40.00"
        ],
        "correctIndex": 1,
        "explanation": "25% off $40.00 saves $10.00, making it $30.00."
      },
      {
        "question": "Why did the customer skip the denim jacket?",
        "options": [
          "Wrong color",
          "Not on sale and only Large/XL left",
          "No pockets",
          "Too cheap"
        ],
        "correctIndex": 1,
        "explanation": "Only Large and Extra Large were left, which were too big."
      },
      {
        "question": "How many days do customers have to exchange items?",
        "options": [
          "7 days",
          "10 days",
          "14 days",
          "30 days"
        ],
        "correctIndex": 2,
        "explanation": "Exchanges are allowed within fourteen days with receipt and tags."
      }
    ]
  },
  {
    "id": "job-interview",
    "title": "Junior Data Analyst Interview",
    "category": "Job Interview",
    "level": "advanced",
    "duration": "1.5 min",
    "icon": "💼",
    "summary": "Answering questions about education, skills, strengths, weaknesses, and goals.",
    "script": "Interviewer: Could you tell me your name, education, and relevant skills? Candidate: My name is Arjun Mehta. I completed my Bachelor of Science in Mathematics from National College in Chennai, graduating with distinction. I work with Excel, SQL, and basic Python, and my final project analyzed monthly sales data for a local bookstore. Interviewer: What is your biggest strength and one weakness? Candidate: My biggest strength is attention to detail—I double-check numbers and formulas carefully. For a weakness, I used to feel nervous speaking to large groups, so I now volunteer to present short club updates and practice aloud beforehand. Interviewer: Where do you see yourself in five years? Candidate: As a Senior Data Analyst who mentors new team members. Interviewer: Thank you, Arjun. Our HR team will contact you by Friday.",
    "vocab": [
      {
        "word": "attention to detail",
        "meaning": "Checking small details carefully to avoid mistakes.",
        "example": ""
      },
      {
        "word": "mentor",
        "meaning": "Guide and teach less experienced colleagues.",
        "example": ""
      },
      {
        "word": "distinction",
        "meaning": "Graduating with very high academic grades.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "What was Arjun’s final-semester project about?",
        "options": [
          "Building a game",
          "Analyzing monthly sales data for a bookstore",
          "Designing a logo",
          "Teaching English"
        ],
        "correctIndex": 1,
        "explanation": "His project analyzed monthly sales data for a local bookstore."
      },
      {
        "question": "How is Arjun working on his weakness?",
        "options": [
          "Skipping meetings",
          "Presenting short club updates and practicing aloud",
          "Avoiding group work",
          "Only sending emails"
        ],
        "correctIndex": 1,
        "explanation": "He volunteers to present short club updates and practices aloud."
      },
      {
        "question": "When will HR contact Arjun?",
        "options": [
          "Tomorrow",
          "Wednesday",
          "By Friday",
          "Next month"
        ],
        "correctIndex": 2,
        "explanation": "The interviewer says HR will contact him by Friday."
      }
    ]
  },
  {
    "id": "classroom",
    "title": "Science Class & Exam Info",
    "category": "Classroom Conversation",
    "level": "beginner",
    "duration": "1 min",
    "icon": "🏫",
    "summary": "Following a teacher’s lesson, Q&A, pair activity, assignment, and test dates.",
    "script": "Teacher: Good morning, class! Please turn to page twenty-four. Today’s lesson is about the water cycle: evaporation, condensation, precipitation, and collection. Aisha, what causes evaporation? Aisha: The heat from the sun turns liquid water into vapor. Teacher: Spot on! And Karthik, what is condensation? Karthik: Water vapor rises, cools down, and turns into tiny droplets to form clouds. Teacher: Excellent! Now spend ten minutes drawing a labeled diagram with your partner. Two reminders: upload a one-page PDF summary on human impact to the class portal by next Wednesday before five PM. Our Unit Test is next Friday covering Chapters 1 and 2, lasting forty-five minutes.",
    "vocab": [
      {
        "word": "spot on",
        "meaning": "Completely correct.",
        "example": ""
      },
      {
        "word": "labeled diagram",
        "meaning": "A drawing with names pointing to each part.",
        "example": ""
      },
      {
        "word": "upload",
        "meaning": "Send a file from your device to an online portal.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "What is the topic of today’s lesson?",
        "options": [
          "Plant growth",
          "The water cycle",
          "Air travel",
          "Nutrition"
        ],
        "correctIndex": 1,
        "explanation": "Mr. Verma explains the four stages of the water cycle."
      },
      {
        "question": "What file format is required for the assignment?",
        "options": [
          "Photo",
          "Handwritten paper",
          "PDF",
          "Spreadsheet"
        ],
        "correctIndex": 2,
        "explanation": "He instructs students to type and save it as a PDF."
      },
      {
        "question": "Which chapters are on next Friday’s Unit Test?",
        "options": [
          "Chapter 1 only",
          "Chapters 1 and 2",
          "Chapters 2 and 3",
          "Chapters 1 to 4"
        ],
        "correctIndex": 1,
        "explanation": "The Unit Test covers Chapters 1 and 2."
      }
    ]
  },
  {
    "id": "telephone",
    "title": "Rescheduling an Appointment",
    "category": "Telephone Conversation",
    "level": "intermediate",
    "duration": "1 min",
    "icon": "📞",
    "summary": "Calling a clinic to reschedule, asking questions, and confirming key details.",
    "script": "Receptionist: Good morning, BrightSmile Dental Clinic, David speaking. Caller: Hi, this is Riya Kapoor. I need to reschedule my appointment with Dr. Sharma from Tuesday at 10:30 AM because of an urgent work meeting. Receptionist: I have Thursday at 2:00 PM or Friday at 11:00 AM open. Caller: Thursday at 2:00 PM works great. Should I bring anything? Receptionist: Yes, a photo ID and your previous X-ray report if you have it. Please arrive ten minutes early to update your form. There is free patient parking behind the building off Oak Street. I will text confirmation to your number ending in 4821.",
    "vocab": [
      {
        "word": "reschedule",
        "meaning": "Move an appointment to a new time or date.",
        "example": ""
      },
      {
        "word": "open slots",
        "meaning": "Available times on a schedule.",
        "example": ""
      },
      {
        "word": "confirmation text",
        "meaning": "An SMS message verifying your booking.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "Why did Riya call the dental clinic?",
        "options": [
          "To cancel permanently",
          "To reschedule her appointment",
          "To ask prices",
          "To speak to a nurse"
        ],
        "correctIndex": 1,
        "explanation": "She needed to reschedule because of an urgent work meeting."
      },
      {
        "question": "Which new time slot did Riya choose?",
        "options": [
          "Tuesday 10:30 AM",
          "Thursday 2:00 PM",
          "Friday 11:00 AM",
          "Monday 9:00 AM"
        ],
        "correctIndex": 1,
        "explanation": "She picked Thursday at 2:00 PM with Dr. Sharma."
      },
      {
        "question": "Where is free patient parking located?",
        "options": [
          "Across the road",
          "Behind the building off Oak Street",
          "Next to the mall",
          "No parking available"
        ],
        "correctIndex": 1,
        "explanation": "David directs her to free parking behind the building off Oak Street."
      }
    ]
  },
  {
    "id": "directions",
    "title": "Finding the City Library",
    "category": "Asking for Directions",
    "level": "beginner",
    "duration": "1 min",
    "icon": "🗺️",
    "summary": "Listening for roads, turns, nearby landmarks, and walking times.",
    "script": "Sam: Excuse me, could you help me find the City Public Library? Neha: Of course! It is about a ten-minute walk. Start by walking straight down Main Street for two blocks, past the bakery on your right. When you reach the traffic lights, turn left onto Park Avenue. Keep walking past Greenfield Park on your left until you see a post office. Right after the post office, turn right onto Elm Road. The City Public Library is the large glass building on your left, across from a small coffee shop, with a blue sign out front. Bus 14 stops near the park, though walking is faster during rush hour.",
    "vocab": [
      {
        "word": "two blocks",
        "meaning": "Two street sections between intersections.",
        "example": ""
      },
      {
        "word": "across from",
        "meaning": "Directly on the opposite side of the road.",
        "example": ""
      },
      {
        "word": "rush hour",
        "meaning": "The busiest time of day for traffic.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "Which turn should Sam make at the traffic lights?",
        "options": [
          "Left onto Park Avenue",
          "Right onto Park Avenue",
          "Left onto Elm Road",
          "Go straight"
        ],
        "correctIndex": 0,
        "explanation": "Neha tells him to turn left onto Park Avenue at the traffic lights."
      },
      {
        "question": "Which landmark comes right before turning onto Elm Road?",
        "options": [
          "The bakery",
          "The post office",
          "The coffee shop",
          "The bus stop"
        ],
        "correctIndex": 1,
        "explanation": "He turns right onto Elm Road right after the post office."
      },
      {
        "question": "How long does it take to walk there?",
        "options": [
          "5 minutes",
          "10 minutes",
          "20 minutes",
          "30 minutes"
        ],
        "correctIndex": 1,
        "explanation": "Neha says it is about a ten-minute walk."
      }
    ]
  },
  {
    "id": "weather",
    "title": "Today & Tomorrow’s Forecast",
    "category": "Weather Report",
    "level": "beginner",
    "duration": "1 min",
    "icon": "🌤️",
    "summary": "Identifying temperatures, wind speed, rain chances, and sky conditions.",
    "script": "Good morning! Here is the weather update for Metro City. Currently, it is partly cloudy and twenty-four degrees Celsius, with a light breeze from the east at twelve kilometers per hour. By afternoon, skies will clear to bright sunshine, climbing to a high of thirty-one degrees around 3:00 PM, with winds picking up to eighteen kilometers per hour. Remember to drink water and wear sunscreen. After 7:00 PM, skies turn mostly cloudy with a sixty percent chance of light rain showers between 8:00 PM and 11:00 PM—so carry an umbrella tonight! Overnight low will be twenty-one degrees. Tomorrow brings clear, sunny skies, a cooler high of twenty-eight, low of nineteen, and gentle winds at ten kilometers per hour.",
    "vocab": [
      {
        "word": "light breeze",
        "meaning": "A soft, gentle wind.",
        "example": ""
      },
      {
        "word": "clear up",
        "meaning": "When clouds move away and sunshine appears.",
        "example": ""
      },
      {
        "word": "rain showers",
        "meaning": "Short periods of light to moderate rain.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "What is the current morning temperature?",
        "options": [
          "19°C",
          "21°C",
          "24°C",
          "31°C"
        ],
        "correctIndex": 2,
        "explanation": "Current temperature this morning is 24°C."
      },
      {
        "question": "When is there a 60% chance of rain showers?",
        "options": [
          "8:00 AM–11:00 AM",
          "Around 3:00 PM",
          "8:00 PM–11:00 PM",
          "Tomorrow afternoon"
        ],
        "correctIndex": 2,
        "explanation": "Light rain showers are expected tonight between 8:00 PM and 11:00 PM."
      },
      {
        "question": "What will tomorrow’s high temperature be?",
        "options": [
          "24°C",
          "28°C",
          "31°C",
          "34°C"
        ],
        "correctIndex": 1,
        "explanation": "Tomorrow will be slightly cooler with a high of 28°C."
      }
    ]
  },
  {
    "id": "story-listening-intro",
    "title": "The Lost Blue Sketchbook",
    "category": "Story Listening",
    "level": "intermediate",
    "duration": "1 min",
    "icon": "📖",
    "summary": "Following characters, places, and beginning-middle-ending story events.",
    "script": "On a cool Saturday evening, Meera sketched the orange sunset at Hilltop Park in her blue sketchbook. Later she stopped at Maple Street Cafe for hot chocolate and accidentally left the notebook on the wooden bench. When she realized it was missing back home, she rushed back through the rain. Tara, the cheerful waitress, told her a regular customer had taken it to keep it dry at his shop, Riverview Books. Meera reached Riverview Books at 7:50 PM, ten minutes before closing. Kind Mr. Das handed back the dry sketchbook—he had recognized his own bookshop window on the last page! The next morning, Meera gifted him a framed sketch, and he proudly hung it by the front door.",
    "vocab": [
      {
        "word": "her heart sank",
        "meaning": "She suddenly felt worried or disappointed.",
        "example": ""
      },
      {
        "word": "hold onto",
        "meaning": "Keep something safe for someone.",
        "example": ""
      },
      {
        "word": "relieved",
        "meaning": "Calm and happy after worrying.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "Where did Meera leave her blue sketchbook?",
        "options": [
          "Hilltop Park",
          "Maple Street Cafe",
          "Riverview Books",
          "On the bus"
        ],
        "correctIndex": 1,
        "explanation": "She left it on the wooden bench at Maple Street Cafe."
      },
      {
        "question": "What time did Meera reach Riverview Books?",
        "options": [
          "7:30 PM",
          "7:50 PM",
          "8:00 PM",
          "8:15 PM"
        ],
        "correctIndex": 1,
        "explanation": "She arrived at 7:50 PM, ten minutes before closing at 8:00 PM."
      },
      {
        "question": "How did Mr. Das know the sketchbook belonged nearby?",
        "options": [
          "A phone number was on it",
          "He saw a drawing of his shop window",
          "He watched her drop it",
          "Tara texted him"
        ],
        "correctIndex": 1,
        "explanation": "Her drawing of his bookshop window was on the very last page."
      }
    ]
  },
  {
    "id": "news-listening",
    "title": "Evening News Bulletin",
    "category": "News Listening",
    "level": "advanced",
    "duration": "1.5 min",
    "icon": "📰",
    "summary": "Catching key people, places, dates, and scores across education, sports, and weather.",
    "script": "Good evening, I am Rohan Kulkarni with the Evening News Update for Sunday, December 27. In Education: Greenfield University in Pune announced a new Digital Learning and Robotics Lab. Dean of Engineering Dr. Kavita Rao said it features forty new workstations and robotics kits. It opens to university students on Monday, January 4, and will offer free weekend workshops for high schoolers. In Sports: nineteen-year-old Vikram Singh won the National Youth Badminton Championship final in Bengaluru on Saturday, defeating Aravind Nair in straight sets, 21-17 and 21-18, qualifying for the Asian Youth Open in March. In Weather: coastal regions will see light to moderate rain Monday morning before clearing up by afternoon, with a high of 26 and low of 18 degrees. Fishermen are advised to stay close to shore due to gusty winds.",
    "vocab": [
      {
        "word": "hands-on training",
        "meaning": "Learning by practical doing.",
        "example": ""
      },
      {
        "word": "straight sets",
        "meaning": "Winning without losing a single set.",
        "example": ""
      },
      {
        "word": "gusty winds",
        "meaning": "Sudden, strong bursts of wind.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "When does the new robotics lab open to students?",
        "options": [
          "December 27",
          "January 4",
          "March 1",
          "Saturday evening"
        ],
        "correctIndex": 1,
        "explanation": "It officially opens on Monday, January 4."
      },
      {
        "question": "Who did Vikram Singh defeat in the final?",
        "options": [
          "Rohan Kulkarni",
          "Aravind Nair",
          "Kavita Rao",
          "Ananya Verma"
        ],
        "correctIndex": 1,
        "explanation": "He defeated rival Aravind Nair 21-17 and 21-18."
      },
      {
        "question": "Who was advised to stay close to shore?",
        "options": [
          "Tourists",
          "Local fishermen",
          "Students",
          "Runners"
        ],
        "correctIndex": 1,
        "explanation": "Gusty winds prompted an advisory for local fishermen."
      }
    ]
  },
  {
    "id": "hospital",
    "title": "Doctor’s Consultation",
    "category": "Hospital Conversation",
    "level": "intermediate",
    "duration": "1 min",
    "icon": "🏥",
    "summary": "Understanding symptoms, medicine schedules, advice, and follow-up visits.",
    "script": "Doctor: Good morning, I am Dr. Anita Sen. What brings you in today? Patient: My name is Kiran Patel. For three days I have had a sore throat, dry cough, and mild fever at night, with no chest pain or breathing trouble. Doctor: Are you allergic to any medicines? Patient: No known allergies. Doctor: It looks like a common viral throat infection. Take one fever tablet after dinner for three days if your fever goes up, and two teaspoons of cough syrup twice a day for five days. Drink warm water and clear soups, avoid cold drinks and oily food, and rest well. Please come back for a follow-up on Friday, January 1 at 11:00 AM in Room 204 on the second floor.",
    "vocab": [
      {
        "word": "sore throat",
        "meaning": "Pain or scratchiness inside the throat.",
        "example": ""
      },
      {
        "word": "prescribe",
        "meaning": "Officially recommend a medicine.",
        "example": ""
      },
      {
        "word": "follow-up",
        "meaning": "A return visit to check recovery.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "How long has Kiran had these symptoms?",
        "options": [
          "One day",
          "Two days",
          "Three days",
          "One week"
        ],
        "correctIndex": 2,
        "explanation": "Kiran has had them for the past three days."
      },
      {
        "question": "What is the cough syrup dosage?",
        "options": [
          "Once daily for 3 days",
          "Two teaspoons twice daily for 5 days",
          "One teaspoon at night",
          "Only after breakfast"
        ],
        "correctIndex": 1,
        "explanation": "Two teaspoons twice a day (after breakfast and dinner) for five days."
      },
      {
        "question": "Where is the follow-up appointment?",
        "options": [
          "Room 104",
          "Room 204, second floor",
          "Pharmacy",
          "Room 304"
        ],
        "correctIndex": 1,
        "explanation": "Friday, January 1 at 11:00 AM in Room 204 on the second floor."
      }
    ]
  },
  {
    "id": "travel-announcement",
    "title": "Airport Flight Updates",
    "category": "Travel Announcement",
    "level": "advanced",
    "duration": "1.5 min",
    "icon": "✈️",
    "summary": "Catching flight numbers, gate changes, delays, arrivals, and luggage belts.",
    "script": "Good afternoon, ladies and gentlemen. Two important flight announcements. First, SkyLine Airways Flight SL 408 to Singapore is delayed by twenty-five minutes due to the late arrival of the incoming aircraft. Originally scheduled for 4:20 PM, it will now depart at 4:45 PM from Gate 19 in Terminal 2 instead of Gate 12. Boarding starts at 4:05 PM, beginning with families with young children, seniors, and passengers needing assistance. Arrival in Singapore is estimated at 11:15 PM local time. Second, AeroJet Flight AJ 215 from Dubai is on time, landing at 3:50 PM at Arrival Gate 6, with checked luggage at Baggage Claim Belt 3.",
    "vocab": [
      {
        "word": "gate change",
        "meaning": "When a flight boards from a different gate.",
        "example": ""
      },
      {
        "word": "on time",
        "meaning": "Departing or arriving exactly as scheduled.",
        "example": ""
      },
      {
        "word": "baggage claim belt",
        "meaning": "The conveyor track where luggage is collected.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "Why is Flight SL 408 delayed?",
        "options": [
          "Heavy fog",
          "Late arrival of incoming aircraft",
          "Security line",
          "Fueling delay"
        ],
        "correctIndex": 1,
        "explanation": "The incoming aircraft arrived late."
      },
      {
        "question": "What is the new departure gate for Flight SL 408?",
        "options": [
          "Gate 6",
          "Gate 12",
          "Gate 19",
          "Belt 3"
        ],
        "correctIndex": 2,
        "explanation": "It moved from Gate 12 to Gate 19 in Terminal 2."
      },
      {
        "question": "Where is checked luggage for Flight AJ 215?",
        "options": [
          "Gate 6",
          "Gate 19",
          "Baggage Claim Belt 3",
          "Terminal 2"
        ],
        "correctIndex": 2,
        "explanation": "Checked luggage is available at Baggage Claim Belt 3."
      }
    ]
  },
  {
    "id": "motivational-speech",
    "title": "Small Steps, Big Future",
    "category": "Motivational Speech",
    "level": "advanced",
    "duration": "1.5 min",
    "icon": "🌟",
    "summary": "Main ideas, personal stories, and advice on confidence, hard work, and goals.",
    "script": "Good morning! I am Farah Ahmed. Many think success belongs only to the smartest people in the room—that is not true. Success grows from consistent hard work and curiosity. In my first year of college, I failed my very first programming test and almost gave up. A professor advised me: stop trying to be perfect overnight—practice one focused hour every day. Here are three suggestions: first, value education beyond exam marks and ask questions. Second, choose daily effort over last-minute rushing—even thirty focused minutes a day beats all-night cramming. Third, build confidence through small wins and never compare your beginning to someone else’s success. Remember, confidence grows from action.",
    "vocab": [
      {
        "word": "consistent",
        "meaning": "Doing something steadily over time.",
        "example": ""
      },
      {
        "word": "overnight",
        "meaning": "Happening suddenly or very quickly.",
        "example": ""
      },
      {
        "word": "small wins",
        "meaning": "Little successes that build confidence.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "What setback did Farah face in her first year?",
        "options": [
          "Missed graduation",
          "Failed her first programming test",
          "Lost her notes",
          "Switched schools"
        ],
        "correctIndex": 1,
        "explanation": "She failed her very first programming test."
      },
      {
        "question": "What advice did her professor give her?",
        "options": [
          "Quit programming",
          "Practice one focused hour every day",
          "Only study weekends",
          "Memorize definitions"
        ],
        "correctIndex": 1,
        "explanation": "Her professor urged one focused hour of daily practice."
      },
      {
        "question": "According to Farah, where does confidence grow from?",
        "options": [
          "Luck",
          "Action and small wins",
          "Comparing yourself to others",
          "Avoiding mistakes"
        ],
        "correctIndex": 1,
        "explanation": "She states confidence does not come before action—it grows from action."
      }
    ]
  },
  {
    "id": "time-management",
    "title": "Planning a Better Routine",
    "category": "Time Management",
    "level": "intermediate",
    "duration": "1 min",
    "icon": "⏰",
    "summary": "Two classmates share study blocks, breaks, timetables, and assignment tips.",
    "script": "Nisha: How do you finish all your assignments on time and still look relaxed? Rahul: By following a simple daily timetable! I have classes from 9:00 AM to 1:00 PM and take short neat notes right in class. From 1:00 to 2:30 PM I eat lunch and rest completely. Then I write a top-three to-do list starting with the most urgent assignment. I use the 45-minute rule: study for forty-five minutes with my phone on silent in another room, then take a ten-minute break to stretch or walk. I keep 4:00 to 6:00 PM strictly for assignments so everything finishes before dinner. Each night I spend ten minutes planning tomorrow and sleep by 10:30 PM.",
    "vocab": [
      {
        "word": "daily timetable",
        "meaning": "A schedule assigning times for each task.",
        "example": ""
      },
      {
        "word": "urgent",
        "meaning": "Needing immediate attention.",
        "example": ""
      },
      {
        "word": "sticking to",
        "meaning": "Continuing to follow a plan.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "How long are Rahul’s study sessions and breaks?",
        "options": [
          "30 min / 5 min",
          "45 min / 10 min",
          "60 min / 15 min",
          "2 hrs / 30 min"
        ],
        "correctIndex": 1,
        "explanation": "He studies for 45 minutes and takes a 10-minute break."
      },
      {
        "question": "When does Rahul strictly finish assignments?",
        "options": [
          "9:00 AM–1:00 PM",
          "1:00 PM–2:30 PM",
          "4:00 PM–6:00 PM",
          "After 10:30 PM"
        ],
        "correctIndex": 2,
        "explanation": "He keeps 4:00 PM to 6:00 PM strictly for assignments before dinner."
      },
      {
        "question": "Where does Rahul put his phone while studying?",
        "options": [
          "On his desk",
          "On silent in another room",
          "Under his pillow",
          "In his pocket"
        ],
        "correctIndex": 1,
        "explanation": "He puts it on silent in another room to prevent distractions."
      }
    ]
  },
  {
    "id": "healthy-lifestyle",
    "title": "Building Healthy Habits",
    "category": "Healthy Lifestyle",
    "level": "beginner",
    "duration": "1 min",
    "icon": "🥗",
    "summary": "Food, water, exercise, sleep, and everyday cleanliness habits.",
    "script": "Vikram: Lately I feel tired every afternoon. How do you stay so energetic, Sneha? Sneha: Just five simple habits! First, never skip breakfast and eat home-cooked meals with vegetables instead of sugary snacks. Second, drink about eight glasses of water daily—carry a reusable water bottle everywhere. Third, move for thirty minutes, five days a week, like a brisk walk or yoga at home. Fourth, get seven to eight hours of sleep and turn off screens thirty minutes before bed. Finally, maintain cleanliness: wash hands before meals, brush twice a day, keep your desk tidy, and change bedsheets weekly. Vikram: I will start small today by carrying a water bottle and taking a thirty-minute walk!",
    "vocab": [
      {
        "word": "cut back on",
        "meaning": "Eat or do less of something unhealthy.",
        "example": ""
      },
      {
        "word": "brisk walk",
        "meaning": "Walking at a fast, energizing pace.",
        "example": ""
      },
      {
        "word": "personal hygiene",
        "meaning": "Habits that keep your body clean and healthy.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "How many glasses of water does Sneha drink daily?",
        "options": [
          "Four",
          "Six",
          "Eight",
          "Twelve"
        ],
        "correctIndex": 2,
        "explanation": "She aims for about eight glasses of water a day."
      },
      {
        "question": "How often does Sneha exercise?",
        "options": [
          "15 min, 3 days",
          "30 min, 5 days a week",
          "1 hour daily",
          "Weekends only"
        ],
        "correctIndex": 1,
        "explanation": "She recommends 30 minutes of movement, five days a week."
      },
      {
        "question": "How long before bed does she turn off screens?",
        "options": [
          "10 minutes",
          "15 minutes",
          "30 minutes",
          "2 hours"
        ],
        "correctIndex": 2,
        "explanation": "She switches off all screens 30 minutes before bedtime."
      }
    ]
  },
  {
    "id": "technology",
    "title": "Staying Connected Today",
    "category": "Technology & Communication",
    "level": "advanced",
    "duration": "1 min",
    "icon": "💻",
    "summary": "How phones, computers, emails, social media, and video calls connect us.",
    "script": "Dev: I just finished a video call with my cousin Kabir in Canada—seeing someone’s face makes long distances feel small! Anjali: Mobile phones let us send texts, voice notes, and photos instantly. But each tool has its own role. Dev: Exactly! For formal college and work messages—like attaching resumes or assignments—emails are best because they leave a clear written record. Computers let group members edit the same presentation together online. And social media helps share creative work and club events, like our photography club’s weekend walks. Anjali: I just make sure to use voice or video calls for important talks so nobody misunderstands text tone, and I mute notifications during dinners and study time.",
    "vocab": [
      {
        "word": "stay in touch",
        "meaning": "Keep communicating regularly.",
        "example": ""
      },
      {
        "word": "written record",
        "meaning": "Saved text you can review later.",
        "example": ""
      },
      {
        "word": "mute notifications",
        "meaning": "Temporarily silence alerts and pop-ups.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "Which tool is best for formal college and work messages?",
        "options": [
          "Voice notes",
          "Emails",
          "Photo posts",
          "Chat stickers"
        ],
        "correctIndex": 1,
        "explanation": "Emails are best for attaching documents and keeping written records."
      },
      {
        "question": "Why does Anjali prefer calls for important talks?",
        "options": [
          "Cheaper data",
          "Nobody misunderstands the tone of a short text",
          "Longer battery",
          "No internet needed"
        ],
        "correctIndex": 1,
        "explanation": "Tone can be misunderstood in short text messages."
      },
      {
        "question": "How does the photography club use social media?",
        "options": [
          "Grading exams",
          "Announcing weekend walks",
          "Sending resumes",
          "Replacing email"
        ],
        "correctIndex": 1,
        "explanation": "They announce weekend photography walks on social media."
      }
    ]
  },
  {
    "id": "environment",
    "title": "Protecting Our Planet",
    "category": "Environmental Awareness",
    "level": "advanced",
    "duration": "1 min",
    "icon": "🌱",
    "summary": "Five practical ways to plant trees, save water, cut plastic, and stop pollution.",
    "script": "Good morning! Today is World Environment Day, June fifth. I am Suresh Menon from the Green Earth Club. Here are five ways we can all help protect the Earth: First, plant more trees—this weekend we are planting two hundred saplings along the riverbank road. Second, save water by turning off taps while brushing, fixing leaks, and reusing rainwater for plants. Third, keep surroundings clean and separate wet food waste from dry recyclable waste. Fourth, reduce single-use plastic by carrying cloth bags and reusable water bottles. Fifth, prevent pollution by walking, cycling, or taking public transport for short trips, and never burning dry leaves or plastic. Start one green habit today and invite one friend to join you!",
    "vocab": [
      {
        "word": "saplings",
        "meaning": "Young trees ready to be planted.",
        "example": ""
      },
      {
        "word": "single-use plastic",
        "meaning": "Plastic thrown away after one use.",
        "example": ""
      },
      {
        "word": "landfills",
        "meaning": "Large sites where garbage is buried.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "How many saplings is the club planting this weekend?",
        "options": [
          "50",
          "100",
          "200",
          "500"
        ],
        "correctIndex": 2,
        "explanation": "The club plans to plant 200 saplings along the riverbank road."
      },
      {
        "question": "How can people reduce plastic usage?",
        "options": [
          "Burn plastic bags",
          "Carry cloth bags and reusable bottles",
          "Use double bags",
          "Buy bottled water"
        ],
        "correctIndex": 1,
        "explanation": "Cloth shopping bags and reusable water bottles cut single-use plastic."
      },
      {
        "question": "What special day is marked in the speech?",
        "options": [
          "Earth Hour",
          "World Environment Day (June 5)",
          "Clean Air Day",
          "Water Festival"
        ],
        "correctIndex": 1,
        "explanation": "The speech celebrates World Environment Day on June 5."
      }
    ]
  },
  {
    "id": "college-life",
    "title": "Exams, Sports & Fest",
    "category": "College Life",
    "level": "intermediate",
    "duration": "1 min",
    "icon": "🎓",
    "summary": "Two students chat about lectures, assignments, exams, sports, and Horizon Fest.",
    "script": "Kavya: Did you attend Professor Rao’s Data Structures lecture this morning? Aditya: Yes! He moved fast, so I will review my notes tonight. Kavya: Isn’t your group database assignment due this Thursday? Let us meet at the computer lab after lunch tomorrow to check your diagrams. Aditya: That helps so much—mid-semester exams start Monday, January 11! Kavya: Zoya and I are starting a library study group next week. Are you still practicing basketball Monday, Wednesday, and Friday from 5:00 to 6:30 PM? Aditya: Yes, for next month’s inter-college tournament! Kavya: Cool! Horizon Fest is January 29 and 30—I am on stage decoration, and Zoya is performing with the music club band. Let us meet her at the canteen at 4:00 PM!",
    "vocab": [
      {
        "word": "mid-semester exams",
        "meaning": "Tests halfway through the term.",
        "example": ""
      },
      {
        "word": "count me in",
        "meaning": "I definitely want to join.",
        "example": ""
      },
      {
        "word": "campus canteen",
        "meaning": "The student cafeteria for snacks and meals.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "When do mid-semester exams start?",
        "options": [
          "This Thursday",
          "Monday, January 11",
          "January 29",
          "January 30"
        ],
        "correctIndex": 1,
        "explanation": "Mid-semester exams begin Monday, January 11."
      },
      {
        "question": "What sport does Kavya play on Saturday mornings?",
        "options": [
          "Basketball",
          "Badminton",
          "Football",
          "Cricket"
        ],
        "correctIndex": 1,
        "explanation": "Kavya plays badminton (Aditya plays basketball)."
      },
      {
        "question": "What is Zoya’s role in Horizon Fest?",
        "options": [
          "Stage decoration",
          "Basketball captain",
          "Music club band",
          "Lab helper"
        ],
        "correctIndex": 2,
        "explanation": "Zoya is performing with the music club band."
      }
    ]
  },
  {
    "id": "pronunciation",
    "title": "Word Stress & Minimal Pairs",
    "category": "English Pronunciation",
    "level": "advanced",
    "duration": "1 min",
    "icon": "🗣️",
    "summary": "Practicing syllables, silent letters, stress shifts, and similar-sounding words.",
    "script": "Welcome to your pronunciation drill. First, listen to word stress: im-POR-tant, com-PU-ter, de-CI-sion, and op-por-TU-ni-ty. Notice how stress changes meaning: a birthday PRE-sent is a noun, while to pre-SENT a talk is a verb. Next, silent letters you do not pronounce: listen has a silent T, Wednesday has a silent D, honest has a silent H, doubt has a silent B, and know has a silent K. Now minimal pairs: ship with a short I versus sheep with a long EE; live versus leave; right versus light; and very versus berry. Finally, intonation: Yes/No questions rise at the end—Are you ready? Statements and WH-questions fall at the end—Where is the library located?",
    "vocab": [
      {
        "word": "important",
        "meaning": "im-POR-tant (3 syllables, stress on 2nd).",
        "example": ""
      },
      {
        "word": "Wednesday",
        "meaning": "WENZ-day (silent letter D).",
        "example": ""
      },
      {
        "word": "decision",
        "meaning": "de-CI-sion (3 syllables, stress on 2nd).",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "Which letter is silent in Wednesday?",
        "options": [
          "W",
          "N",
          "D",
          "S"
        ],
        "correctIndex": 2,
        "explanation": "Wednesday is pronounced WENZ-day, with a silent D."
      },
      {
        "question": "Which stress pattern is used for the VERB “record”?",
        "options": [
          "REC-ord",
          "re-CORD",
          "Equal stress",
          "RE-cor-ded"
        ],
        "correctIndex": 1,
        "explanation": "Two-syllable verbs stress the second syllable: re-CORD."
      },
      {
        "question": "How does intonation move at the end of WH-questions?",
        "options": [
          "Rises sharply",
          "Falls downward",
          "Stays flat",
          "Whispers"
        ],
        "correctIndex": 1,
        "explanation": "Statements and WH-questions normally use falling intonation."
      }
    ]
  },
  {
    "id": "emotions",
    "title": "Recognizing Tone & Feelings",
    "category": "Understanding Emotions",
    "level": "advanced",
    "duration": "1 min",
    "icon": "😊",
    "summary": "Identifying happiness, sadness, excitement, anger, surprise, and disappointment.",
    "script": "Listen carefully to how words and voice show emotions. Dialogue one: Honestly, it could not be better! My grandma finally came home from the hospital, and I feel so peaceful and grateful today. Dialogue two: No, I practiced for three weeks and missed the debate finals by just two points. Right now I feel really let down. Dialogue three: Guess what! We just got front-row tickets to the music festival! I literally cannot wait! Dialogue four: I stood in line for nearly two hours and nobody told me the form was rejected—that is completely unfair! Dialogue five: My best friend moved away yesterday, and today everything just feels empty and lonely. Dialogue six: Wait—what? You flew in secretly for my birthday? I had no idea! I am speechless!",
    "vocab": [
      {
        "word": "let down",
        "meaning": "Disappointed when hopes are not met.",
        "example": ""
      },
      {
        "word": "speechless",
        "meaning": "So surprised you cannot find words.",
        "example": ""
      },
      {
        "word": "grateful",
        "meaning": "Warmly thankful for something good.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "What emotion is expressed in Dialogue two?",
        "options": [
          "Excitement",
          "Disappointment",
          "Anger",
          "Surprise"
        ],
        "correctIndex": 1,
        "explanation": "Missing the finals by two points and feeling let down shows disappointment."
      },
      {
        "question": "Which emotion fits Dialogue four (“completely unfair”)?",
        "options": [
          "Happiness",
          "Sadness",
          "Anger",
          "Surprise"
        ],
        "correctIndex": 2,
        "explanation": "Strong frustration over waiting two hours expresses anger."
      },
      {
        "question": "Which voice clue usually signals sadness?",
        "options": [
          "Loud and sharp",
          "Soft, quiet, and slow",
          "Fast and bright",
          "Sudden gasp"
        ],
        "correctIndex": 1,
        "explanation": "Sadness typically sounds soft, quiet, and slow."
      }
    ]
  },
  {
    "id": "instructions",
    "title": "Steps for Everyday Tasks",
    "category": "Following Instructions",
    "level": "beginner",
    "duration": "1 min",
    "icon": "✅",
    "summary": "Following exact sequence words for cooking and submitting assignments.",
    "script": "Task one—vegetable sandwich: First, wash one cucumber and one tomato, then slice them thinly. Next, spread one teaspoon of butter evenly on two slices of whole-wheat bread. Then arrange three cucumber slices and three tomato slices on the bottom slice, and sprinkle salt and pepper. Before closing, add one slice of cheese. Finally, cover with the top slice and cut diagonally in half. Task two—submitting homework: First, run a spell check on your essay. Next, save it as a PDF named YourName_RollNumber_Essay.pdf inside your Documents folder. Then log in to the Class Portal, attach the PDF under Week 4 Assignment, double-check the file name, and finally click Submit and take a screenshot.",
    "vocab": [
      {
        "word": "diagonally",
        "meaning": "From one corner to the opposite corner.",
        "example": ""
      },
      {
        "word": "evenly",
        "meaning": "Smoothly across the entire surface.",
        "example": ""
      },
      {
        "word": "for your records",
        "meaning": "Saved as proof for later.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "How many cucumber and tomato slices go on the sandwich?",
        "options": [
          "Two each",
          "Three each",
          "Four each",
          "Five each"
        ],
        "correctIndex": 1,
        "explanation": "Arrange three cucumber slices and three tomato slices."
      },
      {
        "question": "Which folder should the essay PDF be saved in?",
        "options": [
          "Desktop",
          "Downloads",
          "Documents",
          "Music"
        ],
        "correctIndex": 2,
        "explanation": "Save it in the Documents folder so it is easy to find."
      },
      {
        "question": "Under which portal section is the file uploaded?",
        "options": [
          "Week 2 Quiz",
          "Week 4 Assignment",
          "Syllabus",
          "Grades"
        ],
        "correctIndex": 1,
        "explanation": "Attach it under the Week 4 Assignment section."
      }
    ]
  },
  {
    "id": "real-life",
    "title": "Everyday People & Places",
    "category": "Real-Life Communication",
    "level": "intermediate",
    "duration": "1 min",
    "icon": "🌍",
    "summary": "Quick real-life exchanges with friends, family, teachers, and shop staff.",
    "script": "One, friends: Omar needs his blue physics textbook back. Sara will drop it off at 6:00 PM after her bus reaches Park Gate, and text ten minutes before arriving. Two, family: Mom asks Diya to buy one liter of milk and a dozen eggs on her way home. Dinner is vegetable pulao and yogurt when Dad returns at 7:30 PM. Three, teacher: Nikhil lost two marks on Question 5—his answer was right, but he skipped the calculation steps. Ms. Joseph invites him during lunch tomorrow at 12:30 PM. Four, bakery: A customer picks up Order 208, a one-kilogram chocolate cake saying Happy Birthday Aarav, already paid online, and pays two dollars cash for ten candles.",
    "vocab": [
      {
        "word": "drop off",
        "meaning": "Deliver or leave something quickly.",
        "example": ""
      },
      {
        "word": "drop by",
        "meaning": "Make a short informal visit.",
        "example": ""
      },
      {
        "word": "show your steps",
        "meaning": "Write out how you solved a problem.",
        "example": ""
      }
    ],
    "questions": [
      {
        "question": "Why did Nikhil lose two marks on Question 5?",
        "options": [
          "Wrong answer",
          "Late submission",
          "Forgot calculation steps",
          "Skipped question"
        ],
        "correctIndex": 2,
        "explanation": "His final answer was right, but he forgot to show calculation steps."
      },
      {
        "question": "What items did Mom ask Diya to buy?",
        "options": [
          "Bread and butter",
          "Milk and a dozen eggs",
          "Rice and yogurt",
          "Fruit"
        ],
        "correctIndex": 1,
        "explanation": "Mom asked for one liter of milk and a dozen eggs."
      },
      {
        "question": "What message is written on Bakery Order 208?",
        "options": [
          "Happy Birthday Meenal",
          "Happy Birthday Aarav",
          "Best Wishes",
          "Congrats"
        ],
        "correctIndex": 1,
        "explanation": "The 1 kg chocolate cake says Happy Birthday Aarav."
      }
    ]
  }
];

const LISTENLY_STORIES = [
  {
    "id": "blue-sketchbook",
    "day": 1,
    "title": "The Lost Blue Sketchbook",
    "level": "beginner",
    "duration": "1 min",
    "summary": "A student forgets her sketchbook at a café on a rainy evening.",
    "text": "On a cool Saturday evening, a college student named Meera drew the sunset at Hilltop Park in her blue sketchbook. Later, she stopped at Maple Street Cafe for hot chocolate and accidentally left the notebook on the wooden bench. When she reached home, her heart sank and she rushed back through the rain. Tara, the cheerful waitress, told her a regular customer had taken it to keep it dry at his shop, Riverview Books. Just before closing at eight o'clock, kind Mr. Das handed back the dry sketchbook. He had recognized his own bookshop window on the last page! The next morning, Meera brought him a framed drawing as a thank-you gift.",
    "vocab": [
      {
        "word": "sketchbook",
        "meaning": "A notebook with blank pages used for drawing.",
        "example": "Meera carried her blue sketchbook to the park."
      },
      {
        "word": "rushed",
        "meaning": "Moved or went somewhere very quickly.",
        "example": "She rushed back to the cafe when it started raining."
      },
      {
        "word": "relieved",
        "meaning": "Happy and calm after worrying about something.",
        "example": "Meera felt relieved when Mr. Das returned her drawings."
      },
      {
        "word": "framed",
        "meaning": "Put inside a border to display nicely.",
        "example": "She gave him a framed sketch of his bookshop."
      }
    ],
    "questions": [
      {
        "question": "Where did Meera leave her blue sketchbook?",
        "options": [
          "Hilltop Park",
          "Maple Street Cafe",
          "Her library",
          "On the bus"
        ],
        "correctIndex": 1,
        "explanation": "She left it on the wooden bench at Maple Street Cafe."
      },
      {
        "question": "How did Mr. Das know the sketchbook belonged nearby?",
        "options": [
          "Phone number inside",
          "Tara called him",
          "Drawing of his shop window on last page",
          "He saw her drop it"
        ],
        "correctIndex": 2,
        "explanation": "He recognized his own bookshop window drawn on the last page."
      },
      {
        "question": "What did Meera bring him the next morning?",
        "options": [
          "Hot chocolate",
          "An umbrella",
          "A framed drawing of his shop",
          "Pencils"
        ],
        "correctIndex": 2,
        "explanation": "She brought a framed sketch as a thank-you gift."
      }
    ]
  },
  {
    "id": "gate-three",
    "day": 2,
    "title": "The Puppy at Gate Three",
    "level": "beginner",
    "duration": "1 min",
    "summary": "Two siblings help reunite a tiny lost puppy with its owner.",
    "text": "Every morning, Ravi and his sister Mina walked to school past Gate Three. One Tuesday, they heard a soft whimper coming from under a shady mango tree. There sat a tiny brown puppy wearing a shiny red collar with no address tag. Mina shared a little clean water from her bottle, while Ravi asked the friendly security guard if anyone had lost a dog. Ten minutes later, a worried woman hurried up calling the name Peanut. The puppy wagged its tail and jumped into her arms! She smiled gratefully and thanked the children.",
    "vocab": [
      {
        "word": "whimper",
        "meaning": "A soft, sad cry made by an animal or child.",
        "example": "They heard a soft whimper under the tree."
      },
      {
        "word": "collar",
        "meaning": "A strap worn around a pet’s neck.",
        "example": "The puppy wore a shiny red collar."
      },
      {
        "word": "worried",
        "meaning": "Feeling nervous that something bad happened.",
        "example": "A worried woman hurried toward the gate."
      },
      {
        "word": "gratefully",
        "meaning": "In a thankful and appreciative way.",
        "example": "She smiled gratefully at both children."
      }
    ],
    "questions": [
      {
        "question": "Where did Ravi and Mina find the puppy?",
        "options": [
          "Inside class",
          "Under a mango tree near Gate Three",
          "At the bus stand",
          "Behind their home"
        ],
        "correctIndex": 1,
        "explanation": "The puppy sat under a shady mango tree near Gate Three."
      },
      {
        "question": "What was the puppy’s name?",
        "options": [
          "Bruno",
          "Peanut",
          "Coco",
          "Sunny"
        ],
        "correctIndex": 1,
        "explanation": "The woman called out the name Peanut."
      },
      {
        "question": "What did Mina share with the puppy?",
        "options": [
          "A sandwich",
          "Her umbrella",
          "Clean water from her bottle",
          "A ribbon"
        ],
        "correctIndex": 2,
        "explanation": "Mina shared clean water from her bottle."
      }
    ]
  },
  {
    "id": "secret-recipe",
    "day": 3,
    "title": "Grandmother’s Secret Recipe",
    "level": "intermediate",
    "duration": "1 min",
    "summary": "A teenager learns that great cooking requires patience.",
    "text": "On Sunday afternoon, Kabir asked his grandmother how her lentil soup always tasted better than everyone else’s. She chuckled and tied an apron around his waist. First, she told him to rinse the yellow lentils three times and soak them for twenty minutes. While they simmered gently with turmeric, garlic, and fresh ginger, Kabir grew impatient and asked if they could turn up the heat. His grandmother shook her head. Good flavor takes patience, Kabir, she said warmly. Finally, she added a spoonful of warm butter and a squeeze of fresh lemon.",
    "vocab": [
      {
        "word": "chuckled",
        "meaning": "Laughed softly and gently.",
        "example": "His grandmother chuckled when he asked her secret."
      },
      {
        "word": "rinse",
        "meaning": "Wash lightly with clean water.",
        "example": "She asked him to rinse the lentils three times."
      },
      {
        "word": "simmered",
        "meaning": "Cooked slowly just below boiling.",
        "example": "The soup simmered gently with ginger."
      },
      {
        "word": "patience",
        "meaning": "Staying calm while waiting.",
        "example": "Good flavor takes patience, not high heat."
      }
    ],
    "questions": [
      {
        "question": "How long did Kabir soak the yellow lentils?",
        "options": [
          "5 minutes",
          "10 minutes",
          "20 minutes",
          "60 minutes"
        ],
        "correctIndex": 2,
        "explanation": "She told him to soak them for twenty minutes."
      },
      {
        "question": "What did Kabir impatiently ask to do?",
        "options": [
          "Add extra salt",
          "Turn up the heat",
          "Serve cold",
          "Order pizza"
        ],
        "correctIndex": 1,
        "explanation": "He asked if they could turn up the heat."
      },
      {
        "question": "What was added at the very end?",
        "options": [
          "Cold milk",
          "Warm butter and fresh lemon",
          "Black olives",
          "Soy sauce"
        ],
        "correctIndex": 1,
        "explanation": "A spoonful of warm butter and a squeeze of fresh lemon."
      }
    ]
  },
  {
    "id": "broken-bicycle",
    "day": 4,
    "title": "The Borrowed Bicycle",
    "level": "intermediate",
    "duration": "1 min",
    "summary": "Honesty turns an uncomfortable mistake into a stronger friendship.",
    "text": "Arjun borrowed his friend Sameer’s green bicycle to ride to the bookstore on Friday evening. On the way back, a stray cat suddenly dashed across the lane. Arjun braked sharply, slipped on some loose gravel, and bent the front mudguard. For a moment, he thought about hiding the damage. Instead, he rode straight to Sameer’s house, explained honestly, and offered to pay for the repair from his pocket money. Sameer smiled. Accidents happen, Arjun. I am just glad you are okay—and even happier that you told me the truth.",
    "vocab": [
      {
        "word": "dashed",
        "meaning": "Ran or moved very fast suddenly.",
        "example": "A stray cat dashed across the lane."
      },
      {
        "word": "gravel",
        "meaning": "Small loose stones on a path.",
        "example": "The bike slipped on loose gravel."
      },
      {
        "word": "damage",
        "meaning": "Harm or a broken part on an object.",
        "example": "He chose not to hide the damage."
      },
      {
        "word": "honestly",
        "meaning": "Truthfully without hiding facts.",
        "example": "He explained honestly what happened."
      }
    ],
    "questions": [
      {
        "question": "Why did Arjun brake sharply?",
        "options": [
          "Red light",
          "A stray cat dashed across the lane",
          "Phone rang",
          "Rain started"
        ],
        "correctIndex": 1,
        "explanation": "A stray cat suddenly dashed across the lane."
      },
      {
        "question": "Which part of the bicycle was bent?",
        "options": [
          "Back wheel",
          "Seat",
          "Front mudguard",
          "Bell"
        ],
        "correctIndex": 2,
        "explanation": "He bent the front mudguard."
      },
      {
        "question": "How did Sameer react?",
        "options": [
          "Shouted angrily",
          "Ignored him",
          "Appreciated Arjun’s honesty",
          "Asked for a new bike"
        ],
        "correctIndex": 2,
        "explanation": "Sameer was glad he was safe and told the truth."
      }
    ]
  },
  {
    "id": "old-lighthouse",
    "day": 5,
    "title": "Lantern at the Old Lighthouse",
    "level": "advanced",
    "duration": "1.5 min",
    "summary": "Calm thinking during a coastal storm guides a fishing boat home.",
    "text": "During a fierce October storm along the coast, twenty-year-old Nora helped her uncle inspect the old white lighthouse above the harbor. At nine-thirty that evening, howling winds knocked out the town’s electricity, and the main beacon went dark. Offshore, a small fishing boat was still trying to find the narrow harbor entrance through heavy mist. Without panicking, Nora remembered the backup generator tucked inside the basement. Working by flashlight, she switched on the spare battery bank and flipped the emergency lever. Within two minutes, a bright golden beam swept safely across the black waves, guiding the boat home.",
    "vocab": [
      {
        "word": "fierce",
        "meaning": "Very strong or intense.",
        "example": "A fierce October storm swept the coast."
      },
      {
        "word": "beacon",
        "meaning": "A bright guiding light or signal.",
        "example": "The main beacon suddenly went dark."
      },
      {
        "word": "backup generator",
        "meaning": "A spare machine that makes electricity.",
        "example": "She turned on the backup generator."
      },
      {
        "word": "swept",
        "meaning": "Moved steadily across a wide area.",
        "example": "A golden beam swept across the waves."
      }
    ],
    "questions": [
      {
        "question": "What caused the main beacon to go dark?",
        "options": [
          "Broken glass",
          "Winds knocked out town electricity",
          "Wrong switch",
          "Thick birds"
        ],
        "correctIndex": 1,
        "explanation": "Howling winds knocked out the town’s electricity at nine-thirty."
      },
      {
        "question": "Who needed the light to find the harbor?",
        "options": [
          "A cruise ship",
          "A small fishing boat",
          "A helicopter",
          "A train"
        ],
        "correctIndex": 1,
        "explanation": "A small fishing boat was searching for the narrow entrance."
      },
      {
        "question": "How fast did Nora restore the beam?",
        "options": [
          "Within two minutes",
          "Fifteen minutes",
          "Half an hour",
          "One hour"
        ],
        "correctIndex": 0,
        "explanation": "Within two minutes, the bright golden beam shone again."
      }
    ]
  }
];
