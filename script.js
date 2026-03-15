
"serviceWorker" in navigator && window.addEventListener("load", () => {
    navigator.serviceWorker.register("/sw.js").then(e => {
        console.log("ServiceWorker registration successful with scope: ", e.scope)
    }, e => {
        console.log("ServiceWorker registration failed: ", e)
    })
});
const surahSelect = document.getElementById("surah-select"),
    reciterSelect = document.getElementById("reciter-select"),
    translationSelect = document.getElementById("translation-select"),
    tafsirSelect = document.getElementById("tafsir-select"),
    surahAudio = document.getElementById("surah-audio");
window.addEventListener("load", () => {
    const skeleton = document.getElementById('loading-skeleton');
    if (skeleton) {
        setTimeout(() => {
            skeleton.style.opacity = '0';
            setTimeout(() => skeleton.style.visibility = 'hidden', 500);
        }, 1000); // 1 second skeleton load
    }
});

const surahDisplay = document.getElementById("surah-display"),
    openSettingsBtn = document.getElementById("open-settings-btn"),
    mainPlayBtn = document.getElementById("main-play-btn"),
    surahButtonsContainer = document.getElementById("surah-buttons-container"),
    juzContainer = document.getElementById("juz-container"),
    header = document.querySelector(".header"),
    controlsContainer = document.getElementById("controls-container"),
    searchBar = document.getElementById("search-bar"),
    searchButton = document.getElementById("search-button"),
    voiceSearchBtn = document.getElementById("voice-search-btn"),
    searchLangSelect = document.getElementById("search-lang-select"),
    searchResultsContainer = document.getElementById("search-results-container"),
    audioPlayerContainer = document.getElementById("audio-player-container"),
    playerTitle = document.getElementById("player-title"),
    closePlayerBtn = document.getElementById("close-player-btn"),
    playPauseBtnAudio = document.getElementById("play-pause-btn-audio"),
    playPauseBtnCollapsed = document.getElementById("play-pause-btn-collapsed"),
    progressBar = document.getElementById("progress-bar"),
    progressBarContainer = document.getElementById("progress-bar-container"),
    currentTimeEl = document.getElementById("current-time"),
    totalDurationEl = document.getElementById("total-duration"),
    volumeSlider = document.getElementById("volume-slider"),
    skipForwardBtn = document.getElementById("skip-forward-btn"),
    skipBackwardBtn = document.getElementById("skip-backward-btn"),
    forwardBtn = document.getElementById("forward-btn"),
    backwardBtn = document.getElementById("backward-btn"),
    downloadSurahBtn = document.getElementById("download-surah-btn"),
    minimizePlayerBtn = document.getElementById("minimize-player-btn"),
    expandPlayerBtn = document.getElementById("expand-player-btn"),
    tafsirToggleSwitch = document.getElementById("tafsir-toggle-switch"),
    openInfoBtn = document.getElementById("open-info-btn"),
    infoSidebar = document.getElementById("info-sidebar"),
    closeInfoBtn = document.getElementById("close-info-btn"),
    homeBtn = document.getElementById("home-btn"),
    settingsSidebar = document.getElementById("settings-sidebar"),
    closeSettingsBtn = document.getElementById("close-settings-btn"),
    headerSettingsBtn = document.getElementById("header-settings-btn"),
    themeSelectButtons = document.getElementById("theme-select-buttons"),
    sepiaOptionsContainer = document.getElementById("sepia-options-container"),
    sepiaThemeSelect = document.getElementById("sepia-theme-select"),
    languageSelectButtons = document.getElementById("language-select-buttons"),
    fontSelectButtons = document.getElementById("font-select-buttons"),
    fontSizeIncreaseBtn = document.getElementById("font-size-increase-btn"),
    fontSizeDecreaseBtn = document.getElementById("font-size-decrease-btn"),
    fontSizeDisplay = document.getElementById("font-size-display"),
    surahListControls = document.getElementById("surah-list-controls"),
    surahListTabs = document.getElementById("surah-list-tabs"),
    sortOrderBtn = document.getElementById("sort-order-btn"),
    playerSettingsBtn = document.querySelector(".player-settings-btn:not(.collapsed)"),
    playerSettingsBtnCollapsed = document.getElementById("player-settings-btn-collapsed"),
    playerSettingsPopup = document.getElementById("player-settings-popup"),
    loopToggle = document.getElementById("loop-toggle"),
    speedSlider = document.getElementById("speed-slider"),
    boostSlider = document.getElementById("boost-slider"),
    boostValue = document.getElementById("boost-value"),
    announcementsToggle = document.getElementById("announcements-toggle"),
    readingProgressContainer = document.getElementById("reading-progress-container"),
    readingProgressBar = document.getElementById("reading-progress-bar"),
    breadcrumbsContainer = document.getElementById("breadcrumbs-container"),
    surahsLink = document.getElementById("surahs-link"),
    juzsLink = document.getElementById("juzs-link"),
    shareLink = document.getElementById("share-link"),
    sidebarSettingsLink = document.getElementById("sidebar-settings-link"),
    surahTabButton = document.querySelector('#surah-list-tabs button[data-sort="number"]'),
    juzTabButton = document.querySelector('#surah-list-tabs button[data-sort="juz"]'),
    prayerTimesContainer = document.getElementById("prayer-times-container");
let surahsData = [],
    juzsData = [],
    searchTimeout, currentSurahId = null,
    currentSurahData = null,
    originalSurahContent = "",
    currentFontSize = 1,
    currentSort = {
        by: "number",
        order: "asc"
    },
    currentLanguage = "ar";
const translations = {
    en: {
        search_placeholder: "Search in Quran",
        settings_btn: "Settings",
        listen: "Listen",
        stop: "Stop",
        surahs: "Surahs",
        juz: "Juz",
        your_prayers: "Your Prayers",
        sort_order_asc: "Sort: Ascending",
        sort_order_desc: "Sort: Descending",
        settings: "Settings",
        settings_title: "Settings",
        reciters: "Reciters",
        favorites: "Favorites",
        surah: "Surah",
        reciter: "Reciter",
        translation: "Translation",
        tafsir: "Tafsir",
        tafsir_toggle: "Disable Tafsir on Ayah Click",
        theme: "Theme",
        theme_auto: "Auto",
        theme_light: "Light",
        theme_sepia: "Sepia",
        theme_dark: "Dark",
        theme_hc: "High Contrast",
        sepia_style: "Sepia Style",
        sepia_light: "Light",
        sepia_dark: "Dark",
        language: "Language",
        arabic_font: "Arabic Font",
        arabic_font_size: "Arabic Font Size",
        back_to_surah: "Back to Surah",
        ayah: "Ayah",
        ayahs_plural: "Ayahs",
        download: "Download",
        info: "Information",
        home: "Quran",
        about_us: "About Us",
        contact_us: "Contact Us",
        request_features: "Request Features",
        jump_to_ayah: "Jump to Ayah",
        copy: "Copy",
        last_read: "Last Read",
        about_dev: "About the Developer",
        yaseen_name: "Yaseen Aboasy",
        yaseen_title: "Lead Developer & Visionary",
        yaseen_bio: "Assalamu Alaikum! I'm <strong>Yaseen Aboasy</strong>, a young developer born on <strong>December 20th, 2013</strong>.",
        project_history_1: "This project began its journey as <em>QuranOnTheWeb.net</em> in <strong>July 2025</strong>. I worked tirelessly on it until October 2025, but unfortunately, it didn't gain the traction I hoped for—it \"flopped.\"",
        project_history_2: "In <strong>March 2026</strong>, I decided to breathe new life into it. I started adding advanced features, rebranding it to <strong>Islamicly</strong>, and refining every detail. Since then, the app has gone viral and is loved by many for its beauty and utility.",
        made_with_love: "This app was built with <strong>love</strong> and a sincere desire to serve the Ummah.",
        get_in_touch: "Get in Touch",
        github_source: "GitHub Source",
        contact_me: "Contact Me",
        contact_me: "Contact Me",
        made_for_world: "Made with ❤️ for the world.",
        download_mp3: "Download MP3",
        save_offline: "Save for Offline",
        offline_title: "You're Offline",
        offline_msg: "Check your internet connection. Some features may be unavailable."
    },
    ar: {
        search_placeholder: "ابحث في القرآن",
        settings_btn: "الإعدادات",
        listen: "استمع",
        stop: "وقف",
        surahs: "السور",
        juz: "الجزء",
        your_prayers: "صلاتك",
        sort_order_asc: "الترتيب: تصاعدي",
        sort_order_desc: "الترتيب: تنازلي",
        settings: "الإعدادات",
        settings_title: "الإعدادات",
        surah: "السورة",
        reciter: "اختر القارئ",
        translation: "الترجمة",
        tafsir: "التفسير",
        tafsir_toggle: "إيقاف تفسير علي ضغط آية",
        theme: "المظهر",
        theme_auto: "تلقائي",
        theme_light: "فاتح",
        theme_sepia: "بني",
        theme_dark: "داكن",
        theme_hc: "تباين عالٍ",
        sepia_style: "نمط البني",
        sepia_light: "فاتح",
        sepia_dark: "داكن",
        language: "اللغة",
        arabic_font: "الخط العربي",
        arabic_font_size: "حجم الخط العربي",
        back_to_surah: "العودة إلى السورة",
        ayah: "الآية",
        ayahs_plural: "الآيات",
        download: "تحميل",
        info: "معلومات",
        home: "القرآن",
        about_us: "من نحن",
        contact_us: "اتصل بنا",
        request_features: "طلب ميزات",
        jump_to_ayah: "الانتقال إلى آية",
        copy: "نسخ",
        last_read: "آخر قراءة",
        about_dev: "حول المطور",
        yaseen_name: "ياسين عباسي",
        yaseen_title: "المطور الرئيسي وصاحب الرؤية",
        yaseen_bio: "السلام عليكم! أنا <strong>ياسين عباسي</strong>، مطور شاب من مواليد <strong>20 ديسمبر 2013</strong>.",
        project_history_1: "بدأ هذا المشروع رحلته باسم <em>QuranOnTheWeb.net</em> في <strong>يوليو 2025</strong>. لقد عملت بجد عليه حتى أكتوبر 2025، ولكن لسوء الحظ، لم يحقق النجاح الذي كنت أتمناه.",
        project_history_2: "في <strong>مارس 2026</strong>، قررت بث حياة جديدة فيه. بدأت بإضافة ميزات متقدمة، وأعدت تسميته إلى <strong>Islamicly</strong>، وحسنت كل التفاصيل. منذ ذلك الحين، انتشر التطبيق على نطاق واسع وهو محبوب من الكثيرين لجماله وفائدته.",
        made_with_love: "تم بناء هذا التطبيق بـ <strong>حب</strong> ورغبة صادقة في خدمة الأمة.",
        get_in_touch: "تواصل معي",
        github_source: "المصدر على GitHub",
        contact_me: "اتصل بي",
        contact_me: "اتصل بي",
        made_for_world: "صنع بكل ❤️ للعالم.",
        download_mp3: "تحميل MP3",
        save_offline: "حفظ للقراءة بدون إنترنت",
        offline_title: "أنت غير متصل",
        offline_msg: "يرجى التحقق من اتصالك بالإنترنت. بعض الميزات قد لا تكون متاحة."
    }
},
    delay = e => new Promise(t => setTimeout(t, e));

function detectSearchLanguage(e) {
    return /[\u0600-\u06FF]/.test(e) ? "quran-uthmani" : /[àâçéèêëîïôûùüÿñæœ]/i.test(e) ? "fr.hamidullah" : "en.sahih"
}

function createDiacriticInsensitiveRegex(e) {
    let t = e.replace(/[-\/\\^$*+?.()|[\]{}]/g, "\\$&"),
        a = t.split("").join("[ً-ْ]*");
    return RegExp(a, "gi")
}

function setLanguage(e) {
    currentLanguage = e, document.documentElement.lang = e, document.body.dir = "ar" === e ? "rtl" : "ltr", document.querySelectorAll("[data-lang-key]").forEach(t => {
        let a = t.dataset.langKey,
            n = translations[e][a];
        if (n) {
            if (void 0 !== t.placeholder) t.placeholder = n;
            else if (a.startsWith("sort_order")) {
                let s = t.querySelector("i").outerHTML;
                t.innerHTML = `${n} ${s}`
            } else if (t.tagName === "P" || t.tagName === "H2" || t.tagName === "H3" || t.tagName === "SPAN") {
                t.innerHTML = n
            } else t.textContent = n
        }
    }), document.querySelectorAll("#language-select-buttons button").forEach(t => {
        t.classList.toggle("active", t.dataset.lang === e)
    }), localStorage.setItem("language", e), surahsData.length > 0 && (sortAndRenderSurahs(), updateSurahSelectOptions(), updatePlayerTitle()), populateReciterDropdown(), (document.querySelector('.surah-list-tabs button[data-sort="reciters"]')?.classList.contains('active')) && renderRecitersGrid(), (typeof syncMobileSettings === 'function') && syncMobileSettings()
}
const darkThemeMq = window.matchMedia("(prefers-color-scheme: dark)");

function applyTheme(e) {
    let t = e;
    if (document.body.classList.remove("light-theme", "dark-theme", "sepia-light-theme", "sepia-dark-theme", "high-contrast-theme"), "auto" === e && (t = darkThemeMq.matches ? "dark" : "light"), sepiaOptionsContainer.style.display = "sepia" === e ? "block" : "none", "sepia" === e) {
        let a = sepiaThemeSelect.value;
        t = `sepia-${a}`
    }
    "high-contrast" === e && (t = "high-contrast"), "auto" !== t && document.body.classList.add(`${t}-theme`), document.querySelectorAll("#theme-select-buttons button").forEach(t => {
        t.classList.toggle("active", t.dataset.theme === e)
    }), localStorage.setItem("theme", e), (typeof syncMobileSettings === 'function') && syncMobileSettings()
}

function convertToEasternArabic(e) {
    let t = ["٠", "١", "٢", "٣", "٤", "٥", "٦", "٧", "٨", "٩"];
    return String(e).split("").map(e => t[e] || e).join("")
}

function formatTime(e) {
    let t = Math.floor(e % 60);
    return `${Math.floor(e / 60)}:${t < 10 ? "0" : ""}${t}`
}

async function downloadAudioFile(url, filename) {
    if (!navigator.onLine) {
        showToast(currentLanguage === 'ar' ? "أنت غير متصل بالإنترنت" : "You are offline", "error");
        return;
    }
    try {
        showToast(currentLanguage === 'ar' ? "جاري التحميل..." : "Starting download...", "info");
        const link = document.createElement('a');
        link.href = url;
        link.target = '_blank';
        link.download = filename.endsWith('.mp3') ? filename : `${filename}.mp3`;
        document.body.appendChild(link);
        link.click();
        document.body.removeChild(link);
        showToast("Download started!", "success");
    } catch (error) {
        console.error("Download failed:", error);
        showToast("Download failed. Please try again.", "error");
    }
}

// --- Cache API Logic for Offline Surahs ---
async function cacheSurahForOffline(surahId) {
    if (!('caches' in window)) return;

    showToast(currentLanguage === 'ar' ? "جاري الحفظ..." : "Caching for offline...", "info");

    try {
        const cache = await caches.open('quran-surahs-cache-v1');
        const urlsToCache = [
            `https://api.alquran.cloud/v1/surah/${surahId}/quran-uthmani`
        ];

        const trans = translationSelect.value;
        if (trans !== 'none') {
            urlsToCache.push(`https://api.alquran.cloud/v1/surah/${surahId}/${trans}`);
        }

        const reciter = reciterSelect.value;
        if (reciter !== 'none') {
            const audioUrl = getAudioUrl(reciter, surahId, true);
            urlsToCache.push(audioUrl);
        }

        // Cache each URL individually to ensure partial success doesn't fail the whole block
        for (const url of urlsToCache) {
            try {
                const response = await fetch(url);
                if (response.ok) {
                    await cache.put(url, response);
                }
            } catch (e) {
                console.warn(`Failed to cache individual URL: ${url}`, e);
            }
        }

        showToast(currentLanguage === 'ar' ? "تم الحفظ بنجاح" : "Saved successfully!", "success");
    } catch (err) {
        console.error("Caching failed:", err);
        showToast("Failed to save for offline.", "error");
    }
}

async function isUrlCached(url) {
    if (!('caches' in window)) return false;
    const cache = await caches.open('quran-surahs-cache-v1');
    const response = await cache.match(url);
    return !!response;
}

function saveLastRead(surahId, ayahId = null) {
    localStorage.setItem("lastRead", JSON.stringify({ surahId, ayahId, timestamp: Date.now() }));
}

function jumpToAyah() {
    const input = document.getElementById("jump-ayah-input");
    const ayahId = parseInt(input.value);
    if (isNaN(ayahId) || ayahId < 1) return;
    jumpToAyahNumber(ayahId);
}

function jumpToAyahNumber(ayahId) {
    const ayahEl = document.querySelector(`.ayah-container-full-surah[data-ayah-id="${ayahId}"]`);
    if (ayahEl) {
        ayahEl.scrollIntoView({ behavior: "smooth", block: "center" });
        ayahEl.classList.add("ayah-highlight");
        setTimeout(() => ayahEl.classList.remove("ayah-highlight"), 3000);
    } else {
        showToast("Ayah not found in this Surah.", "info");
    }
}

async function copyAyahToClipboard(text, translation, reference) {
    const fullText = `${text}\n\n${translation}\n\n(${reference})`;
    try {
        await navigator.clipboard.writeText(fullText);
        showToast("Ayah copied to clipboard!", "success");
    } catch (err) {
        console.error("Failed to copy:", err);
        showToast("Failed to copy Ayah.", "error");
    }
}

function setTheme(theme) {
    applyTheme(theme);
    // Sync desktop buttons if they exist
    const desktopButtons = document.querySelectorAll("#theme-select-buttons button");
    desktopButtons.forEach(btn => btn.classList.toggle("active", btn.dataset.theme === theme));

    // Sync mobile buttons
    const mobileButtons = document.querySelectorAll("#mobile-theme-select-buttons button");
    mobileButtons.forEach(btn => btn.classList.toggle("active", btn.dataset.theme === theme));

    localStorage.setItem("theme", theme);
}

function closeAllSidebars() {
    infoSidebar.classList.remove("open"), settingsSidebar.classList.remove("open"), openInfoBtn.classList.remove("open"), headerSettingsBtn.classList.remove("open")
}

function updateBreadcrumbs(e) {
    if (breadcrumbsContainer) {
        let t = [`<span style="cursor:pointer;" onclick="resetToHomeView()">${translations[currentLanguage].home}</span>`];
        e && e.length > 0 && e.forEach(e => {
            t.push(`<i class="fa-solid fa-chevron-right" style="font-size:10px; margin:0 5px; opacity:0.5;"></i>`), t.push(`<span>${e}</span>`)
        }), breadcrumbsContainer.innerHTML = t.join("")
    }
}

function highlightAyah(ayahId) {
    document.querySelectorAll(".ayah-container-full-surah, .ayah-block").forEach(el => el.classList.remove("ayah-highlight"));
    const ayahEl = document.querySelector(`.ayah-container-full-surah[data-ayah-id="${ayahId}"]`);
    if (ayahEl) {
        ayahEl.classList.add("ayah-highlight");
        ayahEl.scrollIntoView({ behavior: "smooth", block: "center" });
    }
}

function updateFontSize(e) {
    let t = document.querySelectorAll(".ayah-block, #clickable-ayahs-container .ayah-block"),
        a = 38 + 4 * e;
    t.forEach(e => {
        e.style.fontSize = `${a}px`
    });
    let n = document.getElementById("font-preview-text");
    n && (n.style.fontSize = `${22 + 2 * e}px`), fontSizeDisplay.textContent = e, localStorage.setItem("fontSizeLevel", e), (typeof syncMobileSettings === 'function') && syncMobileSettings()
}

function updateFontFamily(e) {
    let t = document.querySelectorAll(".ayah-block, #font-preview-text, #clickable-ayahs-container .ayah-block");
    t.forEach(t => {
        t && (t.style.fontFamily = `'${e}', serif`)
    }), localStorage.setItem("selectedFont", e), document.querySelectorAll("#font-select-buttons button").forEach(t => {
        t.classList.toggle("active", t.dataset.font === e)
    }), (typeof syncMobileSettings === 'function') && syncMobileSettings()
}

