const fs = require('fs');
const path = require('path');
const NodeID3 = require('node-id3');

const BASE_AUDIO_PATH = 'c:\\Users\\Seno Boss\\Desktop\\Files\\QuranOnTheWeb\\reciters\\audio';
const IMAGES_PATH = 'c:\\Users\\Seno Boss\\Desktop\\Files\\QuranOnTheWeb\\reciters';

const RECITERS_INFO = {
    'haitham-al-dukhin': { artist: 'Haitham Al Dokhin هيثم الدخين', image: 'haitham-dokin-profile.jpg' },
    'abdul-rashid-sofi': { artist: 'Abdul-Rasheed Sofi عبد الرشيد الصوفي', image: 'abdulrasheed-sofi-profile.jpg' },
    'yasser_ad-dussary/mp3': { artist: 'Yasser Al-Dossari ياسر الدوسري', image: 'yasser-aldosari-profile.png' },
    'abdul_baset/mujawwad': { artist: 'Abdul Baset (Mujawwad) عبد الباسط عبد الصمد (مجود)', image: 'abdelbasset-profile.png' },
    'abdul_baset/murattal': { artist: 'Abdul Baset (Murattal) عبد الباسط عبد الصمد (مرتل)', image: 'abdelbasset-profile.png' },
    'khalil_al_husary/murattal': { artist: 'Khalil Al-Husary (Murattal) محمود خليل الحصري (مرتل)', image: 'mahmoud-khalil-al-hussary-profile.png' },
    'khalil_al_husary/muallim': { artist: 'Khalil Al-Husary (Muallim) محمود خليل الحصري (معلم)', image: 'mahmoud-khalil-al-hussary-profile.png' },
    'siddiq_minshawi/murattal': { artist: 'Siddiq Minshawi (Murattal) محمد صديق المنشاوي (مرتل)', image: 'mohamed-siddiq-el-minshawi-profile.png' },
    'siddiq_minshawi/kids_repeat': { artist: 'Siddiq Minshawi (Kids Repeat) محمد صديق المنشاوي (تحفيظ)', image: 'mohamed-siddiq-el-minshawi-profile.png' },
    'hani_ar_rifai/murattal': { artist: 'Hani Ar-Rifai هاني الرفاعي', image: 'hani-ar-rifai-profile.jpeg' },
    'abdurrahmaan_as_sudais/murattal': { artist: 'Abdurrahmaan As-Sudais عبد الرحمن السديس', image: 'abdul-rahman-al-sudais-profile.png' },
    'maher_almu3aiqly': { artist: 'Maher Al-Muaiqly ماهر المعيقلي', image: 'Maher-al-Muaiqly-profile.png' },
    'ahmed_al-ajamy': { artist: 'Ahmed Al-Ajamy أحمد العجمي', image: 'Ahmed-ibn-Ali-al-Ajmy-profile.png' }
};

