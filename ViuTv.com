<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Viu Tv | أحدث الأفلام والمسلسلات التركية والعالمية</title>
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Cairo:wght@400;500;600;700;800;900&display=swap" rel="stylesheet" />
  <script src="https://cdn.tailwindcss.com"></script>
  <script>
    tailwind.config = {
      theme: {
        extend: {
          fontFamily: {
            cairo: ['Cairo', 'sans-serif'],
          },
          colors: {
            pistachio: {
              200: '#d9f99d',
              300: '#bef264',
              400: '#a3e635',
              500: '#93c572',
              600: '#84cc16',
              700: '#65a30d',
            },
          },
        },
      },
    };
  </script>
  <style>
    * {
      box-sizing: border-box;
    }
    body {
      font-family: 'Cairo', sans-serif;
      background-color: #070907;
      color: #f4f7f2;
      margin: 0;
      min-height: 100vh;
      overflow-x: hidden;
      background-image:
        radial-gradient(circle at 12% 8%, rgba(163, 230, 53, 0.14), transparent 36%),
        radial-gradient(circle at 88% 15%, rgba(147, 197, 114, 0.11), transparent 38%),
        radial-gradient(circle at 50% 95%, rgba(132, 204, 22, 0.09), transparent 45%);
    }

    .pistachio-glass {
      background: rgba(18, 24, 16, 0.72);
      backdrop-filter: blur(18px);
      -webkit-backdrop-filter: blur(18px);
      border: 1px solid rgba(163, 230, 53, 0.22);
      box-shadow: 0 12px 35px rgba(0, 0, 0, 0.55), inset 0 1px 0 rgba(255, 255, 255, 0.06);
    }

    .pistachio-nav {
      background: rgba(9, 12, 8, 0.84);
      backdrop-filter: blur(22px);
      -webkit-backdrop-filter: blur(22px);
      border-bottom: 1px solid rgba(163, 230, 53, 0.18);
    }

    .pistachio-btn {
      background: linear-gradient(135deg, #a3e635 0%, #93c572 55%, #84cc16 100%);
      color: #090d07;
      font-weight: 800;
      box-shadow: 0 6px 22px rgba(163, 230, 53, 0.26);
      transition: transform 0.16s ease, box-shadow 0.16s ease, filter 0.16s ease;
    }

    .pistachio-btn:hover {
      filter: brightness(1.06);
      transform: translateY(-1px);
      box-shadow: 0 10px 26px rgba(163, 230, 53, 0.36);
    }

    .pistachio-btn:active {
      transform: scale(0.98);
    }

    .media-card {
      background: rgba(16, 22, 14, 0.78);
      backdrop-filter: blur(14px);
      -webkit-backdrop-filter: blur(14px);
      border: 1px solid rgba(163, 230, 53, 0.16);
      transition: transform 0.22s ease, border-color 0.22s ease, box-shadow 0.22s ease;
    }

    .media-card:hover {
      transform: translateY(-4px);
      border-color: rgba(163, 230, 53, 0.52);
      box-shadow: 0 16px 34px rgba(0, 0, 0, 0.65), 0 0 20px rgba(163, 230, 53, 0.12);
    }

    .modal-backdrop {
      background: rgba(4, 6, 4, 0.82);
      backdrop-filter: blur(10px);
      -webkit-backdrop-filter: blur(10px);
    }

    ::-webkit-scrollbar {
      width: 7px;
      height: 7px;
    }
    ::-webkit-scrollbar-track {
      background: #0b0e0a;
    }
    ::-webkit-scrollbar-thumb {
      background: rgba(163, 230, 53, 0.32);
      border-radius: 999px;
    }
    ::-webkit-scrollbar-thumb:hover {
      background: rgba(163, 230, 53, 0.55);
    }
  </style>
</head>
<body>
  <!-- شريط التنقل العلوي -->
  <header class="pistachio-nav sticky top-0 z-40">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 py-3.5 flex flex-wrap items-center justify-between gap-3">
      <div class="flex items-center gap-3">
        <div class="w-11 h-11 rounded-2xl pistachio-btn flex items-center justify-center shrink-0">
          <svg class="w-6 h-6 text-[#090d07]" viewBox="0 0 24 24" fill="currentColor">
            <path d="M8 5.14v13.72a1 1 0 0 0 1.52.85l11-6.86a1 1 0 0 0 0-1.7l-11-6.86A1 1 0 0 0 8 5.14Z"/>
          </svg>
        </div>
        <div>
          <div class="flex items-center gap-2">
            <span class="text-xl sm:text-2xl font-black tracking-tight text-pistachio-400">Viu Tv</span>
            <span class="text-[11px] font-bold px-2 py-0.5 rounded-full bg-pistachio-400/15 text-pistachio-300 border border-pistachio-400/30">
              بث مباشر
            </span>
          </div>
          <p class="text-xs text-pistachio-200/75">أفلام تركية • مسلسلات تركية • أفلام عالمية</p>
        </div>
      </div>

      <div class="flex items-center gap-2.5 flex-1 sm:flex-initial justify-end">
        <div class="relative flex-1 sm:w-64">
          <input
            id="searchInput"
            type="text"
            placeholder="ابحث عن فيلم أو مسلسل..."
            oninput="renderAll()"
            class="w-full rounded-xl bg-black/55 border border-pistachio-400/25 px-3.5 py-2 text-sm text-white placeholder:text-pistachio-200/45 focus:outline-none focus:border-pistachio-400"
          />
        </div>

        <button
          id="openPublishBtn"
          type="button"
          onclick="openPublishModal()"
          class="pistachio-btn px-4 py-2.5 rounded-xl text-sm flex items-center gap-1.5 cursor-pointer shrink-0"
        >
          <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round">
            <line x1="12" y1="5" x2="12" y2="19"></line>
            <line x1="5" y1="12" x2="19" y2="12"></line>
          </svg>
          <span>نشر جديد</span>
        </button>
      </div>
    </div>

    <!-- أزرار التصفية السريعة -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 pb-3 flex items-center gap-2 overflow-x-auto">
      <button type="button" data-cat="latest_turkish_movies" onclick="setCategory('latest_turkish_movies')" class="cat-btn px-3.5 py-1.5 rounded-xl text-xs sm:text-sm font-bold cursor-pointer whitespace-nowrap transition"></button>
      <button type="button" data-cat="all" onclick="setCategory('all')" class="cat-btn px-3.5 py-1.5 rounded-xl text-xs sm:text-sm font-bold cursor-pointer whitespace-nowrap transition"></button>
      <button type="button" data-cat="turkish_series" onclick="setCategory('turkish_series')" class="cat-btn px-3.5 py-1.5 rounded-xl text-xs sm:text-sm font-bold cursor-pointer whitespace-nowrap transition"></button>
      <button type="button" data-cat="world_movies" onclick="setCategory('world_movies')" class="cat-btn px-3.5 py-1.5 rounded-xl text-xs sm:text-sm font-bold cursor-pointer whitespace-nowrap transition"></button>
    </div>
  </header>

  <!-- المحتوى الرئيسي -->
  <main class="max-w-7xl mx-auto px-4 sm:px-6 py-6 space-y-8">
    <!-- واجهة العرض الرئيسية (أحدث الأفلام التركية) -->
    <section id="heroSection" class="pistachio-glass rounded-3xl overflow-hidden grid grid-cols-1 lg:grid-cols-12">
      <div class="lg:col-span-7 p-6 sm:p-8 flex flex-col justify-between space-y-5">
        <div class="space-y-3">
          <div class="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-pistachio-400/15 border border-pistachio-400/35 text-pistachio-300 text-xs font-bold">
            <span>أحدث الأفلام التركية على Viu Tv</span>
          </div>
          <h1 id="heroTitle" class="text-2xl sm:text-4xl font-black text-pistachio-300 leading-tight"></h1>
          <p id="heroDesc" class="text-sm sm:text-base text-pistachio-100/80 leading-relaxed"></p>
        </div>

        <div class="flex flex-wrap items-center gap-3 pt-2">
          <button
            id="heroWatchBtn"
            type="button"
            class="pistachio-btn px-5 py-2.5 rounded-xl text-sm flex items-center gap-2 cursor-pointer"
          >
            <svg class="w-4 h-4" viewBox="0 0 24 24" fill="currentColor">
              <path d="M8 5.14v13.72a1 1 0 0 0 1.52.85l11-6.86a1 1 0 0 0 0-1.7l-11-6.86A1 1 0 0 0 8 5.14Z"/>
            </svg>
            <span>مشاهدة الآن</span>
          </button>

          <button
            type="button"
            onclick="openPublishModal()"
            class="px-4 py-2.5 rounded-xl text-sm font-bold bg-white/5 hover:bg-white/10 text-pistachio-300 border border-pistachio-400/30 cursor-pointer transition"
          >
            + إضافة عمل أو حلقات من الهاتف
          </button>
        </div>
      </div>

      <div class="lg:col-span-5 relative min-h-[240px] sm:min-h-[300px] bg-black/60">
        <img id="heroPoster" src="" alt="غلاف أحدث فيلم تركي" class="w-full h-full object-cover" />
        <div class="absolute inset-0 bg-gradient-to-t from-[#070907] via-transparent to-transparent lg:bg-gradient-to-r lg:from-[#121810] lg:via-transparent lg:to-transparent"></div>
      </div>
    </section>

    <!-- شبكة الأعمال -->
    <section class="space-y-4">
      <div class="flex items-center justify-between gap-3">
        <div>
          <h2 id="sectionHeading" class="text-xl sm:text-2xl font-extrabold text-pistachio-300">أحدث الأفلام التركية</h2>
          <p id="sectionCount" class="text-xs text-pistachio-200/70 mt-0.5"></p>
        </div>
      </div>

      <div id="itemsGrid" class="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5 gap-4"></div>

      <div id="emptyState" class="hidden pistachio-glass rounded-2xl p-8 text-center space-y-3">
        <p class="text-base font-bold text-pistachio-300">لا توجد أعمال مطابقة حالياً</p>
        <p class="text-xs text-pistachio-200/70">اضغط على زر "نشر جديد" لإضافة فيلم أو مسلسل وحلقاته مباشرة من هاتفك.</p>
      </div>
    </section>
  </main>

  <!-- نافذة النشر والتعديل وتحميل الصور والحلقات من الهاتف -->
  <div id="publishModal" class="hidden fixed inset-0 z-50 modal-backdrop overflow-y-auto p-3 sm:p-6">
    <div class="max-w-2xl mx-auto pistachio-glass rounded-3xl p-5 sm:p-7 my-4 space-y-5">
      <div class="flex items-center justify-between border-b border-pistachio-400/20 pb-3.5">
        <div>
          <h3 id="publishModalTitle" class="text-lg sm:text-xl font-black text-pistachio-300">نشر عمل جديد من الهاتف</h3>
          <p class="text-xs text-pistachio-200/70">اختر صورة المسلسل أو الفيلم وحمّل الحلقات مباشرة من ذاكرة الهاتف دون روابط</p>
        </div>
        <button
          type="button"
          onclick="closePublishModal()"
          class="w-9 h-9 rounded-xl bg-white/5 hover:bg-white/15 text-pistachio-200 flex items-center justify-center cursor-pointer text-lg font-bold"
          aria-label="إغلاق"
        >
          ✕
        </button>
      </div>

      <form id="publishForm" onsubmit="handlePublishSubmit(event)" class="space-y-4">
        <input type="hidden" id="editItemId" value="" />

        <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
          <div>
            <label class="block text-xs font-bold text-pistachio-300 mb-1.5">اسم المسلسل أو الفيلم *</label>
            <input
              id="itemTitle"
              type="text"
              required
              placeholder="مثال: ليلى أو قصر العشاق"
              class="w-full rounded-xl bg-black/55 border border-pistachio-400/25 px-3.5 py-2.5 text-sm text-white focus:outline-none focus:border-pistachio-400"
            />
          </div>

          <div>
            <label class="block text-xs font-bold text-pistachio-300 mb-1.5">التصنيف *</label>
            <select
              id="itemCategory"
              onchange="toggleCategoryFields()"
              class="w-full rounded-xl bg-black/75 border border-pistachio-400/25 px-3.5 py-2.5 text-sm text-pistachio-200 focus:outline-none focus:border-pistachio-400"
            >
              <option value="latest_turkish_movies">أحدث فيلم تركي</option>
              <option value="turkish_series">مسلسل تركي (حلقات من الهاتف)</option>
              <option value="world_movies">فيلم عالمي</option>
            </select>
          </div>
        </div>

        <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
          <div>
            <label class="block text-xs font-bold text-pistachio-300 mb-1.5">السنة / التقييم</label>
            <input
              id="itemMeta"
              type="text"
              placeholder="مثال: 2026 • 8.7★"
              class="w-full rounded-xl bg-black/55 border border-pistachio-400/25 px-3.5 py-2.5 text-sm text-white focus:outline-none focus:border-pistachio-400"
            />
          </div>

          <div>
            <label class="block text-xs font-bold text-pistachio-300 mb-1.5">تحميل صورة المسلسل / الغلاف من الهاتف</label>
            <label class="w-full rounded-xl bg-pistachio-400/10 hover:bg-pistachio-400/20 border border-dashed border-pistachio-400/45 px-3.5 py-2.5 text-xs font-bold text-pistachio-300 flex items-center justify-center gap-2 cursor-pointer transition">
              <span>اختيار صورة من الهاتف</span>
              <input
                id="posterFileInput"
                type="file"
                accept="image/*"
                onchange="handlePosterSelected(event)"
                class="hidden"
              />
            </label>
          </div>
        </div>

        <!-- معاينة صورة المسلسل المختارة -->
        <div id="posterPreviewBox" class="hidden rounded-2xl bg-black/50 border border-pistachio-400/20 p-3 flex items-center gap-3">
          <img id="posterPreviewImg" src="" alt="معاينة الصورة" class="w-16 h-20 rounded-xl object-cover shrink-0 border border-pistachio-400/30" />
          <div class="min-w-0 flex-1">
            <p class="text-xs font-bold text-pistachio-300">تم تجهيز صورة المسلسل من الهاتف</p>
            <p id="posterFileName" class="text-[11px] text-pistachio-200/70 truncate mt-0.5"></p>
          </div>
        </div>

        <div>
          <label class="block text-xs font-bold text-pistachio-300 mb-1.5">نبذة قصيرة</label>
          <textarea
            id="itemDesc"
            rows="2"
            placeholder="اكتب وصفاً مختصراً للعمل..."
            class="w-full rounded-xl bg-black/55 border border-pistachio-400/25 px-3.5 py-2 text-sm text-white focus:outline-none focus:border-pistachio-400"
          ></textarea>
        </div>

        <!-- قسم تحميل فيديو الفيلم من الهاتف (للأفلام التركية والعالمية) -->
        <div id="movieUploadSection" class="rounded-2xl bg-black/45 border border-pistachio-400/20 p-4 space-y-2.5">
          <div class="flex items-center justify-between gap-2">
            <span class="text-xs font-extrabold text-pistachio-300">ملف الفيلم من الهاتف (بدون رابط خارجي)</span>
            <span id="movieFileStatus" class="text-[11px] text-pistachio-200/70">لم يتم اختيار ملف</span>
          </div>
          <label class="w-full rounded-xl bg-pistachio-400/15 hover:bg-pistachio-400/25 border border-pistachio-400/40 px-4 py-2.5 text-xs font-extrabold text-pistachio-300 flex items-center justify-center gap-2 cursor-pointer transition">
            <span>تحميل فيديو الفيلم من ذاكرة الهاتف</span>
            <input
              id="movieFileInput"
              type="file"
              accept="video/*"
              onchange="handleMovieFileSelected(event)"
              class="hidden"
            />
          </label>
        </div>

        <!-- قسم تحميل حلقات المسلسل من الهاتف (بدون رابط خارجي) -->
        <div id="episodesUploadSection" class="hidden rounded-2xl bg-black/45 border border-pistachio-400/25 p-4 space-y-3">
          <div class="flex items-center justify-between gap-2">
            <div>
              <h4 class="text-xs sm:text-sm font-extrabold text-pistachio-300">حلقات المسلسل من الهاتف</h4>
              <p class="text-[11px] text-pistachio-200/70">أضف كل حلقة واختر ملف الفيديو مباشرة من هاتفك دون روابط</p>
            </div>
            <button
              type="button"
              onclick="addEpisodeDraft()"
              class="pistachio-btn px-3 py-1.5 rounded-xl text-xs cursor-pointer shrink-0"
            >
              + إضافة حلقة
            </button>
          </div>

          <div id="episodesDraftList" class="space-y-2.5 max-h-64 overflow-y-auto pr-0.5"></div>
        </div>

        <div class="flex items-center justify-end gap-2.5 pt-2 border-t border-pistachio-400/15">
          <button
            type="button"
            onclick="closePublishModal()"
            class="px-4 py-2.5 rounded-xl text-xs sm:text-sm font-bold bg-white/5 hover:bg-white/10 text-pistachio-200 cursor-pointer"
          >
            إلغاء
          </button>
          <button
            type="submit"
            class="pistachio-btn px-6 py-2.5 rounded-xl text-xs sm:text-sm cursor-pointer"
          >
            حفظ ونشر الآن
          </button>
        </div>
      </form>
    </div>
  </div>

  <!-- نافذة المشاهدة والحلقات -->
  <div id="playerModal" class="hidden fixed inset-0 z-50 modal-backdrop overflow-y-auto p-3 sm:p-6">
    <div class="max-w-5xl mx-auto pistachio-glass rounded-3xl p-4 sm:p-6 my-4 space-y-4">
      <div class="flex items-center justify-between gap-3 border-b border-pistachio-400/20 pb-3">
        <div>
          <h3 id="playerTitle" class="text-lg sm:text-2xl font-black text-pistachio-300"></h3>
          <p id="playerSubtitle" class="text-xs text-pistachio-200/75"></p>
        </div>
        <button
          type="button"
          onclick="closePlayerModal()"
          class="w-9 h-9 rounded-xl bg-white/5 hover:bg-white/15 text-pistachio-200 flex items-center justify-center cursor-pointer text-lg font-bold shrink-0"
        >
          ✕
        </button>
      </div>

      <div class="grid grid-cols-1 lg:grid-cols-12 gap-4">
        <div id="playerMainCol" class="lg:col-span-12 space-y-3">
          <div class="rounded-2xl overflow-hidden bg-black border border-pistachio-400/25 aspect-video flex items-center justify-center relative">
            <video
              id="mainVideoPlayer"
              controls
              playsinline
              class="w-full h-full object-contain bg-black"
            ></video>
          </div>
          <p id="playerDesc" class="text-xs sm:text-sm text-pistachio-100/80 leading-relaxed"></p>
        </div>

        <div id="episodesSidebar" class="hidden lg:col-span-4 rounded-2xl bg-black/50 border border-pistachio-400/20 p-3.5 space-y-2.5 max-h-[420px] overflow-y-auto">
          <div class="flex items-center justify-between">
            <span class="text-xs font-extrabold text-pistachio-300">قائمة الحلقات</span>
            <button
              id="quickAddEpisodeBtn"
              type="button"
              class="text-[11px] font-bold px-2.5 py-1 rounded-lg bg-pistachio-400/15 text-pistachio-300 border border-pistachio-400/30 cursor-pointer"
            >
              + إضافة حلقة
            </button>
          </div>
          <div id="playerEpisodesList" class="space-y-2"></div>
        </div>
      </div>
    </div>
  </div>

  <!-- إشعار خفيف -->
  <div id="toastBox" class="hidden fixed bottom-5 left-1/2 -translate-x-1/2 z-[60] px-4 py-2.5 rounded-2xl pistachio-btn text-xs sm:text-sm"></div>

  <script>
    const DB_NAME = 'ViuTvPistachioDB_v1';
    const STORE_ITEMS = 'items';
    const STORE_MEDIA = 'mediaFiles';

    const memoryStore = {
      items: null,
      media: new Map(),
    };

    const activeObjectUrls = [];

    const DEFAULT_ITEMS = [
      {
        id: 'trk-movie-1',
        title: 'ليلة الفجر الأخيرة',
        category: 'latest_turkish_movies',
        meta: '2026 • فيلم تركي • 8.9★',
        desc: 'دراما وتشويق تركي حديث تدور أحداثه حول قرار مصيري يقلب موازين العائلة في ليلة واحدة.',
        posterKey: null,
        posterDataUrl: makePistachioPoster('ليلة الفجر الأخيرة', 'أحدث فيلم تركي'),
        movieKey: null,
        episodes: [],
        createdAt: Date.now() - 10000,
      },
      {
        id: 'trk-movie-2',
        title: 'ظل البوسفور',
        category: 'latest_turkish_movies',
        meta: '2026 • فيلم تركي • 8.6★',
        desc: 'فيلم رومانسي درامي تركي يجمع بين الذكريات القديمة واللقاءات غير المتوقعة على ضفاف البوسفور.',
        posterKey: null,
        posterDataUrl: makePistachioPoster('ظل البوسفور', 'فيلم تركي جديد'),
        movieKey: null,
        episodes: [],
        createdAt: Date.now() - 20000,
      },
      {
        id: 'trk-series-1',
        title: 'أسرار الوادي الأخضر',
        category: 'turkish_series',
        meta: '2026 • مسلسل تركي',
        desc: 'مسلسل تركي يضم حلقات مرفوعة مباشرة من الهاتف دون روابط خارجية.',
        posterKey: null,
        posterDataUrl: makePistachioPoster('أسرار الوادي الأخضر', 'مسلسل تركي'),
        movieKey: null,
        episodes: [],
        createdAt: Date.now() - 30000,
      },
      {
        id: 'world-movie-1',
        title: 'أفق بلا حدود',
        category: 'world_movies',
        meta: '2026 • فيلم عالمي • 8.5★',
        desc: 'مغامرة سينمائية عالمية عالية الإيقاع مع إمكانية رفع ملف الفيلم مباشرة من ذاكرة الهاتف.',
        posterKey: null,
        posterDataUrl: makePistachioPoster('أفق بلا حدود', 'فيلم عالمي'),
        movieKey: null,
        episodes: [],
        createdAt: Date.now() - 40000,
      },
    ];

    let state = {
      category: 'latest_turkish_movies',
      items: [],
      draftPosterDataUrl: '',
      draftPosterFileName: '',
      draftMovieKey: null,
      draftMovieFileName: '',
      draftEpisodes: [],
      currentPlayingItemId: null,
    };

    function makePistachioPoster(title, badge) {
      const safeTitle = String(title || 'Viu Tv').replace(/[<>&"]/g, '');
      const safeBadge = String(badge || 'Viu Tv').replace(/[<>&"]/g, '');
      const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="600" height="840" viewBox="0 0 600 840">
        <defs>
          <linearGradient id="bg" x1="0" y1="0" x2="1" y2="1">
            <stop offset="0%" stop-color="#11180e"/>
            <stop offset="60%" stop-color="#090c08"/>
            <stop offset="100%" stop-color="#1b2914"/>
          </linearGradient>
        </defs>
        <rect width="600" height="840" fill="url(#bg)"/>
        <circle cx="480" cy="140" r="160" fill="#a3e635" fill-opacity="0.12"/>
        <circle cx="120" cy="700" r="190" fill="#93c572" fill-opacity="0.10"/>
        <rect x="36" y="36" width="528" height="768" rx="32" fill="none" stroke="#a3e635" stroke-opacity="0.35" stroke-width="2"/>
        <rect x="64" y="72" width="210" height="44" rx="22" fill="#a3e635" fill-opacity="0.18" stroke="#a3e635" stroke-opacity="0.45"/>
        <text x="169" y="100" text-anchor="middle" fill="#bef264" font-family="Cairo, sans-serif" font-size="20" font-weight="800">${safeBadge}</text>
        <text x="300" y="420" text-anchor="middle" fill="#d9f99d" font-family="Cairo, sans-serif" font-size="42" font-weight="900">${safeTitle}</text>
        <text x="300" y="472" text-anchor="middle" fill="#93c572" font-family="Cairo, sans-serif" font-size="22" font-weight="700">Viu Tv</text>
      </svg>`;
      return 'data:image/svg+xml;charset=utf-8,' + encodeURIComponent(svg);
    }

    function showToast(msg) {
      const box = document.getElementById('toastBox');
      box.textContent = msg;
      box.classList.remove('hidden');
      clearTimeout(showToast._timer);
      showToast._timer = setTimeout(() => {
        box.classList.add('hidden');
      }, 2600);
    }

    function openDB() {
      return new Promise((resolve, reject) => {
        if (!('indexedDB' in window)) {
          reject(new Error('IndexedDB غير متوفر'));
          return;
        }
        try {
          const req = indexedDB.open(DB_NAME, 1);
          req.onupgradeneeded = (e) => {
            const db = e.target.result;
            if (!db.objectStoreNames.contains(STORE_ITEMS)) {
              db.createObjectStore(STORE_ITEMS, { keyPath: 'id' });
            }
            if (!db.objectStoreNames.contains(STORE_MEDIA)) {
              db.createObjectStore(STORE_MEDIA, { keyPath: 'key' });
            }
          };
          req.onsuccess = () => resolve(req.result);
          req.onerror = () => reject(req.error || new Error('فشل فتح قاعدة البيانات'));
        } catch (err) {
          reject(err);
        }
      });
    }

    async function loadAllItemsFromStorage() {
      try {
        const db = await openDB();
        const items = await new Promise((resolve, reject) => {
          const tx = db.transaction(STORE_ITEMS, 'readonly');
          const store = tx.objectStore(STORE_ITEMS);
          const req = store.getAll();
          req.onsuccess = () => resolve(req.result || []);
          req.onerror = () => reject(req.error);
        });

        if (items.length === 0) {
          for (const item of DEFAULT_ITEMS) {
            await saveItemToStorage(item);
          }
          memoryStore.items = [...DEFAULT_ITEMS];
          return [...DEFAULT_ITEMS];
        }

        items.sort((a, b) => (b.createdAt || 0) - (a.createdAt || 0));
        memoryStore.items = items;
        return items;
      } catch (_) {
        if (!Array.isArray(memoryStore.items) || memoryStore.items.length === 0) {
          memoryStore.items = [...DEFAULT_ITEMS];
        }
        return [...memoryStore.items].sort((a, b) => (b.createdAt || 0) - (a.createdAt || 0));
      }
    }

    async function saveItemToStorage(item) {
      if (!Array.isArray(memoryStore.items)) {
        memoryStore.items = [...DEFAULT_ITEMS];
      }
      const idx = memoryStore.items.findIndex((x) => x.id === item.id);
      if (idx >= 0) memoryStore.items[idx] = item;
      else memoryStore.items.unshift(item);

      try {
        const db = await openDB();
        await new Promise((resolve, reject) => {
          const tx = db.transaction(STORE_ITEMS, 'readwrite');
          const store = tx.objectStore(STORE_ITEMS);
          const req = store.put(item);
          req.onsuccess = () => resolve();
          req.onerror = () => reject(req.error);
        });
      } catch (_) {
        // Fallback to memoryStore automatically
      }
    }

    async function deleteItemFromStorage(id) {
      if (Array.isArray(memoryStore.items)) {
        memoryStore.items = memoryStore.items.filter((x) => x.id !== id);
      }
      try {
        const db = await openDB();
        await new Promise((resolve, reject) => {
          const tx = db.transaction(STORE_ITEMS, 'readwrite');
          tx.objectStore(STORE_ITEMS).delete(id);
          tx.oncomplete = () => resolve();
          tx.onerror = () => reject(tx.error);
        });
      } catch (_) {}
    }

    async function saveMediaBlob(key, fileOrBlob, fileName) {
      const record = { key, blob: fileOrBlob, name: fileName || 'video' };
      memoryStore.media.set(key, record);
      try {
        const db = await openDB();
        await new Promise((resolve, reject) => {
          const tx = db.transaction(STORE_MEDIA, 'readwrite');
          const req = tx.objectStore(STORE_MEDIA).put(record);
          req.onsuccess = () => resolve();
          req.onerror = () => reject(req.error);
        });
      } catch (_) {
        // Kept in memoryStore for immediate playback
      }
      return key;
    }

    async function getMediaUrl(key) {
      if (!key) return null;
      let record = memoryStore.media.get(key);
      if (!record) {
        try {
          const db = await openDB();
          record = await new Promise((resolve) => {
            const tx = db.transaction(STORE_MEDIA, 'readonly');
            const req = tx.objectStore(STORE_MEDIA).get(key);
            req.onsuccess = () => resolve(req.result || null);
            req.onerror = () => resolve(null);
          });
          if (record) memoryStore.media.set(key, record);
        } catch (_) {}
      }
      if (!record || !record.blob) return null;
      const url = URL.createObjectURL(record.blob);
      activeObjectUrls.push(url);
      return url;
    }

    function setCategory(cat) {
      state.category = cat;
      renderAll();
    }

    function getCategoryLabel(cat) {
      if (cat === 'latest_turkish_movies') return 'أحدث الأفلام التركية';
      if (cat === 'turkish_series') return 'مسلسلات تركية';
      if (cat === 'world_movies') return 'أفلام عالمية';
      return 'جميع الأعمال';
    }

    function renderCategoryButtons() {
      const defs = [
        { id: 'latest_turkish_movies', label: 'أحدث الأفلام التركية' },
        { id: 'all', label: 'الكل' },
        { id: 'turkish_series', label: 'مسلسلات تركية' },
        { id: 'world_movies', label: 'أفلام عالمية' },
      ];
      document.querySelectorAll('.cat-btn').forEach((btn) => {
        const cat = btn.getAttribute('data-cat');
        const found = defs.find((d) => d.id === cat);
        if (found) btn.textContent = found.label;
        if (cat === state.category) {
          btn.className = 'cat-btn px-3.5 py-1.5 rounded-xl text-xs sm:text-sm font-extrabold cursor-pointer whitespace-nowrap transition pistachio-btn';
        } else {
          btn.className = 'cat-btn px-3.5 py-1.5 rounded-xl text-xs sm:text-sm font-bold cursor-pointer whitespace-nowrap transition bg-white/5 hover:bg-white/10 text-pistachio-200/85 border border-pistachio-400/20';
        }
      });
    }

    function renderHero() {
      const turkishMovies = state.items.filter((i) => i.category === 'latest_turkish_movies');
      const featured = turkishMovies[0] || state.items[0] || DEFAULT_ITEMS[0];

      document.getElementById('heroTitle').textContent = featured.title;
      document.getElementById('heroDesc').textContent = featured.desc || 'شاهد أحدث الأعمال بجودة عالية على Viu Tv.';
      const posterSrc = featured.posterDataUrl || makePistachioPoster(featured.title, 'Viu Tv');
      const heroImg = document.getElementById('heroPoster');
      heroImg.src = posterSrc;
      heroImg.onerror = () => {
        heroImg.src = makePistachioPoster(featured.title, 'Viu Tv');
      };

      const watchBtn = document.getElementById('heroWatchBtn');
      watchBtn.onclick = () => openPlayer(featured.id);
    }

    function renderGrid() {
      const q = (document.getElementById('searchInput').value || '').trim().toLowerCase();
      let list = [...state.items];

      if (state.category !== 'all') {
        list = list.filter((item) => item.category === state.category);
      }

      if (q) {
        list = list.filter(
          (item) =>
            (item.title || '').toLowerCase().includes(q) ||
            (item.desc || '').toLowerCase().includes(q)
        );
      }

      document.getElementById('sectionHeading').textContent = getCategoryLabel(state.category);
      document.getElementById('sectionCount').textContent = `عدد الأعمال المتاحة: ${list.length}`;

      const grid = document.getElementById('itemsGrid');
      const empty = document.getElementById('emptyState');

      if (list.length === 0) {
        grid.innerHTML = '';
        empty.classList.remove('hidden');
        return;
      }

      empty.classList.add('hidden');
      grid.innerHTML = list
        .map((item) => {
          const poster = item.posterDataUrl || makePistachioPoster(item.title, getCategoryLabel(item.category));
          const epCount = Array.isArray(item.episodes) ? item.episodes.length : 0;
          const badgeText =
            item.category === 'turkish_series'
              ? `${epCount} حلقة`
              : item.category === 'latest_turkish_movies'
              ? 'فيلم تركي'
              : 'فيلم عالمي';

          return `
            <article class="media-card rounded-2xl overflow-hidden flex flex-col justify-between">
              <div class="cursor-pointer relative aspect-[3/4] bg-black/60" onclick="openPlayer('${item.id}')">
                <img src="${poster}" alt="${escapeAttr(item.title)}" class="w-full h-full object-cover" onerror="this.src='${escapeAttr(makePistachioPoster(item.title, badgeText))}'" />
                <span class="absolute top-2 right-2 px-2.5 py-0.5 rounded-lg text-[11px] font-extrabold bg-black/75 text-pistachio-300 border border-pistachio-400/35">
                  ${badgeText}
                </span>
              </div>
              <div class="p-3 space-y-2">
                <h3 onclick="openPlayer('${item.id}')" class="font-extrabold text-sm text-pistachio-200 hover:text-pistachio-400 cursor-pointer truncate">
                  ${escapeHtml(item.title)}
                </h3>
                <p class="text-[11px] text-pistachio-200/65 truncate">${escapeHtml(item.meta || '')}</p>
                <div class="flex items-center gap-1.5 pt-1">
                  <button
                    type="button"
                    onclick="openPlayer('${item.id}')"
                    class="flex-1 py-1.5 rounded-lg text-xs font-extrabold pistachio-btn cursor-pointer"
                  >
                    مشاهدة
                  </button>
                  <button
                    type="button"
                    onclick="openEditModal('${item.id}')"
                    class="px-2.5 py-1.5 rounded-lg text-xs font-bold bg-white/5 hover:bg-white/10 text-pistachio-300 border border-pistachio-400/25 cursor-pointer"
                  >
                    تعديل
                  </button>
                  <button
                    type="button"
                    onclick="deleteItem('${item.id}')"
                    class="px-2 py-1.5 rounded-lg text-xs font-bold bg-red-500/15 hover:bg-red-500/25 text-red-300 border border-red-400/25 cursor-pointer"
                    title="حذف"
                  >
                    ✕
                  </button>
                </div>
              </div>
            </article>
          `;
        })
        .join('');
    }

    function renderAll() {
      renderCategoryButtons();
      renderHero();
      renderGrid();
    }

    function openPublishModal(defaultCat) {
      document.getElementById('publishForm').reset();
      document.getElementById('editItemId').value = '';
      document.getElementById('publishModalTitle').textContent = 'نشر عمل جديد من الهاتف';
      document.getElementById('itemCategory').value = defaultCat || 'latest_turkish_movies';

      state.draftPosterDataUrl = '';
      state.draftPosterFileName = '';
      state.draftMovieKey = null;
      state.draftMovieFileName = '';
      state.draftEpisodes = [];

      document.getElementById('posterPreviewBox').classList.add('hidden');
      document.getElementById('movieFileStatus').textContent = 'لم يتم اختيار ملف';

      toggleCategoryFields();
      if (document.getElementById('itemCategory').value === 'turkish_series') {
        addEpisodeDraft(1);
      }
      renderEpisodeDrafts();

      document.getElementById('publishModal').classList.remove('hidden');
    }

    function openEditModal(id) {
      const item = state.items.find((x) => x.id === id);
      if (!item) return;

      document.getElementById('editItemId').value = item.id;
      document.getElementById('publishModalTitle').textContent = `تعديل: ${item.title}`;
      document.getElementById('itemTitle').value = item.title || '';
      document.getElementById('itemCategory').value = item.category || 'turkish_series';
      document.getElementById('itemMeta').value = item.meta || '';
      document.getElementById('itemDesc').value = item.desc || '';

      state.draftPosterDataUrl = item.posterDataUrl || '';
      state.draftPosterFileName = item.posterDataUrl ? 'صورة محفوظة' : '';
      state.draftMovieKey = item.movieKey || null;
      state.draftMovieFileName = item.movieKey ? 'فيديو الفيلم محفوظ' : 'لم يتم اختيار ملف';
      state.draftEpisodes = Array.isArray(item.episodes)
        ? item.episodes.map((ep, index) => ({
            id: ep.id || 'ep-' + Date.now() + '-' + index,
            number: ep.number || index + 1,
            title: ep.title || `الحلقة ${index + 1}`,
            videoKey: ep.videoKey || null,
            fileName: ep.fileName || (ep.videoKey ? 'فيديو محفوظ من الهاتف' : 'لم يتم اختيار ملف'),
          }))
        : [];

      if (state.draftPosterDataUrl) {
        document.getElementById('posterPreviewImg').src = state.draftPosterDataUrl;
        document.getElementById('posterFileName').textContent = state.draftPosterFileName;
        document.getElementById('posterPreviewBox').classList.remove('hidden');
      } else {
        document.getElementById('posterPreviewBox').classList.add('hidden');
      }

      document.getElementById('movieFileStatus').textContent = state.draftMovieFileName;
      toggleCategoryFields();
      if (document.getElementById('itemCategory').value === 'turkish_series' && state.draftEpisodes.length === 0) {
        addEpisodeDraft(1);
      }
      renderEpisodeDrafts();

      document.getElementById('publishModal').classList.remove('hidden');
    }

    function closePublishModal() {
      document.getElementById('publishModal').classList.add('hidden');
    }

    function toggleCategoryFields() {
      const cat = document.getElementById('itemCategory').value;
      const isSeries = cat === 'turkish_series';
      document.getElementById('episodesUploadSection').classList.toggle('hidden', !isSeries);
      document.getElementById('movieUploadSection').classList.toggle('hidden', isSeries);
      if (isSeries && state.draftEpisodes.length === 0) {
        addEpisodeDraft(1);
      }
    }

    function handlePosterSelected(event) {
      const file = event.target.files && event.target.files[0];
      if (!file) return;

      const reader = new FileReader();
      reader.onload = (e) => {
        const img = new Image();
        img.onload = () => {
          const canvas = document.createElement('canvas');
          const maxW = 700;
          const scale = img.width > maxW ? maxW / img.width : 1;
          canvas.width = Math.round(img.width * scale);
          canvas.height = Math.round(img.height * scale);
          const ctx = canvas.getContext('2d');
          ctx.drawImage(img, 0, 0, canvas.width, canvas.height);
          const compressed = canvas.toDataURL('image/jpeg', 0.82);

          state.draftPosterDataUrl = compressed;
          state.draftPosterFileName = `${file.name} (${(file.size / 1024).toFixed(0)} KB)`;
          document.getElementById('posterPreviewImg').src = compressed;
          document.getElementById('posterFileName').textContent = state.draftPosterFileName;
          document.getElementById('posterPreviewBox').classList.remove('hidden');
          showToast('تم اختيار صورة المسلسل من الهاتف');
        };
        img.src = e.target.result;
      };
      reader.readAsDataURL(file);
    }

    async function handleMovieFileSelected(event) {
      const file = event.target.files && event.target.files[0];
      if (!file) return;
      const key = 'movie-' + Date.now() + '-' + Math.random().toString(36).slice(2, 7);
      await saveMediaBlob(key, file, file.name);
      state.draftMovieKey = key;
      state.draftMovieFileName = `${file.name} (${(file.size / (1024 * 1024)).toFixed(1)} MB)`;
      document.getElementById('movieFileStatus').textContent = state.draftMovieFileName;
      showToast('تم تحميل فيديو الفيلم من الهاتف');
    }

    function addEpisodeDraft(forcedNum) {
      const nextNum = forcedNum || state.draftEpisodes.length + 1;
      state.draftEpisodes.push({
        id: 'ep-' + Date.now() + '-' + Math.random().toString(36).slice(2, 6),
        number: nextNum,
        title: `الحلقة ${nextNum}`,
        videoKey: null,
        fileName: 'لم يتم اختيار فيديو من الهاتف',
      });
      renderEpisodeDrafts();
    }

    function removeEpisodeDraft(epId) {
      state.draftEpisodes = state.draftEpisodes.filter((ep) => ep.id !== epId);
      renderEpisodeDrafts();
    }

    function updateEpisodeField(epId, field, value) {
      const ep = state.draftEpisodes.find((x) => x.id === epId);
      if (!ep) return;
      ep[field] = value;
    }

    async function handleEpisodeVideoSelected(epId, event) {
      const file = event.target.files && event.target.files[0];
      if (!file) return;
      const ep = state.draftEpisodes.find((x) => x.id === epId);
      if (!ep) return;

      const key = 'ep-' + Date.now() + '-' + Math.random().toString(36).slice(2, 7);
      await saveMediaBlob(key, file, file.name);
      ep.videoKey = key;
      ep.fileName = `${file.name} (${(file.size / (1024 * 1024)).toFixed(1)} MB)`;
      renderEpisodeDrafts();
      showToast(`تم تحميل ${ep.title || 'الحلقة'} من الهاتف`);
    }

    function renderEpisodeDrafts() {
      const container = document.getElementById('episodesDraftList');
      if (!state.draftEpisodes.length) {
        container.innerHTML = `<p class="text-xs text-pistachio-200/65 text-center py-2">لا توجد حلقات مضافة بعد. اضغط "+ إضافة حلقة".</p>`;
        return;
      }

      container.innerHTML = state.draftEpisodes
        .map((ep, idx) => `
          <div class="rounded-xl bg-white/5 border border-pistachio-400/20 p-3 space-y-2">
            <div class="flex items-center gap-2">
              <span class="text-xs font-black text-pistachio-400 shrink-0">#${idx + 1}</span>
              <input
                type="text"
                value="${escapeAttr(ep.title)}"
                oninput="updateEpisodeField('${ep.id}', 'title', this.value)"
                placeholder="عنوان الحلقة"
                class="flex-1 rounded-lg bg-black/60 border border-pistachio-400/20 px-2.5 py-1.5 text-xs text-white focus:outline-none focus:border-pistachio-400"
              />
              <button
                type="button"
                onclick="removeEpisodeDraft('${ep.id}')"
                class="px-2 py-1 rounded-lg text-xs font-bold bg-red-500/15 text-red-300 cursor-pointer"
              >
                حذف
              </button>
            </div>

            <div class="flex items-center justify-between gap-2">
              <span class="text-[11px] text-pistachio-200/75 truncate flex-1">${escapeHtml(ep.fileName || 'لم يتم اختيار فيديو')}</span>
              <label class="px-3 py-1.5 rounded-lg text-[11px] font-extrabold bg-pistachio-400/15 hover:bg-pistachio-400/25 text-pistachio-300 border border-pistachio-400/35 cursor-pointer shrink-0">
                <span>اختيار فيديو من الهاتف</span>
                <input
                  type="file"
                  accept="video/*"
                  onchange="handleEpisodeVideoSelected('${ep.id}', event)"
                  class="hidden"
                />
              </label>
            </div>
          </div>
        `)
        .join('');
    }

    async function handlePublishSubmit(event) {
      event.preventDefault();
      const title = (document.getElementById('itemTitle').value || '').trim();
      if (!title) {
        showToast('يرجى إدخال اسم المسلسل أو الفيلم');
        return;
      }

      const category = document.getElementById('itemCategory').value;
      const meta = (document.getElementById('itemMeta').value || '').trim();
      const desc = (document.getElementById('itemDesc').value || '').trim();
      const existingId = document.getElementById('editItemId').value;
      const existingItem = existingId ? state.items.find((x) => x.id === existingId) : null;

      const posterDataUrl =
        state.draftPosterDataUrl ||
        (existingItem && existingItem.posterDataUrl) ||
        makePistachioPoster(title, getCategoryLabel(category));

      const normalizedEpisodes =
        category === 'turkish_series'
          ? state.draftEpisodes.map((ep, i) => ({
              id: ep.id || 'ep-' + Date.now() + '-' + i,
              number: i + 1,
              title: (ep.title || '').trim() || `الحلقة ${i + 1}`,
              videoKey: ep.videoKey || null,
              fileName: ep.fileName || '',
            }))
          : [];

      const record = {
        id: existingItem ? existingItem.id : 'item-' + Date.now() + '-' + Math.random().toString(36).slice(2, 6),
        title,
        category,
        meta,
        desc,
        posterDataUrl,
        movieKey: category === 'turkish_series' ? null : state.draftMovieKey,
        episodes: normalizedEpisodes,
        createdAt: existingItem ? existingItem.createdAt : Date.now(),
      };

      await saveItemToStorage(record);
      state.items = await loadAllItemsFromStorage();
      closePublishModal();
      renderAll();
      showToast(existingItem ? 'تم حفظ التعديلات بنجاح' : 'تم نشر العمل بنجاح');
    }

    async function deleteItem(id) {
      await deleteItemFromStorage(id);
      state.items = await loadAllItemsFromStorage();
      renderAll();
      showToast('تم حذف العمل');
    }

    async function openPlayer(id) {
      const item = state.items.find((x) => x.id === id);
      if (!item) return;

      state.currentPlayingItemId = item.id;
      document.getElementById('playerTitle').textContent = item.title;
      document.getElementById('playerSubtitle').textContent = `${getCategoryLabel(item.category)}${item.meta ? ' • ' + item.meta : ''}`;
      document.getElementById('playerDesc').textContent = item.desc || '';

      const isSeries = item.category === 'turkish_series';
      const sidebar = document.getElementById('episodesSidebar');
      const mainCol = document.getElementById('playerMainCol');

      const quickAddBtn = document.getElementById('quickAddEpisodeBtn');
      quickAddBtn.onclick = () => {
        closePlayerModal();
        openEditModal(item.id);
      };

      if (isSeries) {
        sidebar.classList.remove('hidden');
        mainCol.className = 'lg:col-span-8 space-y-3';
        const episodes = Array.isArray(item.episodes) ? item.episodes : [];
        const listEl = document.getElementById('playerEpisodesList');

        if (!episodes.length) {
          listEl.innerHTML = `<p class="text-xs text-pistachio-200/70">لم يتم تحميل حلقات بعد. اضغط "+ إضافة حلقة" لتحميل حلقات من هاتفك.</p>`;
          loadVideoIntoPlayer(null);
        } else {
          listEl.innerHTML = episodes
            .map((ep, index) => `
              <button
                type="button"
                id="epPlayBtn-${index}"
                onclick="playSeriesEpisode('${item.id}', ${index})"
                class="w-full text-right rounded-xl px-3 py-2.5 text-xs font-bold bg-white/5 hover:bg-pistachio-400/15 text-pistachio-200 border border-pistachio-400/20 cursor-pointer transition flex items-center justify-between gap-2"
              >
                <span class="truncate">${escapeHtml(ep.title || `الحلقة ${index + 1}`)}</span>
                <span class="text-[10px] text-pistachio-300 shrink-0">${ep.videoKey ? 'جاهزة' : 'بدون ملف'}</span>
              </button>
            `)
            .join('');
          await playSeriesEpisode(item.id, 0);
        }
      } else {
        sidebar.classList.add('hidden');
        mainCol.className = 'lg:col-span-12 space-y-3';
        await loadVideoIntoPlayer(item.movieKey);
      }

      document.getElementById('playerModal').classList.remove('hidden');
    }

    async function playSeriesEpisode(itemId, index) {
      const item = state.items.find((x) => x.id === itemId);
      if (!item || !Array.isArray(item.episodes) || !item.episodes[index]) return;

      document.querySelectorAll('#playerEpisodesList button').forEach((btn, idx) => {
        if (idx === index) {
          btn.className = 'w-full text-right rounded-xl px-3 py-2.5 text-xs font-extrabold pistachio-btn cursor-pointer transition flex items-center justify-between gap-2';
        } else {
          btn.className = 'w-full text-right rounded-xl px-3 py-2.5 text-xs font-bold bg-white/5 hover:bg-pistachio-400/15 text-pistachio-200 border border-pistachio-400/20 cursor-pointer transition flex items-center justify-between gap-2';
        }
      });

      const ep = item.episodes[index];
      document.getElementById('playerSubtitle').textContent = `${item.title} — ${ep.title || `الحلقة ${index + 1}`}`;
      await loadVideoIntoPlayer(ep.videoKey);
    }

    async function loadVideoIntoPlayer(mediaKey) {
      const video = document.getElementById('mainVideoPlayer');
      video.pause();
      video.removeAttribute('src');
      video.load();

      if (!mediaKey) {
        showToast('لم يتم إرفاق ملف فيديو بعد؛ يمكنك إضافته من زر تعديل');
        return;
      }

      const url = await getMediaUrl(mediaKey);
      if (!url) {
        showToast('اختر ملف الفيديو من الهاتف لإعادة تشغيله');
        return;
      }

      video.src = url;
      video.load();
      video.play().catch(() => {});
    }

    function closePlayerModal() {
      const video = document.getElementById('mainVideoPlayer');
      video.pause();
      video.removeAttribute('src');
      video.load();
      document.getElementById('playerModal').classList.add('hidden');
    }

    function escapeHtml(str) {
      return String(str || '')
        .replace(/&/g, '&amp;')
        .replace(/</g, '&lt;')
        .replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;');
    }

    function escapeAttr(str) {
      return String(str || '')
        .replace(/&/g, '&amp;')
        .replace(/"/g, '&quot;')
        .replace(/'/g, '&#39;')
        .replace(/</g, '&lt;')
        .replace(/>/g, '&gt;');
    }

    window.addEventListener('DOMContentLoaded', async () => {
      state.items = [...DEFAULT_ITEMS];
      renderAll();
      state.items = await loadAllItemsFromStorage();
      renderAll();
    });
  </script>
</body>
</html>