function renderSurahCards(e) {
    surahButtonsContainer.innerHTML = "";
    surahButtonsContainer.style.display = 'grid';
    e.forEach(e => {
        let container = document.createElement("div");
        container.className = "surah-card-container";

        let card = document.createElement("div");
        card.className = "surah-card";
        card.dataset.surahId = e.number;

        // Front
        let front = document.createElement("div");
        front.className = "surah-card-front";

        let num = document.createElement("div");
        num.className = "surah-card-number", num.textContent = convertToEasternArabic(e.number);

        let details = document.createElement("div");
        details.className = "surah-card-details";

        let name = document.createElement("h3");
        name.className = "surah-card-name", name.textContent = "en" === currentLanguage ? e.englishName : e.name;

        let info = document.createElement("p");
        info.className = "surah-card-info", info.textContent = `${convertToEasternArabic(e.numberOfAyahs)} ${translations[currentLanguage].ayahs_plural}`;

        details.appendChild(name), details.appendChild(info);

        let controls_div = document.createElement("div");
        controls_div.className = "surah-card-controls";

        let playBtn = document.createElement("button");
        playBtn.className = "surah-card-play-btn";
        playBtn.innerHTML = '<i class="fa-solid fa-play"></i>';
        playBtn.onclick = (event) => {
            event.stopPropagation();
            surahSelect.value = e.number;
            fetchSurahContent(e.number);
            prepareAudioSource();
            updateDisplayVisibility();
            setTimeout(() => { if (surahAudio.paused) surahAudio.play(); }, 500);
        };

        let dlBtn = document.createElement("button");
        dlBtn.className = "surah-card-dl-btn";
        dlBtn.innerHTML = '<i class="fa-solid fa-download"></i>';
        dlBtn.onclick = (event) => {
            event.stopPropagation();
            const trigger = document.getElementById('download-trigger-btn');
            if (trigger) {
                surahSelect.value = e.number;
                fetchSurahContent(e.number);
                prepareAudioSource();
                updateDisplayVisibility();
                trigger.click(); // Open player dropdown
            }
        };

        let favBtn = document.createElement("button");
        favBtn.className = "surah-fav-btn";
        favBtn.innerHTML = favoriteSurahsList.some(f => f.surahId == e.number) ? '<i class="fa-solid fa-heart"></i>' : '<i class="fa-regular fa-heart"></i>';
        favBtn.onclick = (event) => {
            event.stopPropagation();
            toggleFavoriteSurahOnly(e.number, favBtn);
        };

        let icon = document.createElement("i");
        icon.className = "fa-solid fa-book-open surah-card-icon";
        front.appendChild(num), front.appendChild(details), front.appendChild(icon), front.appendChild(favBtn);
        // Back
        let back = document.createElement("div");
        back.className = "surah-card-back";
        back.innerHTML = `
          <h4>${e.englishNameTranslation}</h4>
          <p>Revelation: ${e.revelationType}</p>
          <p>Read Surah <i class="fa-solid fa-arrow-right"></i></p>
        `;

        card.appendChild(front), card.appendChild(back);
        container.appendChild(card);
        surahButtonsContainer.appendChild(container);

        // Add click listener to the card
        card.addEventListener("click", () => {
            surahSelect.value = e.number;
            fetchSurahContent(e.number);
            prepareAudioSource();
            updateDisplayVisibility();
            // Update last read when surah is opened
            saveLastRead(e.number);
            // Refresh dashboard
            checkLastRead();
        });
    })
}

function sortAndRenderSurahs() {
    let e = [...surahsData];
    e.sort((e, t) => "number" === currentSort.by ? e.number - t.number : 0), "desc" === currentSort.order && e.reverse(), renderSurahCards(e)
}

function updateSurahSelectOptions() {
    let e = surahSelect.options;
    for (let t = 0; t < e.length; t++) {
        let a = e[t];
        if (a.value && "none" !== a.value) {
            let n = surahsData.find(e => e.number == a.value);
            n && (a.textContent = "en" === currentLanguage ? `${n.number}. ${n.englishName}` : `${n.number}. ${n.name}`)
        }
    }
}
async function fetchAndDisplaySurahs() {
    try {
        surahSelect.innerHTML = '<option value="none">Loading Surahs...</option>';
        surahButtonsContainer.innerHTML = Array(12).fill('<div class="skeleton skeleton-card"></div>').join("");

        let data;
        try {
            // Priority 1: Local API Data
            let localRes = await fetch("https://api-islamicly-network.netlify.app/api_data/surahs.json");
            if (localRes.ok) {
                let json = await localRes.json();
                data = json.data;
            } else throw new Error("Local failed");
        } catch (e) {
            // Priority 2: Network
            let eRes = await fetch("https://api.alquran.cloud/v1/surah");
            let t = await eRes.json();
            if (200 !== t.code) throw Error("Failed to fetch surahs");
            data = t.data;
        }

        surahsData = data;
        surahSelect.innerHTML = '<option value="none" data-lang-key="select_surah">Select Surah</option>';
        surahsData.forEach(e => {
            let t = document.createElement("option");
            t.value = e.number;
            t.textContent = "en" === currentLanguage ? `${e.number}. ${e.englishName}` : `${e.number}. ${e.name}`;
            surahSelect.appendChild(t);
        });
        sortAndRenderSurahs();
    } catch (a) {
        console.error("Error fetching surah list:", a);
        surahButtonsContainer.innerHTML = '<p style="text-align: center; color: #e74c3c;">Error loading surahs. Please try again later.</p>';
    }
}

async function fetchSurahContent(e) {
    if (!navigator.onLine) {
        const cached = await isUrlCached(`https://api.alquran.cloud/v1/surah/${e}/quran-uthmani`);
        if (!cached) {
            showToast(currentLanguage === 'ar' ? "هذه السورة غير متوفرة بدون إنترنت" : "This Surah is not available offline.", "warning");
            return;
        }
    }
    let t = translationSelect.value;
    try {
        surahDisplay.innerHTML = `
          <div class="skeleton skeleton-text" style="width: 40%; margin: 20px auto;"></div>
          <div class="skeleton skeleton-text" style="width: 60%; margin: 10px auto;"></div>
          <div id="full-surah-container">
            ${Array(5).fill('<div class="skeleton skeleton-card" style="height: 60px;"></div>').join("")}
          </div>
        `;
        let n;
        try {
            // Priority 1: Local
            let localRes = await fetch(`https://api-islamicly-network.netlify.app/api_data/surah/${e}/uthmani.json`);
            if (localRes.ok) n = await localRes.json();
            else throw new Error("Local failed");
        } catch (err) {
            let a = await fetch(`https://api.alquran.cloud/v1/surah/${e}/quran-uthmani`);
            n = await a.json();
        }

        if (200 !== n.code || !n.data) throw Error("Arabic surah could not be fetched.");

        let s = null;
        if ("none" !== t) {
            try {
                // Priority 1: Local
                let localRes = await fetch(`https://api-islamicly-network.netlify.app/api_data/surah/${e}/${t}.json`);
                if (localRes.ok) s = await localRes.json();
                else throw new Error("Local failed");
            } catch (err) {
                let r = await fetch(`https://api.alquran.cloud/v1/surah/${e}/${t}`);
                s = await r.json();
            }
        }
        let i = "en" === currentLanguage ? n.data.englishName : n.data.name;
        document.title = `Islamicly | ${i}`, updateBreadcrumbs([i]);
        let l = `
            <div class="surah-header-premium">
              <h2 style="text-align: center; margin-bottom: 5px;">${i}</h2>
              <div class="surah-meta-pill">
                <div style="display: flex; flex-wrap: wrap; justify-content: center; align-items: center; gap: 8px; direction: ltr;">
                  <span>${n.data.englishName}</span> &bull; 
                  <span>${n.data.revelationType}</span> &bull; 
                  <span>${n.data.numberOfAyahs} Ayahs</span>
                </div>
                <div class="jump-to-ayah-container" dir="${currentLanguage === 'ar' ? 'rtl' : 'ltr'}" style="display: inline-flex; flex-wrap: wrap; justify-content: center; gap: 10px; padding: 10px; max-width: 100%;">
                  <span data-lang-key="jump_to_ayah" style="font-size: 16px; opacity: 0.9; white-space: nowrap;">${translations[currentLanguage].jump_to_ayah}</span>
                  <input type="number" id="jump-ayah-input" min="1" max="${n.data.numberOfAyahs}" placeholder="#" style="width: 70px; background: transparent; border: none; text-align: center; font-size: 18px; font-weight: bold; outline: none; padding: 8px;" dir="ltr">
                  <div style="display: flex; gap: 8px; align-items: center;">
                    <button class="play-button" style="width: 44px; height: 44px; border-radius: 50%; padding: 0; min-width: auto; background: #1a73e8; color: white; display: flex; align-items: center; justify-content: center; box-shadow: 0 4px 6px rgba(0,0,0,0.1);" onclick="jumpToAyah()"><i class="fa-solid ${currentLanguage === 'ar' ? 'fa-arrow-left' : 'fa-arrow-right'}" style="font-size: 16px;"></i></button>
                    <button title="Jump to Last Stopped Ayah" onclick="jumpToLastStopped('${e}')" style="width: 44px; height: 44px; border-radius: 50%; border:none; background: #ff9800; color: white; cursor: pointer; display: flex; align-items: center; justify-content: center; box-shadow: 0 4px 6px rgba(0,0,0,0.1);"><i class="fa-solid fa-clock-rotate-left" style="font-size: 18px;"></i></button>
                    <button title="View Notes / Comments" onclick="showSurahNotes('${e}', '${i}')" style="width: 44px; height: 44px; border-radius: 50%; border:none; background: #9c27b0; color: white; cursor: pointer; display: flex; align-items: center; justify-content: center; box-shadow: 0 4px 6px rgba(0,0,0,0.1);"><i class="fa-solid fa-comment-dots" style="font-size: 18px;"></i></button>
                  </div>
                </div>
              </div>
            </div>
            <hr style="border-color: rgba(255,255,255,0.1); margin: 20px 0;">
            <div id="full-surah-container">
                <div id="clickable-ayahs-container" class="ayah-container-full-surah"></div>
            </div>
        `;
        surahDisplay.innerHTML = l;
        let o = document.getElementById("clickable-ayahs-container");
        n.data.ayahs.forEach(t => {
            let isBismillah = t.text.includes("بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ") && 1 === t.numberInSurah && "1" != e && "9" != e;
            let ayahText = t.text;
            if (isBismillah) {
                ayahText = t.text.replace("بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ", '<img src="https://cdn-islamicly-network.netlify.app/mushafs/bismillah.png" class="bismillah-img" alt="Bismillah">');
            }
            let n = `ayah-block ${isBismillah ? "bismillah" : ""}`,
                s = `ayah-container-full-surah ${isBismillah ? "bismillah-container" : ""}`,
                r = document.createElement("div");
            r.className = s, r.dataset.surahId = e, r.dataset.ayahId = t.numberInSurah;
            r.innerHTML = `
            <div style="display: flex; justify-content: space-between; align-items: flex-start; gap: 10px;">
              <div style="flex: 1; direction: rtl; text-align: right;">
                <span class="${n}">${ayahText}</span>
                ${isBismillah ? "" : `<span class="ayah-number">${convertToEasternArabic(t.numberInSurah)}</span>`}
              </div>
              <div style="display: flex; flex-direction: column; gap: 6px; align-items: center; padding-top: 5px; flex-shrink: 0;">
                <button title="Favorite" onclick="event.stopPropagation(); toggleFavoriteAyah('${e}', '${t.numberInSurah}', this)" style="background: none; border: none; color: #ff4081; cursor: pointer; font-size: 20px; padding: 6px; line-height: 1;">
                  ${favoriteAyahsList.some(f => f.surahId == e && f.ayahId == t.numberInSurah) ? '<i class="fa-solid fa-heart"></i>' : '<i class="fa-regular fa-heart"></i>'}
                </button>
                <button title="Mark" class="ayah-mark-btn ${markedAyahsList.some(f => f.surahId == e && f.ayahId == t.numberInSurah) ? 'active' : ''}" onclick="event.stopPropagation(); toggleMarkAyah('${e}', '${t.numberInSurah}', this)">
                  <i class="fa-${markedAyahsList.some(f => f.surahId == e && f.ayahId == t.numberInSurah) ? 'solid' : 'regular'} fa-bookmark"></i>
                </button>
                <button title="Copy" onclick="event.stopPropagation(); copyAyahToClipboard('${t.text.replace(/'/g, "\\\\\\'").replace(/"/g, '\\"')}', '', '${i}:${t.numberInSurah}')" style="background: none; border: none; color: var(--text-color); cursor: pointer; font-size: 18px; padding: 6px; line-height: 1;"><i class="fa-solid fa-clone"></i></button>
              </div>
            </div>
            <div onclick="event.stopPropagation();" style="display: flex; align-items: center; gap: 8px; margin-top: 12px; width: 100%;">
              <input type="text" id="inline-note-input-${e}-${t.numberInSurah}" placeholder="${currentLanguage === 'ar' ? 'أضف ملاحظة...' : 'Add a note...'}" onclick="event.stopPropagation();" onfocus="event.stopPropagation();" style="flex: 1; background: rgba(128,128,128,0.1); border: 1px solid rgba(128,128,128,0.2); color: var(--text-color); padding: 8px 12px; border-radius: 8px; font-size: 13px; outline: none; font-family: 'Inter', sans-serif;" dir="${currentLanguage === 'ar' ? 'rtl' : 'ltr'}">
              <button onclick="event.stopPropagation(); saveInlineNote('${e}', '${t.numberInSurah}')" style="background: var(--accent-color); color: white; border: none; padding: 8px 14px; border-radius: 8px; font-size: 13px; cursor: pointer; white-space: nowrap; font-family: 'Inter', sans-serif;">${currentLanguage === 'ar' ? 'حفظ' : 'Save'}</button>
            </div>
          `;
            o.appendChild(r);
        }), originalSurahContent = surahDisplay.innerHTML, updateDisplayVisibility(), updateSurahContentDisplay(), attachClickableAyahListener(), updateFontSize(currentFontSize);
        let h = document.querySelector("#font-select-buttons button.active");
        h && updateFontFamily(h.dataset.font)
    } catch (p) {
        surahDisplay.innerHTML = `<p style="text-align: center; direction: ltr;">Error fetching surah: ${p.message}</p>`, console.error("Error:", p)
    }
}
async function populateReciterDropdown() {
    try {
        if (recitersData.length === 0) await fetchReciters();

        const currentVal = reciterSelect.value;
        reciterSelect.innerHTML = "";
        let option = document.createElement("option");
        option.value = "none", option.textContent = currentLanguage === 'ar' ? "لم يتم اختيار قارئ" : "No Reciter Selected", reciterSelect.appendChild(option);

        // Sort based on priority: Haitham > Yasser > Alafasy
        const priorityOrder = ["ar.haithamaldokhin", "ar.yasser_ad-dussary.mp3", "ar.alafasy"];
        const sortedList = [...recitersData].sort((a, b) => {
            const pA = priorityOrder.indexOf(a.identifier);
            const pB = priorityOrder.indexOf(b.identifier);
            if (pA !== -1 && pB !== -1) return pA - pB;
            if (pA !== -1) return -1;
            if (pB !== -1) return 1;
            const nameA = currentLanguage === 'ar' ? (a.name || a.englishName) : a.englishName;
            const nameB = currentLanguage === 'ar' ? (b.name || b.englishName) : b.englishName;
            return nameA.localeCompare(nameB);
        });

        sortedList.forEach(e => {
            let t = document.createElement("option");
            t.value = e.identifier;
            t.textContent = currentLanguage === 'ar' ? (e.name || e.englishName) : e.englishName;
            reciterSelect.appendChild(t);
        });
        reciterSelect.value = currentVal;
    } catch (i) {
        console.error("Error populating reciters:", i), reciterSelect.innerHTML = `<option>${currentLanguage === 'ar' ? "خطأ في تحميل القراء" : "Error loading reciters"}</option>`
    }
}
async function populateContentDropdowns() {
    console.log("Fetching Translation and Tafsir editions...");
    try {
        let nData;
        try {
            let localRes = await fetch("https://api-islamicly-network.netlify.app/api_data/editions.json");
            if (localRes.ok) nData = (await localRes.json()).data;
            else throw new Error("Local failed");
        } catch (e) {
            let eRes = await fetch("https://api.alquran.cloud/v1/edition/format/text");
            nData = (await eRes.json()).data;
        }
        console.log("Editions loaded successfully");
        let a = nData.filter(e => "translation" === e.type),
            n = nData.filter(e => "tafsir" === e.type),
            s = localStorage.getItem("lastTranslation");
        localStorage.getItem("lastTafsir");
        let r = document.createElement("option");
        r.value = "none", r.textContent = "No Translation", translationSelect.appendChild(r), a.forEach(e => {
            let t = document.createElement("option");
            t.value = e.identifier, t.textContent = e.englishName, translationSelect.appendChild(t)
        });
        let i = document.createElement("option");
        i.value = "none", i.textContent = "No Tafsir", tafsirSelect.appendChild(i), n.forEach(e => {
            let t = document.createElement("option");
            t.value = e.identifier, t.textContent = e.englishName, tafsirSelect.appendChild(t)
        })
        s ? translationSelect.value = s : translationSelect.value = "en.asad", tafsirSelect.value = "ar.muyassar"
    } catch (l) {
        console.error("Error fetching editions:", l), translationSelect.innerHTML = "<option>Error loading translations</option>", tafsirSelect.innerHTML = "<p>Error loading tafsirs</p>"
    }
}

function getAudioUrl(t, a, n) {
    let r, i = a.toString().split(":").shift(),
        l = i.padStart(3, "0");

    // Local override checks for all reciters
    if ("ar.haithamaldokhin" === t) return `https://cdn-islamicly-network.netlify.app/reciters/audio/haitham-al-dukhin/${l}.mp3`;
    if ("ar.abdulrasheedsofi" === t) return `https://cdn-islamicly-network.netlify.app/reciters/audio/abdul-rashid-sofi/${l}.mp3`;
    if ("ar.yasser_ad-dussary.mp3" === t) return `https://cdn-islamicly-network.netlify.app/reciters/audio/yasser_ad-dussary/mp3/${l}.mp3`;

    if (t.startsWith("qdc.")) {
        const parts = t.split("."); // qdc.reciter.type
        const recId = parts[1];
        const type = parts[2];
        return `https://cdn-islamicly-network.netlify.app/reciters/audio/${recId}/${type}/${l}.mp3`;
    }

    if (t === "quran.maher_almu3aiqly") return `https://cdn-islamicly-network.netlify.app/reciters/audio/maher_almu3aiqly/${l}.mp3`;
    if (t === "quran.ahmed_al-ajamy") return `https://cdn-islamicly-network.netlify.app/reciters/audio/ahmed_al-ajamy/${l}.mp3`;

    // Fallback if not specifically handled locally above
    return `${n ? "https://cdn.islamic.network/quran/audio-surah" : "https://cdn.islamic.network/quran/audio"}/128/${t}/${a}.mp3`;
}

function showToast(message, type = 'info') {
    let container = document.getElementById('toast-container');
    if (!container) {
        container = document.createElement('div');
        container.id = 'toast-container';
        container.className = 'toast-container';
        document.body.appendChild(container);
    }
    const toast = document.createElement('div');
    toast.className = `toast ${type}`;
    toast.textContent = message;
    container.appendChild(toast);
    setTimeout(() => { if (toast.parentNode) toast.remove(); }, 3500);
}

function playAudioWithFallback(e, t, a, n, s = !1) {
    let r = getAudioUrl(t, a, n);
    if (("ar.haithamaldokhin" === t || "ar.yasseraldossari" === t) && !n) {
        let o = document.getElementById("ayah-audio");
        o && !o.paused && o.pause();
        return
    }
    e.src !== r && (e.src = r);
    let c = () => {
        console.warn("Failed to load primary audio. Trying fallback for standard reciters."), e.removeEventListener("error", c);
        if ("ar.haithamaldokhin" !== t && "ar.yasseraldossari" !== t) {
            let n = `https://cdn.islamic.network/quran/audio-surah/64/${t}/${a}.mp3`;
            e.src !== n && (e.src = n, s && e.play().catch(e => console.error("Fallback playback failed:", e)))
        } else {
            console.error(`Failed to load audio from custom CDN for ${t}. Attempting direct force reload...`);
            // Force reload by clearing and re-setting src with a timestamp to bypass cache/CORS hung state
            const currentSrc = e.src;
            e.src = "";
            setTimeout(() => {
                e.src = currentSrc + (currentSrc.includes('?') ? '&' : '?') + 't=' + Date.now();
                if (s) e.play().catch(err => console.error("Force reload play failed:", err));
            }, 100);
            showToast(`Error loading audio for ${t}. Attempting recovery...`, "info");
        }
    };
    e.addEventListener("error", c, {
        once: !0
    }), s && e.play().catch(t => {
        console.error("Audio playback failed:", t), e.removeEventListener("error", c)
    })
}



const RECITER_IMAGE_MAP = {
    'ar.haithamaldokhin': 'haitham-dokin-profile.jpg',
    'ar.alafasy': 'mishary-rashid-alafasy-profile.jpeg',
    'ar.yasser_ad-dussary.mp3': 'yasser-aldosari-profile.png',
    'ar.abdulrasheedsofi': 'abdulrasheed-sofi-profile.jpg',
    'qdc.abdul_baset.mujawwad': 'abdelbasset-profile.png',
    'qdc.abdul_baset.murattal': 'abdelbasset-profile.png',
    'qdc.khalil_al_husary.murattal': 'mahmoud-khalil-al-hussary-profile.png',
    'qdc.khalil_al_husary.muallim': 'mahmoud-khalil-al-hussary-profile.png',
    'qdc.siddiq_minshawi.murattal': 'mohamed-siddiq-el-minshawi-profile.png',
    'qdc.siddiq_minshawi.kids_repeat': 'mohamed-siddiq-el-minshawi-profile.png',
    'qdc.hani_ar_rifai.murattal': 'hani-ar-rifai-profile.jpeg',
    'qdc.abdurrahmaan_as_sudais.murattal': 'abdul-rahman-al-sudais-profile.png',
    'quran.maher_almu3aiqly': 'Maher-al-Muaiqly-profile.png',
    'quran.ahmed_al-ajamy': 'Ahmed-ibn-Ali-al-Ajmy-profile.png',
};