const SURAH_NAMES = [
    "Al-Fatihah الفاتحة", "Al-Baqarah البقرة", "Al-Imran آل عمران", "An-Nisa النساء", "Al-Ma'idah المائدة", 
    "Al-An'am الأنعام", "Al-A'raf الأعراف", "Al-Anfal الأنفال", "At-Tawbah التوبة", "Yunus يونس", 
    "Hud هود", "Yusuf يوسف", "Ar-Ra'd الرعد", "Ibrahim إبراهيم", "Al-Hijr الحجر", 
    "An-Nahl النحل", "Al-Isra الإسراء", "Al-Kahf الكهف", "Maryam مريم", "Ta-Ha طه", 
    "Al-Anbiya الأنبياء", "Al-Hajj الحج", "Al-Mu'minun المؤمنون", "An-Nur النور", "Al-Furqan الفرقان", 
    "Ash-Shu'ara الشعراء", "An-Naml النمل", "Al-Qasas القصص", "Al-Ankabut العنكبوت", "Ar-Rum الروم", 
    "Luqman لقمان", "As-Sajdah السجدة", "Al-Ahzab الأحزاب", "Saba سبأ", "Fatir فاطر", 
    "Ya-Sin يس", "As-Saffat الصافات", "Sad ص", "Az-Zumar الزمر", "Ghafir غافر", 
    "Fussilat فصلت", "Ash-Shura الشورى", "Az-Zukhruf الزخرف", "Ad-Dukhan الدخان", "Al-Jathiyah الجاثية", 
    "Al-Ahqaf الأحقاف", "Muhammad محمد", "Al-Fath الفتح", "Al-Hujurat الحجرات", "Qaf ق", 
    "Adh-Dhariyat الذاريات", "At-Tur الطور", "An-Najm النجم", "Al-Qamar القمر", "Ar-Rahman الرحمن", 
    "Al-Waqi'ah الواقعة", "Al-Hadid الحديد", "Al-Mujadila المجادلة", "Al-Hashr الحشر", "Al-Mumtahanah الممتحنة", 
    "As-Saff الصف", "Al-Jumu'ah الجمعة", "Al-Munafiqun المنافقون", "At-Taghabun التغابن", "At-Talaq الطلاق", 
    "At-Tahrim التحريم", "Al-Mulk الملك", "Al-Qalam القلم", "Al-Haqqah الحاقة", "Al-Ma'arij المعارج", 
    "Nuh نوح", "Al-Jinn الجن", "Al-Muzzammil المزمل", "Al-Muddaththir المدثر", "Al-Qiyamah القيامة", 
    "Al-Insan الإنسان", "Al-Mursalat المرسلات", "An-Naba النبأ", "An-Naziat النازعات", "Abasa عبس", 
    "At-Takwir التكوير", "Al-Infitar الانفطار", "Al-Mutaffifin المطففين", "Al-Inshiqaq الانشقاق", "Al-Buruj البروج", 
    "At-Tariq الطارق", "Al-A'la الأعلى", "Al-Ghashiyah الغاشية", "Al-Fajr الفجر", "Al-Balad البلد", 
    "Ash-Shams الشمس", "Al-Layl الليل", "Ad-Duha الضحى", "Ash-Sharh الشرح", "At-Tin التين", 
    "Al-Alaq العلق", "Al-Qadr القدر", "Al-Bayyinah البينة", "Az-Zalzalah الزلزلة", "Al-Adiyat العاديات", 
    "Al-Qari'ah القارعة", "At-Takathur التكاثر", "Al-Asr العصر", "Al-Humazah الهمزة", "Al-Fil الفيل", 
    "Quraysh قريش", "Al-Ma'un الماعون", "Al-Kawthar الكوثر", "Al-Kafirun الكافرون", "An-Nasr النصر", 
    "Al-Masad المسد", "Ikhlas الإخلاص", "Al-Falaq الفلق", "An-Nas الناس"
];

function updateFileMetadata(filePath, surahNum, reciterDir) {
    const info = RECITERS_INFO[reciterDir];
    const artist = info?.artist || 'Unknown Reciter';
    const surahName = SURAH_NAMES[surahNum - 1] || `Surah ${surahNum}`;
    
    const tags = {
        title: `Surah ${surahName}`,
        artist: artist,
        album: 'Islamicly.net',
        trackNumber: surahNum.toString()
    };

    if (info?.image) {
        const imagePath = path.join(IMAGES_PATH, info.image);
        if (fs.existsSync(imagePath)) {
            tags.image = {
                mime: info.image.endsWith('.png') ? 'image/png' : 'image/jpeg',
                type: { id: 3, name: 'front cover' },
                description: 'Cover Art',
                imageBuffer: fs.readFileSync(imagePath)
            };
        }
    }

    const success = NodeID3.write(tags, filePath);
    if (success) {
        // console.log(`Updated: ${filePath}`);
    } else {
        console.error(`Error updating: ${filePath}`);
    }
}

function processDirectory(dir, reciterKey = '') {
    const files = fs.readdirSync(dir);
    for (const file of files) {
        const fullPath = path.join(dir, file);
        const stat = fs.statSync(fullPath);

        if (stat.isDirectory()) {
            const nextKey = reciterKey ? `${reciterKey}/${file}` : file;
            processDirectory(fullPath, nextKey);
        } else if (file.endsWith('.mp3')) {
            const surahNum = parseInt(file);
            if (!isNaN(surahNum)) {
                // Find matching reciter key
                let matchedKey = null;
                for (const key in RECITERS_INFO) {
                    if (fullPath.includes(key.replace(/\//g, path.sep))) {
                        matchedKey = key;
                        break;
                    }
                }
                if (matchedKey) {
                    updateFileMetadata(fullPath, surahNum, matchedKey);
                }
            }
        }
    }
}

console.log('--- Starting Metadata Update ---');
if (fs.existsSync(BASE_AUDIO_PATH)) {
    processDirectory(BASE_AUDIO_PATH);
    console.log('Metadata Update Finished!');
} else {
    console.error('Audio path not found:', BASE_AUDIO_PATH);
}
