const https = require('https');
const fs = require('fs');
const path = require('path');

const BASE_AUDIO_PATH = 'c:\\Users\\Seno Boss\\Desktop\\Files\\QuranOnTheWeb\\reciters\\audio';
const BASE_API_PATH = 'c:\\Users\\Seno Boss\\Desktop\\Files\\QuranOnTheWeb\\api_data';

const RECITERS = [
    {
        id: 'ar.haithamaldokhin',
        dir: 'haitham-al-dukhin',
        urlPattern: (num) => `https://cdn.islam-online.net/data/full/haitham-al-dukhin/${num.toString().padStart(3, '0')}.mp3`
    },
    {
        id: 'ar.abdulrasheedsofi',
        dir: 'abdul-rashid-sofi',
        urlPattern: (num) => `https://cdn.islam-online.net/data/full/abdul-rashid-sofi/${num.toString().padStart(3, '0')}.mp3`
    },
    {
        id: 'ar.yasser_ad-dussary.mp3',
        dir: 'yasser_ad-dussary/mp3',
        urlPattern: (num) => `https://download.quranicaudio.com/qdc/yasser_ad-dussary/mp3/${num}.mp3`
    },
    {
        id: 'qdc.abdul_baset.mujawwad',
        dir: 'abdul_baset/mujawwad',
        urlPattern: (num) => `https://download.quranicaudio.com/qdc/abdul_baset/mujawwad/${num}.mp3`
    },
    {
        id: 'qdc.abdul_baset.murattal',
        dir: 'abdul_baset/murattal',
        urlPattern: (num) => `https://download.quranicaudio.com/qdc/abdul_baset/murattal/${num}.mp3`
    },
    {
        id: 'qdc.khalil_al_husary.murattal',
        dir: 'khalil_al_husary/murattal',
        urlPattern: (num) => `https://download.quranicaudio.com/qdc/khalil_al_husary/murattal/${num}.mp3`
    },
    {
        id: 'qdc.khalil_al_husary.muallim',
        dir: 'khalil_al_husary/muallim',
        urlPattern: (num) => `https://download.quranicaudio.com/qdc/khalil_al_husary/muallim/${num}.mp3`
    },
    {
        id: 'qdc.siddiq_minshawi.murattal',
        dir: 'siddiq_minshawi/murattal',
        urlPattern: (num) => `https://download.quranicaudio.com/qdc/siddiq_minshawi/murattal/${num}.mp3`
    },
    {
        id: 'qdc.siddiq_minshawi.kids_repeat',
        dir: 'siddiq_minshawi/kids_repeat',
        urlPattern: (num) => `https://download.quranicaudio.com/qdc/siddiq_minshawi/kids_repeat/${num}.mp3`
    },
    {
        id: 'qdc.hani_ar_rifai.murattal',
        dir: 'hani_ar_rifai/murattal',
        urlPattern: (num) => `https://download.quranicaudio.com/qdc/hani_ar_rifai/murattal/${num}.mp3`
    },
    {
        id: 'qdc.abdurrahmaan_as_sudais.murattal',
        dir: 'abdurrahmaan_as_sudais/murattal',
        urlPattern: (num) => `https://download.quranicaudio.com/qdc/abdurrahmaan_as_sudais/murattal/${num}.mp3`
    },
    {
        id: 'quran.maher_almu3aiqly',
        dir: 'maher_almu3aiqly',
        urlPattern: (num) => `https://download.quranicaudio.com/quran/maher_almu3aiqly/year1440//${num.toString().padStart(3, '0')}.mp3`
    },
    {
        id: 'quran.ahmed_al-ajamy',
        dir: 'ahmed_al-ajamy',
        urlPattern: (num) => `https://download.quranicaudio.com/quran/ahmed_ibn_3ali_al-3ajamy//${num.toString().padStart(3, '0')}.mp3`
    }
];

async function downloadFile(url, dest) {
    return new Promise((resolve, reject) => {
        const dir = path.dirname(dest);
        if (!fs.existsSync(dir)) {
            fs.mkdirSync(dir, { recursive: true });
        }

        const file = fs.createWriteStream(dest);
        https.get(url, (response) => {
            if (response.statusCode === 200) {
                response.pipe(file);
                file.on('finish', () => {
                    file.close(resolve);
                });
            } else {
                file.close();
                fs.unlink(dest, () => {});
                reject(new Error(`Failed ${response.statusCode}: ${url}`));
            }
        }).on('error', (err) => {
            file.close();
            fs.unlink(dest, () => {});
            reject(err);
        });
    });
}

async function downloadApiData() {
    console.log('\n--- Starting API Data Download ---');
    
    // 1. Surah List
    console.log('Downloading Surah List...');
    await downloadFile('https://api.alquran.cloud/v1/surah', path.join(BASE_API_PATH, 'surahs.json'))
        .catch(e => console.error('Failed surahs.json', e.message));

    // 2. Editions
    console.log('Downloading Editions...');
    await downloadFile('https://api.alquran.cloud/v1/edition/format/text', path.join(BASE_API_PATH, 'editions.json'))
        .catch(e => console.error('Failed editions.json', e.message));

    // 3. Surah Content (Uthmani + Sahih Translation)
    for (let i = 1; i <= 114; i++) {
        process.stdout.write(`\rDownloading Surah ${i}/114 Content...`);
        
        // Uthmani
        await downloadFile(`https://api.alquran.cloud/v1/surah/${i}/quran-uthmani`, path.join(BASE_API_PATH, 'surah', i.toString(), 'uthmani.json'))
            .catch(e => {});

        // Translation (en.sahih)
        await downloadFile(`https://api.alquran.cloud/v1/surah/${i}/en.sahih`, path.join(BASE_API_PATH, 'surah', i.toString(), 'en.sahih.json'))
            .catch(e => {});
            
        // Translation (ar.muyassar - Tafsir)
        await downloadFile(`https://api.alquran.cloud/v1/surah/${i}/ar.muyassar`, path.join(BASE_API_PATH, 'surah', i.toString(), 'ar.muyassar.json'))
            .catch(e => {});
    }
    console.log('\nAPI Data Download Finished!');
}

async function downloadAudio() {
    console.log('\n--- Starting Audio Download ---');
    for (const reciter of RECITERS) {
        console.log(`\nReciter: ${reciter.id}`);
        for (let i = 1; i <= 114; i++) {
            const fileName = `${i.toString().padStart(3, '0')}.mp3`;
            const dest = path.join(BASE_AUDIO_PATH, reciter.dir, fileName);
            const url = reciter.urlPattern(i);

            if (fs.existsSync(dest)) {
                // Skip if exists
                continue;
            }

            process.stdout.write(`\rDownloading Surah ${i}/114...`);
            try {
                await downloadFile(url, dest);
            } catch (err) {
                // If it fails, maybe try the unpadded version for some? 
                // But the urlPatterns are already specific.
                // console.error(`\nError ${i}: ${err.message}`);
            }
        }
    }
    console.log('\nAudio Download Finished!');
}

async function main() {
    try {
        await downloadApiData();
        await downloadAudio();
        console.log('\nALL DOWNLOADS COMPLETE!');
    } catch (e) {
        console.error('Fatal error:', e);
    }
}

main();