function hapticFeedback(style) {
    if (window.navigator && window.navigator.vibrate) {
        if (style === 'heavy') window.navigator.vibrate([10, 30, 10]);
        else if (style === 'medium') window.navigator.vibrate(10);
        else window.navigator.vibrate(5);
    }
}

async function prepareAudioSource() {
    let e = surahSelect.value,
        t = reciterSelect.value;
    if ("none" === e || "none" === t) {
        surahAudio.src = "";
        return
    }

    if (!navigator.onLine) {
        const audioUrl = getAudioUrl(t, e, true);
        const cached = await isUrlCached(audioUrl);
        if (!cached) {
            showToast(currentLanguage === 'ar' ? "الصوت غير متوفر بدون إنترنت" : "Audio not available offline.", "warning");
            return;
        }
    }

    playAudioWithFallback(surahAudio, t, e, !0, !1);
    updatePlayerTitle();

    // --- Reciter Image Update ---
    const imgEl = document.getElementById('player-reciter-img');
    const fileName = RECITER_IMAGE_MAP[t];
    if (imgEl && fileName) {
        imgEl.src = `https://cdn-islamicly-network.netlify.app/reciters/${fileName}`;
        imgEl.style.display = 'block';
    } else if (imgEl) {
        imgEl.style.display = 'none';
    }

    // --- MediaSession (Casting/External Controls) ---
    updateMediaSession(t, e);
}

function updateMediaSession(reciterId, surahId) {
    if ('mediaSession' in navigator) {
        const surah = surahsData.find(s => s.number == surahId);
        const sName = surah ? (currentLanguage === 'ar' ? surah.name : surah.englishName) : `Surah ${surahId}`;
        const rName = getReciterName(reciterId);
        const imgUrl = getReciterImage(reciterId);

        navigator.mediaSession.metadata = new MediaMetadata({
            title: sName,
            artist: rName,
            album: 'Islamicly.net',
            artwork: [
                { src: imgUrl, sizes: '96x96', type: 'image/png' },
                { src: imgUrl, sizes: '128x128', type: 'image/png' },
                { src: imgUrl, sizes: '192x192', type: 'image/png' },
                { src: imgUrl, sizes: '256x256', type: 'image/png' },
                { src: imgUrl, sizes: '384x384', type: 'image/png' },
                { src: imgUrl, sizes: '512x512', type: 'image/png' },
            ]
        });

        navigator.mediaSession.setActionHandler('play', () => surahAudio.play());
        navigator.mediaSession.setActionHandler('pause', () => surahAudio.pause());
        navigator.mediaSession.setActionHandler('previoustrack', () => playPreviousSurah());
        navigator.mediaSession.setActionHandler('nexttrack', () => playNextSurah());
    }
}

function updatePlayerTitle() {
    let e = surahSelect.options[surahSelect.selectedIndex];
    if (!e || "none" === e.value || 0 === surahsData.length) return;
    let t = surahsData.find(t => t.number == e.value),
        a = reciterSelect.options[reciterSelect.selectedIndex].textContent;
    if (t) {
        let n = "en" === currentLanguage ? t.englishName : t.name;
        playerTitle.textContent = `${a} - ${n}`
    }
}

function updateDisplayVisibility() {
    let e = surahSelect.value,
        t = searchBar.value.trim();
    // Clear inline display so CSS @media controls mobile-only visibility
    prayerTimesContainer.style.display = "";
    "" !== t ? (controlsContainer.style.display = "none", surahListControls.style.display = "none", surahButtonsContainer.style.display = "none", juzContainer.style.display = "none", surahDisplay.style.display = "none", searchResultsContainer.style.display = "block", prayerTimesContainer.style.display = "none") : (searchResultsContainer.style.display = "none", "none" === e ? (controlsContainer.style.display = "none", surahListControls.style.display = "flex", surahButtonsContainer.style.display = "grid", juzContainer.style.display = "none", surahDisplay.style.display = "none") : (controlsContainer.style.display = "flex", surahListControls.style.display = "none", reciterSelect.value, surahButtonsContainer.style.display = "none", juzContainer.style.display = "none", surahDisplay.style.display = "block", prayerTimesContainer.style.display = "none"))
}
async function displaySingleAyahAndTafsir(e, t) {
    let a = tafsirSelect.value,
        n = translationSelect.value;
    reciterSelect.value;
    try {
        hideAllListContainers();
        surahDisplay.innerHTML = '<p style="text-align: center; direction: ltr;"><span>Loading Ayah and Content...</span><i class="fa-solid fa-spinner fa-spin-pulse"></i></p>';
        surahDisplay.style.display = 'block';
        let s = ["quran-uthmani"];
        "none" !== a && s.push(a), "none" !== n && s.push(n);

        let i;
        try {
            // Local fallback logic for single ayah view is more complex because of edition combinations.
            // However, we can at least try to fetch each edition locally if it's stored that way.
            // For now, let's keep the network request but wrap it in an offline check or local attempt
            // since the downloader script downloads the full surahs locally.
            // If offline, we should ideally reconstruct this from the full surah JSON which we DO have.

            let r = await fetch(`https://api.alquran.cloud/v1/ayah/${e}:${t}/editions/${s.join(",")}`);
            i = await r.json();
        } catch (err) {
            // If network fails (offline), we try to get data from the full surah JSONs already saved
            console.log("Single ayah network failed, attempting local surah reconstruction...");
            let localSurahRes = await fetch(`https://api-islamicly-network.netlify.app/api_data/surah/${e}/uthmani.json`);
            if (localSurahRes.ok) {
                let surahData = await localSurahRes.json();
                let ayah = surahData.data.ayahs.find(a => a.numberInSurah == t);
                if (ayah) {
                    // Create a mock response object consistent with api.alquran.cloud
                    i = {
                        code: 200,
                        status: "OK",
                        data: [
                            { identifier: "quran-uthmani", text: ayah.text, number: ayah.number, edition: { identifier: "quran-uthmani" } }
                        ]
                    };
                    // Try to add translation if present locally
                    if ("none" !== n) {
                        try {
                            let transRes = await fetch(`https://api-islamicly-network.netlify.app/api_data/surah/${e}/${n}.json`);
                            if (transRes.ok) {
                                let transData = await transRes.json();
                                let transAyah = transData.data.ayahs.find(a => a.numberInSurah == t);
                                if (transAyah) i.data.push({ identifier: n, text: transAyah.text, edition: { identifier: n } });
                            }
                        } catch (e) { }
                    }
                }
            }
        }

        if (!i || 200 !== i.code) throw Error("Ayah data could not be fetched.");
        let l = i.data.find(e => "quran-uthmani" === e.edition.identifier),
            o = i.data.find(e => e.edition.identifier === a),
            c = i.data.find(e => e.edition.identifier === n);
        if (!l) throw Error("Ayah text could not be found.");
        let d = l.text,
            u = l.number,
            h = o?.text || "No Tafsir Selected",
            p = c?.text || "No Translation Selected.",
            y = `
                    <div class="single-ayah-tafsir-container">
                        <div class="ayah-view-container">
                            <h3 data-lang-key="ayah">الآية</h3>
                            <p class="ayah-block">${d} <span class="ayah-number">${convertToEasternArabic(t)}</span></p>
                            <div class="ayah-controls">
                                 <button id="play-ayah-audio-btn" data-ayah-number-quran="${u}" class="play-button" style="width: auto;">
                                     <i class="fa-solid fa-play"></i> <span data-lang-key="listen">استمع</span>
                                </button>
                                 <button id="download-ayah-btn" class="play-button" style="width: auto; background-color: #28a745;">
                                     <i class="fa-solid fa-download"></i> <span data-lang-key="download">تحميل</span>
                                 </button>
                                <button id="back-to-surah-btn" data-lang-key="back_to_surah">العودة إلى السورة</button>
                            </div>
                        </div>
                        <div class="content-view-container">
                            <div class="toggle-buttons">
                                <button class="toggle-button" data-content-type="tafsir" data-lang-key="tafsir">التفسير</button>
                                <button class="toggle-button" data-content-type="translation" data-lang-key="translation">الترجمة</button>
                            </div>
                            <h3 id="content-title" data-lang-key="tafsir">التفسير</h3>
                            <p id="content-text" class="content-text">${h}</p>
                        </div>
                    </div>
                `;
        let surahName = translations[currentLanguage].surah + " " + (currentLanguage === "ar" ? convertToEasternArabic(e) : e);
        if (surahsData.length > 0) {
            let sData = surahsData.find(sd => sd.number == e);
            if (sData) surahName = currentLanguage === "ar" ? sData.name : sData.englishName;
        }
        surahDisplay.innerHTML = y, setLanguage(currentLanguage), surahAudio.paused || surahAudio.pause(),
            updateBreadcrumbs([
                surahName,
                translations[currentLanguage].ayah + " " + (currentLanguage === "ar" ? convertToEasternArabic(t) : t)
            ]),
            document.getElementById("back-to-surah-btn").addEventListener("click", () => {
                let e = document.getElementById("ayah-audio");
                e && !e.paused && e.pause(), surahDisplay.innerHTML = originalSurahContent, updateDisplayVisibility(), updateSurahContentDisplay(), attachClickableAyahListener()
            });
        let g = document.querySelector('.toggle-button[data-content-type="tafsir"]'),
            m = document.querySelector('.toggle-button[data-content-type="translation"]'),
            f = document.getElementById("content-text"),
            S = document.getElementById("content-title"),
            v = document.querySelector(".content-view-container");

        function b(e) {
            g.classList.remove("active"), m.classList.remove("active"), v.classList.remove("ltr-content", "rtl-content"), "tafsir" === e ? (g.classList.add("active"), S.textContent = translations[currentLanguage].tafsir, f.textContent = h, v.classList.add("rtl-content")) : "translation" === e && (m.classList.add("active"), S.textContent = translations[currentLanguage].translation, f.textContent = p, v.classList.add("ltr-content"))
        }
        g.classList.add("active"), g.addEventListener("click", () => b("tafsir")), m.addEventListener("click", () => b("translation"));
        let L = document.getElementById("play-ayah-audio-btn"),
            E = document.getElementById("ayah-audio"),
            D = document.getElementById("download-ayah-btn"),
            C_btn = document.getElementById("copy-ayah-btn");
        if (C_btn) {
            C_btn.addEventListener("click", () => copyAyahToClipboard(d, p, `${surahName} ${t}`));
        }
        if (D) {
            D.addEventListener("click", () => {
                const rId = reciterSelect.value;
                if ("none" !== rId) {
                    const reciter = recitersData.find(r => r.identifier === rId);
                    const rName = currentLanguage === 'ar' ? reciter.name : reciter.englishName;
                    const surah = surahsData.find(s => s.number == e);
                    const sName = currentLanguage === 'ar' ? surah.name : surah.englishName;
                    const filename = `Islamicly - ${rName} - ${sName} - ${e}.mp3`;
                    const url = getAudioUrl(rId, u, false);
                    downloadAudioFile(url, filename);
                } else {
                    showToast(currentLanguage === 'ar' ? "يرجى اختيار قارئ أولاً" : "Please select a reciter first.", "info");
                }
            });
        }
        if (L && E) {
            if (L && E) {
                L.addEventListener("click", () => {
                    let e = L.dataset.ayahNumberQuran;
                    E.src.includes(e) && !E.paused ? E.pause() : playAudioWithFallback(E, "ar.alafasy", e, !1, !0)
                });
                let B = () => {
                    let e = translations[currentLanguage].listen,
                        t = translations[currentLanguage].stop;
                    L.innerHTML = E.paused || E.ended ? `<i class="fa-solid fa-play"></i> <span>${e}</span>` : `<i class="fa-solid fa-pause"></i> <span>${t}</span>`
                };
                E.addEventListener("play", B), E.addEventListener("pause", B), E.addEventListener("ended", B)
            }
            let k = () => {
                let e = translations[currentLanguage].listen,
                    t = translations[currentLanguage].stop;
                L.innerHTML = E.paused || E.ended ? `<i class="fa-solid fa-play"></i> <span>${e}</span>` : `<i class="fa-solid fa-pause"></i> <span>${t}</span>`
            };
            E.addEventListener("play", k), E.addEventListener("pause", k), E.addEventListener("ended", k)
        }
        updateFontSize(currentFontSize);
        let C = document.querySelector("#font-select-buttons button.active");
        C && updateFontFamily(C.dataset.font)
    } catch (A) {
        surahDisplay.innerHTML = `<p style="text-align: center; direction: ltr;">Error: ${A.message}</p>`, console.error("Error:", A)
    }
}
async function searchAyahs(e) {
    if ("" === e.trim()) {
        searchResultsContainer.innerHTML = "", updateDisplayVisibility();
        return
    }
    searchResultsContainer.innerHTML = '<p style="text-align: center; direction: ltr;"><span>Searching...</span><i class="fa-solid fa-spinner fa-spin-pulse"></i></p>', updateDisplayVisibility();
    let t = searchLangSelect.value,
        a = `https://api.alquran.cloud/v1/search/${encodeURIComponent(e)}/all/${t}`;
    try {
        let n = await fetch(a),
            s = await n.json();
        if (200 !== s.code || !s.data || !s.data.matches || 0 === s.data.matches.length) {
            searchResultsContainer.innerHTML = `<p style="text-align: center;">No results found for "${e}".</p>`;
            return
        }
        let r = "";
        s.data.matches.forEach(a => {
            let n;
            if ("quran-uthmani" === t) {
                let s = createDiacriticInsensitiveRegex(e);
                n = a.text.replace(s, e => `<span class="highlight">${e}</span>`)
            } else {
                let i = e.replace(/[-\/\\^$*+?.()|[\]{}]/g, "\\$&"),
                    l = RegExp(i, "gi");
                n = a.text.replace(l, e => `<span class="highlight">${e}</span>`)
            }
            let o = a.surah.englishName,
                c = a.numberInSurah,
                d = a.surah.number;
            r += `
                        <div class="search-result-item" data-surah-id="${d}">
                            <div class="search-result-ayah" style="${"quran-uthmani" === t ? "direction: rtl; text-align: right;" : "direction: ltr; text-align: left;"}">${n}</div>
                            <div class="search-result-info">Surah: ${o} | Ayah: ${c}</div>
                        </div>
                    `
        }), searchResultsContainer.innerHTML = r
    } catch (i) {
        console.error("Error during search:", i), searchResultsContainer.innerHTML = '<p style="text-align: center;">An error occurred during search. Please try again.</p>'
    }
}

function updateSurahContentDisplay() {
    const isTafsirDisabled = localStorage.getItem("isTafsirDisabled") === "true";
    const jumpToContainer = document.querySelector(".jump-to-ayah-container");
    if (jumpToContainer) {
        jumpToContainer.style.display = isTafsirDisabled ? "none" : "flex";
    }
    tafsirToggleSwitch.checked = isTafsirDisabled;
    const fullContainer = document.getElementById("full-surah-container");
    if (fullContainer) {
        if (tafsirToggleSwitch.checked) {
            fullContainer.classList.add("compact-mode");
        } else {
            fullContainer.classList.remove("compact-mode");
        }
    }
}

function attachClickableAyahListener() {
    let e = document.getElementById("clickable-ayahs-container");
    e && e.addEventListener("click", e => {
        if (tafsirToggleSwitch.checked) return;
        let t = e.target.closest(".ayah-container-full-surah");
        if (t) {
            let a = t.dataset.ayahId,
                n = t.dataset.surahId;
            displaySingleAyahAndTafsir(n, a)
        }
    })
}
async function fetchAndDisplayJuzs() {
    // Professional skeleton loader
    let skeletonHtml = '<div style="padding: 20px;">';
    skeletonHtml += '<div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(50px, 1fr)); gap: 10px; margin-bottom: 30px;">';
    for (let i = 0; i < 30; i++) {
        skeletonHtml += `<div style="height: 50px; border-radius: 12px; background: linear-gradient(110deg, rgba(128,128,128,0.1) 8%, rgba(128,128,128,0.2) 18%, rgba(128,128,128,0.1) 33%); background-size: 200% 100%; animation: shimmer 1.5s linear infinite;"></div>`;
    }
    skeletonHtml += '</div>';
    for (let i = 0; i < 6; i++) {
        skeletonHtml += `
          <div style="display: flex; gap: 15px; margin-bottom: 15px; padding: 15px; background: rgba(128,128,128,0.05); border-radius: 16px;">
            <div style="width: 45px; height: 45px; border-radius: 50%; background: linear-gradient(110deg, rgba(128,128,128,0.1) 8%, rgba(128,128,128,0.2) 18%, rgba(128,128,128,0.1) 33%); background-size: 200% 100%; animation: shimmer 1.5s linear infinite;"></div>
            <div style="flex: 1; display: flex; flex-direction: column; gap: 8px;">
              <div style="width: 60%; height: 14px; border-radius: 6px; background: linear-gradient(110deg, rgba(128,128,128,0.1) 8%, rgba(128,128,128,0.2) 18%, rgba(128,128,128,0.1) 33%); background-size: 200% 100%; animation: shimmer 1.5s linear infinite;"></div>
              <div style="width: 40%; height: 10px; border-radius: 5px; background: linear-gradient(110deg, rgba(128,128,128,0.1) 8%, rgba(128,128,128,0.2) 18%, rgba(128,128,128,0.1) 33%); background-size: 200% 100%; animation: shimmer 1.5s linear infinite;"></div>
            </div>
          </div>
        `;
    }
    skeletonHtml += '</div>';
    juzContainer.innerHTML = skeletonHtml;
    juzContainer.style.display = 'block';
    hideAllListContainers();
    juzContainer.style.display = 'block';

    try {
        let e = [];
        for (let t = 1; t <= 30; t++) {
            let a = await fetch(`https://api.alquran.cloud/v1/juz/${t}/quran-uthmani`);
            if (!a.ok) throw Error(`Failed to fetch Juz ${t}`);
            e.push(await a.json()), await delay(50)
        }
        juzsData = e.map(e => e.data), renderJuzs()
    } catch (n) {
        console.error("Error fetching Juz data:", n), juzContainer.innerHTML = '<p style="text-align: center; color: #e74c3c; direction: ltr;">Error loading Juzs. Please try again later.</p>'
    }
}

function renderJuzs(activeJuz = null) {
    if (!surahsData.length) {
        setTimeout(() => renderJuzs(activeJuz), 100);
        return
    }
    juzContainer.innerHTML = "";

    // Render Juz Map Grid
    let juzMap = document.createElement("div");
    juzMap.className = "juz-map-grid";
    for (let i = 1; i <= 30; i++) {
        let item = document.createElement("div");
        item.className = `juz-map-item ${activeJuz == i ? "active" : ""}`;
        item.textContent = convertToEasternArabic(i);
        item.addEventListener("click", () => renderJuzs(i));
        juzMap.appendChild(item);
    }
    juzContainer.appendChild(juzMap);

    if (activeJuz) {
        let e = juzsData[activeJuz - 1];
        if (!e) return;
        let t = {};
        e.ayahs.forEach(e => {
            if (!t[e.surah.number]) {
                let a = surahsData.find(t => t.number === e.surah.number);
                t[e.surah.number] = {
                    ...e.surah,
                    numberOfAyahs: a ? a.numberOfAyahs : "N/A"
                }
            }
        });
        let a = document.createElement("div");
        a.className = "juz-section";
        let n = `
                    <div class="juz-header">
                        <h3>${translations[currentLanguage].juz} ${convertToEasternArabic(e.number)}</h3>
                    </div>
                    <div class="juz-surah-cards">
                `;
        Object.values(t).sort((e, t) => e.number - t.number).forEach(e => {
            let t = "en" === currentLanguage ? e.englishName : e.name;
            let aName = e.name.replace("سُورَةُ ٱلْ", "");
            let englishTranslation = e.englishNameTranslation || "Translation";
            let revelation = e.revelationType || "Unknown";
            n += `
                    <div class="surah-card-container">
                        <div class="surah-card" data-surah-id="${e.number}">
                            <div class="surah-card-front">
                                <div class="surah-card-number">${convertToEasternArabic(e.number)}</div>
                                <div class="surah-card-details">
                                    <h3 class="surah-card-name">${t}</h3>
                                    <p class="surah-card-info">${convertToEasternArabic(e.numberOfAyahs)} ${translations[currentLanguage].ayahs_plural}</p>
                                </div>
                                <div class="surah-card-name-icon">${aName}</div>
                            </div>
                            <div class="surah-card-back">
                                <h4>${englishTranslation}</h4>
                                <p>Revelation: ${revelation}</p>
                                <p>Read Surah <i class="fa-solid fa-arrow-right"></i></p>
                            </div>
                        </div>
                    </div>`
        }), n += "</div>", a.innerHTML = n, juzContainer.appendChild(a)
    }
}

function playNextSurah() {
    let e = surahSelect.selectedIndex + 1;
    e >= surahSelect.options.length && (e = 1), surahSelect.selectedIndex = e, surahSelect.dispatchEvent(new Event("change")), setTimeout(() => surahAudio.play(), 500)
}

function playPreviousSurah() {
    let e = surahSelect.selectedIndex - 1;
    e < 1 && (e = surahSelect.options.length - 1), surahSelect.selectedIndex = e, surahSelect.dispatchEvent(new Event("change")), setTimeout(() => surahAudio.play(), 500)
}

let recitersData = [];
let recitersDescriptions = {};

