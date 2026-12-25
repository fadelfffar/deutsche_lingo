// Enhanced Question data class with German learning fields and Audio TTS support
class Question {
  final int id;
  final String questionText;
  final String questionTranslation;
  final List<String> options;
  final List<String> optionTranslations;
  final int correctAnswerIndex;
  final String questionType;
  final String questionTypeTranslation;
  final String pronunciation;
  final String explanation;
  final String explanationTranslation;
  final String audioPhrase;

  const Question({
    required this.id,
    required this.questionText,
    this.questionTranslation = "",
    required this.options,
    this.optionTranslations = const [],
    required this.correctAnswerIndex,
    this.questionType = "",
    this.questionTypeTranslation = "",
    this.pronunciation = "",
    this.explanation = "",
    this.explanationTranslation = "",
    this.audioPhrase = "",
  });
}

class QuestionRepository {
  // Private constructor for singleton pattern
  QuestionRepository._();

  // Static instance
  static final QuestionRepository _instance = QuestionRepository._();

  // Factory constructor returns the same instance
  factory QuestionRepository() => _instance;

  List<Question> getGermanQuestions() {
    return [
      // --- University & Enrollment ---
      const Question(
        id: 1,
        questionType: "University - Enrollment",
        questionTypeTranslation: "Universität - Einschreibung",
        questionText: "How do you say 'I am a computer science student' in German?",
        questionTranslation: "Wie sagt man 'Ich bin Informatikstudent' auf Deutsch?",
        options: [
          "Ich bin Informatikstudent",
          "Ich studiere Jura",
          "Ich suche Arbeit",
          "Ich gehe zur Schule"
        ],
        optionTranslations: [
          "I am a computer science student",
          "I study law",
          "I am looking for work",
          "I go to school"
        ],
        correctAnswerIndex: 0,
        pronunciation: "Ish bin In-for-MA-tik-shto0-dent",
        explanation: "Use 'Ich bin Informatikstudent' to state your major field of study.",
        explanationTranslation: "Benutze diesen Satz, um dein Studienfach vorzustellen.",
        audioPhrase: "Ich bin Informatikstudent",
      ),
      const Question(
        id: 2,
        questionType: "University - Office",
        questionTypeTranslation: "Universität - Büro",
        questionText: "What is the 'Prüfungsamt' at a German university?",
        questionTranslation: "Was ist das 'Prüfungsamt' an einer deutschen Universität?",
        options: [
          "Student Cafeteria",
          "Examination Office",
          "Library",
          "University Gym"
        ],
        optionTranslations: [
          "Mensa",
          "Prüfungsamt",
          "Bibliothek",
          "Hochschulsport"
        ],
        correctAnswerIndex: 1,
        pronunciation: "PRÜ-fungs-amt",
        explanation: "The Prüfungsamt handles official exam registrations, transcripts, and grades.",
        explanationTranslation: "Das Prüfungsamt ist für Prüfungsanmeldungen und Noten zuständig.",
        audioPhrase: "das Prüfungsamt",
      ),
      const Question(
        id: 3,
        questionType: "University - ID",
        questionTypeTranslation: "Universität - Ausweis",
        questionText: "What does 'Matrikelnummer' mean?",
        questionTranslation: "Was bedeutet 'Matrikelnummer'?",
        options: [
          "Phone number",
          "Student ID number",
          "Course code",
          "Room number"
        ],
        optionTranslations: [
          "Telefonnummer",
          "Matrikelnummer",
          "Kursnummer",
          "Raumnummer"
        ],
        correctAnswerIndex: 1,
        pronunciation: "ma-TRI-kel-num-mer",
        explanation: "The Matrikelnummer is your unique student registration ID number.",
        explanationTranslation: "Die Matrikelnummer ist deine eindeutige Studentennummer.",
        audioPhrase: "die Matrikelnummer",
      ),
      const Question(
        id: 4,
        questionType: "University - Classes",
        questionTypeTranslation: "Universität - Vorlesungen",
        questionText: "How do you ask 'When do lectures start?' in German?",
        questionTranslation: "Wie fragt man 'Wann beginnen die Vorlesungen?' auf Deutsch?",
        options: [
          "Wann enden die Vorlesungen?",
          "Wann beginnen die Vorlesungen?",
          "Wo sind die Vorlesungen?",
          "Wer lehrt hier?"
        ],
        optionTranslations: [
          "When do lectures end?",
          "When do lectures start?",
          "Where are the lectures?",
          "Who teaches here?"
        ],
        correctAnswerIndex: 1,
        pronunciation: "Vann be-GIN-nen dee For-lay-zoong-en?",
        explanation: "'Vorlesung' refers to university lectures in German.",
        explanationTranslation: "'Vorlesung' ist das deutsche Wort für universitäre Vorlesungen.",
        audioPhrase: "Wann beginnen die Vorlesungen?",
      ),

      // --- Bureaucracy & Visa ---
      const Question(
        id: 5,
        questionType: "Bureaucracy - Permit",
        questionTypeTranslation: "Bürokratie - Aufenthaltstitel",
        questionText: "What is the 'Aufenthaltstitel' in Germany?",
        questionTranslation: "Was ist der 'Aufenthaltstitel'?",
        options: [
          "Driving license",
          "Residence permit",
          "Library card",
          "Health card"
        ],
        optionTranslations: [
          "Führerschein",
          "Aufenthaltstitel",
          "Bibliotheksausweis",
          "Krankenkassenkarte"
        ],
        correctAnswerIndex: 1,
        pronunciation: "OWF-ent-halts-tee-tel",
        explanation: "The Aufenthaltstitel is the official residence permit required for staying long-term in Germany.",
        explanationTranslation: "Der Aufenthaltstitel ist die offizielle Aufenthaltserlaubnis in Deutschland.",
        audioPhrase: "der Aufenthaltstitel",
      ),
      const Question(
        id: 6,
        questionType: "Bureaucracy - Registration",
        questionTypeTranslation: "Bürokratie - Anmeldung",
        questionText: "What does 'Anmeldung' mean in Germany?",
        questionTranslation: "Was bedeutet 'Anmeldung' in Deutschland?",
        options: [
          "Address registration at the city office",
          "Tax return",
          "Opening a bank account",
          "Subscribing to internet"
        ],
        optionTranslations: [
          "Wohnsitzanmeldung beim Bürgeramt",
          "Steuererklärung",
          "Kontoeröffnung",
          "Internetvertrag"
        ],
        correctAnswerIndex: 0,
        pronunciation: "AN-mel-doong",
        explanation: "Anmeldung is the compulsory registration of your residential address at the Bürgeramt.",
        explanationTranslation: "Die Anmeldung der Wohnadresse beim Bürgeramt ist in Deutschland verpflichtend.",
        audioPhrase: "die Anmeldung",
      ),
      const Question(
        id: 7,
        questionType: "Bureaucracy - Appointment",
        questionTypeTranslation: "Bürokratie - Termin",
        questionText: "How do you say 'I need to make an appointment' in German?",
        questionTranslation: "Wie sagt man 'Ich muss einen Termin vereinbaren'?",
        options: [
          "Ich muss eine Frage stellen",
          "Ich muss einen Termin vereinbaren",
          "Ich möchte gehen",
          "Ich suche das Amt"
        ],
        optionTranslations: [
          "I need to ask a question",
          "I need to make an appointment",
          "I want to leave",
          "I am looking for the office"
        ],
        correctAnswerIndex: 1,
        pronunciation: "Ish moos AI-nen Ter-MEEN fer-EIN-baa-ren",
        explanation: "Essential when visiting German authorities like the Ausländerbehörde.",
        explanationTranslation: "Wichtig für Besuche bei Behörden wie der Ausländerbehörde.",
        audioPhrase: "Ich muss einen Termin vereinbaren",
      ),

      // --- Job Search & Work ---
      const Question(
        id: 8,
        questionType: "Work - Job Search",
        questionTypeTranslation: "Arbeit - Jobsuche",
        questionText: "How do you say 'I am looking for a part-time job' in German?",
        questionTranslation: "Wie sagt man 'Ich suche einen Teilzeitjob' auf Deutsch?",
        options: [
          "Ich suche einen Teilzeitjob",
          "Ich suche eine Vollzeitstelle",
          "Ich möchte nicht arbeiten",
          "Ich studiere nur"
        ],
        optionTranslations: [
          "I am looking for a part-time job",
          "I am looking for a full-time job",
          "I don't want to work",
          "I only study"
        ],
        correctAnswerIndex: 0,
        pronunciation: "Ish ZOO-khe AI-nen TILE-tsite-job",
        explanation: "'Teilzeit' means part-time in German workplace context.",
        explanationTranslation: "'Teilzeit' bedeutet reduzierte Arbeitszeit.",
        audioPhrase: "Ich suche einen Teilzeitjob",
      ),
      const Question(
        id: 9,
        questionType: "Work - Resume",
        questionTypeTranslation: "Arbeit - Lebenslauf",
        questionText: "What is a 'Lebenslauf' in German job applications?",
        questionTranslation: "Was ist ein 'Lebenslauf' bei Bewerbungen?",
        options: [
          "Work contract",
          "Resume / CV",
          "Cover letter",
          "Job interview"
        ],
        optionTranslations: [
          "Arbeitsvertrag",
          "Lebenslauf",
          "Anschreiben",
          "Bewerbungsgespräch"
        ],
        correctAnswerIndex: 1,
        pronunciation: "LAY-bens-lowf",
        explanation: "Lebenslauf literally means 'course of life' and is the German word for CV/Resume.",
        explanationTranslation: "Der Lebenslauf enthält deine Ausbildung und berufliche Erfahrung.",
        audioPhrase: "der Lebenslauf",
      ),
      const Question(
        id: 10,
        questionType: "Work - Interview",
        questionTypeTranslation: "Arbeit - Vorstellungsgespräch",
        questionText: "What does 'das Vorstellungsgespräch' mean?",
        questionTranslation: "Was bedeutet 'das Vorstellungsgespräch'?",
        options: [
          "Job offer",
          "Job interview",
          "Resignation",
          "Promotion"
        ],
        optionTranslations: [
          "Jobangebot",
          "Vorstellungsgespräch",
          "Kündigung",
          "Beförderung"
        ],
        correctAnswerIndex: 1,
        pronunciation: "FOR-shtel-loongs-ge-shpräsh",
        explanation: "The interview where you introduce yourself to prospective employers.",
        explanationTranslation: "Das Gespräch mit dem Arbeitgeber im Bewerbungsverfahren.",
        audioPhrase: "das Vorstellungsgespräch",
      ),
      const Question(
        id: 11,
        questionType: "Work - Internship",
        questionTypeTranslation: "Arbeit - Praktikum",
        questionText: "What is a 'Praktikum'?",
        questionTranslation: "Was ist ein 'Praktikum'?",
        options: [
          "Internship / Work placement",
          "Full-time employment",
          "Vacation",
          "Final exam"
        ],
        optionTranslations: [
          "Praktikum",
          "Vollzeitstelle",
          "Urlaub",
          "Abschlussprüfung"
        ],
        correctAnswerIndex: 0,
        pronunciation: "PRAK-tee-koom",
        explanation: "A practical work experience or internship, popular for students.",
        explanationTranslation: "Praktische Arbeitserfahrung für Studierende und Berufseinsteiger.",
        audioPhrase: "das Praktikum",
      ),

      // --- Housing & Daily Life ---
      const Question(
        id: 12,
        questionType: "Housing - Room",
        questionTypeTranslation: "Wohnen - Zimmer",
        questionText: "How do you say 'I am looking for a room in a shared apartment (WG)'?",
        questionTranslation: "Wie sagt man 'Ich suche ein WG-Zimmer'?",
        options: [
          "Ich suche ein WG-Zimmer",
          "Ich suche ein ganzes Haus",
          "Ich suche ein Hotelzimmer",
          "Ich möchte zelten"
        ],
        optionTranslations: [
          "I am looking for a room in a WG",
          "I am looking for a whole house",
          "I am looking for a hotel room",
          "I want to camp"
        ],
        correctAnswerIndex: 0,
        pronunciation: "Ish ZOO-khe ein VAY-GAY Tsim-mer",
        explanation: "WG stands for 'Wohngemeinschaft', a shared student apartment.",
        explanationTranslation: "WG ist die Abkürzung für Wohngemeinschaft.",
        audioPhrase: "Ich suche ein WG Zimmer",
      ),
      const Question(
        id: 13,
        questionType: "Housing - Rent",
        questionTypeTranslation: "Wohnen - Miete",
        questionText: "What does 'die Warmmiete' mean in Germany?",
        questionTranslation: "Was bedeutet 'die Warmmiete' in Deutschland?",
        options: [
          "Rent excluding utilities",
          "Rent including heating & utilities",
          "Security deposit",
          "Broker fee"
        ],
        optionTranslations: [
          "Kaltmiete",
          "Warmmiete",
          "Kaution",
          "Maklergebühr"
        ],
        correctAnswerIndex: 1,
        pronunciation: "die VARM-mee-te",
        explanation: "Warmmiete is total rent including heating (Heizung) and basic utility costs.",
        explanationTranslation: "Warmmiete beinhaltet die Grundmiete plus Heiz- und Nebenkosten.",
        audioPhrase: "die Warmmiete",
      ),
      const Question(
        id: 14,
        questionType: "Life - Bank",
        questionTypeTranslation: "Alltag - Bank",
        questionText: "How do you say 'I want to open a bank account' in German?",
        questionTranslation: "Wie sagt man 'Ich möchte ein Girokonto eröffnen'?",
        options: [
          "Ich möchte ein Konto schließen",
          "Ich möchte ein Girokonto eröffnen",
          "Ich brauche Bargeld",
          "Wo ist die Bank?"
        ],
        optionTranslations: [
          "I want to close an account",
          "I want to open a checking account",
          "I need cash",
          "Where is the bank?"
        ],
        correctAnswerIndex: 1,
        pronunciation: "Ish MÖSH-te ein ZHEE-ro-kon-to er-ÖFF-nen",
        explanation: "A 'Girokonto' is a standard checking account in Germany.",
        explanationTranslation: "Ein Girokonto ist das normale Zahlungskonto für den Alltag.",
        audioPhrase: "Ich möchte ein Girokonto eröffnen",
      ),
      const Question(
        id: 15,
        questionType: "Life - Health Insurance",
        questionTypeTranslation: "Alltag - Krankenversicherung",
        questionText: "What is 'die Krankenversicherung'?",
        questionTranslation: "Was ist 'die Krankenversicherung'?",
        options: [
          "Car insurance",
          "Health insurance",
          "Liability insurance",
          "Travel insurance"
        ],
        optionTranslations: [
          "Kfz-Versicherung",
          "Krankenversicherung",
          "Haftpflichtversicherung",
          "Reiseversicherung"
        ],
        correctAnswerIndex: 1,
        pronunciation: "die KRAN-ken-fer-si-khe-roong",
        explanation: "Compulsory health insurance coverage required for everyone living in Germany.",
        explanationTranslation: "Gesetzliche oder private Absicherung im Krankheitsfall.",
        audioPhrase: "die Krankenversicherung",
      ),

      // --- Social & Greetings ---
      const Question(
        id: 16,
        questionType: "Social - Language",
        questionTypeTranslation: "Soziales - Sprache",
        questionText: "How do you say 'I am currently learning German'?",
        questionTranslation: "Wie sagt man 'Ich lerne gerade Deutsch'?",
        options: [
          "Ich lerne gerade Deutsch",
          "Ich spreche fließend Deutsch",
          "Ich verstehe gar nichts",
          "Deutsch ist zu schwer"
        ],
        optionTranslations: [
          "I am currently learning German",
          "I speak fluent German",
          "I understand nothing at all",
          "German is too hard"
        ],
        correctAnswerIndex: 0,
        pronunciation: "Ish LER-ne ge-RAA-de Doytsch",
        explanation: "A great phrase to express that you are actively studying German.",
        explanationTranslation: "Sehr gut geeignet, um zu zeigen, dass man Deutsch lernt.",
        audioPhrase: "Ich lerne gerade Deutsch",
      ),
      const Question(
        id: 17,
        questionType: "Social - Greeting",
        questionTypeTranslation: "Soziales - Begrüßung",
        questionText: "What is a polite evening greeting in German?",
        questionTranslation: "Was ist eine höfliche Begrüßung am Abend?",
        options: [
          "Guten Morgen",
          "Guten Tag",
          "Guten Abend",
          "Gute Nacht"
        ],
        optionTranslations: [
          "Good morning",
          "Good day",
          "Good evening",
          "Good night"
        ],
        correctAnswerIndex: 2,
        pronunciation: "GOO-ten AA-bent",
        explanation: "'Guten Abend' is used when greeting people in the evening.",
        explanationTranslation: "'Guten Abend' verwendet man zur Begrüßung abends.",
        audioPhrase: "Guten Abend",
      ),
      const Question(
        id: 18,
        questionType: "University - Scholarship",
        questionTypeTranslation: "Universität - Stipendium",
        questionText: "What is a 'Stipendium' in Germany?",
        questionTranslation: "Was ist ein 'Stipendium'?",
        options: [
          "University fee",
          "Scholarship / Grant",
          "Student loan repayment",
          "Exam diploma"
        ],
        optionTranslations: [
          "Semesterbeitrag",
          "Stipendium",
          "Studienkredit",
          "Urkunde"
        ],
        correctAnswerIndex: 1,
        pronunciation: "shti-PEN-dee-oom",
        explanation: "Financial assistance or scholarship granted to students (e.g. DAAD).",
        explanationTranslation: "Finanzielle Unterstützung für Studierende während des Studiums.",
        audioPhrase: "das Stipendium",
      ),
      const Question(
        id: 19,
        questionType: "Life - Public Transport",
        questionTypeTranslation: "Alltag - Verkehrsmittel",
        questionText: "What is the 'Deutschlandticket' (or 49-Euro-Ticket)?",
        questionTranslation: "Was ist das 'Deutschlandticket'?",
        options: [
          "Airline ticket",
          "Monthly pass for regional public transport in Germany",
          "Highway toll sticker",
          "Taxi voucher"
        ],
        optionTranslations: [
          "Flugticket",
          "Monatskarte für den regionalen Nahverkehr",
          "Mautvignette",
          "Taxigutschein"
        ],
        correctAnswerIndex: 1,
        pronunciation: "DOYTSCH-land-tik-ket",
        explanation: "A nationwide ticket valid on buses, trams, S-Bahn, U-Bahn, and regional trains.",
        explanationTranslation: "Bundesweite Monatskarte für den gesamten ÖPNV und Regionalverkehr.",
        audioPhrase: "das Deutschlandticket",
      ),
      const Question(
        id: 20,
        questionType: "Work - Contract",
        questionTypeTranslation: "Arbeit - Vertrag",
        questionText: "How do you ask 'What kind of work contract is it?' in German?",
        questionTranslation: "Wie fragt man 'Was für ein Arbeitsvertrag ist das?'?",
        options: [
          "Wie viel verdiene ich?",
          "Was für ein Arbeitsvertrag ist das?",
          "Wann fange ich an?",
          "Wo muss ich unterschreiben?"
        ],
        optionTranslations: [
          "How much do I earn?",
          "What kind of work contract is it?",
          "When do I start?",
          "Where do I sign?"
        ],
        correctAnswerIndex: 1,
        pronunciation: "Vas für ein AR-bites-fer-traak ist das?",
        explanation: "Useful to clarify whether a job contract is fixed-term or permanent.",
        explanationTranslation: "Wichtig zur Klärung der Befristung eines Arbeitsvertrags.",
        audioPhrase: "Was für ein Arbeitsvertrag ist das?",
      ),
    ];
  }

  // Backward compatibility method
  List<Question> getQuestions() {
    return getGermanQuestions();
  }

  List<Question> getItalianQuestions() {
    return getGermanQuestions();
  }
}
