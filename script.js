/* 
   مدرسة المنار الإسلامية لغات - المهندسين / العجوزة - الجيزة
   Multi-Language (AR, EN, FR) & Multi-Theme Engine
   Developed by Student: Mohamed Medhat Mahmoud (محمد مدحت محمود)
*/

// Translations Dictionary
const translations = {
  ar: {
    schoolName: "مدرسة المنار الإسلامية لغات",
    schoolMotto: 'EL- MANAR ISLAMIC LANGUAGE SCHOOL | GIZA • "علم... قيم... إبداع"',
    topAddress: "2 ش عمر بن عبد العزيز، بجوار مسجد أنس بن مالك، المهندسين - الجيزة",
    topPhones: "0237493663 / 0237618318 / 0237490954",
    navHome: "الرئيسية",
    navAbout: "عن المدرسة والمؤسس",
    navExams: "جداول الاختبارات",
    navHolidays: "أيام الإجازات",
    navFacebook: "صفحة الفيسبوك",
    navHonors: "التكريمات والإنجازات",
    navContact: "التواصل والموقع",
    heroTitle: "صرح تعليمي ترتكز فيه القيم الإسلامية واللغات الأجنبية",
    heroDesc: "مدرسة المنار الإسلامية للغات بالمهندسين تُقدّم بيئة تربوية نيرة تدمج بين التميز الأكاديمي المرموق في اللغات الأجنبية، وتحفيظ القرآن الكريم والأخلاق الفاضلة.",
    promoBannerTitle: "🌟 الإعلان الرسمي: ميزات مدرسة المنار الإسلامية لغات 2026",
    promoBannerText: "انضموا إلينا لتجربة تعليمية رائدة تجمع بين اللغات المرتفعة Macmillan/O-Level وتحفيظ القرآن ومعامل الابتكارات STEAM.",
    feature1Title: "مناهج لغات متطورة",
    feature1Desc: "تدريس إنجليزي مستوى مرتفع Macmillan وO-Level ولغة فرنسية وألمانية برعاية نخبة المعلمين.",
    feature2Title: "برنامج القرآن والأخلاق",
    feature2Desc: "تحفيظ القرآن الكريم كاملاً وتجويده مع التوعية السلوكية والأخلاقية الرفيعة.",
    feature3Title: "معامل STEAM والتكنولوجيا",
    feature3Desc: "معامل روبوتات وعلوم ولغات حاسوبية حديثة لتنمية مهارات التفكير والابتكار.",
    footerCreator: "صنع بواسطة الطالب: محمد مدحت محمود",
    fbButton: "زيارة صفحة الفيسبوك الرسمية"
  },
  en: {
    schoolName: "El Manar Islamic Language School",
    schoolMotto: 'EL- MANAR ISLAMIC LANGUAGE SCHOOL | GIZA • "Knowledge... Values... Creativity"',
    topAddress: "2 Omar Ibn Abdel Aziz St, Next to Anas Ibn Malik Mosque, Mohandessin, Giza",
    topPhones: "0237493663 / 0237618318 / 0237490954",
    navHome: "Home",
    navAbout: "About & Founder",
    navExams: "Exam Schedules",
    navHolidays: "Official Holidays",
    navFacebook: "Facebook Page",
    navHonors: "Honors & Awards",
    navContact: "Contact & Location",
    heroTitle: "An Educational Beacon Rooted in Islamic Values & Foreign Languages",
    heroDesc: "El Manar Islamic Language School in Mohandessin offers an outstanding educational environment blending high academic language standards with Quran memorization.",
    promoBannerTitle: "🌟 Official Announcement: Features of El Manar School 2026",
    promoBannerText: "Join us for a leading educational experience combining Macmillan & O-Level English, Quran memorization, and STEAM labs.",
    feature1Title: "Advanced Language Curricula",
    feature1Desc: "Macmillan Advanced Level English, O-Level, French & German taught by top expert educators.",
    feature2Title: "Quran & Ethics Program",
    feature2Desc: "Full Quran memorization and Tajweed accompanied by noble behavioral Islamic nurturing.",
    feature3Title: "STEAM & Technology Labs",
    feature3Desc: "Modern robotics, science, and computer labs fostering innovation and critical thinking skills.",
    footerCreator: "Created by Student: Mohamed Medhat Mahmoud",
    fbButton: "Visit Official Facebook Page"
  },
  fr: {
    schoolName: "École de Langue Islamique El Manar",
    schoolMotto: 'ÉCOLE EL MANAR | GIZA • "Savoir... Valeurs... Créativité"',
    topAddress: "2 Rue Omar Ibn Abdel Aziz, Près de la Mosquée Anas Ibn Malik, Mohandessin, Gizeh",
    topPhones: "0237493663 / 0237618318 / 0237490954",
    navHome: "Accueil",
    navAbout: "À propos et Fondateur",
    navExams: "Calendrier des Examens",
    navHolidays: "Jours Fériés",
    navFacebook: "Page Facebook",
    navHonors: "Honneurs et Distinctions",
    navContact: "Contact et Emplacement",
    heroTitle: "Un Phare Éducatif Ancré dans les Valeurs Islamiques et les Langues Étrangères",
    heroDesc: "L'École El Manar à Mohandessin offre un environnement éducatif d'excellence combinant les langues étrangères et la mémorisation du Coran.",
    promoBannerTitle: "🌟 Annonce Officielle: Avantages de l'École El Manar 2026",
    promoBannerText: "Rejoignez-nous pour une expérience éducative de premier plan combinant l'anglais Macmillan & O-Level et les laboratoires STEAM.",
    feature1Title: "Programmes Linguistiques Avancés",
    feature1Desc: "Enseignement approfondi de l'anglais Macmillan, O-Level, du français et de l'allemand.",
    feature2Title: "Programme Coran et Éthique",
    feature2Desc: "Mémorisation complète du Coran et Tajweed accompagnés d'un encadrement moral élevé.",
    feature3Title: "Laboratoires STEAM & Technologie",
    feature3Desc: "Laboratoires modernes de robotique et d'informatique stimulant l'innovation.",
    footerCreator: "Créé par l'étudiant: Mohamed Medhat Mahmoud",
    fbButton: "Visiter la Page Facebook Officielle"
  }
};