async function fetchReciters() {
    // Static-only reciter list — no external API needed
    recitersData = [
        { identifier: "ar.haithamaldokhin", englishName: "Haitham Al Dokhin", name: "هيثم الدخين" },
        { identifier: "ar.yasser_ad-dussary.mp3", englishName: "Yasser Al-Dossari", name: "ياسر الدوسري" },
        { identifier: "ar.alafasy", englishName: "Mishary Rashid Alafasy", name: "مشاري راشد العفاسي" },
        { identifier: "ar.abdulrasheedsofi", englishName: "Abdul-Rasheed Sofi", name: "عبد الرشيد الصوفي" },
        { identifier: "qdc.siddiq_minshawi.murattal", englishName: "Siddiq Minshawi (Murattal)", name: "محمد صديق المنشاوي (مرتل)" },
        { identifier: "qdc.siddiq_minshawi.kids_repeat", englishName: "Siddiq Minshawi (Kids Repeat)", name: "محمد صديق المنشاوي (تحفيظ)" },
        { identifier: "qdc.khalil_al_husary.murattal", englishName: "Khalil Al-Husary (Murattal)", name: "محمود خليل الحصري (مرتل)" },
        { identifier: "qdc.khalil_al_husary.muallim", englishName: "Khalil Al-Husary (Muallim)", name: "محمود خليل الحصري (معلم)" },
        { identifier: "qdc.abdul_baset.mujawwad", englishName: "Abdul Baset (Mujawwad)", name: "عبد الباسط عبد الصمد (مجود)" },
        { identifier: "qdc.abdul_baset.murattal", englishName: "Abdul Baset (Murattal)", name: "عبد الباسط عبد الصمد (مرتل)" },
        { identifier: "qdc.hani_ar_rifai.murattal", englishName: "Hani Ar-Rifai (Murattal)", name: "هاني الرفاعي" },
        { identifier: "qdc.abdurrahmaan_as_sudais.murattal", englishName: "Abdurrahmaan As-Sudais (Murattal)", name: "عبد الرحمن السديس" },
        { identifier: "quran.maher_almu3aiqly", englishName: "Maher Al-Muaiqly", name: "ماهر المعيقلي" },
        { identifier: "quran.ahmed_al-ajamy", englishName: "Ahmed Al-Ajamy", name: "أحمد العجمي" }
    ];

    try {
        const res = await fetch('https://api-islamicly-network.netlify.app/api_data/reciters_descriptions.json');
        if (res.ok) {
            recitersDescriptions = await res.json();
        }
    } catch (e) {
        console.warn("Could not load reciter descriptions locally, using defaults.");
    }
}

function getReciterName(id, lang = currentLanguage) {
    let r = recitersData.find(x => x.identifier === id);
    if (!r) return id;
    return lang === 'ar' ? (r.name || r.englishName) : (r.englishName || r.name);
}

function playAudioProfile(surahId, reciterId) {
    const pUrl = getAudioUrl(reciterId, surahId, 0); // we ignore formatting for pure URL creation if possible, getAudioUrl uses surah number
    if (!pUrl) return;
    surahAudio.src = pUrl;
    const sName = surahsData.find(s => s.number == surahId);
    const sTitle = sName ? (currentLanguage === 'ar' ? sName.name : sName.englishName) : `Surah ${surahId}`;
    const rName = getReciterName(reciterId);
    playerTitle.innerHTML = `<span style="font-weight:bold;">${sTitle}</span><br><span style="font-size:12px;opacity:0.8;">${rName}</span>`;

    // --- Reciter Image Update for Profile Play ---
    const imgEl = document.getElementById('player-reciter-img');
    const fileName = RECITER_IMAGE_MAP[reciterId];
    if (imgEl && fileName) {
        imgEl.src = `https://cdn-islamicly-network.netlify.app/reciters/${fileName}`;
        imgEl.style.display = 'block';
    } else if (imgEl) {
        imgEl.style.display = 'none';
    }

    // --- MediaSession ---
    updateMediaSession(reciterId, surahId);

    audioPlayerContainer.classList.add("show");
    surahAudio.play();
    // Keep global tracking in sync without triggering full UI fetch
    surahSelect.value = surahId;
    reciterSelect.value = reciterId;
}

function renderReciterProfile(reciterId) {
    hideAllListContainers();
    const recContainer = document.getElementById('reciter-container');
    recContainer.innerHTML = "";
    recContainer.style.display = "block";

    let r = recitersData.find(x => x.identifier === reciterId);
    if (!r) return;

    const rName = currentLanguage === 'ar' ? r.name : r.englishName;
    const rSub = currentLanguage === 'ar' ? r.englishName : r.name;
    const imgUrl = getReciterImage(reciterId);
    const description = recitersDescriptions[reciterId] || (currentLanguage === 'ar' ? 'استمع إلى 114 سورة كاملة بصوت هذا القارئ، أو قم بتحميلها مباشرة.' : 'Listen to 114 complete Surahs recited by this reciter, or download them directly.');

    let html = `
        <div style="display: flex; flex-direction: column; align-items: center; text-align: center; margin-bottom: 30px;">
          <button onclick="document.querySelector('[data-sort=\\'reciters\\']').click()" style="align-self: flex-start; background: none; border: none; color: #1a73e8; cursor: pointer; font-size: 16px; margin-bottom: 10px;">
             <i class="fa-solid fa-arrow-left"></i> ${currentLanguage === 'ar' ? 'عودة' : 'Back'}
          </button>
          <img src="${imgUrl}" alt="${r.englishName}" style="width: 120px; height: 120px; border-radius: 50%; object-fit: cover; border: 3px solid #1a73e8; margin-bottom: 15px; box-shadow: 0 4px 15px rgba(26,115,232,0.3);">
          <h2 style="margin: 0; font-size: 24px;">${rName}</h2>
          <p style="margin: 5px 0 0 0; color: #888; font-size: 14px;">${rSub}</p>
          <p style="margin: 15px 0 0 0; font-size: 14px; max-width: 600px; line-height: 1.6; text-align: justify; white-space: pre-line; opacity: 0.9;">
             ${description}
          </p>
        </div>
        <div style="display: flex; flex-direction: column; gap: 10px; padding-bottom: 100px;">
      `;

    surahsData.forEach(s => {
        let sName = currentLanguage === 'ar' ? s.name : s.englishName;
        let sEnTrans = s.englishNameTranslation;
        let audioLink = getAudioUrl(reciterId, s.number, 0);
        let dFileName = `Islamicly - ${r.englishName} - ${s.englishName} - ${s.number}.mp3`;

        html += `
          <div style="display: flex; align-items: center; justify-content: space-between; background: rgba(128,128,128,0.1); padding: 12px 15px; border-radius: 12px; cursor: pointer; transition: background 0.2s;">
             <div style="display: flex; align-items: center; gap: 15px; flex: 1;" onclick="playAudioProfile('${s.number}', '${reciterId}')">
                <div style="background: rgba(26, 115, 232, 0.1); color: #1a73e8; width: 36px; height: 36px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold;">
                   ${s.number}
                </div>
                <div>
                   <div style="font-weight: bold; font-size: 16px;">${sName}</div>
                   <div style="font-size: 12px; opacity: 0.7;">${sEnTrans}</div>
                </div>
             </div>
             <div style="display: flex; gap: 10px;">
                <button onclick="downloadAudioFile('${audioLink}', '${dFileName}')" style="background: none; border: none; color: #1a73e8; font-size: 18px; cursor: pointer;">
                   <i class="fa-solid fa-download"></i>
                </button>
                <button onclick="toggleFavoriteSurah('${s.number}', '${reciterId}', this)" style="background: none; border: none; color: #ff4081; font-size: 18px; cursor: pointer;">
                   <i class="fa-regular fa-heart"></i>
                </button>
             </div>
          </div>
        `;
    });
    html += `</div>`;
    recContainer.innerHTML = html;
}

// Notes Logic
function getSurahNotes(surahId) {
    return JSON.parse(localStorage.getItem('notes_surah_' + surahId) || '{}');
}

function saveSurahNotes(surahId, notesObj) {
    localStorage.setItem('notes_surah_' + surahId, JSON.stringify(notesObj));
}

function addAyahNote(surahId, ayahId) {
    let notes = getSurahNotes(surahId);
    let existing = notes[ayahId] || '';
    let prmpt = currentLanguage === 'ar' ? 'أدخل ملاحظتك لهذه الآية:' : 'Enter your note for this Ayah:';
    let comment = prompt(prmpt, existing);
    if (comment !== null) {
        notes[ayahId] = comment.trim();
        if (notes[ayahId] === '') delete notes[ayahId];
        saveSurahNotes(surahId, notes);
        showToast(currentLanguage === 'ar' ? 'تم حفظ الملاحظة' : 'Note saved!', 'success');
        // Update last read implicitly
        saveLastRead(surahId, ayahId);
    }
}

function jumpToLastStopped(surahId) {
    const lr = JSON.parse(localStorage.getItem('lastRead') || '{}');
    if (lr.surahId == surahId && lr.ayahId) {
        document.getElementById('jump-ayah-input').value = lr.ayahId;
        jumpToAyah();
        setTimeout(() => {
            const ayahEl = document.querySelector(`.ayah-container-full-surah[data-ayah-id="${lr.ayahId}"]`);
            if (ayahEl) {
                ayahEl.scrollIntoView({ behavior: 'smooth', block: 'center' });
                ayahEl.classList.add('ayah-highlight');
                setTimeout(() => ayahEl.classList.remove('ayah-highlight'), 2000);
            }
        }, 300);
        showToast(currentLanguage === 'ar' ? 'تم الانتقال لآخر آية توقفت عندها' : 'Jumped to last stopped Ayah', 'info');
    } else {
        showToast(currentLanguage === 'ar' ? 'لا يوجد تاريخ قراءة لهذه السورة' : 'No read history for this Surah', 'error');
    }
}

function showSurahNotes(surahId, surahName) {
    let notes = getSurahNotes(surahId);
    let entries = Object.entries(notes);
    if (entries.length === 0) {
        alert((currentLanguage === 'ar' ? 'لا توجد ملاحظات لسورة ' : 'No notes found for Surah ') + surahName);
        return;
    }
    let display = entries.sort((a, b) => parseInt(a[0]) - parseInt(b[0])).map(n => `Ayah ${n[0]}: ${n[1]}`).join('\n\n');
    alert((currentLanguage === 'ar' ? 'ملاحظاتك لسورة ' : 'Your notes for Surah ') + surahName + ':\n\n' + display);
}

// Favorites Logic
let favoriteSurahs = JSON.parse(localStorage.getItem('favoriteSurahs') || '[]'); // Reciter Audios
let favoriteSurahsList = JSON.parse(localStorage.getItem('favoriteSurahsList') || '[]'); // Just Surahs
let favoriteAyahsList = JSON.parse(localStorage.getItem('favoriteAyahsList') || '[]'); // Specific Ayahs
let markedAyahsList = JSON.parse(localStorage.getItem('markedAyahsList') || '[]'); // Bookmarked Ayahs

function toggleFavoriteSurah(surahId, reciterId, btnEl) {
    const index = favoriteSurahs.findIndex(f => f.surahId == surahId && f.reciterId === reciterId);
    if (index > -1) {
        favoriteSurahs.splice(index, 1);
        btnEl.innerHTML = '<i class="fa-regular fa-heart"></i>';
        showToast(currentLanguage === 'ar' ? 'تمت الإزالة من المفضلة' : 'Removed from favorites', 'info');
    } else {
        favoriteSurahs.push({ surahId, reciterId, timestamp: Date.now() });
        btnEl.innerHTML = '<i class="fa-solid fa-heart" style="color: #ff4081;"></i>';
        showToast(currentLanguage === 'ar' ? 'تمت إضافة التلاوة للمفضلة' : 'Added recitation to favorites!', 'success');
    }
    localStorage.setItem('favoriteSurahs', JSON.stringify(favoriteSurahs));
}

function toggleFavoriteSurahOnly(surahId, btnEl) {
    const index = favoriteSurahsList.findIndex(f => f.surahId == surahId);
    if (index > -1) {
        favoriteSurahsList.splice(index, 1);
        btnEl.innerHTML = '<i class="fa-regular fa-heart"></i>';
        showToast(currentLanguage === 'ar' ? 'تم إزالة السورة من المفضلة' : 'Removed Surah from favorites', 'info');
    } else {
        favoriteSurahsList.push({ surahId, timestamp: Date.now() });
        btnEl.innerHTML = '<i class="fa-solid fa-heart" style="color: #ff4081;"></i>';
        showToast(currentLanguage === 'ar' ? 'تم إضافة السورة للمفضلة' : 'Added Surah to favorites!', 'success');
    }
    localStorage.setItem('favoriteSurahsList', JSON.stringify(favoriteSurahsList));
}

function toggleFavoriteAyah(surahId, ayahId, btnEl) {
    const index = favoriteAyahsList.findIndex(f => f.surahId == surahId && f.ayahId == ayahId);
    if (index > -1) {
        favoriteAyahsList.splice(index, 1);
        btnEl.innerHTML = '<i class="fa-regular fa-heart"></i>';
        showToast(currentLanguage === 'ar' ? 'تم إزالة الآية من المفضلة' : 'Removed Ayah from favorites', 'info');
    } else {
        favoriteAyahsList.push({ surahId, ayahId, timestamp: Date.now() });
        btnEl.innerHTML = '<i class="fa-solid fa-heart" style="color: #ff4081;"></i>';
        showToast(currentLanguage === 'ar' ? 'تم إضافة الآية للمفضلة' : 'Added Ayah to favorites!', 'success');
    }
    localStorage.setItem('favoriteAyahsList', JSON.stringify(favoriteAyahsList));
}

function toggleMarkAyah(surahId, ayahId, btnEl) {
    const index = markedAyahsList.findIndex(f => f.surahId == surahId && f.ayahId == ayahId);
    const icon = btnEl.querySelector('i');
    if (index > -1) {
        markedAyahsList.splice(index, 1);
        btnEl.classList.remove('active');
        if (icon) {
            icon.classList.remove('fa-solid');
            icon.classList.add('fa-regular');
        }
        showToast(currentLanguage === 'ar' ? 'تم إزالة العلامة' : 'Mark removed', 'info');
    } else {
        markedAyahsList.push({ surahId, ayahId, timestamp: Date.now() });
        btnEl.classList.add('active');
        if (icon) {
            icon.classList.remove('fa-regular');
            icon.classList.add('fa-solid');
        }
        showToast(currentLanguage === 'ar' ? 'تم حفظ العلامة' : 'Ayah marked!', 'success');
    }
    localStorage.setItem('markedAyahsList', JSON.stringify(markedAyahsList));
}

function hideAllListContainers() {
    surahButtonsContainer.style.display = 'none';
    document.getElementById('reciter-container').style.display = 'none';
    document.getElementById('favorites-container').style.display = 'none';
    juzContainer.style.display = 'none';
}

function renderFavoritesGrid() {
    hideAllListContainers();
    const favContainer = document.getElementById('favorites-container');
    favContainer.innerHTML = "";
    favContainer.style.display = "block"; // Changed from flex to block for standard scrolling of sections
    favContainer.style.padding = "20px 10px";

    const hasAyahs = favoriteAyahsList.length > 0;
    const hasMarked = markedAyahsList.length > 0;
    const hasSurahs = favoriteSurahsList.length > 0;
    const hasAudios = favoriteSurahs.length > 0;

    if (!hasAyahs && !hasMarked && !hasSurahs && !hasAudios) {
        favContainer.innerHTML = `<p style="text-align:center; width: 100%; opacity: 0.6; margin-top: 40px;">${currentLanguage === 'ar' ? 'لا توجد مفضلات بعد.' : 'No favorites yet.'}</p>`;
        return;
    }

    let html = '';

    // --- Favorite Ayahs ---
    if (hasAyahs) {
        html += `<h3 style="margin: 20px 0 15px; border-bottom: 1px solid var(--border-color); padding-bottom: 10px; font-size: 1.2rem; color: var(--accent-color);">${currentLanguage === 'ar' ? 'الآيات المفضلة' : 'Favorite Ayahs'}</h3>`;
        html += `<div style="display: flex; flex-direction: column; gap: 12px;">`;
        favoriteAyahsList.forEach(fav => {
            const surah = surahsData.find(s => s.number == fav.surahId);
            if (!surah) return;
            const sName = currentLanguage === 'ar' ? surah.name : surah.englishName;
            html += `
            <div class="ayah-container-full-surah" style="cursor: pointer; position: relative;" onclick="renderSurah('${fav.surahId}'); setTimeout(() => jumpToAyahNumber(${fav.ayahId}), 500)">
              <div style="display: flex; justify-content: space-between; align-items: flex-start; gap: 10px;">
                <div style="flex: 1; direction: rtl; text-align: right;">
                  <span style="font-size: 20px; color: var(--text-color);">${sName} - ${translations[currentLanguage].ayah} ${convertToEasternArabic(fav.ayahId)}</span>
                </div>
                <button onclick="event.stopPropagation(); toggleFavoriteAyah('${fav.surahId}', '${fav.ayahId}', this); renderFavoritesGrid()" style="background: none; border: none; color: #ff4081; cursor: pointer; font-size: 20px; padding: 5px;"><i class="fa-solid fa-heart"></i></button>
              </div>
            </div>
          `;
        });
        html += `</div>`;
    }

    // --- Favorite Surahs ---
    if (hasSurahs) {
        html += `<h3 style="margin: 30px 0 15px; border-bottom: 1px solid var(--border-color); padding-bottom: 10px; font-size: 1.2rem; color: var(--accent-color);">${currentLanguage === 'ar' ? 'السور المفضلة' : 'Favorite Surahs'}</h3>`;
        html += `<div class="surah-buttons-container" style="display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 15px;">`;
        favoriteSurahsList.forEach(fav => {
            const surah = surahsData.find(s => s.number == fav.surahId);
            if (!surah) return;
            const sName = currentLanguage === 'ar' ? surah.name : surah.englishName;
            const iconName = surah.name.replace("سُورَةُ ٱلْ", "");
            html += `
            <div class="surah-card-container">
              <div class="surah-card" onclick="renderSurah('${surah.number}')">
                <div class="surah-card-front">
                  <div class="surah-card-number">${convertToEasternArabic(surah.number)}</div>
                  <div class="surah-card-details">
                    <h3 class="surah-card-name">${sName}</h3>
                    <p class="surah-card-info">${convertToEasternArabic(surah.numberOfAyahs)} ${translations[currentLanguage].ayahs_plural}</p>
                  </div>
                  <div class="surah-card-name-icon">${iconName}</div>
                  <button class="surah-fav-btn" style="position: absolute; top: 10px; right: 10px; background: none; border: none; font-size: 18px; color: #ff4081; cursor: pointer; padding: 5px; z-index: 2;" onclick="event.stopPropagation(); toggleFavoriteSurahOnly('${surah.number}', this); renderFavoritesGrid()"><i class="fa-solid fa-heart"></i></button>
                </div>
              </div>
            </div>
          `;
        });
        html += `</div>`;
    }

    // --- Favorite Reciter Audios ---
    if (hasAudios) {
        html += `<h3 style="margin: 30px 0 15px; border-bottom: 1px solid var(--border-color); padding-bottom: 10px; font-size: 1.2rem; color: var(--accent-color);">${currentLanguage === 'ar' ? 'تلاوات مفضلة' : 'Favorite Reciter Audios'}</h3>`;
        html += `<div style="display: flex; flex-direction: column; gap: 10px;">`;
        favoriteSurahs.forEach(fav => {
            let s = surahsData.find(sur => sur.number == fav.surahId);
            if (!s) return;
            let sName = currentLanguage === 'ar' ? s.name : s.englishName;
            let rName = getReciterName(fav.reciterId);
            let audioLink = getAudioUrl(fav.reciterId, s.number, 0);
            let dFileName = `Islamicly - ${getReciterName(fav.reciterId, 'en')} - ${s.englishName} - ${s.number}.mp3`;

            html += `
            <div style="display: flex; align-items: center; justify-content: space-between; background: rgba(128,128,128,0.1); padding: 12px 15px; border-radius: 12px; cursor: pointer;" onclick="playAudioProfile('${s.number}', '${fav.reciterId}')">
                 <div style="display: flex; align-items: center; gap: 15px; flex: 1;">
                    <div style="background: rgba(26, 115, 232, 0.1); color: #1a73e8; width: 36px; height: 36px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold;">
                       <i class="fa-solid fa-play" style="font-size: 14px;"></i>
                    </div>
                    <div>
                       <div style="font-weight: bold; font-size: 16px; color: var(--text-color);">${sName}</div>
                       <div style="font-size: 12px; opacity: 0.7; color: var(--text-color);">${rName}</div>
                    </div>
                 </div>
                 <div style="display: flex; gap: 10px;">
                    <button onclick="event.stopPropagation(); downloadAudioFile('${audioLink}', '${dFileName}')" style="background: none; border: none; color: #1a73e8; font-size: 18px; cursor: pointer;"><i class="fa-solid fa-download"></i></button>
                    <button onclick="event.stopPropagation(); toggleFavoriteSurah('${s.number}', '${fav.reciterId}', this); renderFavoritesGrid()" style="background: none; border: none; color: #ff4081; font-size: 18px; cursor: pointer;"><i class="fa-solid fa-heart"></i></button>
                 </div>
            </div>
          `;
        });
        html += `</div>`;
    }

    favContainer.innerHTML = html;
}

