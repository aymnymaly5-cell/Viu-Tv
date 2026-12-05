<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <title>Vie Tv | منصة المسلسلات التركية والأفلام العالمية</title>

    <!-- خط Cairo العربي -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Cairo:wght@400;600;700;800;900&display=swap" rel="stylesheet">

    <!-- مكتبة Tailwind CSS للتنسيق المتجاوب -->
    <script src="https://cdn.tailwindcss.com"></script>

    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: {
                        cairo: ['Cairo', 'sans-serif'],
                    }
                }
            }
        };
    </script>

    <style>
        * {
            -webkit-tap-highlight-color: transparent;
            box-sizing: border-box;
        }

        body {
            font-family: 'Cairo', sans-serif;
            background-color: #ffffff;
            background-image:
                radial-gradient(at 0% 0%, rgba(250, 204, 21, 0.34) 0px, transparent 52%),
                radial-gradient(at 100% 0%, rgba(254, 240, 138, 0.58) 0px, transparent 52%),
                radial-gradient(at 100% 100%, rgba(234, 179, 8, 0.25) 0px, transparent 52%),
                radial-gradient(at 0% 100%, rgba(255, 255, 255, 0.96) 0px, transparent 52%);
            background-attachment: fixed;
            color: #0f172a;
            overflow-x: hidden;
        }

        /* تأثيرات الزجاج (Glassmorphism) */
        .glass-panel {
            background: rgba(255, 255, 255, 0.80);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.96);
            box-shadow: 0 10px 30px -5px rgba(234, 179, 8, 0.14), 0 4px 14px -2px rgba(15, 23, 42, 0.04);
        }

        .glass-navbar {
            background: rgba(255, 255, 255, 0.90);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(250, 204, 21, 0.6);
            box-shadow: 0 4px 20px rgba(234, 179, 8, 0.12);
        }

        .glass-card {
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(14px);
            -webkit-backdrop-filter: blur(14px);
            border: 1px solid rgba(255, 255, 255, 0.98);
            box-shadow: 0 8px 22px rgba(15, 23, 42, 0.05);
            transition: transform 0.25s ease, box-shadow 0.25s ease, border-color 0.25s ease;
        }

        .glass-card:hover {
            transform: translateY(-4px);
            border-color: #facc15;
            box-shadow: 0 18px 32px -8px rgba(234, 179, 8, 0.28);
        }

        .glass-modal-backdrop {
            background: rgba(15, 23, 42, 0.65);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
        }

        .glass-input {
            background: rgba(255, 255, 255, 0.96);
            border: 1.5px solid rgba(203, 213, 225, 0.9);
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }

        .glass-input:focus {
            background: #ffffff;
            border-color: #eab308;
            box-shadow: 0 0 0 3px rgba(250, 204, 21, 0.32);
            outline: none;
        }

        /* عزل الكرات الضبابية عن اعتراض النقرات واللمس */
        .ambient-blob {
            position: fixed;
            border-radius: 9999px;
            filter: blur(80px);
            z-index: -10;
            pointer-events: none;
            user-select: none;
            opacity: 0.65;
        }

        ::-webkit-scrollbar {
            width: 6px;
            height: 6px;
        }
        ::-webkit-scrollbar-track {
            background: rgba(255, 255, 255, 0.5);
        }
        ::-webkit-scrollbar-thumb {
            background: #facc15;
            border-radius: 9999px;
        }
    </style>