document.addEventListener('DOMContentLoaded', () => {
  // Service Worker Registration for PWA / APK Support
  if ('serviceWorker' in navigator) {
    window.addEventListener('load', () => {
      navigator.serviceWorker.register('./sw.js')
        .then(reg => console.log('Service Worker Registered:', reg.scope))
        .catch(err => console.error('Service Worker Registration Failed:', err));
    });
  }

  // Language Switcher Engine
  const langSelect = document.getElementById('langSelect');
  if (langSelect) {
    langSelect.addEventListener('change', (e) => {
      setLanguage(e.target.value);
    });
  }

  function setLanguage(lang) {
    const dict = translations[lang] || translations.ar;
    document.documentElement.setAttribute('lang', lang);
    document.documentElement.setAttribute('dir', lang === 'ar' ? 'rtl' : 'ltr');

    document.querySelectorAll('[data-i18n]').forEach(el => {
      const key = el.getAttribute('data-i18n');
      if (dict[key]) {
        el.textContent = dict[key];
      }
    });

    localStorage.setItem('app_lang', lang);
  }

  // Theme Switcher Engine (Emerald, Sapphire, Navy, Dark Mode)
  const themeSelect = document.getElementById('themeSelect');
  if (themeSelect) {
    themeSelect.addEventListener('change', (e) => {
      const selected = e.target.value;
      if (selected === 'dark') {
        document.documentElement.setAttribute('data-theme', 'dark');
        document.documentElement.removeAttribute('data-color-theme');
      } else {
        document.documentElement.removeAttribute('data-theme');
        document.documentElement.setAttribute('data-color-theme', selected);
      }
      localStorage.setItem('app_color_theme', selected);
    });
  }

  // Load Saved Preferences
  const savedLang = localStorage.getItem('app_lang') || 'ar';
  if (langSelect) langSelect.value = savedLang;
  setLanguage(savedLang);

  const savedTheme = localStorage.getItem('app_color_theme') || 'navy';
  if (themeSelect) themeSelect.value = savedTheme;
  if (savedTheme === 'dark') {
    document.documentElement.setAttribute('data-theme', 'dark');
  } else {
    document.documentElement.setAttribute('data-color-theme', savedTheme);
  }

  // Exam Schedule Dynamic Rendering
  const examSchedulesData = {
    kg: [
      { date: 'الأحد 10 مايو 2026', time: '09:00 AM', stage: 'KG1 & KG2', subject: 'English & Discover', room: 'قاعات KG' },
      { date: 'الإثنين 11 مايو 2026', time: '09:00 AM', stage: 'KG1 & KG2', subject: 'اللغة العربية والتربية الدينية', room: 'قاعات KG' }
    ],
    primary: [
      { date: 'السبت 16 مايو 2026', time: '08:30 AM', stage: 'الابتدائي (1-6)', subject: 'اللغة العربية والتربية الدينية', room: 'مبنى الابتدائي' },
      { date: 'الأحد 17 مايو 2026', time: '08:30 AM', stage: 'الابتدائي (1-6)', subject: 'English (Macmillan Advanced Level)', room: 'مبنى الابتدائي' },
      { date: 'الإثنين 18 مايو 2026', time: '08:30 AM', stage: 'الابتدائي (1-6)', subject: 'Mathematics & Science', room: 'مبنى الابتدائي' }
    ],
    prep: [
      { date: 'السبت 23 مايو 2026', time: '08:30 AM', stage: 'الإعدادي (1-3)', subject: 'اللغة العربية والخط والتربية الدينية', room: 'اللجان الرئيسية' },
      { date: 'الأحد 24 مايو 2026', time: '08:30 AM', stage: 'الإعدادي (1-3)', subject: 'English Advanced & O-Level', room: 'اللجان الرئيسية' },
      { date: 'الإثنين 25 مايو 2026', time: '08:30 AM', stage: 'الإعدادي (1-3)', subject: 'Mathematics (Algebra & Geometry)', room: 'اللجان الرئيسية' }
    ],
    secondary: [
      { date: 'السبت 30 مايو 2026', time: '09:00 AM', stage: 'الثانوي (1-3)', subject: 'اللغة العربية والتربية الوطنية', room: 'مدرج الاختبارات' },
      { date: 'الأحد 31 مايو 2026', time: '09:00 AM', stage: 'الثانوي (1-3)', subject: 'English (AL & OL) & French', room: 'مدرج الاختبارات' }
    ]
  };

  const scheduleTabBtns = document.querySelectorAll('.schedule-tabs .tab-btn');
  const tableBody = document.getElementById('examScheduleBody');

  function renderExamTable(stageKey) {
    if (!tableBody) return;
    const items = examSchedulesData[stageKey] || [];
    tableBody.innerHTML = items.map(item => `
      <tr>
        <td><strong>${item.date}</strong></td>
        <td><span class="badge badge-gold">${item.time}</span></td>
        <td>${item.stage}</td>
        <td><strong style="color: var(--primary-color);">${item.subject}</strong></td>
        <td><span class="badge badge-gold">${item.room}</span></td>
      </tr>
    `).join('');
  }

  scheduleTabBtns.forEach(btn => {
    btn.addEventListener('click', () => {
      scheduleTabBtns.forEach(b => b.classList.remove('active'));
      btn.classList.add('active');
      renderExamTable(btn.getAttribute('data-stage'));
    });
  });

  renderExamTable('prep');
});