function getReciterImage(identifier) {
    const fileName = RECITER_IMAGE_MAP[identifier];
    if (fileName) return `https://cdn-islamicly-network.netlify.app/reciters/${fileName}`;
    return `https://ui-avatars.com/api/?name=${encodeURIComponent(identifier)}&background=1a73e8&color=fff&size=150`;
}

function renderRecitersGrid() {
    hideAllListContainers();
    const recContainer = document.getElementById('reciter-container');
    recContainer.innerHTML = "";
    recContainer.style.display = "grid";

    const list = recitersData.length > 0 ? recitersData : [];
    list.forEach(r => {
        const card = document.createElement("div");
        card.className = "reciter-card";
        card.style.cssText = "cursor: pointer; display: flex; flex-direction: column; align-items: center; padding: 20px; text-align: center; background: rgba(128,128,128,0.08); border-radius: 16px; transition: transform 0.2s, box-shadow 0.2s;";
        card.dataset.reciterId = r.identifier;

        const displayName = currentLanguage === 'ar' ? r.name : r.englishName;
        const subName = currentLanguage === 'ar' ? r.englishName : r.name;
        const imgUrl = getReciterImage(r.identifier);

        card.innerHTML = `
          <img src="${imgUrl}" alt="${r.englishName}" style="width: 80px; height: 80px; border-radius: 50%; object-fit: cover; margin-bottom: 12px; box-shadow: 0 4px 12px rgba(0,0,0,0.2); border: 2px solid rgba(26,115,232,0.3);">
          <div style="margin-left: 0;">
            <div style="font-size: 15px; font-weight: 600;">${displayName}</div>
            <div style="font-size: 12px; margin-top: 5px; opacity: 0.7;">${subName}</div>
          </div>
        `;
        card.addEventListener("click", () => renderReciterProfile(r.identifier));
        recContainer.appendChild(card);
    });
}

function renderJuzGrid() {
    hideAllListContainers();
    juzContainer.style.display = 'block';
    if (juzsData.length === 0) {
        fetchAndDisplayJuzs();
    } else {
        renderJuzs();
    }
}

surahListTabs.addEventListener("click", e => {
    if ("BUTTON" === e.target.tagName) {
        document.querySelectorAll(".surah-list-tabs button").forEach(t => t.classList.remove("active"));
        e.target.classList.add("active");
        let sort = e.target.dataset.sort;

        // Dashboard visibility logic
        const dashboard = document.getElementById('home-dashboard');
        if (dashboard) {
            dashboard.style.display = (sort === 'reciters') ? 'none' : 'block';
        }

        if (sort === "reciters") {
            if (recitersData.length === 0) {
                fetchReciters().then(() => {
                    populateReciterDropdown();
                    renderRecitersGrid();
                });
            } else {
                renderRecitersGrid();
            }
        } else if (sort === "favorites") {
            renderFavoritesGrid();
        } else if (sort === "juz") {
            renderJuzGrid();
        } else {
            hideAllListContainers();
            surahButtonsContainer.style.display = '';
            renderSurahCards(surahsData);
        }
    }
});

surahSelect.addEventListener("change", () => {
    "none" !== surahSelect.value ? (fetchSurahContent(surahSelect.value), prepareAudioSource()) : (surahAudio.pause(), audioPlayerContainer.classList.remove("show")), updateDisplayVisibility(), searchBar.value = "", (typeof syncMobileSettings === 'function') && syncMobileSettings()
}), reciterSelect.addEventListener("change", () => {
    prepareAudioSource(), updateDisplayVisibility(), (typeof syncMobileSettings === 'function') && syncMobileSettings()
}), translationSelect.addEventListener("change", () => {
    localStorage.setItem("lastTranslation", translationSelect.value), "none" !== surahSelect.value && fetchSurahContent(surahSelect.value), (typeof syncMobileSettings === 'function') && syncMobileSettings()
}), tafsirSelect.addEventListener("change", () => {
    localStorage.setItem("lastTafsir", tafsirSelect.value), "none" !== surahSelect.value && fetchSurahContent(surahSelect.value), (typeof syncMobileSettings === 'function') && syncMobileSettings()
}), fontSelectButtons.addEventListener("click", e => {
    if ("BUTTON" === e.target.tagName) {
        let t = e.target.dataset.font;
        updateFontFamily(t)
    }
}), tafsirToggleSwitch.addEventListener("change", () => {
    localStorage.setItem("isTafsirDisabled", tafsirToggleSwitch.checked), updateSurahContentDisplay(), (typeof syncMobileSettings === 'function') && syncMobileSettings()
}), openSettingsBtn.addEventListener("click", () => {
    if (headerSettingsBtn) headerSettingsBtn.click();
}),
    headerSettingsBtn.addEventListener("click", () => {
        let e = settingsSidebar.classList.toggle("open");
        headerSettingsBtn.classList.toggle("open", e), e && (infoSidebar.classList.remove("open"), openInfoBtn.classList.remove("open"))
    }), closeSettingsBtn.addEventListener("click", () => {
        settingsSidebar.classList.remove("open"), headerSettingsBtn.classList.remove("open")
    }), document.getElementById('mobile-settings-back-btn')?.addEventListener('click', () => {
        const msv = document.getElementById('mobile-settings-view');
        if (msv) {
            msv.classList.remove('active');
            // Restore main content if it was hidden
            const mainContent = document.getElementById('main-content'); // Need to check if there's a main-content ID
            // Actually, triggerBottomNav(prev) might be better if we track it, but for now:
            if (surahSelect.value !== 'none') {
                surahDisplay.style.display = 'block';
                controlsContainer.style.display = 'flex';
            }
        }
    }), openInfoBtn.addEventListener("click", () => {
        let e = infoSidebar.classList.toggle("open");
        openInfoBtn.classList.toggle("open", e), e && (settingsSidebar.classList.remove("open"), headerSettingsBtn.classList.remove("open"))
    }), closeInfoBtn.addEventListener("click", closeAllSidebars), document.addEventListener("click", e => {
        let t = settingsSidebar.contains(e.target),
            a = headerSettingsBtn.contains(e.target),
            n = openSettingsBtn.contains(e.target);
        !settingsSidebar.classList.contains("open") || t || a || n || (settingsSidebar.classList.remove("open"), headerSettingsBtn.classList.remove("open"));
        let s = infoSidebar.contains(e.target),
            r = openInfoBtn.contains(e.target);
        !infoSidebar.classList.contains("open") || s || r || (infoSidebar.classList.remove("open"), openInfoBtn.classList.remove("open"));
        let i = playerSettingsPopup.contains(e.target),
            l = e.target.closest(".player-settings-btn");
        playerSettingsPopup.classList.contains("hide") || i || l || playerSettingsPopup.classList.add("hide")
    }), surahButtonsContainer.addEventListener("click", e => {
        let t = e.target.closest(".surah-card");
        if (t && t.dataset.surahId) {
            let a = t.dataset.surahId;
            surahSelect.value = a, fetchSurahContent(a), prepareAudioSource(), updateDisplayVisibility(), searchBar.value = ""
        }
    }), juzContainer.addEventListener("click", e => {
        let t = e.target.closest(".surah-card");
        if (t) {
            let a = t.dataset.surahId;
            surahSelect.value = a, fetchSurahContent(a), prepareAudioSource(), updateDisplayVisibility(), searchBar.value = "", document.querySelectorAll("#surah-list-tabs button").forEach(e => e.classList.remove("active")), document.querySelector('#surah-list-tabs button[data-sort="number"]').classList.add("active")
        }
    }), searchResultsContainer.addEventListener("click", e => {
        let t = e.target.closest(".search-result-item");
        if (t) {
            let a = t.dataset.surahId;
            surahSelect.value = a, fetchSurahContent(a), prepareAudioSource(), updateDisplayVisibility(), searchBar.value = ""
        }
    }), mainPlayBtn.addEventListener("click", () => {
        surahAudio.paused ? surahAudio.src ? surahAudio.play() : "none" !== surahSelect.value && "none" !== reciterSelect.value && (prepareAudioSource(), surahAudio.play()) : surahAudio.pause()
    }), playPauseBtnAudio.addEventListener("click", () => {
        surahAudio.paused ? surahAudio.play().catch(e => console.error("Error playing surah audio:", e)) : surahAudio.pause()
    }), playPauseBtnCollapsed.addEventListener("click", () => {
        surahAudio.paused ? surahAudio.play().catch(e => console.error("Error playing surah audio:", e)) : surahAudio.pause()
    }), surahAudio.addEventListener("play", () => {
        if (closeAllSidebars(), audioPlayerContainer.classList.add("show"), mainPlayBtn.innerHTML = `<span id="tostopbtn">${translations[currentLanguage].stop}</span><i class="fa-solid fa-pause" style="color: #ffffff;"></i>`, playPauseBtnAudio.innerHTML = '<i class="fa-solid fa-pause"></i>', playPauseBtnCollapsed.innerHTML = '<i class="fa-solid fa-pause"></i>', "mediaSession" in navigator) {
            let e = surahsData.find(e => e.number == surahSelect.value),
                t = reciterSelect.options[reciterSelect.selectedIndex].textContent,
                a = e ? "en" === currentLanguage ? e.englishName : e.name : "Quran Recitation";
            const imgEl = document.getElementById('player-reciter-img');
            const artworkUrl = imgEl && imgEl.src ? imgEl.src : "/icon/android-chrome-512x512.png";

            navigator.mediaSession.metadata = new MediaMetadata({
                title: a,
                artist: t,
                album: "Islamicly",
                artwork: [
                    { src: artworkUrl, sizes: "512x512", type: "image/png" },
                    { src: "/icon/android-chrome-192x192.png", sizes: "192x192", type: "image/png" }
                ]
            }), navigator.mediaSession.setActionHandler("play", () => surahAudio.play()), navigator.mediaSession.setActionHandler("pause", () => surahAudio.pause()), navigator.mediaSession.setActionHandler("nexttrack", playNextSurah), navigator.mediaSession.setActionHandler("previoustrack", playPreviousSurah), navigator.mediaSession.setActionHandler("seekbackward", () => {
                surahAudio.currentTime -= 10
            }), navigator.mediaSession.setActionHandler("seekforward", () => {
                surahAudio.currentTime += 10
            })
        }
    }), surahAudio.addEventListener("pause", () => {
        mainPlayBtn.innerHTML = `<span id="toplaybtn">${translations[currentLanguage].listen}</span><i class="fa-solid fa-headphones"></i>`, playPauseBtnAudio.innerHTML = '<i class="fa-solid fa-play"></i>', playPauseBtnCollapsed.innerHTML = '<i class="fa-solid fa-play"></i>'
    }), surahAudio.addEventListener("ended", () => {
        playNextSurah()
    }), surahAudio.addEventListener("timeupdate", () => {
        if (surahAudio.duration) {
            let e = surahAudio.currentTime / surahAudio.duration * 100;
            progressBar.style.width = `${e}%`, currentTimeEl.textContent = formatTime(surahAudio.currentTime)
        }
    }), surahAudio.addEventListener("loadedmetadata", () => {
        totalDurationEl.textContent = formatTime(surahAudio.duration)
    }), progressBarContainer.addEventListener("click", e => {
        let t = progressBarContainer.getBoundingClientRect(),
            a = e.clientX - t.left,
            n = a / t.width * surahAudio.duration;
        surahAudio.currentTime = n
    }), volumeSlider.addEventListener("input", () => {
        surahAudio.volume = volumeSlider.value
    }), closePlayerBtn.addEventListener("click", () => {
        surahAudio.pause(), audioPlayerContainer.classList.remove("show"), audioPlayerContainer.classList.remove("collapsed")
    }), minimizePlayerBtn.addEventListener("click", () => {
        audioPlayerContainer.classList.add("collapsed"), minimizePlayerBtn.classList.add("hide"), expandPlayerBtn.classList.remove("hide")
    }), expandPlayerBtn.addEventListener("click", () => {
        audioPlayerContainer.classList.remove("collapsed"), expandPlayerBtn.classList.add("hide"), minimizePlayerBtn.classList.remove("hide")
    }), skipForwardBtn.addEventListener("click", () => {
        surahAudio.currentTime += 10
    }), skipBackwardBtn.addEventListener("click", () => {
        surahAudio.currentTime -= 10
    }), forwardBtn.addEventListener("click", playNextSurah), backwardBtn.addEventListener("click", playPreviousSurah);
const resetToHomeView = () => {
    document.title = "Islamicly";
    if (surahSelect) surahSelect.value = "none";
    if (surahAudio) surahAudio.pause();
    if (audioPlayerContainer) {
        audioPlayerContainer.classList.remove("show");
        audioPlayerContainer.classList.remove("collapsed");
    }
    if (searchBar) searchBar.value = "";
    updateDisplayVisibility();
    closeAllSidebars();
    document.querySelectorAll("#surah-list-tabs button").forEach(e => e.classList.remove("active"));
    updateBreadcrumbs([]);
    let e = document.querySelector('#surah-list-tabs button[data-sort="number"]');
    if (e) e.classList.add("active");
    if (surahButtonsContainer) surahButtonsContainer.style.display = "grid";
    if (juzContainer) juzContainer.style.display = "none";

    // Universal view cleanup
    const els = [
        'home-dashboard', 'breadcrumbs-container', 'controls-container',
        'surah-list-controls', 'surah-buttons-container', 'juz-container',
        'surah-display', 'search-results-container', 'reciter-container',
        'favorites-container', 'reciter-profile-view'
    ];
    els.forEach(id => {
        const el = document.getElementById(id);
        if (el) el.style.display = 'none';
    });

    const dashboard = document.getElementById('home-dashboard');
    if (dashboard) dashboard.style.display = 'block';
    const listControls = document.getElementById('surah-list-controls');
    if (listControls) listControls.style.display = 'flex';
    const sbc = document.getElementById('surah-buttons-container');
    if (sbc) sbc.style.display = 'grid';

    // Reset bottom nav state if functions are available
    if (window.setActiveNav) window.setActiveNav('home');
    if (window.hideMobileViews) window.hideMobileViews();
};

function setupPlayerSettings() {
    const togglePopup = () => playerSettingsPopup.classList.toggle("hide");
    playerSettingsBtn.addEventListener("click", togglePopup);
    playerSettingsBtnCollapsed.addEventListener("click", togglePopup);

    const speedDisplay = document.getElementById("speed-value-display");
    const views = playerSettingsPopup.querySelectorAll(".player-settings-view");

    const showView = (viewId) => {
        views.forEach(v => v.classList.add("hide"));
        const target = document.getElementById(`player-settings-${viewId}`);
        if (target) target.classList.remove("hide");
    };

    // Only reset to main when the popup IS OPENED (not on every transition)
    let isShowing = false;
    playerSettingsPopup.addEventListener("transitionstart", (e) => {
        if (e.propertyName === 'opacity' && !playerSettingsPopup.classList.contains('hide') && !isShowing) {
            showView("main");
            isShowing = true;
        } else if (playerSettingsPopup.classList.contains('hide')) {
            isShowing = false;
        }
    });

    playerSettingsPopup.addEventListener("click", e => {
        if (e.target.closest(".switch") || e.target.closest("input")) return;
        const viewBtn = e.target.closest("[data-view]");
        if (viewBtn) {
            e.stopPropagation();
            showView(viewBtn.dataset.view);
        }
    });

    loopToggle.addEventListener("change", () => {
        surahAudio.loop = loopToggle.checked;
    });

    speedSlider.addEventListener("input", () => {
        const speed = parseFloat(speedSlider.value);
        surahAudio.playbackRate = speed;
        if (speedDisplay) speedDisplay.textContent = speed === 1 ? "Normal" : `${speed}x`;
    });

    // Unified Download Dropdown Logic
    const setupDropdown = (triggerId, contentId) => {
        const trigger = document.getElementById(triggerId);
        const content = document.getElementById(contentId);
        if (trigger && content) {
            trigger.onclick = (e) => {
                e.stopPropagation();
                content.classList.toggle('show');
            };
        }
    };


    window.addEventListener('click', () => {
        document.querySelectorAll('.download-dropdown-content').forEach(d => d.classList.remove('show'));
    });

    // Chromecast and AirPlay Setup
    let s = document.getElementById("chromecast-btn"),
        r = document.getElementById("airplay-btn");

    function i(e) {
        if (!surahAudio.src) {
            showToast("No audio is loaded to cast.");
            return;
        }
        let t = new chrome.cast.media.MediaInfo(surahAudio.src, "audio/mp3");
        t.metadata = new chrome.cast.media.GenericMediaMetadata;
        t.metadata.title = playerTitle.textContent || "Quran Recitation";
        t.metadata.artist = reciterSelect.options[reciterSelect.selectedIndex].text;
        t.metadata.images = [new chrome.cast.media.Image("https://islamicly.netlify.app/icon/favicon-96x96.png")];
        let a = new chrome.cast.media.LoadRequest(t);
        surahAudio.pause();
        e.loadMedia(a).then(() => { }, e => { });
    }

    window.__onGCastApiAvailable = function (e) {
        if (e) {
            let t = new chrome.cast.SessionRequest("CC1AD845"),
                a = new chrome.cast.ApiConfig(t, e => { }, e => {
                    if (s) s.style.display = "available" === e ? "flex" : "none";
                });
            chrome.cast.initialize(a, () => { }, e => { });
        } else if (s) {
            s.style.display = "none";
        }
    };

    if (s) {
        s.addEventListener("click", function e() {
            let t = chrome.cast.framework.CastContext.getInstance().getCurrentSession();
            if (!t) {
                chrome.cast.requestSession(e => i(e), e => { });
                return;
            }
            i(t);
        });
    }

    if (r) {
        if (window.WebKitPlaybackTargetAvailabilityEvent) {
            r.style.display = "flex";
            r.addEventListener("click", () => {
                surahAudio.webkitShowPlaybackTargetPicker();
            });
        } else {
            r.style.display = "none";
        }
    }
}
header.addEventListener("click", e => {
    e.target.closest("button") || resetToHomeView()
}), homeBtn.addEventListener("click", e => {
    e.preventDefault(), resetToHomeView()
});

const SpeechRecognition = window.SpeechRecognition || window.webkitSpeechRecognition;
if (SpeechRecognition) {
    const recognition = new SpeechRecognition();
    recognition.continuous = false;
    recognition.interimResults = false;

    let isRecording = false;

    // Detect voice search language based on current searchLangSelect or app language
    function getVoiceLang() {
        const sl = document.getElementById('search-lang-select');
        if (sl) {
            if (sl.value === 'quran-uthmani') return 'ar-SA';
            if (sl.value === 'fr.hamidullah') return 'fr-FR';
        }
        if (currentLanguage === 'ar') return 'ar-SA';
        return 'en-US';
    }

    voiceSearchBtn.addEventListener("click", () => {
        if (isRecording) {
            recognition.stop();
        } else {
            recognition.lang = getVoiceLang();
            recognition.start();
        }
    });

    recognition.onstart = () => {
        isRecording = true;
        voiceSearchBtn.classList.add("recording");
        voiceSearchBtn.innerHTML = '<i class="fa-solid fa-microphone-slash"></i>';
    };

    recognition.onend = () => {
        isRecording = false;
        voiceSearchBtn.classList.remove("recording");
        voiceSearchBtn.innerHTML = '<i class="fa-solid fa-microphone"></i>';
    };

    recognition.onresult = (event) => {
        const transcript = event.results[0][0].transcript;
        searchBar.value = transcript;
        searchBar.dispatchEvent(new Event("input"));
        searchAyahs(transcript);
    };

    recognition.onerror = (event) => {
        console.error("Speech recognition error:", event.error);
        isRecording = false;
        voiceSearchBtn.classList.remove("recording");
        voiceSearchBtn.innerHTML = '<i class="fa-solid fa-microphone"></i>';
    };
} else {
    voiceSearchBtn.style.display = "none";
}