</head>
<body class="min-h-screen flex flex-col justify-between selection:bg-yellow-300 selection:text-slate-900">

    <!-- إضاءات خلفية تجميلية غير تفاعلية -->
    <div class="ambient-blob w-80 h-80 bg-yellow-300/45 -top-16 -right-16"></div>
    <div class="ambient-blob w-96 h-96 bg-amber-200/45 top-1/3 -left-24"></div>
    <div class="ambient-blob w-72 h-72 bg-yellow-400/30 bottom-10 right-1/4"></div>

    <!-- =====================================================================
         الشريط العلوي الزجاجي (Header)
    ====================================================================== -->
    <header class="glass-navbar sticky top-0 z-30">
        <div class="max-w-7xl mx-auto px-3 sm:px-6 lg:px-8">
            <div class="flex flex-wrap items-center justify-between gap-2.5 py-3">

                <!-- شعار Vie Tv -->
                <button type="button" onclick="window.resetFilters()" class="flex items-center gap-2.5 text-right cursor-pointer focus:outline-none">
                    <div class="w-10 h-10 sm:w-11 sm:h-11 rounded-2xl bg-gradient-to-br from-yellow-400 to-amber-500 flex items-center justify-center shadow-md shadow-yellow-500/30 shrink-0">
                        <svg class="w-6 h-6 text-slate-950" fill="none" stroke="currentColor" stroke-width="2.4" viewBox="0 0 24 24">
                            <rect x="2" y="7" width="20" height="15" rx="2.5"></rect>
                            <polyline points="17 2 12 7 7 2"></polyline>
                        </svg>
                    </div>
                    <div class="flex flex-col">
                        <div class="flex items-center gap-1">
                            <span class="text-xl sm:text-2xl font-black tracking-tight text-slate-900">Vie</span>
                            <span class="text-xl sm:text-2xl font-black tracking-tight px-2 py-0.5 rounded-lg bg-yellow-400 text-slate-950 shadow-sm">Tv</span>
                        </div>
                        <span class="text-[10px] sm:text-[11px] font-bold text-slate-500">الدراما التركية والأفلام العالمية</span>
                    </div>
                </button>

                <!-- أزرار التصفية (سطح المكتب) -->
                <nav class="hidden lg:flex items-center gap-1.5 bg-white/80 p-1.5 rounded-2xl border border-white shadow-inner">
                    <button type="button" onclick="window.setFilter('all')" id="nav-filter-all" class="filter-btn px-4 py-2 rounded-xl text-sm font-black transition-all bg-yellow-400 text-slate-950 shadow-sm cursor-pointer">
                        الكل
                    </button>
                    <button type="button" onclick="window.setFilter('turkish')" id="nav-filter-turkish" class="filter-btn px-4 py-2 rounded-xl text-sm font-bold text-slate-700 hover:bg-white transition-all cursor-pointer">
                        مسلسلات تركية
                    </button>
                    <button type="button" onclick="window.setFilter('movies')" id="nav-filter-movies" class="filter-btn px-4 py-2 rounded-xl text-sm font-bold text-slate-700 hover:bg-white transition-all cursor-pointer">
                        أفلام عالمية
                    </button>
                </nav>

                <!-- أدوات البحث والنسخ الاحتياطي وزر النشر -->
                <div class="flex items-center gap-2 flex-1 sm:flex-initial justify-end">
                    <div class="relative flex-1 sm:w-52 md:w-64">
                        <input type="text" id="searchInput" oninput="window.handleSearch(this.value)" placeholder="ابحث عن مسلسل أو فيلم..."
                            class="glass-input w-full pl-3 pr-9 py-2.5 rounded-2xl text-xs sm:text-sm font-semibold text-slate-800 placeholder-slate-400">
                        <svg class="w-4 h-4 text-slate-400 absolute right-3 top-1/2 -translate-y-1/2 pointer-events-none" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
                            <circle cx="11" cy="11" r="8"></circle>
                            <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                        </svg>
                    </div>

                    <button type="button" onclick="window.exportLibraryJSON()" title="تصدير نسخة احتياطية" class="hidden sm:flex items-center gap-1 p-2.5 rounded-2xl bg-white/90 hover:bg-yellow-50 text-slate-700 border border-slate-200/80 text-xs font-bold cursor-pointer">
                        <svg class="w-4 h-4 text-amber-600" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
                            <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path>
                            <polyline points="7 10 12 15 17 10"></polyline>
                            <line x1="12" y1="15" x2="12" y2="3"></line>
                        </svg>
                        <span class="hidden md:inline">تصدير</span>
                    </button>

                    <label title="استيراد نسخة احتياطية JSON" class="hidden sm:flex items-center gap-1 p-2.5 rounded-2xl bg-white/90 hover:bg-yellow-50 text-slate-700 border border-slate-200/80 text-xs font-bold cursor-pointer">
                        <svg class="w-4 h-4 text-amber-600" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
                            <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path>
                            <polyline points="17 8 12 3 7 8"></polyline>
                            <line x1="12" y1="3" x2="12" y2="15"></line>
                        </svg>
                        <span class="hidden md:inline">استيراد</span>
                        <input type="file" accept=".json,application/json" onchange="window.importLibraryJSON(event)" class="hidden">
                    </label>

                    <!-- زر نشر جديد -->
                    <button type="button" id="mainPublishTriggerBtn" onclick="window.openPublishModal()"
                        class="flex items-center gap-1.5 bg-gradient-to-l from-yellow-400 via-yellow-400 to-amber-500 hover:from-yellow-500 hover:to-amber-600 text-slate-950 font-black text-xs sm:text-sm px-4 sm:px-5 py-2.5 rounded-2xl shadow-lg shadow-yellow-500/30 active:scale-95 transition-transform whitespace-nowrap cursor-pointer shrink-0">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2.6" viewBox="0 0 24 24">
                            <circle cx="12" cy="12" r="10"></circle>
                            <line x1="12" y1="8" x2="12" y2="16"></line>
                            <line x1="8" y1="12" x2="16" y2="12"></line>
                        </svg>
                        <span>+ نشر جديد</span>
                    </button>
                </div>
            </div>

            <!-- شريط التصفية السريع للهواتف -->
            <div class="flex lg:hidden items-center gap-2 pb-3">
                <button type="button" onclick="window.setFilter('all')" id="mob-filter-all" class="filter-btn-mob flex-1 py-2 px-3 rounded-xl text-xs font-black bg-yellow-400 text-slate-950 shadow-sm text-center cursor-pointer">
                    الكل
                </button>
                <button type="button" onclick="window.setFilter('turkish')" id="mob-filter-turkish" class="filter-btn-mob flex-1 py-2 px-3 rounded-xl text-xs font-bold bg-white/85 text-slate-700 text-center cursor-pointer">
                    مسلسلات تركية
                </button>
                <button type="button" onclick="window.setFilter('movies')" id="mob-filter-movies" class="filter-btn-mob flex-1 py-2 px-3 rounded-xl text-xs font-bold bg-white/85 text-slate-700 text-center cursor-pointer">
                    أفلام عالمية
                </button>
            </div>
        </div>
    </header>

    <!-- =====================================================================
         المحتوى الرئيسي (Main)
    ====================================================================== -->
    <main class="max-w-7xl mx-auto px-3 sm:px-6 lg:px-8 py-5 sm:py-8 w-full flex-1">

        <!-- بانر وضع التخزين الاحتياطي في حال رفض المتصفح IndexedDB -->
        <div id="storageModeBanner" class="hidden mb-4 bg-amber-100 border border-amber-400 text-amber-950 rounded-2xl p-3 text-xs font-bold flex items-center justify-between gap-2">
            <span>⚠️ وضع الذاكرة الفورية مفعّل: المتصفح قيد قاعدة البيانات الدائمة، لذا ستعمل جميع الأزرار والفيديوهات فوراً طوال الجلسة الحالية (يُنصح بتصدير نسخة JSON).</span>
            <button type="button" onclick="document.getElementById('storageModeBanner').classList.add('hidden')" class="px-2.5 py-1 rounded-lg bg-amber-900 text-white text-[11px] font-black shrink-0 cursor-pointer">حسناً</button>
        </div>

        <!-- قسم العرض الرئيسي المميز (Hero Section) -->
        <section id="heroSection" class="mb-7"></section>

        <!-- شريط عنوان المكتبة وعدد الأعمال -->
        <div id="libraryHeaderBar" class="flex flex-wrap items-center justify-between gap-3 mb-5">
            <div class="flex items-center gap-2.5">
                <div class="w-2 h-8 rounded-full bg-yellow-400 shadow-sm"></div>
                <div>
                    <h2 id="sectionHeading" class="text-lg sm:text-2xl font-black text-slate-900">مكتبة Vie Tv المنشورة</h2>
                    <p class="text-xs text-slate-500 font-semibold">اختر الفيديوهات والحلقات مباشرة من ذاكرة هاتفك وشاهدها فوراً</p>
                </div>
            </div>

            <div id="itemsCountBadge" class="glass-panel px-3.5 py-2 rounded-xl text-xs font-black text-slate-800 flex items-center gap-1.5">
                <span>0 عمل محفوظ</span>
            </div>
        </div>

        <!-- شبكة البطاقات (Grid) -->
        <section id="mediaGrid" class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-5 sm:gap-6"></section>

        <!-- واجهة الترحيب عند خلو المكتبة -->
        <div id="emptyState" class="hidden glass-panel rounded-3xl p-6 sm:p-12 text-center my-4 border-2 border-dashed border-yellow-400">
            <div class="w-20 h-20 rounded-3xl bg-gradient-to-br from-yellow-300 to-amber-400 text-slate-950 flex items-center justify-center mx-auto mb-5 shadow-lg shadow-yellow-400/30">
                <svg class="w-10 h-10" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
                    <rect x="5" y="2" width="14" height="20" rx="2" ry="2"></rect>
                    <line x1="12" y1="18" x2="12.01" y2="18"></line>
                </svg>
            </div>
            <h3 class="text-xl sm:text-3xl font-black text-slate-900 mb-2.5">منصتك الخاصة Vie Tv جاهزة للنشر!</h3>
            <p class="text-slate-600 text-xs sm:text-base max-w-xl mx-auto mb-6 leading-relaxed font-semibold">
                انشر مسلسلاتك التركية بحلقاتها الكاملة وأفلامك العالمية مباشرة من ذاكرة هاتفك. اضغط على الزر أدناه لاختيار الغلاف والفيديوهات من جهازك.
            </p>
            <button type="button" onclick="window.openPublishModal()" class="inline-flex items-center gap-2.5 bg-gradient-to-l from-yellow-400 to-amber-500 hover:from-yellow-500 hover:to-amber-600 text-slate-950 font-black text-sm sm:text-base px-7 py-4 rounded-2xl shadow-xl shadow-yellow-500/30 active:scale-95 transition-transform cursor-pointer">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                    <circle cx="12" cy="12" r="10"></circle>
                    <line x1="12" y1="8" x2="12" y2="16"></line>
                    <line x1="8" y1="12" x2="16" y2="12"></line>
                </svg>
                <span>+ نشر أول مسلسل أو فيلم الآن</span>
            </button>
        </div>

    </main>

    <!-- =====================================================================
         التذييل الزجاجي (Footer)
    ====================================================================== -->
    <footer class="glass-panel border-t border-white mt-10">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-5 flex flex-col sm:flex-row items-center justify-between gap-3">
            <div class="flex items-center gap-2.5">
                <div class="w-8 h-8 rounded-xl bg-yellow-400 flex items-center justify-center font-black text-slate-950 text-xs">Tv</div>
                <div>
                    <span class="text-sm font-black text-slate-900">Vie <span class="text-amber-500">Tv</span></span>
                    <p class="text-[11px] text-slate-500 font-semibold">منصة نشر المسلسلات التركية والأفلام العالمية مباشرة من الهاتف.</p>
                </div>
            </div>

            <div class="flex items-center gap-2">
                <button type="button" onclick="window.exportLibraryJSON()" class="sm:hidden px-3 py-2 rounded-xl bg-white text-slate-700 border border-slate-200 text-xs font-bold cursor-pointer">
                    تصدير
                </button>
                <button type="button" onclick="window.openPublishModal()" class="px-4 py-2 rounded-xl bg-yellow-400 hover:bg-yellow-500 text-slate-950 text-xs font-black shadow-sm cursor-pointer">
                    + نشر جديد
                </button>
            </div>
        </div>
    </footer>

    <!-- =====================================================================
         نافذة النشر والتعديل المنبثقة (Publish Modal)
    ====================================================================== -->
    <div id="publishModal" class="fixed inset-0 z-50 hidden items-center justify-center p-2 sm:p-4 glass-modal-backdrop overflow-y-auto">
        <div class="glass-panel bg-white/95 rounded-3xl max-w-2xl w-full max-h-[90vh] overflow-y-auto shadow-2xl border border-white p-4 sm:p-6 relative my-auto">

            <div class="flex items-center justify-between pb-3.5 mb-4 border-b border-slate-200/80 sticky top-0 bg-white/95 z-10 pt-1">
                <div class="flex items-center gap-2.5">
                    <div class="w-10 h-10 rounded-2xl bg-yellow-400 flex items-center justify-center text-slate-950 shadow-sm shrink-0">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2.4" viewBox="0 0 24 24">
                            <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path>
                            <polyline points="17 8 12 3 7 8"></polyline>
                            <line x1="12" y1="3" x2="12" y2="15"></line>
                        </svg>
                    </div>
                    <div>
                        <h3 id="modalTitle" class="text-base sm:text-xl font-black text-slate-900">نشر عمل جديد من الهاتف</h3>
                        <p class="text-[11px] text-slate-500 font-semibold">اختر البوستر والفيديوهات من ذاكرة جهازك</p>
                    </div>
                </div>
                <button type="button" onclick="window.closePublishModal()" class="w-10 h-10 rounded-xl bg-slate-100 hover:bg-red-100 text-slate-700 hover:text-red-600 flex items-center justify-center font-black text-lg cursor-pointer">
                    ✕
                </button>
            </div>

            <form id="publishForm" onsubmit="window.handlePublishSubmit(event)" class="space-y-4">
                <input type="hidden" id="editItemId" value="">

                <!-- اختيار النوع -->
                <div>
                    <label class="block text-xs font-extrabold text-slate-800 mb-2">نوع العمل *</label>
                    <div class="grid grid-cols-2 gap-2.5">
                        <label class="cursor-pointer">
                            <input type="radio" name="mediaType" value="turkish" checked onchange="window.toggleMediaTypeFields()" class="peer hidden">
                            <div class="p-3 rounded-2xl border-2 border-slate-200 bg-white peer-checked:border-yellow-400 peer-checked:bg-yellow-50 flex items-center justify-center gap-2 font-black text-xs sm:text-sm text-slate-700 peer-checked:text-slate-950 transition-all">
                                <span>📺 مسلسل تركي (حلقات)</span>
                            </div>
                        </label>
                        <label class="cursor-pointer">
                            <input type="radio" name="mediaType" value="movies" onchange="window.toggleMediaTypeFields()" class="peer hidden">
                            <div class="p-3 rounded-2xl border-2 border-slate-200 bg-white peer-checked:border-yellow-400 peer-checked:bg-yellow-50 flex items-center justify-center gap-2 font-black text-xs sm:text-sm text-slate-700 peer-checked:text-slate-950 transition-all">
                                <span>🎬 فيلم عالمي</span>
                            </div>
                        </label>
                    </div>
                </div>

                <!-- الاسم والتصنيف -->
                <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                    <div>
                        <label class="block text-xs font-bold text-slate-700 mb-1">اسم المسلسل أو الفيلم *</label>
                        <input type="text" id="inputTitle" required placeholder="مثال: طائر الرفراف / المؤسس عثمان" class="glass-input w-full px-3.5 py-2.5 rounded-xl text-sm font-bold">
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-slate-700 mb-1">التصنيف *</label>
                        <input type="text" id="inputGenre" required placeholder="مثال: دراما، رومانسي، أكشن" class="glass-input w-full px-3.5 py-2.5 rounded-xl text-sm font-bold">
                    </div>
                </div>

                <!-- السنة والتقييم والتمييز -->
                <div class="grid grid-cols-2 sm:grid-cols-3 gap-3">
                    <div>
                        <label class="block text-xs font-bold text-slate-700 mb-1">سنة الإنتاج</label>
                        <input type="number" id="inputYear" value="2026" min="1950" max="2035" class="glass-input w-full px-3.5 py-2.5 rounded-xl text-sm font-bold">
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-slate-700 mb-1">التقييم (من 10)</label>
                        <input type="number" id="inputRating" value="9.2" step="0.1" min="1" max="10" class="glass-input w-full px-3.5 py-2.5 rounded-xl text-sm font-bold">
                    </div>
                    <div class="col-span-2 sm:col-span-1 flex items-end">
                        <label class="w-full flex items-center gap-2 p-2.5 rounded-xl bg-yellow-50 border border-yellow-300 cursor-pointer">
                            <input type="checkbox" id="inputFeatured" class="w-4 h-4 accent-yellow-500 rounded">
                            <span class="text-xs font-extrabold text-slate-900">تعيين في الواجهة الرئيسية</span>
                        </label>
                    </div>
                </div>

                <!-- اختيار البوستر من الهاتف -->
                <div class="bg-slate-50 p-3.5 rounded-2xl border border-slate-200 flex flex-col sm:flex-row items-center gap-3.5">
                    <img id="posterPreviewImg" src="https://placehold.co/300x420/facc15/0f172a?text=Vie+Tv" alt="معاينة البوستر" class="w-20 h-28 object-cover rounded-xl shadow border-2 border-white shrink-0">
                    <div class="flex-1 w-full text-center sm:text-right space-y-2">
                        <label class="block text-xs font-extrabold text-slate-800">صورة البوستر (الغلاف)</label>
                        <p class="text-[11px] text-slate-500">اختر صورة الغلاف من معرض الهاتف وسيتم ضغطها وحفظها تلقائياً.</p>
                        <div class="flex flex-wrap items-center justify-center sm:justify-start gap-2">
                            <label class="inline-flex items-center gap-1.5 bg-yellow-400 hover:bg-yellow-500 text-slate-950 font-black text-xs px-4 py-2.5 rounded-xl shadow-sm cursor-pointer active:scale-95">
                                <span>🖼️ اختيار صورة من الهاتف</span>
                                <input type="file" id="posterFileInput" accept="image/*" onchange="window.handlePosterFileSelect(event)" class="hidden">
                            </label>
                            <span id="posterStatusText" class="text-[11px] font-bold text-slate-500">لم يتم اختيار صورة</span>
                        </div>
                    </div>
                </div>

                <!-- القصة -->
                <div>
                    <label class="block text-xs font-bold text-slate-700 mb-1">قصة العمل</label>
                    <textarea id="inputDescription" rows="2" placeholder="اكتب نبذة مختصرة عن أحداث المسلسل أو الفيلم..." class="glass-input w-full px-3.5 py-2 rounded-xl text-sm font-medium"></textarea>
                </div>

                <!-- قسم اختيار فيديو الفيلم من الهاتف -->
                <div id="movieStreamSection" class="hidden bg-yellow-50/90 p-4 rounded-2xl border-2 border-yellow-300 space-y-3">
                    <label class="block text-xs font-black text-slate-900">🎬 ملف فيديو الفيلم (اختر الفيلم من هاتفك) *</label>
                    <div class="flex flex-col sm:flex-row items-stretch sm:items-center gap-2.5">
                        <label class="flex items-center justify-center gap-2 bg-gradient-to-l from-yellow-400 to-amber-500 hover:from-yellow-500 hover:to-amber-600 text-slate-950 font-black text-xs sm:text-sm px-5 py-3 rounded-xl shadow cursor-pointer active:scale-95 shrink-0">
                            <span>📱 اختيار فيديو الفيلم من الهاتف</span>
                            <input type="file" id="movieFileInput" accept="video/*" onchange="window.handleMovieFileSelect(event)" class="hidden">
                        </label>
                        <div id="movieFileStatus" class="flex-1 bg-white px-3.5 py-2.5 rounded-xl border border-yellow-200 text-xs font-bold text-slate-600 truncate">
                            لم يتم اختيار ملف فيديو بعد
                        </div>
                    </div>
                    <details class="pt-1">
                        <summary class="text-[11px] font-bold text-amber-800 cursor-pointer">أو أدخل رابط فيديو مباشر (اختياري)</summary>
                        <input type="url" id="inputMovieUrl" placeholder="https://example.com/movie.mp4" class="glass-input w-full px-3 py-2 rounded-xl text-xs font-medium text-left mt-1.5" dir="ltr">
                    </details>
                </div>

                <!-- قسم إدارة حلقات المسلسل التركي -->
                <div id="seriesEpisodesSection" class="bg-yellow-50/90 p-4 rounded-2xl border-2 border-yellow-300 space-y-3">
                    <div class="flex flex-wrap items-center justify-between gap-2">
                        <div>
                            <label class="text-xs sm:text-sm font-black text-slate-900">📺 حلقات المسلسل (اختر كل حلقة من هاتفك)</label>
                            <p class="text-[11px] text-slate-500">يمكنك إضافة أي عدد من الحلقات ورفع فيديو كل حلقة من الهاتف</p>
                        </div>
                        <button type="button" onclick="window.addEpisodeRow()" class="bg-slate-900 hover:bg-slate-800 text-yellow-400 text-xs font-black px-3.5 py-2 rounded-xl shadow-sm cursor-pointer active:scale-95">
                            + إضافة حلقة جديدة
                        </button>
                    </div>

                    <div id="episodesContainer" class="space-y-3 max-h-64 overflow-y-auto pr-1"></div>
                </div>

                <!-- مؤشر التقدم أثناء الحفظ -->
                <div id="savingProgressBox" class="hidden bg-yellow-100 border border-yellow-400 rounded-2xl p-3 flex items-center gap-3">
                    <div class="w-5 h-5 border-2 border-slate-900 border-t-transparent rounded-full animate-spin shrink-0"></div>
                    <span class="text-xs font-black text-slate-900">جاري حفظ الفيديو والبيانات، يرجى الانتظار...</span>
                </div>

                <!-- أزرار الحفظ والإلغاء -->
                <div class="flex items-center justify-end gap-2.5 pt-3 border-t border-slate-200">
                    <button type="button" onclick="window.closePublishModal()" class="px-5 py-2.5 rounded-xl bg-slate-100 hover:bg-slate-200 text-slate-700 font-bold text-sm cursor-pointer">
                        إلغاء
                    </button>
                    <button type="submit" id="publishSubmitBtn" class="bg-gradient-to-l from-yellow-400 to-amber-500 hover:from-yellow-500 hover:to-amber-600 text-slate-950 font-black px-6 py-2.5 rounded-xl shadow-lg shadow-yellow-500/30 cursor-pointer active:scale-95">
                        <span id="submitBtnText">✓ نشر وحفظ على Vie Tv</span>
                    </button>
                </div>
            </form>
        </div>
    </div>

    <!-- =====================================================================
         نافذة مشغل الفيديو وقائمة الحلقات (Player Modal)
    ====================================================================== -->
    <div id="playerModal" class="fixed inset-0 z-50 hidden items-center justify-center p-2 sm:p-4 glass-modal-backdrop overflow-y-auto">
        <div class="glass-panel bg-white/95 rounded-3xl max-w-6xl w-full max-h-[92vh] overflow-y-auto shadow-2xl border border-white p-3.5 sm:p-6 relative my-auto">

            <div class="flex items-center justify-between pb-3 mb-4 border-b border-slate-200">
                <div class="flex items-center gap-2 overflow-hidden">
                    <span id="playerBadge" class="px-3 py-1 rounded-xl bg-yellow-400 text-slate-950 text-xs font-black shrink-0">مسلسل تركي</span>
                    <h3 id="playerTitle" class="text-sm sm:text-xl font-black text-slate-900 truncate">عنوان العمل</h3>
                </div>
                <div class="flex items-center gap-2 shrink-0">
                    <button type="button" id="playerEditBtn" class="px-3 py-2 rounded-xl bg-yellow-100 hover:bg-yellow-200 text-amber-900 text-xs font-black cursor-pointer">
                        + إضافة حلقات / تعديل
                    </button>
                    <button type="button" onclick="window.closePlayerModal()" class="w-9 h-9 rounded-xl bg-slate-100 hover:bg-red-100 text-slate-700 hover:text-red-600 flex items-center justify-center font-black cursor-pointer">
                        ✕
                    </button>
                </div>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-3 gap-5">
                <div id="videoStageWrapper" class="lg:col-span-2 space-y-3">
                    <div class="relative w-full aspect-video bg-black rounded-2xl overflow-hidden shadow-xl border-2 border-yellow-400">
                        <div id="videoPlayerContainer" class="w-full h-full flex items-center justify-center"></div>
                    </div>

                    <div class="glass-panel rounded-2xl p-3.5 bg-white/90 space-y-2.5">
                        <div class="flex flex-wrap items-center justify-between gap-2">
                            <h4 id="currentEpisodeLabel" class="text-sm sm:text-base font-black text-amber-600">مشاهدة ممتعة</h4>

                            <div id="playbackSpeedControls" class="flex items-center gap-1 bg-slate-100 p-1 rounded-xl">
                                <span class="text-[11px] font-bold text-slate-500 px-1">السرعة:</span>
                                <button type="button" onclick="window.setVideoSpeed(1)" class="speed-btn px-2 py-0.5 rounded-lg text-xs font-black bg-yellow-400 text-slate-950 cursor-pointer">1x</button>
                                <button type="button" onclick="window.setVideoSpeed(1.25)" class="speed-btn px-2 py-0.5 rounded-lg text-xs font-bold text-slate-600 cursor-pointer">1.25x</button>
                                <button type="button" onclick="window.setVideoSpeed(1.5)" class="speed-btn px-2 py-0.5 rounded-lg text-xs font-bold text-slate-600 cursor-pointer">1.5x</button>
                                <button type="button" onclick="window.setVideoSpeed(2)" class="speed-btn px-2 py-0.5 rounded-lg text-xs font-bold text-slate-600 cursor-pointer">2x</button>
                            </div>
                        </div>

                        <div class="flex flex-wrap items-center gap-2 text-xs font-bold text-slate-600">
                            <span class="bg-yellow-100 text-amber-800 px-2.5 py-1 rounded-lg">⭐ <span id="playerRating">9.0</span></span>
                            <span id="playerYear" class="bg-slate-100 px-2.5 py-1 rounded-lg">2026</span>
                            <span id="playerGenre" class="bg-slate-100 px-2.5 py-1 rounded-lg">دراما</span>
                        </div>
                        <p id="playerDescription" class="text-xs sm:text-sm text-slate-600 leading-relaxed"></p>
                    </div>
                </div>

                <div id="playerEpisodesSidebar" class="lg:col-span-1 glass-panel rounded-2xl p-3.5 bg-yellow-50/70 border border-yellow-200 flex flex-col max-h-[500px]">
                    <div class="flex items-center justify-between pb-2.5 mb-2.5 border-b border-yellow-200">
                        <h4 class="font-black text-slate-900 text-sm">📺 قائمة الحلقات</h4>
                        <span id="episodesCountLabel" class="text-xs font-black bg-yellow-400 text-slate-950 px-2.5 py-0.5 rounded-lg">0 حلقة</span>
                    </div>
                    <div id="playerEpisodesList" class="space-y-2 overflow-y-auto flex-1 pr-1"></div>
                </div>
            </div>
        </div>
    </div>

    <!-- =====================================================================
         نافذة تأكيد الحذف
    ====================================================================== -->
    <div id="deleteConfirmModal" class="fixed inset-0 z-50 hidden items-center justify-center p-4 glass-modal-backdrop">
        <div class="glass-panel bg-white/95 rounded-3xl max-w-md w-full p-6 text-center shadow-2xl border border-white">
            <div class="w-14 h-14 rounded-2xl bg-red-100 text-red-600 flex items-center justify-center mx-auto mb-3 text-2xl font-black">
                🗑️
            </div>
            <h3 class="text-lg font-black text-slate-900 mb-2">حذف العمل نهائياً؟</h3>
            <p id="deleteItemNameText" class="text-xs sm:text-sm text-slate-500 mb-5 font-semibold"></p>
            <div class="flex items-center justify-center gap-3">
                <button type="button" onclick="window.closeDeleteModal()" class="flex-1 py-2.5 rounded-xl bg-slate-100 hover:bg-slate-200 text-slate-700 font-bold text-sm cursor-pointer">
                    تراجع
                </button>
                <button type="button" id="confirmDeleteBtn" class="flex-1 py-2.5 rounded-xl bg-red-600 hover:bg-red-700 text-white font-bold text-sm shadow-lg shadow-red-500/30 cursor-pointer">
                    نعم، احذف
                </button>
            </div>
        </div>
    </div>

    <!-- حاوية الإشعارات العائمة -->
    <div id="toastContainer" class="fixed bottom-4 left-4 right-4 sm:right-auto sm:w-96 z-50 flex flex-col gap-2 pointer-events-none"></div>

    <!-- =====================================================================
         البرمجة الكاملة لمنصة Vie Tv مع تخزين متدرج مضمون
    ====================================================================== -->
    <script>
        (function () {
            const DB_NAME = 'VieTvDB_v2';
            const DB_VERSION = 1;
            const STORE_MEDIA = 'media_items';
            const STORE_FILES = 'video_blobs';

            let dbInstance = null;
            let useMemoryFallback = false;
            let memoryMediaStore = new Map();
            let memoryBlobStore = new Map();

            let mediaList = [];
            let currentFilter = 'all';
            let currentSearchQuery = '';
            let itemToDeleteId = null;

            let tempPosterBase64 = '';
            let tempMovieBlob = null;
            let tempMovieFileName = '';
            let tempMovieFileSize = 0;
            let existingMovieBlobId = null;
            let activeObjectUrls = [];

            // =================================================================
            // 1. طبقة التخزين الذكية (تحاول IndexedDB ثم تنتقل للذاكرة تلقائياً)
            // =================================================================
            function activateMemoryFallback(reason) {
                if (!useMemoryFallback) {
                    useMemoryFallback = true;
                    const banner = document.getElementById('storageModeBanner');
                    if (banner) banner.classList.remove('hidden');
                    console.warn('Vie Tv switched to memory fallback:', reason);
                }
            }

            function initStorage() {
                return new Promise((resolve) => {
                    try {
                        if (!window.indexedDB) {
                            activateMemoryFallback('IndexedDB غير متوفر');
                            resolve();
                            return;
                        }
                        const req = window.indexedDB.open(DB_NAME, DB_VERSION);
                        req.onupgradeneeded = function (event) {
                            const db = event.target.result;
                            if (!db.objectStoreNames.contains(STORE_MEDIA)) {
                                db.createObjectStore(STORE_MEDIA, { keyPath: 'id' });
                            }
                            if (!db.objectStoreNames.contains(STORE_FILES)) {
                                db.createObjectStore(STORE_FILES, { keyPath: 'blobId' });
                            }
                        };
                        req.onsuccess = function (event) {
                            dbInstance = event.target.result;
                            resolve();
                        };
                        req.onerror = function (event) {
                            activateMemoryFallback(event.target.error || 'رفض فتح IndexedDB');
                            resolve();
                        };
                        req.onblocked = function () {
                            activateMemoryFallback('IndexedDB محظور');
                            resolve();
                        };
                    } catch (err) {
                        activateMemoryFallback(err.message);
                        resolve();
                    }
                });
            }

            async function loadAllMedia() {
                if (useMemoryFallback || !dbInstance) {
                    mediaList = Array.from(memoryMediaStore.values()).sort((a, b) => (b.createdAt || 0) - (a.createdAt || 0));
                    return mediaList;
                }
                return new Promise((resolve) => {
                    try {
                        const tx = dbInstance.transaction(STORE_MEDIA, 'readonly');
                        const store = tx.objectStore(STORE_MEDIA);
                        const req = store.getAll();
                        req.onsuccess = () => {
                            mediaList = (req.result || []).sort((a, b) => (b.createdAt || 0) - (a.createdAt || 0));
                            mediaList.forEach(m => memoryMediaStore.set(m.id, m));
                            resolve(mediaList);
                        };
                        req.onerror = () => {
                            activateMemoryFallback('خطأ قراءة IndexedDB');
                            mediaList = Array.from(memoryMediaStore.values()).sort((a, b) => (b.createdAt || 0) - (a.createdAt || 0));
                            resolve(mediaList);
                        };
                    } catch (err) {
                        activateMemoryFallback(err.message);
                        mediaList = Array.from(memoryMediaStore.values()).sort((a, b) => (b.createdAt || 0) - (a.createdAt || 0));
                        resolve(mediaList);
                    }
                });
            }

            async function saveMediaRecord(record) {
                memoryMediaStore.set(record.id, record);
                if (useMemoryFallback || !dbInstance) return;

                return new Promise((resolve) => {
                    try {
                        const tx = dbInstance.transaction(STORE_MEDIA, 'readwrite');
                        const store = tx.objectStore(STORE_MEDIA);
                        const req = store.put(record);
                        req.onsuccess = () => resolve();
                        req.onerror = () => {
                            activateMemoryFallback('تعذر الحفظ الدائم في IndexedDB');
                            resolve();
                        };
                    } catch (err) {
                        activateMemoryFallback(err.message);
                        resolve();
                    }
                });
            }

            async function saveVideoBlob(blobId, fileBlob, fileName, fileSize) {
                const payload = { blobId, blob: fileBlob, fileName, fileSize };
                memoryBlobStore.set(blobId, payload);

                if (useMemoryFallback || !dbInstance) return blobId;

                return new Promise((resolve) => {
                    try {
                        const tx = dbInstance.transaction(STORE_FILES, 'readwrite');
                        const store = tx.objectStore(STORE_FILES);
                        const req = store.put(payload);
                        req.onsuccess = () => resolve(blobId);
                        req.onerror = () => {
                            activateMemoryFallback('حجم الفيديو أو قيود المتصفح فعّلت الذاكرة الفورية');
                            resolve(blobId);
                        };
                    } catch (err) {
                        activateMemoryFallback(err.message);
                        resolve(blobId);
                    }
                });
            }

            async function getVideoBlob(blobId) {
                if (memoryBlobStore.has(blobId)) {
                    return memoryBlobStore.get(blobId);
                }
                if (useMemoryFallback || !dbInstance) return null;

                return new Promise((resolve) => {
                    try {
                        const tx = dbInstance.transaction(STORE_FILES, 'readonly');
                        const store = tx.objectStore(STORE_FILES);
                        const req = store.get(blobId);
                        req.onsuccess = () => {
                            if (req.result) memoryBlobStore.set(blobId, req.result);
                            resolve(req.result || null);
                        };
                        req.onerror = () => resolve(null);
                    } catch (err) {
                        resolve(null);
                    }
                });
            }

            async function deleteVideoBlob(blobId) {
                if (!blobId) return;
                memoryBlobStore.delete(blobId);
                if (useMemoryFallback || !dbInstance) return;

                return new Promise((resolve) => {
                    try {
                        const tx = dbInstance.transaction(STORE_FILES, 'readwrite');
                        const store = tx.objectStore(STORE_FILES);
                        const req = store.delete(blobId);
                        req.onsuccess = () => resolve();
                        req.onerror = () => resolve();
                    } catch (err) {
                        resolve();
                    }
                });
            }

            async function deleteMediaCompletely(item) {
                if (item.movieBlobId) await deleteVideoBlob(item.movieBlobId);
                if (Array.isArray(item.episodes)) {
                    for (const ep of item.episodes) {
                        if (ep.blobId) await deleteVideoBlob(ep.blobId);
                    }
                }
                memoryMediaStore.delete(item.id);
                if (useMemoryFallback || !dbInstance) return;

                return new Promise((resolve) => {
                    try {
                        const tx = dbInstance.transaction(STORE_MEDIA, 'readwrite');
                        const store = tx.objectStore(STORE_MEDIA);
                        const req = store.delete(item.id);
                        req.onsuccess = () => resolve();
                        req.onerror = () => resolve();
                    } catch (err) {
                        resolve();
                    }
                });
            }

            // =================================================================
            // 2. اختيار البوستر والفيديوهات والحلقات من الهاتف
            // =================================================================
            window.handlePosterFileSelect = function (event) {
                try {
                    const file = event.target.files && event.target.files[0];
                    if (!file) return;

                    const statusEl = document.getElementById('posterStatusText');
                    statusEl.textContent = 'جاري معالجة الصورة...';

                    const reader = new FileReader();
                    reader.onload = function (e) {
                        const img = new Image();
                        img.onload = function () {
                            const canvas = document.createElement('canvas');
                            const maxWidth = 550;
                            const scale = img.width > maxWidth ? (maxWidth / img.width) : 1;
                            canvas.width = Math.round(img.width * scale);
                            canvas.height = Math.round(img.height * scale);
                            const ctx = canvas.getContext('2d');
                            ctx.drawImage(img, 0, 0, canvas.width, canvas.height);

                            tempPosterBase64 = canvas.toDataURL('image/jpeg', 0.82);
                            document.getElementById('posterPreviewImg').src = tempPosterBase64;
                            statusEl.innerHTML = `<span class="text-emerald-600">✓ ${escapeHTML(file.name)}</span>`;
                        };
                        img.src = e.target.result;
                    };
                    reader.readAsDataURL(file);
                } catch (err) {
                    showToast('تعذر اختيار البوستر: ' + err.message, 'error');
                }
            };

            window.handleMovieFileSelect = function (event) {
                try {
                    const file = event.target.files && event.target.files[0];
                    if (!file) return;

                    tempMovieBlob = file;
                    tempMovieFileName = file.name;
                    tempMovieFileSize = file.size;

                    document.getElementById('movieFileStatus').innerHTML =
                        `<span class="text-emerald-700 font-extrabold">✓ ${escapeHTML(file.name)} (${formatBytes(file.size)})</span>`;
                } catch (err) {
                    showToast('تعذر اختيار ملف الفيلم: ' + err.message, 'error');
                }
            };

            window.addEpisodeRow = function (epData = null) {
                const container = document.getElementById('episodesContainer');
                const nextNum = container.children.length + 1;
                const epTitle = epData ? epData.title : `الحلقة ${nextNum}`;
                const existingBlobId = epData ? (epData.blobId || '') : '';
                const existingFileName = epData ? (epData.fileName || '') : '';
                const existingFileSize = epData ? (epData.fileSize || 0) : 0;
                const existingUrl = epData ? (epData.url || '') : '';

                const row = document.createElement('div');
                row.className = 'episode-row bg-white p-3 rounded-2xl border border-yellow-200 shadow-sm space-y-2';
                row.dataset.existingBlobId = existingBlobId;
                row.dataset.existingFileName = existingFileName;
                row.dataset.existingFileSize = existingFileSize;

                const statusText = existingBlobId
                    ? `<span class="text-emerald-700 font-extrabold">✓ محفوظ: ${escapeHTML(existingFileName)} (${formatBytes(existingFileSize)})</span>`
                    : (existingUrl
                        ? `<span class="text-amber-700 font-bold">رابط خارجي مرفق</span>`
                        : `<span class="text-slate-400">لم يتم اختيار فيديو الحلقة بعد</span>`);

                row.innerHTML = `
                    <div class="flex items-center gap-2">
                        <span class="ep-index w-7 h-7 rounded-lg bg-yellow-400 text-slate-950 font-black text-xs flex items-center justify-center shrink-0">${nextNum}</span>
                        <input type="text" class="ep-title glass-input flex-1 px-3 py-1.5 rounded-xl text-xs font-extrabold" value="${escapeHTML(epTitle)}" placeholder="اسم أو رقم الحلقة" required>
                        <button type="button" onclick="window.removeEpisodeRow(this)" class="px-2.5 py-1.5 rounded-xl bg-red-50 hover:bg-red-100 text-red-600 text-xs font-black cursor-pointer">
                            حذف
                        </button>
                    </div>
                    <div class="flex flex-col sm:flex-row items-stretch sm:items-center gap-2">
                        <label class="inline-flex items-center justify-center gap-1.5 bg-yellow-400 hover:bg-yellow-500 text-slate-950 font-black text-xs px-3.5 py-2 rounded-xl shadow-sm cursor-pointer active:scale-95 shrink-0">
                            <span>📱 اختيار فيديو الحلقة من الهاتف</span>
                            <input type="file" accept="video/*" onchange="window.handleEpisodeFileChange(this)" class="hidden">
                        </lab