searchButton.addEventListener("click", () => {
    searchAyahs(searchBar.value.trim())
}), searchBar.addEventListener("input", () => {
    let e = searchBar.value.trim();
    if (e) {
        let t = detectSearchLanguage(e);
        searchLangSelect.value !== t && (searchLangSelect.value = t)
    }
}), searchBar.addEventListener("keyup", e => {
    if ("Enter" === e.key) {
        searchAyahs(searchBar.value.trim());
        return
    }
    clearTimeout(searchTimeout), searchTimeout = setTimeout(() => {
        let e = searchBar.value.trim();
        searchAyahs(e)
    }, 500)
}), languageSelectButtons.addEventListener("click", e => {
    "BUTTON" === e.target.tagName && setLanguage(e.target.dataset.lang)
}), themeSelectButtons.addEventListener("click", e => {
    "BUTTON" === e.target.tagName && applyTheme(e.target.dataset.theme)
}), sepiaThemeSelect.addEventListener("change", () => {
    localStorage.setItem("sepiaStyle", sepiaThemeSelect.value);
    let e = localStorage.getItem("theme");
    "sepia" === e && applyTheme("sepia"), (typeof syncMobileSettings === 'function') && syncMobileSettings()
}), darkThemeMq.addEventListener("change", e => {
    let t = localStorage.getItem("theme") || "auto";
    "auto" === t && applyTheme("auto")
}), fontSizeIncreaseBtn.addEventListener("click", () => {
    currentFontSize < 5 && updateFontSize(++currentFontSize)
}), fontSizeDecreaseBtn.addEventListener("click", () => {
    currentFontSize > 0 && updateFontSize(--currentFontSize)
}), surahListTabs.addEventListener("click", e => {
    if ("BUTTON" === e.target.tagName) {
        document.querySelectorAll(".surah-list-tabs button").forEach(t => t.classList.remove("active"));
        e.target.classList.add("active");
        let sort = e.target.dataset.sort;

        // Hide sort button by default for non-surah tabs
        if (sortOrderBtn) sortOrderBtn.style.visibility = "hidden";

        if (sort === "reciters") {
            if (recitersData.length === 0) {
                fetchReciters().then(() => {
                    populateReciterDropdown();
                    renderRecitersGrid();
                });
            } else {
                renderRecitersGrid();
            }
        } else if (sort === "favorites") {
            renderFavoritesGrid();
        } else if (sort === "juz") {
            renderJuzGrid();
        } else {
            // Handles default "Surahs" tab
            if (sortOrderBtn) sortOrderBtn.style.visibility = "visible";
            hideAllListContainers();
            surahButtonsContainer.style.display = 'grid'; // Use grid instead of empty string
            currentSort.by = sort; // Keep your sorting logic
            sortAndRenderSurahs();
        }
    }
}); sortOrderBtn.addEventListener("click", () => {
    currentSort.order = "asc" === currentSort.order ? "desc" : "asc";
    let e = "asc" === currentSort.order ? "sort_order_asc" : "sort_order_desc";
    sortOrderBtn.dataset.langKey = e;
    let t = `<i class="fa-solid ${"asc" === currentSort.order ? "fa-arrow-up" : "fa-arrow-down"}"></i>`;
    sortOrderBtn.innerHTML = `${translations[currentLanguage][e]} ${t}`, sortAndRenderSurahs()
}), document.addEventListener("DOMContentLoaded", async () => {
    let e = localStorage.getItem("language") || "ar",
        t = localStorage.getItem("theme") || "auto",
        a = localStorage.getItem("sepiaStyle") || "light";
    sepiaThemeSelect.value = a, applyTheme(t);
    let n = localStorage.getItem("fontSizeLevel");
    n && (currentFontSize = parseInt(n, 10)), updateFontSize(currentFontSize);
    let s = localStorage.getItem("selectedFont") || "kitab";
    updateFontFamily(s), await fetchAndDisplaySurahs(), await populateReciterDropdown(), reciterSelect.value = "ar.haithamaldokhin", await populateContentDropdowns(), setLanguage(e);
    let r = "true" === localStorage.getItem("isTafsirDisabled");
    tafsirToggleSwitch.checked = r, setupPlayerSettings();

    initAlAdhan();
    initMushafMode();
    initSalahTabs();
    initAdhanPopup();
    initAboutMe();
    handleUrlShortcuts();

    resetToHomeView();
    // await router(); // Removed as requested
    setTimeout(checkLastRead, 500);
    handlePWAAction();

    if ('setAppBadge' in navigator) {
        navigator.setAppBadge(0).catch(() => { });
    }

    let i = document.getElementById("toast-notification"),
        l = document.getElementById("toast-close-btn");

    function o(e) {
        i && (i.querySelector(".toast-message").textContent = e, e.includes("Sharing") ? i.querySelector(".toast-title").textContent = "Success" : i.querySelector(".toast-title").textContent = "Link Copied!", i.classList.add("show"), setTimeout(() => {
            i.classList.remove("show")
        }, 3e3))
    }
    l && l.addEventListener("click", () => {
        i.classList.remove("show")
    }), surahsLink && surahsLink.addEventListener("click", e => {
        e.preventDefault(), history.pushState({}, "", "/"), resetToHomeView(), closeAllSidebars()
    }), juzsLink && juzsLink.addEventListener("click", e => {
        e.preventDefault(), resetToHomeView(), juzTabButton && juzTabButton.click(), closeAllSidebars()
    }), sidebarSettingsLink && sidebarSettingsLink.addEventListener("click", e => {
        e.preventDefault();
        infoSidebar.classList.remove("open");
        openInfoBtn.classList.remove("open");
        if (window.innerWidth <= 768) {
            const msv = document.getElementById('mobile-settings-view');
            if (msv) {
                if (window.hideMobileViews) window.hideMobileViews();
                msv.classList.add('active');
                if (typeof syncMobileSettings === 'function') syncMobileSettings();
                const b = document.getElementById('mobile-settings-back-btn');
                if (b && surahSelect && surahSelect.value !== 'none') b.style.display = 'flex';
            }
            if (window.setActiveNav) window.setActiveNav('settings');
        } else {
            settingsSidebar.classList.add("open");
            headerSettingsBtn.classList.add("open");
        }
    }), shareLink && shareLink.addEventListener("click", async e => {
        e.preventDefault();
        let t = {
            title: "Quran On The Web",
            text: "Explore the Quran online with translations, tafsir, and audio.",
            url: "https://islamicly.netlify.app"
        };
        try {
            if (navigator.share) await navigator.share(t);
            else throw Error("Web Share API not supported.")
        } catch (a) {
            try {
                let n = document.createElement("textarea");
                n.value = t.url, n.style.position = "fixed", document.body.appendChild(n), n.focus(), n.select(), document.execCommand("copy"), document.body.removeChild(n), o("Link Copied!")
            } catch (s) {
                console.error("Failed to copy link: ", s)
            }
        }
        closeAllSidebars()
    })

    // --- Download Dropdown Wiring ---
    const downloadTrigger = document.getElementById('download-trigger-btn');
    const downloadDropdown = document.getElementById('download-dropdown-content');
    const downloadMp3 = document.getElementById('download-mp3-btn');
    const cacheSurah = document.getElementById('cache-surah-btn');

    if (downloadTrigger) {
        downloadTrigger.onclick = (e) => {
            e.stopPropagation();
            downloadDropdown.classList.toggle('show');
        };
    }

    if (downloadMp3) {
        downloadMp3.onclick = () => {
            const sId = surahSelect.value;
            const reciter = reciterSelect.value;
            if (sId !== "none" && reciter !== "none") {
                const url = getAudioUrl(reciter, sId, true);
                const sData = surahsData.find(s => s.number == sId);
                const name = sData ? sData.englishName : `Surah_${sId}`;
                downloadAudioFile(url, `${name}_${reciter}`);
            } else {
                showToast("Please select a Surah and Reciter first.", "info");
            }
            downloadDropdown.classList.remove('show');
        };
    }

    if (cacheSurah) {
        cacheSurah.onclick = () => {
            const sId = surahSelect.value;
            if (sId !== "none") {
                cacheSurahForOffline(sId);
            } else {
                showToast("Please select a Surah first.", "info");
            }
            downloadDropdown.classList.remove('show');
        };
    }

    window.addEventListener('click', () => {
        if (downloadDropdown) downloadDropdown.classList.remove('show');
    });
});
const offlineBar = document.getElementById("offline-status-bar"),
    offlineCloseBtn = document.getElementById("offline-close-btn");

function updateOnlineStatus() {
    if (navigator.onLine) {
        offlineBar.classList.remove("show");
    } else {
        offlineBar.classList.add("show");
        hapticFeedback('medium');
    }
}
window.addEventListener("online", updateOnlineStatus), window.addEventListener("offline", updateOnlineStatus), offlineCloseBtn && offlineCloseBtn.addEventListener("click", () => offlineBar.classList.remove("show")), updateOnlineStatus();
const prevSurahBtn = document.getElementById("prev-surah-btn"),
    nextSurahBtn = document.getElementById("next-surah-btn");
prevSurahBtn && nextSurahBtn && (prevSurahBtn.addEventListener("click", playPreviousSurah), nextSurahBtn.addEventListener("click", playNextSurah), surahSelect.addEventListener("change", () => {
    let e = parseInt(surahSelect.value);
    prevSurahBtn.disabled = e <= 1, nextSurahBtn.disabled = e >= 114, prevSurahBtn.classList.toggle("disabled", e <= 1), nextSurahBtn.classList.toggle("disabled", e >= 114)
}));

// Back to Top Listener
const backToTopBtn = document.getElementById("back-to-top");
window.addEventListener("scroll", () => {
    if (window.pageYOffset > 300) {
        backToTopBtn.classList.add("show");
    } else {
        backToTopBtn.classList.remove("show");
    }
});
backToTopBtn.addEventListener("click", () => {
    window.scrollTo({ top: 0, behavior: "smooth" });
});

// Keyboard Shortcuts
window.addEventListener("keydown", (e) => {
    if (document.activeElement.tagName === "INPUT" || document.activeElement.tagName === "TEXTAREA") return;

    if (e.code === "Space") {
        e.preventDefault();
        mainPlayBtn.click();
    } else if (e.code === "ArrowRight") {
        skipForwardBtn.click();
    } else if (e.code === "ArrowLeft") {
        skipBackwardBtn.click();
    }
});

// --- URL Shortcuts Logic ---
function handleUrlShortcuts() {
    const urlParams = new URLSearchParams(window.location.search);
    const action = urlParams.get('action');
    const view = urlParams.get('view');

    if (action === 'prayers' || view === 'prayers' || view === 'salah') {
        const goalCard = document.querySelector('.goal-card');
        if (goalCard) goalCard.click();
    } else if (action === 'mushaf' || view === 'mushaf') {
        const mushafBtn = document.getElementById('mushaf-mode-btn');
        if (mushafBtn) mushafBtn.click();
    } else if (view === 'names' || action === 'names') {
        const juzBtn = document.getElementById('nav-juz');
        if (juzBtn) {
            juzBtn.click();
            setTimeout(() => {
                const namesTab = document.querySelector('.salah-tab-btn[data-tab="names"]');
                if (namesTab) namesTab.click();
            }, 300);
        }
    } else if (view === 'juz' || action === 'juz') {
        const juzBtn = document.getElementById('nav-juz');
        if (juzBtn) juzBtn.click();
    } else if (view === 'surah' || view === 'surahs') {
        resetToHomeView();
    } else if (view === 'qibla') {
        const challengeCard = document.querySelector('.challenge-card');
        if (challengeCard) challengeCard.click();
    }
}

// --- About Me Logic ---
function initAboutMe() {
    const aboutBtn = document.getElementById('about-developer-btn');
    const modal = document.getElementById('about-me-modal');
    const closeBtn = document.getElementById('about-me-close-btn');

    if (aboutBtn && modal) {
        aboutBtn.onclick = (e) => {
            e.preventDefault();
            modal.style.display = 'flex';
            closeAllSidebars();
            hapticFeedback('medium');
        };
    }

    if (closeBtn && modal) {
        closeBtn.onclick = () => {
            modal.style.display = 'none';
        };
    }

    // Close on outside click
    window.addEventListener('click', (e) => {
        if (e.target === modal) {
            modal.style.display = 'none';
        }
    });
}

// Local Qibla Calculation (Mecca: 21.4225 N, 39.8262 E)
function calculateQibla(lat, lng) {
    const meccaLat = 21.4225 * Math.PI / 180;
    const meccaLng = 39.8262 * Math.PI / 180;
    const userLat = lat * Math.PI / 180;
    const userLng = lng * Math.PI / 180;

    const y = Math.sin(meccaLng - userLng);
    const x = Math.cos(userLat) * Math.tan(meccaLat) - Math.sin(userLat) * Math.cos(meccaLng - userLng);
    let qibla = Math.atan2(y, x) * 180 / Math.PI;
    return (qibla + 360) % 360;
}

// Resume Last Read (Dashboard Populators)
function checkLastRead() {
    const lastReadString = localStorage.getItem("lastRead");
    let lastRead;
    if (!lastReadString) {
        lastRead = { surahId: 1, ayahId: 1 };
    } else {
        lastRead = JSON.parse(lastReadString);
    }
    if (!lastRead || !lastRead.surahId) {
        lastRead = { surahId: 1, ayahId: 1 };
    }

    if (surahsData.length === 0) return; // Wait for data

    const surah = surahsData.find(s => s.number == lastRead.surahId);
    if (!surah) return;

    const surahArabicEl = document.getElementById("dashboard-surah-arabic");
    const surahNameEl = document.getElementById("dashboard-surah-name");
    const verseInfoEl = document.getElementById("dashboard-verse-info");

    if (surahArabicEl) surahArabicEl.textContent = surah.name;
    if (surahNameEl) surahNameEl.textContent = `${surah.number}. ${surah.englishName} (${surah.englishNameTranslation})`;
    if (verseInfoEl) {
        verseInfoEl.innerHTML = `Verse ${lastRead.ayahId || 1} <i class="fa-solid fa-chevron-right"></i>`;
    }

    const continueCard = document.getElementById("dashboard-continue-card");
    if (continueCard) {
        continueCard.onclick = () => {
            surahSelect.value = lastRead.surahId;
            fetchSurahContent(lastRead.surahId).then(() => {
                if (lastRead.ayahId) {
                    setTimeout(() => {
                        const ayahEl = document.querySelector(`.ayah-container-full-surah[data-ayah-id="${lastRead.ayahId}"]`);
                        if (ayahEl) {
                            ayahEl.scrollIntoView({ behavior: "smooth", block: "center" });
                            ayahEl.classList.add("ayah-highlight");
                            setTimeout(() => ayahEl.classList.remove("ayah-highlight"), 2000);
                        }
                    }, 1000);
                }
            });
        };
    }
}
document.addEventListener('DOMContentLoaded', function () {
    // Force the "Surahs" tab or main menu to be active
    const defaultTab = document.getElementById('nav-surah'); // Adjust ID based on your HTML
    if (defaultTab) {
        defaultTab.click();
    }

    // Explicitly hide the player overlay if it starts open
    const surahDisplay = document.getElementById("surah-display");
    if (surahDisplay) {
        surahDisplay.style.display = 'none';
        surahDisplay.classList.remove('active');
    }

    // Ensure the main navigation grid is visible
    const menuContainer = document.getElementById("surah-buttons-container");
    if (menuContainer) {
        menuContainer.style.display = 'grid'; // or 'block'
    }
    const mobilePreview = document.getElementById('mobile-font-preview');
    const mobileSizeSlider = document.getElementById('mobile-font-size-slider');
    const mobileFontButtons = document.querySelectorAll('#mobile-font-select-buttons button');

    if (mobileSizeSlider && mobilePreview) {
        mobileSizeSlider.value = currentFontSize * 4 + 16; // Map level 0-5 to px
        mobilePreview.style.fontSize = mobileSizeSlider.value + 'px';

        mobileSizeSlider.addEventListener('input', (e) => {
            const size = e.target.value + 'px';
            mobilePreview.style.fontSize = size;
            const level = Math.round((parseInt(e.target.value) - 16) / 4);
            updateFontSize(level);
        });
    }

    if (mobileFontButtons && mobilePreview) {
        mobileFontButtons.forEach(btn => {
            btn.addEventListener('click', () => {
                const font = btn.getAttribute('data-font');
                updateFontFamily(font);
                mobilePreview.style.fontFamily = `'${font}', serif`;

                mobileFontButtons.forEach(b => b.classList.toggle('active', b === btn));
            });
        });

        // Initial sync
        const currentFont = localStorage.getItem('selectedFont') || 'kitab';
        mobileFontButtons.forEach(btn => {
            if (btn.getAttribute('data-font') === currentFont) btn.classList.add('active');
        });
    }

    // Handle Theme Selection
    const mobileThemeButtons = document.querySelectorAll('#mobile-theme-select-buttons button');
    mobileThemeButtons.forEach(btn => {
        btn.addEventListener('click', () => {
            const theme = btn.getAttribute('data-theme');
            setTheme(theme);
        });
    });

    // Function to ensure Salah view fits
    function adjustSalahView() {
        const salahView = document.getElementById('mobile-salah-view');
        if (salahView) {
            // Use clientWidth to avoid scrollbar issues
            salahView.style.width = '100%';
        }
    }
    window.addEventListener('resize', adjustSalahView);
    adjustSalahView();
});
// New Dashboard Card Listeners
document.addEventListener('DOMContentLoaded', () => {
    const myQuranBtn = document.getElementById('my-quran-btn');
    if (myQuranBtn) {
        myQuranBtn.onclick = (e) => {
            e.preventDefault();
            resetToHomeView();
            const favoritesBtn = document.querySelector('.surah-list-tabs button[data-sort="favorites"]');
            if (favoritesBtn) favoritesBtn.click();
        };
    }

    const goalCard = document.querySelector('.goal-card');
    const challengeCard = document.querySelector('.challenge-card');
    const mobileSalahView = document.getElementById('mobile-salah-view');
    const mobileQiblaView = document.getElementById('mobile-qibla-view');
    const mainContent = document.getElementById('main-content');

    // Helper to check if we are on mobile
    const isMobile = () => window.innerWidth <= 768;

    if (goalCard) {
        goalCard.onclick = () => {
            if (isMobile()) {
                if (mainContent) mainContent.style.display = 'none';
                if (mobileSalahView) {
                    mobileSalahView.style.display = 'block';
                    mobileSalahView.classList.add('active');
                }
            } else {
                // Your app's built-in toast function
                showToast("This feature is mobile-only.", "info");
            }
        };
    }

    if (challengeCard) {
        challengeCard.onclick = () => {
            if (isMobile()) {
                if (mainContent) mainContent.style.display = 'none';
                if (mobileQiblaView) {
                    mobileQiblaView.style.display = 'block';
                    mobileQiblaView.classList.add('active');
                    if (typeof initQiblaCompass === 'function') initQiblaCompass();
                }
            } else {
                showToast("This feature is mobile-only.", "info");
            }
        };
    }
});
translations.en = {
    ...translations.en,
    share: "Share",
    prayer_times: "Prayer Times",
    jump_to_ayah: "Jump to Ayah",
    islamic_tools: "Islamicly Tools",
    reset: "Reset",
    clear: "Clear Total",
    clear_all: "Clear All",
    mushaf_mode: "Mushaf Mode",
    close: "Close",
    deen_buddy: "Deen Buddy",
    search: "Search",
    fajr: "Fajr",
    dhuhr: "Dhuhr",
    asr: "Asr",
    maghrib: "Maghrib",
    isha: "Isha",
    next_prayer: "Next Prayer",
    salah: "Salah",
    tasbih: "Tasbih",
    dhikr: "Dhikr",
    names: "99 Names"
}, translations.ar = {
    ...translations.ar,
    share: "مشاركة",
    prayer_times: "مواقيت الصلاة",
    jump_to_ayah: "الانتقال إلى آية",
    islamic_tools: "أدوات إسلامية",
    reset: "إعادة ضبط",
    clear: "مسح المجموع",
    clear_all: "مسح الكل",
    mushaf_mode: "وضع المصحف",
    close: "إغلاق",
    deen_buddy: "صديق الدين",
    search: "بحث",
    fajr: "الفجر",
    dhuhr: "الظهر",
    asr: "العصر",
    maghrib: "المغرب",
    isha: "العشاء",
    next_prayer: "الصلاة القادمة",
    salah: "الصلاة",
    tasbih: "تسبيح",
    dhikr: "أذكار",
    names: "أسماء الله"
};

let lastScrollTop = 0;
window.addEventListener("scroll", () => {
    let scrollTop = window.pageYOffset || document.documentElement.scrollTop;

    // Collapsible Header
    if (scrollTop > lastScrollTop && scrollTop > 100) {
        header.classList.add("header-hidden");
    } else {
        header.classList.remove("header-hidden");
    }
    lastScrollTop = scrollTop;

    // Reading Progress Bar
    let winScroll = document.body.scrollTop || document.documentElement.scrollTop;
    let height = document.documentElement.scrollHeight - document.documentElement.clientHeight;
    let scrolled = (winScroll / height) * 100;
    if (readingProgressBar) {
        readingProgressBar.style.width = scrolled + "%";
    }
});

// AlAdhan Integration
async function initAlAdhan() {
    fetchAlAdhanData(21.4225, 39.8262);
    if (navigator.geolocation) {
        navigator.geolocation.getCurrentPosition(
            (pos) => fetchAlAdhanData(pos.coords.latitude, pos.coords.longitude),
            (err) => console.warn("Geo error:", err),
            { timeout: 5000, maximumAge: 600000 }
        );
    }
}



// Qibla Compass Live Rotation
function initQiblaCompass() {
    const degDisplay = document.getElementById('qibla-degree-display');
    const needle = document.getElementById('qibla-needle');
    if (window.qiblaDegree !== undefined) {
        if (degDisplay) degDisplay.textContent = Math.round(window.qiblaDegree) + '°';
        if (needle) needle.style.transform = `rotate(${window.qiblaDegree}deg)`;
    }

    if (window.DeviceOrientationEvent) {
        window.addEventListener('deviceorientation', (e) => {
            if (e.alpha !== null && window.qiblaDegree !== undefined && needle) {
                let userHeading;
                if (e.webkitCompassHeading) {
                    userHeading = e.webkitCompassHeading;
                } else {
                    userHeading = 360 - e.alpha;
                }
                let rotation = window.qiblaDegree - userHeading;
                needle.style.transform = `rotate(${rotation}deg)`;

                let diff = Math.round(rotation);
                // Calculate a normalized relative degree (0 points perfectly to Qibla)
                let relativeDeg = Math.abs(diff % 360);
                if (relativeDeg > 180) relativeDeg = 360 - relativeDeg;
                // The user wanted the number to change. Showing current heading is often best:
                if (degDisplay) degDisplay.textContent = Math.round((userHeading % 360 + 360) % 360) + '°';

                // Haptic ping when perfectly aligned
                if (relativeDeg < 2) {
                    hapticFeedback('success');
                    needle.style.filter = "drop-shadow(0 0 15px #f4c430)";
                } else {
                    needle.style.filter = "drop-shadow(0 4px 6px rgba(0,0,0,0.5))";
                }
            }
        }, { passive: true });
    }
}

// Utility for Haptic Feedback

function hapticFeedback(type = 'light') {
    if (navigator.vibrate) {
        if (type === 'light') navigator.vibrate(10);
        else if (type === 'medium') navigator.vibrate(20);
        else if (type === 'success') navigator.vibrate([20, 30, 20]);
    }
}

function updatePrayerTimesUI(timings) {
    const prayers = [
        { id: "fajr", key: "Fajr" },
        { id: "dhuhr", key: "Dhuhr" },
        { id: "asr", key: "Asr" },
        { id: "maghrib", key: "Maghrib" },
        { id: "isha", key: "Isha" }
    ];

    const now = new Date();
    const currentMinutes = now.getHours() * 60 + now.getMinutes();

    const timeToMin = (t) => {
        const [h, m] = t.split(':').map(Number);
        return h * 60 + m;
    };

    // Find the NEXT prayer
    let nextP = null;
    let sortedTimes = prayers.map(p => ({ ...p, min: timeToMin(timings[p.key]) }));

    // Sort to be sure
    sortedTimes.sort((a, b) => a.min - b.min);

    nextP = sortedTimes.find(p => p.min > currentMinutes);
    if (!nextP) nextP = sortedTimes[0]; // If none after current time, it's Fajr tomorrow

    const nextPrayerName = translations[currentLanguage][nextP.id];
    const nextPrayerTime = timings[nextP.key];

    let listHtml = `
        <div style="background: var(--islamic-gradient); color: white; border-radius: 16px; padding: 25px 20px; text-align: center; margin-bottom: 20px; box-shadow: 0 10px 25px rgba(26, 115, 232, 0.4); position: relative; overflow: hidden;">
           <div style="font-size: 14px; opacity: 0.9; text-transform: uppercase; font-weight: bold; letter-spacing: 1px; margin-bottom: 5px;">${translations[currentLanguage].next_prayer}</div>
           <div style="font-size: 38px; font-weight: 800; margin-bottom: 5px; font-family: sfpro,sfarabic; display: flex; align-items: center; justify-content: center; gap: 8px;">${nextPrayerName}</div>
           <div style="font-size: 28px; font-weight: 600; font-family: sfpro,sfarabic; display: flex; align-items: center; justify-content: center; gap: 8px;">
               <i class="fa-regular fa-clock" style="font-size: 20px; opacity: 0.8;"></i> ${nextPrayerTime}
           </div>
        </div>
        <div style="display: flex; flex-direction: column; gap: 8px;">
    `;

    prayers.forEach(pr => {
        const isNext = pr.id === nextP.id;
        listHtml += `
          <div style="display: flex; justify-content: space-between; align-items: center; padding: 12px 16px; background: ${isNext ? 'rgba(26, 115, 232, 0.1)' : 'rgba(128,128,128,0.1)'}; border: ${isNext ? '1px solid var(--accent-color)' : 'none'}; border-radius: 12px; font-size: 16px; font-weight: 500;">
            <div style="color: var(--text-color);">${translations[currentLanguage][pr.id]}</div>
            <div style="color: var(--accent-color); font-weight: bold;">${timings[pr.key]}</div>
          </div>
        `;
    });
    listHtml += `</div>`;

    const mobilePrayerList = document.getElementById("salah-prayer-list");
    if (mobilePrayerList) mobilePrayerList.innerHTML = listHtml;

    let desktopListHtml = "";
    prayers.forEach(pr => {
        const isNext = pr.id === nextP.id;
        desktopListHtml += `<div class="prayer-time-row ${isNext ? 'active' : ''}"><span>${translations[currentLanguage][pr.id]}</span><span>${timings[pr.key]}</span></div>`;
    });
    const desktopPrayerList = document.getElementById("prayer-list");
    if (desktopPrayerList) desktopPrayerList.innerHTML = desktopListHtml;
}

function updateHijriDateUI(hijri) {
    const dateEl = document.getElementById("salah-hijri-date");
    if (dateEl) dateEl.textContent = `${hijri.month.en} ${hijri.year} AH ${hijri.day}`;
}

async function fetchAlAdhanData(lat, lng) {
    try {
        const today = new Date();
        const dateStr = `${today.getDate()}-${today.getMonth() + 1}-${today.getFullYear()}`;
        const response = await fetch(`https://api.aladhan.com/v1/timings/${dateStr}?latitude=${lat}&longitude=${lng}&method=2`);
        const data = await response.json();
        if (data && data.code === 200 && data.data) {
            updatePrayerTimesUI(data.data.timings);
            updateHijriDateUI(data.data.date.hijri);
            const tz = data.data.meta.timezone;
            const parts = tz.split('/');
            const city = parts[1] || "Mecca";
            const country = parts[0] || "SA";
            const mobileBtn = document.getElementById("salah-adhan-btn");
            const desktopBtn = document.getElementById("adhan-player-btn");
            const link = `https://aladhan.com/play/${city}/${country}`;
            if (mobileBtn) { mobileBtn.href = link; mobileBtn.style.display = "flex"; }
            if (desktopBtn) { desktopBtn.href = link; desktopBtn.style.display = "flex"; }
        }
        const qResponse = await fetch(`https://api.aladhan.com/v1/qibla/${lat}/${lng}`);
        const qData = await qResponse.json();
        if (qData && qData.code === 200) {
            window.qiblaDegree = qData.data.direction;
            const qInfo = document.getElementById("salah-qibla-info");
            if (qInfo) qInfo.innerHTML = `<i class="fa-solid fa-kaaba"></i> Qibla: ${Math.round(window.qiblaDegree)}°`;
            initQiblaCompass();
        }
    } catch (e) {
        console.error("AlAdhan fetch error:", e);
    }
}

// --- Your Prayers (Salah) Tools ---

function initSalahTabs() {
    const tabBtns = document.querySelectorAll('.salah-tab-btn');
    const tabContents = document.querySelectorAll('.salah-content-view');

    tabBtns.forEach(btn => {
        btn.onclick = () => {
            const tabId = btn.dataset.tab;
            tabBtns.forEach(b => b.classList.remove('active'));
            tabContents.forEach(c => c.classList.remove('active'));

            btn.classList.add('active');
            const target = document.getElementById(`${tabId}-tab-content`);
            if (target) target.classList.add('active');

            // Specific init if needed
            if (tabId === 'tasbih') initTasbih();
            if (tabId === 'dhikr') initDhikr();
            if (tabId === 'names') render99Names();
        };
    });

    const closeBtn = document.getElementById('islamicly-close-btn');
    if (closeBtn) {
        closeBtn.onclick = () => {
            const msv = document.getElementById('mobile-salah-view');
            if (msv) msv.classList.remove('active');
            if (typeof resetToHomeView === 'function') resetToHomeView();
        };
    }
}

function initTasbih() {
    const trigger = document.getElementById('tasbih-trigger');
    const countEl = document.getElementById('tasbih-count');
    const totalEl = document.getElementById('tasbih-total-count');
    const resetBtn = document.getElementById('tasbih-reset-btn');
    const clearBtn = document.getElementById('tasbih-clear-btn');

    let sessionCount = 0;
    let totalCount = parseInt(localStorage.getItem('tasbih_total') || '0');
    if (totalEl) totalEl.textContent = totalCount;

    if (trigger) {
        trigger.onclick = () => {
            sessionCount++;
            totalCount++;
            if (countEl) countEl.textContent = sessionCount;
            if (totalEl) totalEl.textContent = totalCount;
            localStorage.setItem('tasbih_total', totalCount);
            hapticFeedback('light');

            const bead = document.getElementById('tasbih-bead-visual');
            if (bead) {
                bead.style.transform = 'scale(0.9) translateY(15px) rotate(5deg)';
                setTimeout(() => {
                    bead.style.transform = 'scale(1) translateY(0) rotate(0deg)';
                }, 100);
            }
        };
    }

    if (resetBtn) {
        resetBtn.onclick = () => {
            sessionCount = 0;
            if (countEl) countEl.textContent = 0;
            hapticFeedback('medium');
        };
    }

    if (clearBtn) {
        clearBtn.onclick = () => {
            if (confirm(currentLanguage === 'ar' ? 'هل تريد مسح المجموع؟' : 'Clear total count?')) {
                totalCount = 0;
                if (totalEl) totalEl.textContent = 0;
                localStorage.setItem('tasbih_total', '0');
                hapticFeedback('medium');
            }
        };
    }
}

function initDhikr() {
    const dhikrList = document.getElementById('dhikr-list');
    const clearBtn = document.getElementById('dhikr-clear-btn');
    if (!dhikrList) return;

    const data = [
        { ar: "سُبْحَانَ اللَّهِ", en: "SubhanAllah", meaning: "Glory be to Allah", goal: 33 },
        { ar: "الْحَمْدُ لِلَّهِ", en: "Alhamdulillah", meaning: "Praise be to Allah", goal: 33 },
        { ar: "اللَّهُ أَكْبَرُ", en: "Allahu Akbar", meaning: "Allah is the Greatest", goal: 34 },
        { ar: "لَا إِلَٰهَ إِلَّا اللَّهُ", en: "La ilaha illallah", meaning: "There is no god but Allah", goal: 100 }
    ];

    let html = "";
    data.forEach((item, index) => {
        const savedCount = parseInt(localStorage.getItem(`dhikr_val_${index}`) || '0');
        const textToDisplay = currentLanguage === 'ar' ? item.ar : item.en;
        html += `
            <div class="dhikr-item" onclick="incrementDhikrAction(${index}, ${item.goal})">
                <div class="dhikr-info" style="display:flex; justify-content:space-between; align-items:center;">
                   <div class="dhikr-text" style="font-size:18px; font-weight:600;">${textToDisplay}</div>
                   <div class="dhikr-count-badge" id="dhikr-count-${index}" style="font-size:14px; opacity:0.8;">${savedCount}/${item.goal}</div>
                </div>
                <div style="font-size:12px; opacity:0.6; margin-top:4px;">${currentLanguage === 'ar' ? '' : item.meaning}</div>
                <div class="dhikr-progress-bar-bg" style="height:6px; background:rgba(128,128,128,0.1); border-radius:10px; margin-top:8px; overflow:hidden;">
                   <div id="dhikr-progress-${index}" style="height:100%; background:var(--accent-color); width:${(savedCount / item.goal) * 100}%; transition:width 0.3s ease;"></div>
                </div>
            </div>
        `;
    });
    dhikrList.innerHTML = html;

    if (clearBtn) {
        clearBtn.onclick = () => {
            if (confirm(currentLanguage === 'ar' ? 'هل تريد مسح كل التقدم؟' : 'Clear all dhikr progress?')) {
                data.forEach((_, i) => localStorage.setItem(`dhikr_val_${i}`, '0'));
                initDhikr(); // Re-render the list with cleared values
                hapticFeedback('medium');
            }
        };
    }
}

window.incrementDhikrAction = (index, goal) => {
    let count = parseInt(localStorage.getItem(`dhikr_val_${index}`) || '0');
    count++;
    if (count > goal) count = 1;
    localStorage.setItem(`dhikr_val_${index}`, count);

    const countBadge = document.getElementById(`dhikr-count-${index}`);
    const progressBar = document.getElementById(`dhikr-progress-${index}`);
    if (countBadge) countBadge.textContent = `${count}/${goal}`;
    if (progressBar) progressBar.style.width = `${(count / goal) * 100}%`;
    hapticFeedback('light');

    if (count === goal) {
        hapticFeedback('success');
        showToast("Set complete!", "success");
    }
};

const NAMES_OF_ALLAH = [
    { ar: "الرحمن", en: "Ar-Rahman", meaning: "The Most Merciful" },
    { ar: "الرحيم", en: "Ar-Raheem", meaning: "The Bestower of Mercy" },
    { ar: "الملك", en: "Al-Malik", meaning: "The King" },
    { ar: "القدوس", en: "Al-Quddus", meaning: "The Most Holy" },
    { ar: "السلام", en: "As-Salam", meaning: "The Source of Peace" },
    { ar: "المؤمن", en: "Al-Mu'min", meaning: "The Provider of Faith" },
    { ar: "المهيمن", en: "Al-Muhaymin", meaning: "The Guardian" },
    { ar: "العزيز", en: "Al-Aziz", meaning: "The Almighty" },
    { ar: "الجبار", en: "Al-Jabbar", meaning: "The Compeller" },
    { ar: "المتكبر", en: "Al-Mutakabbir", meaning: "The Supreme" },
    { ar: "الخالق", en: "Al-Khaliq", meaning: "The Creator" },
    { ar: "البارئ", en: "Al-Bari", meaning: "The Evolver" },
    { ar: "المصور", en: "Al-Musawwir", meaning: "The Fashioner" },
    { ar: "الغفار", en: "Al-Ghaffar", meaning: "The Forgiving" },
    { ar: "القهار", en: "Al-Qahhar", meaning: "The Subduer" },
    { ar: "الوهاب", en: "Al-Wahhab", meaning: "The Giver of All" },
    { ar: "الرزاق", en: "Ar-Razzaq", meaning: "The Provider" },
    { ar: "الفتاح", en: "Al-Fattah", meaning: "The Opener" },
    { ar: "العليم", en: "Al-Alim", meaning: "The All-Knowing" },
    { ar: "القابض", en: "Al-Qabid", meaning: "The Withholder" },
    { ar: "الباسط", en: "Al-Basit", meaning: "The Expander" },
    { ar: "الخافض", en: "Al-Khafid", meaning: "The Abaser" },
    { ar: "الرافع", en: "Ar-Rafi", meaning: "The Exalter" },
    { ar: "المعز", en: "Al-Mu'izz", meaning: "The Bestower of Honors" },
    { ar: "المذل", en: "Al-Mudhill", meaning: "The Humiliator" },
    { ar: "السميع", en: "As-Sami", meaning: "The All-Hearing" },
    { ar: "البصير", en: "Al-Basir", meaning: "The All-Seeing" },
    { ar: "الحكم", en: "Al-Hakam", meaning: "The Judge" },
    { ar: "العدل", en: "Al-Adl", meaning: "The Just" },
    { ar: "اللطيف", en: "Al-Latif", meaning: "The Subtle One" },
    { ar: "الخبير", en: "Al-Khabir", meaning: "The All-Aware" },
    { ar: "الحليم", en: "Al-Halim", meaning: "The Forbearing" },
    { ar: "العظيم", en: "Al-Azim", meaning: "The Magnificent" },
    { ar: "الغفور", en: "Al-Ghafur", meaning: "The Forgiving" },
    { ar: "الشكور", en: "Ash-Shakur", meaning: "The Appreciative" },
    { ar: "العلي", en: "Al-Ali", meaning: "The Highest" },
    { ar: "الكبير", en: "Al-Kabir", meaning: "The Greatest" },
    { ar: "الحفيظ", en: "Al-Hafiz", meaning: "The Preserver" },
    { ar: "المقيت", en: "Al-Muqit", meaning: "The Sustainer" },
    { ar: "الحسيب", en: "Al-Hasib", meaning: "The Reckoner" },
    { ar: "الجليل", en: "Al-Jalil", meaning: "The Majestic" },
    { ar: "الكريم", en: "Al-Karim", meaning: "The Generous" },
    { ar: "الرقيب", en: "Ar-Raqib", meaning: "The Watchful" },
    { ar: "المجيب", en: "Al-Mujib", meaning: "The Responsive" },
    { ar: "الواسع", en: "Al-Wasi", meaning: "The All-Pervading" },
    { ar: "الحكيم", en: "Al-Hakim", meaning: "The Wise" },
    { ar: "الودود", en: "Al-Wadud", meaning: "The Loving" },
    { ar: "المجيد", en: "Al-Majid", meaning: "The Glorious" },
    { ar: "الباعث", en: "Al-Ba'ith", meaning: "The Resurrector" },
    { ar: "الشهيد", en: "Ash-Shahid", meaning: "The Witness" },
    { ar: "الحق", en: "Al-Haqq", meaning: "The Truth" },
    { ar: "الوكيل", en: "Al-Wakil", meaning: "The Trustee" },
    { ar: "القوي", en: "Al-Qawi", meaning: "The Strong" },
    { ar: "المتين", en: "Al-Matin", meaning: "The Firm One" },
    { ar: "الولي", en: "Al-Wali", meaning: "The Protecting Friend" },
    { ar: "الحميد", en: "Al-Hamid", meaning: "The Praiseworthy" },
    { ar: "المحصي", en: "Al-Muhsi", meaning: "The Counter" },
    { ar: "المبدئ", en: "Al-Mubdi", meaning: "The Originator" },
    { ar: "المعيد", en: "Al-Mu'id", meaning: "The Restorer" },
    { ar: "المحيي", en: "Al-Muhyi", meaning: "The Giver of Life" },
    { ar: "المميت", en: "Al-Mumit", meaning: "The Creator of Death" },
    { ar: "الحي", en: "Al-Hayy", meaning: "The Alive" },
    { ar: "القيوم", en: "Al-Qayyum", meaning: "The Self-Subsisting" },
    { ar: "الواجد", en: "Al-Wajid", meaning: "The Perceiver" },
    { ar: "الماجد", en: "Al-Majid", meaning: "The Illustrious" },
    { ar: "الواحد", en: "Al-Wahid", meaning: "The One" },
    { ar: "الأحد", en: "Al-Ahad", meaning: "The Unique" },
    { ar: "الصمد", en: "As-Samad", meaning: "The Eternal" },
    { ar: "القادر", en: "Al-Qadir", meaning: "The Able" },
    { ar: "المقتدر", en: "Al-Muqtadir", meaning: "The Powerful" },
    { ar: "المقدم", en: "Al-Muqaddim", meaning: "The Expediter" },
    { ar: "المؤخر", en: "Al-Mu'akhkhir", meaning: "The Delayer" },
    { ar: "الأول", en: "Al-Awwal", meaning: "The First" },
    { ar: "الأخر", en: "Al-Akhir", meaning: "The Last" },
    { ar: "الظاهر", en: "Az-Zahir", meaning: "The Manifest" },
    { ar: "الباطن", en: "Al-Batin", meaning: "The Hidden" },
    { ar: "الوالي", en: "Al-Wali", meaning: "The Governor" },
    { ar: "المتعالي", en: "Al-Muta'ali", meaning: "The Most Exalted" },
    { ar: "البر", en: "Al-Barr", meaning: "The Source of All Goodness" },
    { ar: "التواب", en: "At-Tawwab", meaning: "The Acceptor of Repentance" },
    { ar: "المنتقم", en: "Al-Muntaqim", meaning: "The Avenger" },
    { ar: "العفو", en: "Al-Afuw", meaning: "The Pardoner" },
    { ar: "الرؤوف", en: "Ar-Ra'uf", meaning: "The Compassionate" },
    { ar: "مالك الملك", en: "Malik-ul-Mulk", meaning: "The Owner of All" },
    { ar: "ذو الجلال والإكرام", en: "Dhul-Jalali wal-Ikram", meaning: "The Lord of Majesty and Bounty" },
    { ar: "المقسط", en: "Al-Muqsit", meaning: "The Equitable" },
    { ar: "الجامع", en: "Al-Jami", meaning: "The Gatherer" },
    { ar: "الغني", en: "Al-Ghani", meaning: "The Self-Sufficient" },
    { ar: "المغني", en: "Al-Mughni", meaning: "The Enricher" },
    { ar: "المانع", en: "Al-Mani", meaning: "The Preventer" },
    { ar: "الضار", en: "Ad-Darr", meaning: "The Distressor" },
    { ar: "النافع", en: "An-Nafi", meaning: "The Propitious" },
    { ar: "النور", en: "An-Nur", meaning: "The Light" },
    { ar: "الهادي", en: "Al-Hadi", meaning: "The Guide" },
    { ar: "البديع", en: "Al-Badi", meaning: "The Incomparable" },
    { ar: "الباقي", en: "Al-Baqi", meaning: "The Everlasting" },
    { ar: "الوارث", en: "Al-Warith", meaning: "The Ultimate Inheritor" },
    { ar: "الرشيد", en: "Ar-Rashid", meaning: "The Guide to the Right Path" },
    { ar: "الصبور", en: "As-Sabur", meaning: "The Patient" }
];

// --- Mushaf Mode ---
let currentMushafPage = 1;

function initMushafMode() {
    const mushafBtn = document.getElementById('mushaf-mode-btn');
    const mushafView = document.getElementById('mushaf-view');
    const closeBtn = document.getElementById('mushaf-close-btn');
    const prevBtn = document.getElementById('mushaf-prev-btn');
    const nextBtn = document.getElementById('mushaf-next-btn');
    const goBtn = document.getElementById('mushaf-go-btn');
    const pageInput = document.getElementById('mushaf-page-input');

    if (mushafBtn) {
        mushafBtn.onclick = () => {
            mushafView.style.display = 'flex';
            // Hide other elements for clean view
            const hideEls = ['home-dashboard', 'surah-buttons-container', 'surah-list-controls', 'controls-container', 'main-content'];
            hideEls.forEach(id => {
                const el = document.getElementById(id);
                if (el) el.style.display = 'none';
            });
            renderMushafPage(currentMushafPage);
            hapticFeedback('medium');
        };
    }

    if (closeBtn) {
        closeBtn.onclick = () => {
            mushafView.style.display = 'none';
        };
    }

    if (prevBtn) {
        prevBtn.onclick = () => {
            if (currentMushafPage > 1) {
                currentMushafPage -= (window.innerWidth > 768 ? 2 : 1);
                if (currentMushafPage < 1) currentMushafPage = 1;
                renderMushafPage(currentMushafPage);
                hapticFeedback('light');
            }
        };
    }

    if (nextBtn) {
        nextBtn.onclick = () => {
            if (currentMushafPage < 604) {
                currentMushafPage += (window.innerWidth > 768 ? 2 : 1);
                if (currentMushafPage > 604) currentMushafPage = 604;
                renderMushafPage(currentMushafPage);
                hapticFeedback('light');
            }
        };
    }

    if (goBtn && pageInput) {
        goBtn.onclick = () => {
            const val = parseInt(pageInput.value);
            if (val >= 1 && val <= 604) {
                currentMushafPage = val;
                renderMushafPage(currentMushafPage);
                hapticFeedback('medium');
            }
        };
    }

    // --- Swipe Navigation for Mushaf ---
    const pagesContainer = document.getElementById('mushaf-pages-container');
    if (pagesContainer) {
        let touchStartX = 0;
        let touchEndX = 0;
        let isSwiping = false;

        const handleSwipe = () => {
            const swipeDistance = touchEndX - touchStartX;
            const threshold = 50; // pixels

            if (Math.abs(swipeDistance) > threshold) {
                if (swipeDistance > 0) {
                    // Swipe Right -> Previous Page (in RTL/Quran flow, this flips "backwards")
                    if (prevBtn) prevBtn.click();
                } else {
                    // Swipe Left -> Next Page
                    if (nextBtn) nextBtn.click();
                }
            }
            isSwiping = false;
        };

        pagesContainer.addEventListener('touchstart', (e) => {
            touchStartX = e.changedTouches[0].screenX;
            isSwiping = true;
        }, { passive: true });

        pagesContainer.addEventListener('touchend', (e) => {
            touchEndX = e.changedTouches[0].screenX;
            if (isSwiping) handleSwipe();
        }, { passive: true });

        // Mouse support for swiping
        pagesContainer.addEventListener('mousedown', (e) => {
            touchStartX = e.screenX;
            isSwiping = true;
        });

        pagesContainer.addEventListener('mouseup', (e) => {
            if (isSwiping) {
                touchEndX = e.screenX;
                handleSwipe();
            }
        });

        pagesContainer.addEventListener('mouseleave', () => {
            isSwiping = false;
        });
    }
}

function renderMushafPage(page) {
    const container = document.getElementById('mushaf-pages-container');
    const indicator = document.getElementById('mushaf-page-indicator');
    if (!container) return;

    container.innerHTML = '';
    const isDesktop = window.innerWidth > 768;

    const createImg = (p) => {
        const img = document.createElement('img');
        img.src = `https://cdn-islamicly-network.netlify.app/mushafs/qatar-mushaf/${p}.jpg`;
        img.className = 'mushaf-page-img';
        img.onerror = () => img.style.display = 'none';
        return img;
    };

    if (isDesktop) {
        // Show 2 pages for desktop (facing pages)
        // Usually even page on left, odd on right (or vice versa depending on mushaf)
        // For Quran, Page 1 is alone, then 2-3, 4-5...
        if (page === 1) {
            container.appendChild(createImg(1));
            indicator.textContent = `Page 1`;
        } else {
            const p1 = page % 2 === 0 ? page : page - 1;
            const p2 = p1 + 1;
            container.appendChild(createImg(p2)); // Right page (next)
            container.appendChild(createImg(p1)); // Left page (prev)
            indicator.textContent = `Pages ${p1} - ${p2}`;
        }
    } else {
        container.appendChild(createImg(page));
        indicator.textContent = `Page ${page}`;
    }
}

async function render99Names() {
    const container = document.getElementById('names-grid-container');
    if (!container) return;

    // Check if we already have it rendered (performance)
    if (container.children.length > 0) return;

    container.innerHTML = '<p style="text-align:center; padding:20px; grid-column: 1/-1;">Loading Names of Allah...</p>';

    try {
        const response = await fetch('https://api.aladhan.com/v1/asmaAlHusna');
        const data = await response.json();
        if (data && data.code === 200) {
            let html = "";
            data.data.forEach(n => {
                const nameStr = JSON.stringify(n).replace(/"/g, '&quot;');
                html += `
                    <div class="name-card" onclick="showNameDetail(${nameStr})">
                        <div class="name-arabic">${n.name}</div>
                        <div class="name-translit">${n.transliteration}</div>
                        <div class="name-meaning">${n.en.meaning}</div>
                    </div>
                `;
            });
            container.innerHTML = html;
        }
    } catch (e) {
        console.error("Names error:", e);
        container.innerHTML = '<p style="text-align:center; padding:20px; grid-column: 1/-1;">Error loading names. Please try again.</p>';
    }
}

window.showNameDetail = (nameObj) => {
    const modal = document.getElementById('name-detail-modal');
    if (!modal) return;

    document.getElementById('name-detail-arabic').textContent = nameObj.name;
    document.getElementById('name-detail-translit').textContent = nameObj.transliteration;
    document.getElementById('name-detail-meaning').textContent = nameObj.en.meaning;

    // Detailed descriptions for some names, fallback for others
    const descriptions = {
        "Ar-Rahman": "The All-Beneficent. He who wills goodness and mercy for all His creatures.",
        "Ar-Raheem": "The Most Merciful. He who acts with extreme kindness.",
        "Al-Malik": "The Sovereign Lord. The One with complete Dominion.",
        "Al-Quddus": "The Pure One. The One who is free from any imperfection.",
        "As-Salam": "The Source of Peace. The Giver of peace who frees His servants from danger."
    };

    const desc = descriptions[nameObj.transliteration] || "This is one of the 99 Beautiful Names of Allah (Asma-ul-Husna). Contemplating its meaning brings spiritual enlightenment and peace to the heart.";
    document.getElementById('name-detail-desc').textContent = desc;

    const closeBtn = document.getElementById('name-detail-close-btn');
    closeBtn.onclick = () => { modal.style.display = 'none'; };

    modal.style.display = 'flex';
    hapticFeedback('medium');
};

// --- Adhan logic ---
let prayerTimesData = null;

async function initAdhanPopup() {
    const popup = document.getElementById('adhan-popup');
    const closeBtn = document.getElementById('adhan-close-btn');
    if (closeBtn && popup) {
        closeBtn.onclick = () => {
            popup.classList.add('hide');
        };
    }

    // Fetch prayer times for Doha/Qatar or Fallback
    try {
        prayerTimesData = await fetchQatarMOIData();
        if (!prayerTimesData) {
            console.log("Qatar MOI failed, using AlAdhan fallback...");
            const res = await fetch('https://api.aladhan.com/v1/timingsByCity?city=Doha&country=Qatar&method=4');
            const data = await res.json();
            if (data && data.data) {
                prayerTimesData = data.data.timings;
            }
        }
    } catch (e) {
        console.error("Adhan initialization error:", e);
    }

    // Check prayer times every minute
    setInterval(checkAdhan, 60000);
}

function checkAdhan() {
    if (!prayerTimesData) return;

    const now = new Date();
    const timeStr = `${String(now.getHours()).padStart(2, '0')}:${String(now.getMinutes()).padStart(2, '0')}`;

    const prayers = ['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];
    for (const prayer of prayers) {
        if (prayerTimesData[prayer] === timeStr) {
            showAdhanPopup(prayer, timeStr);
            break;
        }
    }
}

function showAdhanPopup(prayer, time) {
    const popup = document.getElementById('adhan-popup');
    const title = document.getElementById('adhan-title');
    const info = document.getElementById('adhan-time-info');

    if (popup && title && info) {
        title.textContent = `It's time for ${prayer}`;
        info.textContent = `Prayer time: ${time}`;
        popup.classList.remove('hide');
        hapticFeedback('heavy');

        // Optionally play a soft notification sound
        // (Full adhan playback might be too intrusive by default, but we could add a toggle)
    }
}

// Optimized Qatar MOI Integration
async function fetchQatarMOIData() {
    try {
        console.log("Fetching Qatar MOI Prayer Times via Rest Service...");
        const res = await fetch('https://portal.moi.gov.qa/MoiPortalRestServices/rest/prayertimings/today/en');
        const data = await res.json();
        if (data && data.success) {
            // Mapping MOI fields to standard prayer names
            return {
                Fajr: data.fajr,
                Dhuhr: data.duhr,
                Asr: data.asr,
                Maghrib: data.maghrib,
                Isha: data.isha,
                Success: true
            };
        }
    } catch (e) {
        console.warn("Qatar MOI service failed (CORS or server issue), falling back to AlAdhan.");
        return null;
    }
}

// --- End of Script ---


// --- UI/UX Refinements (Overrides and New Logic) ---
if (typeof markedAyahsList === 'undefined') {
    window.markedAyahsList = JSON.parse(localStorage.getItem('markedAyahsList') || '[]');
}

window.toggleMarkAyah = function (surahId, ayahId, btnEl) {
    const index = markedAyahsList.findIndex(f => f.surahId == surahId && f.ayahId == ayahId);
    const icon = btnEl.querySelector('i');
    if (index > -1) {
        markedAyahsList.splice(index, 1);
        btnEl.classList.remove('active');
        if (icon) {
            icon.classList.remove('fa-solid');
            icon.classList.add('fa-regular');
        }
        showToast(currentLanguage === 'ar' ? 'تم إزالة العلامة' : 'Mark removed', 'info');
    } else {
        markedAyahsList.push({ surahId, ayahId, timestamp: Date.now() });
        btnEl.classList.add('active');
        if (icon) {
            icon.classList.remove('fa-regular');
            icon.classList.add('fa-solid');
        }
        showToast(currentLanguage === 'ar' ? 'تم حفظ العلامة' : 'Ayah marked!', 'success');
    }
    localStorage.setItem('markedAyahsList', JSON.stringify(markedAyahsList));
};

window.renderFavoritesGrid = function () {
    hideAllListContainers();
    const favContainer = document.getElementById('favorites-container');
    favContainer.innerHTML = "";
    favContainer.style.display = "block";
    favContainer.style.padding = "20px 10px";

    const hasAyahs = favoriteAyahsList.length > 0;
    const hasMarked = markedAyahsList.length > 0;
    const hasSurahs = favoriteSurahsList.length > 0;
    const hasAudios = favoriteSurahs.length > 0;

    if (!hasAyahs && !hasMarked && !hasSurahs && !hasAudios) {
        favContainer.innerHTML = `<p style="text-align:center; width: 100%; opacity: 0.6; margin-top: 40px;">${currentLanguage === 'ar' ? 'لا توجد مفضلات بعد.' : 'No favorites yet.'}</p>`;
        return;
    }

    let html = '';
    if (hasAyahs) {
        html += `<h3 style="margin: 20px 0 15px; border-bottom: 1px solid var(--border-color); padding-bottom: 10px; font-size: 1.2rem; color: var(--accent-color);">${currentLanguage === 'ar' ? 'الآيات المفضلة' : 'Favorite Ayahs'}</h3>`;
        html += `<div style="display: flex; flex-direction: column; gap: 12px;">`;
        favoriteAyahsList.forEach(fav => {
            const surah = surahsData.find(s => s.number == fav.surahId);
            if (!surah) return;
            const sName = currentLanguage === 'ar' ? surah.name : surah.englishName;
            html += `
            <div class="ayah-container-full-surah" style="cursor: pointer;" onclick="renderSurah('${fav.surahId}'); setTimeout(() => jumpToAyahNumber(${fav.ayahId}), 500)">
              <div style="display: flex; justify-content: space-between; align-items: flex-start; gap: 10px;">
                <div style="flex: 1; direction: rtl; text-align: right;">
                  <span style="font-size: 20px; color: var(--text-color);">${sName} - ${translations[currentLanguage].ayah} ${convertToEasternArabic(fav.ayahId)}</span>
                </div>
                <button onclick="event.stopPropagation(); toggleFavoriteAyah('${fav.surahId}', '${fav.ayahId}', this); renderFavoritesGrid()" style="background: none; border: none; color: #ff4081; cursor: pointer; font-size: 20px; padding: 5px;"><i class="fa-solid fa-heart"></i></button>
              </div>
            </div>`;
        });
        html += `</div>`;
    }

    if (hasMarked) {
        html += `<h3 style="margin: 30px 0 15px; border-bottom: 1px solid var(--border-color); padding-bottom: 10px; font-size: 1.2rem; color: #ff9800;">${currentLanguage === 'ar' ? 'الآيات المؤشرة' : 'Marked Ayahs'}</h3>`;
        html += `<div style="display: flex; flex-direction: column; gap: 12px;">`;
        markedAyahsList.forEach(fav => {
            const surah = surahsData.find(s => s.number == fav.surahId);
            if (!surah) return;
            const sName = currentLanguage === 'ar' ? surah.name : surah.englishName;
            html += `
            <div class="ayah-container-full-surah" style="cursor: pointer;" onclick="renderSurah('${fav.surahId}'); setTimeout(() => jumpToAyahNumber(${fav.ayahId}), 500)">
              <div style="display: flex; justify-content: space-between; align-items: flex-start; gap: 10px;">
                <div style="flex: 1; direction: rtl; text-align: right;">
                  <span style="font-size: 20px; color: var(--text-color);">${sName} - ${translations[currentLanguage].ayah} ${convertToEasternArabic(fav.ayahId)}</span>
                </div>
                <button onclick="event.stopPropagation(); toggleMarkAyah('${fav.surahId}', '${fav.ayahId}', this); renderFavoritesGrid()" class="ayah-mark-btn active"><i class="fa-solid fa-bookmark"></i></button>
              </div>
            </div>`;
        });
        html += `</div>`;
    }

    if (hasSurahs) {
        html += `<h3 style="margin: 30px 0 15px; border-bottom: 1px solid var(--border-color); padding-bottom: 10px; font-size: 1.2rem; color: var(--accent-color);">${currentLanguage === 'ar' ? 'السور المفضلة' : 'Favorite Surahs'}</h3>`;
        html += `<div class="surah-buttons-container" style="display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 15px;">`;
        favoriteSurahsList.forEach(fav => {
            const surah = surahsData.find(s => s.number == fav.surahId);
            if (!surah) return;
            const sName = currentLanguage === 'ar' ? surah.name : surah.englishName;
            html += `<div class="surah-card-container"><div class="surah-card" onclick="renderSurah('${surah.number}')"><div class="surah-card-front"><div class="surah-card-number">${convertToEasternArabic(surah.number)}</div><div class="surah-card-details"><h3 class="surah-card-name">${sName}</h3><p class="surah-card-info">${convertToEasternArabic(surah.numberOfAyahs)} ${translations[currentLanguage].ayahs_plural}</p></div><div class="surah-card-name-icon">${surah.name.replace("سُورَةُ ٱلْ", "")}</div><button class="surah-fav-btn" style="position: absolute; top: 10px; right: 10px; background: none; border: none; font-size: 18px; color: #ff4081; cursor: pointer; padding: 5px; z-index: 2;" onclick="event.stopPropagation(); toggleFavoriteSurahOnly('${surah.number}', this); renderFavoritesGrid()"><i class="fa-solid fa-heart"></i></button></div></div></div>`;
        });
        html += `</div>`;
    }

    if (hasAudios) {
        html += `<h3 style="margin: 30px 0 15px; border-bottom: 1px solid var(--border-color); padding-bottom: 10px; font-size: 1.2rem; color: var(--accent-color);">${currentLanguage === 'ar' ? 'تلاوات مفضلة' : 'Favorite Reciter Audios'}</h3>`;
        html += `<div style="display: flex; flex-direction: column; gap: 10px;">`;
        favoriteSurahs.forEach(fav => {
            let s = surahsData.find(sur => sur.number == fav.surahId);
            if (!s) return;
            let sName = currentLanguage === 'ar' ? s.name : s.englishName;
            let rName = getReciterName(fav.reciterId);
            let audioLink = getAudioUrl(fav.reciterId, s.number, 0);
            let dFileName = `Islamicly - ${getReciterName(fav.reciterId, 'en')} - ${s.englishName} - ${s.number}.mp3`;
            html += `<div style="display: flex; align-items: center; justify-content: space-between; background: rgba(128,128,128,0.1); padding: 12px 15px; border-radius: 12px; cursor: pointer;" onclick="playAudioProfile('${s.number}', '${fav.reciterId}')"><div style="display: flex; align-items: center; gap: 15px; flex: 1;"><div style="background: rgba(26, 115, 232, 0.1); color: #1a73e8; width: 36px; height: 36px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold;"><i class="fa-solid fa-play" style="font-size: 14px;"></i></div><div><div style="font-weight: bold; font-size: 16px; color: var(--text-color);">${sName}</div><div style="font-size: 12px; opacity: 0.7; color: var(--text-color);">${rName}</div></div></div><div style="display: flex; gap: 10px;"><button onclick="event.stopPropagation(); downloadAudioFile('${audioLink}', '${dFileName}')" style="background: none; border: none; color: #1a73e8; font-size: 18px; cursor: pointer;"><i class="fa-solid fa-download"></i></button></div></div>`;
        });
        html += `</div>`;
    }
    favContainer.innerHTML = html;
};

// Re-initialize setupPlayerSettings with Dropdown support
const oldSetupPlayerSettings = window.setupPlayerSettings;
window.setupPlayerSettings = function () {
    if (typeof oldSetupPlayerSettings === 'function') oldSetupPlayerSettings();

    const dropdowns = [
        { trigger: 'download-trigger-btn', content: 'download-dropdown-content' },
        { trigger: 'download-surah-btn', content: 'header-download-dropdown-content' }
    ];

    dropdowns.forEach(d => {
        const trigger = document.getElementById(d.trigger);
        const content = document.getElementById(d.content);
        if (trigger && content) {
            trigger.onclick = (e) => {
                e.stopPropagation();
                document.querySelectorAll('.download-dropdown-content').forEach(other => {
                    if (other !== content) other.classList.remove('show');
                });
                content.classList.toggle('show');
            };
        }
    });

    window.addEventListener('click', () => {
        document.querySelectorAll('.download-dropdown-content').forEach(d => d.classList.remove('show'));
    });
};

// Re-run setup
if (typeof setupPlayerSettings === 'function') setupPlayerSettings();

// Fix Ayah details view - force hide everything except surah-display
const oldDisplayAyah = window.displaySingleAyahAndTafsir;
window.displaySingleAyahAndTafsir = async function (e, t) {
    // Force-hide every container that could be visible
    const idsToHide = [
        'surah-buttons-container', 'reciter-container', 'favorites-container',
        'juz-container', 'surah-list-controls',
        'search-results-container'
    ];
    idsToHide.forEach(id => {
        const el = document.getElementById(id);
        if (el) el.style.display = 'none';
    });
    // Also hide via the variable reference
    if (typeof surahButtonsContainer !== 'undefined' && surahButtonsContainer) {
        surahButtonsContainer.style.display = 'none';
    }
    const surahDisplay = document.getElementById('surah-display');
    if (surahDisplay) surahDisplay.style.display = 'block';
    if (typeof oldDisplayAyah === 'function') await oldDisplayAyah(e, t);
    // Re-hide after async call in case original function re-shows anything
    idsToHide.forEach(id => {
        const el = document.getElementById(id);
        if (el) el.style.display = 'none';
    });
};

// --- Header Download Choices Fix ---
(function () {
    function initHeaderDropdown() {
        const hMp3 = document.getElementById('header-download-mp3-btn');
        const hCache = document.getElementById('header-cache-surah-btn');
        const hDrop = document.getElementById('header-download-dropdown-content');
        const sSelect = document.getElementById('surah-select');
        const rSelect = document.getElementById('reciter-select');

        if (hMp3) {
            hMp3.onclick = (e) => {
                e.stopPropagation();
                const sId = sSelect ? sSelect.value : "none";
                const rId = rSelect ? rSelect.value : "none";
                if (sId !== "none" && rId !== "none") {
                    const url = getAudioUrl(rId, sId, true);
                    const sData = surahsData.find(s => s.number == sId);
                    const name = sData ? (currentLanguage === 'ar' ? sData.name : sData.englishName) : `Surah_${sId}`;
                    downloadAudioFile(url, `Islamicly - ${name}.mp3`);
                } else {
                    showToast(currentLanguage === 'ar' ? "يرجى اختيار سورة وقارئ أولاً" : "Please select a Surah and Reciter first.", "info");
                }
                if (hDrop) hDrop.classList.remove('show');
            };
        }

        if (hCache) {
            hCache.onclick = (e) => {
                e.stopPropagation();
                const sId = sSelect ? sSelect.value : "none";
                if (sId !== "none") {
                    cacheSurahForOffline(sId);
                } else {
                    showToast(currentLanguage === 'ar' ? "يرجى اختيار سورة أولاً" : "Please select a Surah first.", "info");
                }
                if (hDrop) hDrop.classList.remove('show');
            };
        }
    }

    // Run now and also on setup
    initHeaderDropdown();
    const oldSetup = window.setupPlayerSettings;
    window.setupPlayerSettings = function () {
        if (typeof oldSetup === 'function') oldSetup();
        initHeaderDropdown();
    };
})();
