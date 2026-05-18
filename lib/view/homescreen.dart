import 'package:article_app/view/article_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class NewsHomePage extends StatefulWidget {
  const NewsHomePage({super.key});

  @override
  State<NewsHomePage> createState() => _NewsHomePageState();
}

class _NewsHomePageState extends State<NewsHomePage> {
  int _selectedTabIndex = 0;
  int _selectedTab = 0;
  int selectedCategoryIndex = 0;
  int selectedIndex = 0;
  final List<String> categoryTabs = [
    "E-commerce",
    "People",
    "D2C",
    "remove Buzz",
  ];

  final List<String> _list = ['E-commerce', 'People', 'D2C remove Buzz'];

  List articles = [
    {
      "title": "Ecom Express appoints Ajay Chitkara",
      "category": "LIFESTYLE",
      "subCategory": "FASHION",
      "description": "Chitkara, who is at present serving as...",
      "tag": "#fashion",
      "images": "assets/images/supplychain1.png",
    },
    {
      "title": "DTDC sets up super hub",
      "category": "LIFESTYLE",
      "subCategory": "FASHION",
      "description": "Spread over 1,75,000 square feet of space",
      "tag": "#fashion",
      "images": "assets/images/supplychain2.png",
    },
    {
      "title": "KSH Distriparks bolsters its fleet",
      "category": "LIFESTYLE",
      "subCategory": "FASHION",
      "description": "With the addition of new vehicles, the...",
      "tag": "#fashion",
      "images": "assets/images/supplychain3.png",
    },
  ];
  List podcasts = [
    {
      "title": "Simplifying Retail Industry Compliance Management",
      "images": "assets/images/podcasts_image1.png",
    },
    {
      "title": "ABFRL’s ethnic wear brand Jaypore enters Hyderabad",
      "images": "assets/images/podcasts_image2.png",
    },
    {
      "title": "Mensa Brands brings home décor brand Folkulture to India",
      "images": "assets/images/podcasts_image3.png",
    },
  ];

  // ── JSON data (no models) ────────────────────────────────────
  final List<Map<String, dynamic>> _articleslist = [
    {
      'image': 'assets/images/fashion1.png',
      'category': 'FASHION',
      'subCategory': 'FOOD',
      'title': 'What makes Fila unique is its attitude and...',
      'description':
          'The singer-songwriter has been spotted in the hybrid garment...',
      'tag': '#fashion',
      'readTime': '1 min',
    },
    {
      'image': 'assets/images/fashion2.png',
      'category': 'SHAILESH',
      'subCategory': 'FASHION',
      'title': 'Fashion brand icons: Shailesh Chaturvedi of Arvind Fashions',
      'description':
          'The Gucci loafer has been a signature style for 70 years.',
      'tag': '#fashion',
      'readTime': '1 min',
    },
    {
      'image': 'assets/images/fashion3.png',
      'category': 'LIFESTYLE',
      'subCategory': 'FASHION',
      'title': 'Fashion brand icons: Shailesh Chaturvedi of Arvind Fashions',
      'description': 'BTS attended the 2022 Grammy Awards in complementary ...',
      'tag': '#fashion',
      'readTime': '1 min',
    },
  ];

  /// JSON DATA INSIDE STATEFUL CLASS
  final List<Map<String, dynamic>> ecommerceList = [
    {
      "category": "FASHION",
      "type": "FOOD",
      "title": "What makes Fla unique is its attitude and...",
      "subtitle":
          "The singer-songwriter has been spotted in the hybrid garment...",
      "tag": "#fashion",
      "time": "1 min",
      "image": "assets/images/ecommerce1.png",
    },
    {
      "category": "SHAILESH",
      "type": "FASHION",
      "title": "Fashion brand icons: Shailesh Chaturvedi of Arvind Fashions",
      "subtitle": "The Gucci loafer has been a signature style for 70 years.",
      "tag": "#fashion",
      "time": "1 min",
      "image": "assets/images/ecommerce2.png",
    },
    {
      "category": "LIFESTYLE",
      "type": "FASHION",
      "title": "Fashion brand icons: Shailesh Chaturvedi of Arvind Fashions",
      "subtitle": "BTS attended the 2022 Grammy Awards in complementary ...",
      "tag": "#fashion",
      "time": "1 min",
      "image": "assets/images/ecommerce3.png",
    },
  ];
  final List<Map<String, dynamic>> shoppingcentres = [
    {
      "category": "FASHION",
      "type": "FOOD",
      "title": "What makes Fla unique is its attitude and...",
      "subtitle":
          "The singer-songwriter has been spotted in the hybrid garment...",
      "tag": "#fashion",
      "time": "1 min",
      "image": "assets/images/shopping1.png",
    },
    {
      "category": "SHAILESH",
      "type": "FASHION",
      "title": "Fashion brand icons: Shailesh Chaturvedi of Arvind Fashions",
      "subtitle": "The Gucci loafer has been a signature style for 70 years.",
      "tag": "#fashion",
      "time": "1 min",
      "image": "assets/images/shopping2.png",
    },
    {
      "category": "LIFESTYLE",
      "type": "FASHION",
      "title": "Fashion brand icons: Shailesh Chaturvedi of Arvind Fashions",
      "subtitle": "BTS attended the 2022 Grammy Awards in complementary ...",
      "tag": "#fashion",
      "time": "1 min",
      "image": "assets/images/shopping3.png",
    },
  ];

  final List<String> tabs = ["E-commerce", "People", "D2C", "remove Buzz"];
  final List<String> _tabs = ['Top News', 'Trending', 'Latest'];

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    // ── JSON data (no models) ────────────────────────────────────
    final List<Map<String, dynamic>> _articles = [
      {
        'image': 'assets/images/fashion1.png',
        'category': 'FASHION',
        'subCategory': 'FOOD',
        'title': 'What makes Fila unique is its attitude and...',
        'description':
            'The singer-songwriter has been spotted in the hybrid garment...',
        'tag': '#fashion',
        'readTime': '1 min',
      },
      {
        'image': 'assets/images/fashion2.png',
        'category': 'SHAILESH',
        'subCategory': 'FASHION',
        'title': 'Fashion brand icons: Shailesh Chaturvedi of Arvind Fashions',
        'description':
            'The Gucci loafer has been a signature style for 70 years.',
        'tag': '#fashion',
        'readTime': '1 min',
      },
      {
        'image': 'assets/images/fashion3.png',
        'category': 'LIFESTYLE',
        'subCategory': 'FASHION',
        'title': 'Fashion brand icons: Shailesh Chaturvedi of Arvind Fashions',
        'description':
            'BTS attended the 2022 Grammy Awards in complementary ...',
        'tag': '#fashion',
        'readTime': '1 min',
      },
    ];
    final List<Map<String, dynamic>> beautyNewsList = [
      {
        "category": "Beauty",
        "type": "NEWS",
        "title": "Sugar Cosmetics unveils its 200th brand-owned store",
        "image": "https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9",
      },
      {
        "category": "Beauty",
        "type": "NEWS",
        "title": "Athiya Shetty becomes the face of Just Herbs'...",
        "image": "https://images.unsplash.com/photo-1494790108377-be9c29b29330",
      },
      {
        "category": "Beauty",
        "type": "NEWS",
        "title": "Indian stars dazzle at Cannes 2023",
        "image": "https://images.unsplash.com/photo-1506744038136-46273834b3fb",
      },
      {
        "category": "Beauty",
        "type": "NEWS",
        "title": "Recode Studios to expand footprint with 5 store...",
        "image": "https://images.unsplash.com/photo-1512436991641-6745cdb1723f",
      },
    ];
    final List<Map<String, dynamic>> categories = [
      {
        "category": "Beauty & Wellness",
        "tag_color": 0xFFE91E63,
        "articles": [
          {
            "tag": "BEAUTY",
            "type": "NEWS",
            "title": "Sugar Cosmetics unveils its 200th brand-owned store",
            "time": "6 hours ago",
            "image": "https://picsum.photos/seed/beauty1/120/90",
          },
          {
            "tag": "BEAUTY",
            "type": "NEWS",
            "title": "Mikyajy Sketchy becomes the face of Jars India…",
            "time": "8 hours ago",
            "image": "https://picsum.photos/seed/beauty2/120/90",
          },
          {
            "tag": "BEAUTY",
            "type": "NEWS",
            "title": "Indian skincare cluster at Cosmo one 2024",
            "time": "10 hours ago",
            "image": "https://picsum.photos/seed/beauty3/120/90",
          },
          {
            "tag": "BEAUTY",
            "type": "NEWS",
            "title": "Nykaa Fashion to expand footprint with 4 store…",
            "time": "12 hours ago",
            "image": "https://picsum.photos/seed/beauty4/120/90",
          },
        ],
      },
      {
        "category": "Food & Beverage",
        "tag_color": 0xFFFF9800,
        "articles": [
          {
            "tag": "F&B",
            "type": "NEWS",
            "title":
                "Wow! Momo! Foods enters Bhopal with 'Wow! Momo', 'Wow China'",
            "time": "4 hours ago",
            "image": "https://picsum.photos/seed/food1/120/90",
          },
          {
            "tag": "F&B",
            "type": "NEWS",
            "title": "Barista Coffee to open new cafe in Agra…",
            "time": "5 hours ago",
            "image": "https://picsum.photos/seed/food2/120/90",
          },
        ],
      },
      {
        "category": "E-commerce",
        "tag_color": 0xFF2196F3,
        "articles": [
          {
            "tag": "FASHION",
            "type": "NEWS",
            "title":
                "Myntra Fit League is up and selling with latest fashion finds",
            "time": "2 hours ago",
            "image": "https://picsum.photos/seed/ecom1/120/90",
          },
          {
            "tag": "FASHION",
            "type": "NEWS",
            "title":
                "Fashion brand Iconic, Vedanta Choudhari all brand Fashioners",
            "time": "3 hours ago",
            "image": "https://picsum.photos/seed/ecom2/120/90",
          },
          {
            "tag": "LIFESTYLE",
            "type": "FASHION",
            "title":
                "Fashion brand Iconic, Vedanta Choudhari all brand Fashioners listed in country",
            "time": "6 hours ago",
            "image": "https://picsum.photos/seed/ecom3/120/90",
          },
        ],
      },
      {
        "category": "Shopping Centres",
        "tag_color": 0xFF9C27B0,
        "articles": [
          {
            "tag": "SELECT CITYWALK",
            "type": "LIFESTYLE",
            "title": "Select Citywalk opens 4 new stores in June",
            "time": "1 hour ago",
            "image": "https://picsum.photos/seed/mall1/120/90",
          },
          {
            "tag": "PHOENIX MALL",
            "type": "NEWS",
            "title":
                "Phoenix Mall collaborates with T-Series & PVR Sice to unveil…",
            "time": "2 hours ago",
            "image": "https://picsum.photos/seed/mall2/120/90",
          },
          {
            "tag": "MULTILINGUAL",
            "type": "NEWS",
            "title":
                "DLF creating new retail space in Delhi for Trump's Galleries…",
            "time": "3 hours ago",
            "image": "https://picsum.photos/seed/mall3/120/90",
          },
        ],
      },
      {
        "category": "Privilege Members Corner",
        "tag_color": 0xFFFFD700,
        "articles": [
          {
            "tag": "PRIVILEGE",
            "type": "EXCLUSIVE",
            "title":
                "Ambience Mall collaborates with Taneira for exclusive member experience",
            "time": "30 minutes ago",
            "image": "https://picsum.photos/seed/priv1/120/90",
          },
          {
            "tag": "PRIVILEGE",
            "type": "OFFER",
            "title":
                "Members get early access to summer sale across 200+ brands",
            "time": "1 hour ago",
            "image": "https://picsum.photos/seed/priv2/120/90",
          },
        ],
      },
    ];

    // ── State variables ─────────────────────────────────────────────────────────

    final List<Map<String, dynamic>> fashionData = [
      {
        "image": "assets/images/fashion1.png",
        "category": "FASHION",
        "subCategory": "FOOD",
        "title": "What makes Fila unique is its attitude and...",
        "description":
            "The singer-songwriter has been spotted in the hybrid garment...",
        "tag": "#fashion",
        "time": "1 min",
      },
      {
        "image": "assets/images/fashion2.png",
        "category": "SHAILESH",
        "subCategory": "FASHION",
        "title": "Fashion brand icons: Shailesh Chaturvedi of Arvind Fashions",
        "description":
            "The Gucci loafer has been a signature style for 70 years.",
        "tag": "#fashion",
        "time": "1 min",
      },
      {
        "image": "assets/images/fashion3.png",
        "category": "LIFESTYLE",
        "subCategory": "FASHION",
        "title": "Fashion brand icons: Shailesh Chaturvedi of Arvind Fashions",
        "description":
            "BTS attended the 2022 Grammy Awards in complimentary ...",
        "tag": "#fashion",
        "time": "1 min",
      },
    ];
    final List<Map<String, dynamic>> researchList = [
      {
        "image": "assets/images/research1.png",
        "tag": "Fashion",
        "title": "Human touchpoint is extremely important for us,",
        "sideImage": "assets/images/research1b.png",
      },
      {
        "image": "assets/images/research2.png",
        "tag": "Retail",
        "title": "How retail brands are redefining customer experience",
        "sideImage": "assets/images/research2b.png",
      },
    ];

    final List<Map<String, dynamic>> newsList = [
      {
        "image": "assets/images/news1.png",
        "title": "Wow! Momo Foods enters Bhopal",
        "category": "SELECT CITYWALK",
        "tags": "# Beverage  #reel stories podcast",
      },

      {
        "image": "assets/images/news2.png",
        "title": "KFC opens another outlet in Punjab",
        "category": "FOOD & BEVERAGE",
        "tags": "# Beverage  #reel stories podcast",
      },

      {
        "image": "assets/images/news1.png",
        "title": "FNP appoints Ashish Goel",
        "category": "SELECT CITYWALK",
        "tags": "# Citywalk  #reel stories podcast",
      },
    ];
    final List<String> chips = const [
      "Rahul Gandhi In Manipur",
      "Meta",
      "E-Commerce",
      "Fashion",
    ];
    // Replace your existing webSpecialsBullets with this
    final List<Map<String, dynamic>> webSpecials_Bullets = [
      {
        'title': 'Myntra records close to 100% growth in premium ethnicwear',
        'isHero': true, // ← first item is the hero
        'image': 'assets/images/web_specials_hero.png',
      },
      {'title': 'Cinema industry welcomes lower GST rates'},
      {'title': 'Patanjali Ayurved to sell 7% stake in Patanjali'},
      {'title': 'Select Citywalk opens 4 new stores in June'},
      {'title': 'Govt imposes import restrictions on certain gold'},
      {'title': 'Joom Marketplace offers a global window for sellers'},
    ];

    // Keep this as List<String> — simpler
    final List<String> webSpecialsBullets = [
      "Cinema industry welcomes lower GST rates",
      "Patanjali Ayurved to sell 7% stake in Patanjali",
      "Select Citywalk opens 4 new stores in June",
      "Govt imposes import restrictions on certain gold",
      "Joom Marketplace offers a global window for sellers",
    ];
    final List<Map<String, dynamic>> latestNewsList = [
      {
        "image": "assets/images/latestnews1.png",
        "category": "dy.Buzz•",
        "title": "Unwrapping the Archos' harvention plan",
        "desc": "#Lifestyle",
      },

      {
        "image": "assets/images/latestnews1.png",
        "category": "dy.Buzz•",
        "title": "Select Citywalk opens 4 new stores in June",
        "desc": "#Lifestyle",
      },
      {
        "image": "assets/images/latestnews1.png",
        "category": "dy.Buzz•",
        "title": "Croma opens 58 outlets in 6, Croma retails more than 16,000",
        "desc":
            "These companies created a lot of hype when they listed on the...",
      },
      {
        "image": "assets/images/latestnews1.png",
        "category": "dy.Buzz•",
        "title": "Select Citywalk opens 4 new stores in June",
        "desc":
            "These companies created a lot of hype when they listed on the...",
      },
    ];

    final List<Map<String, dynamic>> prPrimeList = [
      {
        "image": "assets/images/prime1.png",
        "label": "Top 3 brands of the Day",
        "title":
            "3 retail companies headed by women. These brands are not just famous...",
      },
      {
        "image": "assets/images/prime2.png",
        "label": "Top 5 brands of the Day",
        "title": "Joom Marketplace offers a global window for sellers...",
      },
      {
        "image": "assets/images/prime3.png",
        "label": "Top brands of the Day",
        "title": "FreshToHome fixing a broken meat market retailing Ki...",
      },
    ];

    final List<Map<String, dynamic>> webSpecialsCards = [
      {
        "image": "https://picsum.photos/seed/ws1/300/200",
        "category": "dy.Buzz•",
        "title": "Fashion based iconic Mahesh Chatrwedi of Arvind Fashions",
      },
      {
        "image": "https://picsum.photos/seed/ws2/300/200",
        "category": "dy.Buzz•",
        "title": "DLF chalking new...\nFrance's Galeries Laf...",
      },
    ];

    final List<Map<String, dynamic>> trendingList = [
      {
        "image": "https://picsum.photos/seed/tr1/300/200",
        "category": "dy.Buzz•",
        "title": "New retail format gaining traction across metros",
        "desc": "Brands are exploring innovative formats...",
      },
      {
        "image": "https://picsum.photos/seed/tr2/300/200",
        "category": "dy.Buzz•",
        "title": "D2C brands dominate the festive season sales",
        "desc": "Several direct-to-consumer brands reported record...",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.white,

        leading: Padding(
          padding: const EdgeInsets.all(14),
          child: Image.asset(
            'assets/images/menu.png',
            scale: 3,
            //  fit: BoxFit.contain,
          ),
        ),

        centerTitle: true,

        title: Image.asset('assets/images/appbar_name.png', height: 40.h),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Image.asset(
              'assets/images/search.png',
              scale: 4, // ✅ FIX 2: increased from 13.h to 22.h
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,

                child: Row(
                  children: [
                    Text(
                      'Fashion & Lifestyle',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),

                    const SizedBox(width: 8),

                    const Text(
                      '•',
                      style: TextStyle(color: Colors.red, fontSize: 8),
                    ),

                    const SizedBox(width: 8),

                    Text(
                      'Beauty & Wellness',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),

                    const SizedBox(width: 8),

                    const Text(
                      '•',
                      style: TextStyle(color: Colors.red, fontSize: 8),
                    ),

                    const SizedBox(width: 8),

                    Text(
                      'Food & Beverage',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),

                    const SizedBox(width: 8),

                    const Text(
                      '•',
                      style: TextStyle(color: Colors.red, fontSize: 8),
                    ),

                    const SizedBox(width: 8),

                    Text(
                      'Corporate',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ArticleDetailPage(),
                    ),
                  );
                },

                child: Image.asset(
                  'assets/images/banner_image.png',
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 18),

              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),

                child: Image.asset(
                  'assets/images/news_headline.png',

                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),

              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: newsList.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 14),

                itemBuilder: (context, index) {
                  final news = newsList[index];

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),

                        child: Image.asset(
                          news['image'],

                          width: 110.w,
                          height: 85.h,

                          fit: BoxFit.cover,
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              news['category'],

                              style: const TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.w400,
                                fontSize: 8,
                                letterSpacing: 0.5,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              news['title'],

                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,

                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w300,
                                height: 1.3,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              news['tags'],

                              style: const TextStyle(
                                color: Color(0xff504E4E),
                                fontWeight: FontWeight.w400,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 20),

              const SizedBox(height: 24),

              _SectionHeader(title: 'Latest News', onSeeMore: () {}),
              const SizedBox(height: 12),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: _LatestNewsImageCard(item: latestNewsList[0]),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    flex: 1,
                    child: _LatestNewsImageCard(item: latestNewsList[1]),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Divider
              const Divider(height: 1, color: Color(0xFFE5E5E5)),
              const SizedBox(height: 12),

              // Text-only news rows
              _LatestNewsTextRow(item: latestNewsList[2]),
              const SizedBox(height: 10),
              const Divider(height: 1, color: Color(0xFFE5E5E5)),
              const SizedBox(height: 10),
              _LatestNewsTextRow(item: latestNewsList[3]),

              const SizedBox(height: 20),

              Image.asset(
                "assets/images/banner.png",

                width: double.infinity,
                height: 95.h,

                fit: BoxFit.cover,
              ),

              const SizedBox(height: 20),

              _PRPrimeSection(items: prPrimeList),

              const SizedBox(height: 24),

              _SectionHeader(title: 'Web Specials', onSeeMore: () {}),

              const SizedBox(height: 12),
              Image.asset(
                "assets/images/headlines2.png",
                height: 182.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),

              // Bullet list
              ...webSpecialsBullets.map((text) => _BulletRow(text: text)),

              const SizedBox(height: 16),
              SizedBox(
                height: 200.h,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    // First Card
                    Container(
                      width: 220.h,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Image
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Stack(
                              children: [
                                Image.asset(
                                  'assets/images/photo1.png',
                                  height: 170.h,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),

                                // Optional slider icon
                                Positioned(
                                  bottom: 8,
                                  left: 8,
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: const Icon(
                                      Icons.view_carousel,
                                      size: 16,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 6),

                          // Text
                        ],
                      ),
                    ),

                    // Second Card
                    Container(
                      width: 120.h,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              'assets/images/photo2.png',
                              height: 105.h,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),

                          const SizedBox(height: 6),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Bottom image grid
              _SectionHeader(title: 'Trending', onSeeMore: () {}),
              const SizedBox(height: 12),

              Container(height: 3, width: 24, color: Colors.red),

              const SizedBox(height: 16),

              SizedBox(
                height: 38.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: chips.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.only(right: 10),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Text(
                        chips[index],
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 9,
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 28),

              // ================= LEADERS INK =================
              _SectionHeader(title: 'Leaders Ink', onSeeMore: () {}),

              const SizedBox(height: 6),

              Container(height: 3, width: 24, color: Colors.red),

              const SizedBox(height: 18),

              // ================= CARDS =================
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.48,

                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    // FIRST CARD
                    newsCard(
                      image: "assets/images/leaderslink1.png",
                      title:
                          "Top 5 iconic Apple stores across the world by design",
                      description:
                          "From a total of around 522 Apple stores across the world..",
                      author: "Arundhati Roy",
                      avatar:
                          "https://randomuser.me/api/portraits/women/44.jpg",
                    ),

                    const SizedBox(width: 14),

                    // SECOND CARD
                    newsCard(
                      image: "assets/images/leaderslink2.png",
                      title:
                          "Rollercoaster retail इंडस्ट्री updates and trends",
                      description:
                          "These companies are reshaping how they list products..",
                      author: "Vikram Seth",
                      avatar: "https://randomuser.me/api/portraits/men/32.jpg",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  dot(isActive: false),
                  const SizedBox(width: 6),
                  dot(isActive: true),
                  const SizedBox(width: 6),
                  dot(isActive: false),
                ],
              ),
              const SizedBox(height: 18),
              researchCard(
                image:
                    "https://images.unsplash.com/photo-1500648767791-00dcc994a43e",
                title: "Human touchpoint is extremely important for us.",
                category: "Fashion",
              ),
              const SizedBox(height: 18),

              Image.asset(
                "assets/images/gold.png",
                height: 300,
                width: 380,
                fit: BoxFit.contain,
              ),

              Image.asset(
                "assets/images/guess.png",
                height: 120,
                width: 380,
                fit: BoxFit.contain,
              ),
              // ── USAGE IN COLUMN ───────────────────────────────────
              const SizedBox(height: 18),
              _SectionHeader(title: 'Fashion & Lifestyle', onSeeMore: () {}),

              const SizedBox(height: 8),

              Container(height: 3, width: 28, color: Colors.red),

              const SizedBox(height: 20),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: fashionData.length,
                itemBuilder: (context, index) {
                  final item = fashionData[index];

                  return fashionCard(item);
                },
              ),

              const SizedBox(height: 20),
              _SectionHeader(title: 'Fashion & Lifestyle', onSeeMore: () {}),
              const SizedBox(height: 20),

              /// LIST VIEW USING JSON
              ListView.builder(
                itemCount: beautyNewsList.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final item = beautyNewsList[index];

                  return Container(
                    color: Color(0xffF3F4F6),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// LEFT SIDE TEXT
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        item["category"],
                                        style: GoogleFonts.poppins(
                                          color: Colors.red,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),

                                      const SizedBox(width: 4),

                                      Text(
                                        "· ${item["type"]}",
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          fontSize: 9,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 8),

                                  Text(
                                    item["title"],
                                    style: GoogleFonts.inter(
                                      fontSize: 10,
                                      height: 1.4,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(width: 14),

                          /// RIGHT SIDE IMAGE
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                item["image"],
                                width: 72,
                                height: 72,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              _SectionHeader(title: 'Food & Beverage', onSeeMore: () {}),
              const SizedBox(height: 20),
              SizedBox(
                height: 330.h,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    // FIRST CARD
                    newsCard(
                      image: "assets/images/food1.png",
                      title:
                          "Wow! Momo Foods enters Bhopal with Wow! Momo, Wow China",
                      description: "",
                      author: "",
                      avatar: "",
                    ),

                    const SizedBox(width: 14),

                    // SECOND CARD
                    newsCard(
                      image: "assets/images/food2.png",
                      title:
                          "Barista Coffee Company opens its first café in Ahmedabad",
                      description: "",
                      author: "",
                      avatar: "",
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(tabs.length, (index) {
                    final isSelected = selectedIndex == index;

                    return Padding(
                      padding: const EdgeInsets.only(right: 18),
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                              });
                            },
                            child: Text(
                              tabs[index],
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                color: isSelected ? Colors.red : Colors.grey,
                              ),
                            ),
                          ),

                          const SizedBox(height: 4),

                          if (isSelected)
                            Container(width: 28, height: 2, color: Colors.red),
                        ],
                      ),
                    );
                  }),
                ),
              ),

              const SizedBox(height: 20),

              /// NEWS LIST
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: ecommerceList.length,
                itemBuilder: (context, index) {
                  final item = ecommerceList[index];

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// IMAGE SECTION
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(18),
                              child: Image.asset(
                                item["image"],
                                height: 110.h,
                                width: 145.w,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(width: 14),

                        /// TEXT SECTION
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// CATEGORY
                              Row(
                                children: [
                                  Text(
                                    item["category"],
                                    style: GoogleFonts.inter(
                                      color: Colors.red,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 10,
                                    ),
                                  ),

                                  const SizedBox(width: 5),

                                  Text(
                                    "| ${item["type"]}",
                                    style: GoogleFonts.poppins(
                                      color: Colors.grey,
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 6),

                              /// TITLE
                              Text(
                                item["title"],
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black87,
                                  height: 1.3,
                                ),
                              ),

                              const SizedBox(height: 6),

                              /// SUBTITLE
                              Text(
                                item["subtitle"],
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.inter(
                                  fontSize: 10,
                                  color: Colors.grey,
                                  height: 1.5,
                                ),
                              ),

                              const SizedBox(height: 6),

                              /// TAG
                              Text(
                                item["tag"],
                                style: GoogleFonts.poppins(
                                  fontSize: 8,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: shoppingcentres.length,
                itemBuilder: (context, index) {
                  final item = shoppingcentres[index];

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// IMAGE SECTION
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(18),
                              child: Image.asset(
                                item["image"],
                                height: 110.h,
                                width: 145.w,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(width: 14),

                        /// TEXT SECTION
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// CATEGORY
                              Row(
                                children: [
                                  Text(
                                    item["category"],
                                    style: GoogleFonts.inter(
                                      color: Colors.red,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 10,
                                    ),
                                  ),

                                  const SizedBox(width: 5),

                                  Text(
                                    "| ${item["type"]}",
                                    style: GoogleFonts.poppins(
                                      color: Colors.grey,
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 6),

                              /// TITLE
                              Text(
                                item["title"],
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black87,
                                  height: 1.3,
                                ),
                              ),

                              const SizedBox(height: 6),

                              /// SUBTITLE
                              Text(
                                item["subtitle"],
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.inter(
                                  fontSize: 10,
                                  color: Colors.grey,
                                  height: 1.5,
                                ),
                              ),

                              const SizedBox(height: 6),

                              /// TAG
                              Text(
                                item["tag"],
                                style: GoogleFonts.poppins(
                                  fontSize: 8,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(width: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(
                  "assets/images/group.png",

                  height: 350.h,
                  width: 360.w,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(width: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(
                  "assets/images/carimages.png",

                  height: 150.h,
                  width: 360.w,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 20),
              // PODCAST TITLE
              Text(
                "Podcast",
                style: GoogleFonts.inter(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 12),
              ListView.builder(
                itemCount: podcasts.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),

                itemBuilder: (context, index) {
                  final item = podcasts[index];

                  return Column(
                    children: [
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),

                            child: Image.asset(
                              item['images'],
                              width: 90,
                              height: 70,
                              fit: BoxFit.cover,
                            ),
                          ),

                          const SizedBox(width: 16),

                          Expanded(
                            child: Text(
                              item['title'],
                              style: GoogleFonts.inter(
                                color: Colors.black,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const Divider(height: 30),
                    ],
                  );
                },
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Text(
                      "Supply Chain",
                      style: GoogleFonts.inter(
                        color: Colors.red,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(width: 16),

                    Text(
                      "Marketing",
                      style: GoogleFonts.inter(
                        color: Colors.grey,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(width: 16),

                    Text(
                      "Technology",
                      style: GoogleFonts.inter(
                        color: Colors.grey,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              ListView.builder(
                itemCount: articles.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),

                itemBuilder: (context, index) {
                  final item = articles[index];

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 20),

                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),

                          child: Image.asset(
                            item['images'],
                            width: 90,
                            height: 70,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(width: 16),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              /// CATEGORY
                              Row(
                                children: [
                                  Text(
                                    item["category"],
                                    style: GoogleFonts.inter(
                                      color: Colors.red,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 10,
                                    ),
                                  ),

                                  const SizedBox(width: 5),

                                  Text(
                                    "| ${item["subCategory"]}",
                                    style: GoogleFonts.poppins(
                                      color: Colors.grey,
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 6),

                              /// TITLE
                              Text(
                                item["title"],
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black87,
                                  height: 1.3,
                                ),
                              ),

                              const SizedBox(height: 6),

                              /// DESCRIPTION
                              Text(
                                item["description"],
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.inter(
                                  fontSize: 10,
                                  color: Colors.grey,
                                  height: 1.5,
                                ),
                              ),

                              const SizedBox(height: 6),

                              /// TAG
                              Text(
                                item["tag"],
                                style: GoogleFonts.poppins(
                                  fontSize: 8,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),

              ClipRRect(
                borderRadius: BorderRadius.circular(8),

                child: Image.asset(
                  "assets/images/casestudies1.png",
                  width: 400.w,
                  //   height: 400.h,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 12),

              ClipRRect(
                borderRadius: BorderRadius.circular(8),

                child: Image.asset(
                  "assets/images/advertisement.png",
                  width: 400.w,
                  // height: 400.h,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),

                child: Image.asset(
                  "assets/images/dress.png",
                  width: 400.w,
                  //   height: 400.h,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 12),

              ClipRRect(
                borderRadius: BorderRadius.circular(8),

                child: Image.asset(
                  "assets/images/reconnect.png",
                  width: 400.w,
                  // height: 360.h,
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 1,
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Text(
              'RETAIL',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
                letterSpacing: 1.5,
              ),
            ),
          ),
          const SizedBox(width: 6),
          const Text(
            'NEWS',
            style: TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.bold,
              fontSize: 16,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.search, color: Colors.black54),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.notifications_none, color: Colors.black54),
          onPressed: () {},
        ),
      ],
    );
  }

  // ── Tab bar ─────────────────────────────────────────────────────────────────
  Widget _buildTabs() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: List.generate(_tabs.length, (i) {
          final isSelected = i == _selectedTabIndex;
          return GestureDetector(
            onTap: () => setState(() => _selectedTabIndex = i),
            child: Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: isSelected ? Colors.red : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? Colors.red : Colors.grey.shade300,
                ),
              ),
              child: Text(
                _tabs[i],
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black54,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  fontSize: 13,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // ── Category section ────────────────────────────────────────────────────────
  Widget _buildCategorySection(Map<String, dynamic> category) {
    final Color accentColor = Color(category['tag_color'] as int);
    final articles = category['articles'] as List<Map<String, dynamic>>;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header
        Container(
          color: Colors.white,
          margin: const EdgeInsets.only(top: 10),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 4,
                    height: 18,
                    decoration: BoxDecoration(
                      color: accentColor,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    category['category'] as String,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              Text(
                'See more',
                style: TextStyle(
                  fontSize: 12,
                  color: accentColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        // Articles
        Container(
          color: Colors.white,
          child: Column(
            children: articles.asMap().entries.map((entry) {
              final idx = entry.key;
              final article = entry.value;
              return Column(
                children: [
                  if (idx != 0)
                    Divider(
                      height: 1,
                      color: Colors.grey.shade200,
                      indent: 16,
                      endIndent: 16,
                    ),
                  _buildArticleRow(article, accentColor),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  // ── Article row ─────────────────────────────────────────────────────────────
  Widget _buildArticleRow(Map<String, dynamic> article, Color accentColor) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tags row
                  Row(
                    children: [
                      _buildTag(article['tag'] as String, accentColor),
                      const SizedBox(width: 6),
                      _buildTag(
                        article['type'] as String,
                        Colors.grey.shade600,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  // Title
                  Text(
                    article['title'] as String,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                      height: 1.4,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  // Time
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 11,
                        color: Colors.grey.shade500,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        article['time'] as String,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Thumbnail
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.network(
                article['image'] as String,
                width: 90,
                height: 70,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 90,
                  height: 70,
                  color: Colors.grey.shade200,
                  child: Icon(Icons.image, color: Colors.grey.shade400),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Tag chip ────────────────────────────────────────────────────────────────
  Widget _buildTag(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: color,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

Widget fashionCard(Map<String, dynamic> item) {
  return Container(
    margin: const EdgeInsets.only(bottom: 26),

    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ================= IMAGE =================
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                item["image"],
                height: 110.h,
                width: 145.w,
                fit: BoxFit.cover,
              ),
            ),

            Positioned(
              left: 10,
              bottom: 10,
              child: Row(
                children: [
                  const Icon(Icons.menu_book, color: Colors.white, size: 18),

                  const SizedBox(width: 4),

                  Text(
                    item["time"],
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(width: 16),

        // ================= TEXT SIDE =================
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // CATEGORY
              Row(
                children: [
                  Text(
                    item["category"],
                    style: GoogleFonts.inter(
                      color: Colors.red,
                      fontWeight: FontWeight.w500,
                      fontSize: 10,
                    ),
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 6),
                    child: Text(
                      "|",
                      style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  Text(
                    item["subCategory"],
                    style: GoogleFonts.inter(
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // TITLE
              Text(
                item["title"],
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.inter(
                  color: Color(0xff121212),
                  fontWeight: FontWeight.w500,
                  fontSize: 10,
                ),
              ),

              const SizedBox(height: 10),

              // DESCRIPTION
              Text(
                item["description"],
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.inter(
                  color: Color(0xff666666),
                  fontWeight: FontWeight.w400,
                  fontSize: 10,
                ),
              ),

              const SizedBox(height: 12),

              // TAG
              Text(
                item["tag"],
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w400,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

// ── RESEARCH CARD WIDGET ──────────────────────────────
class _ResearchCard extends StatelessWidget {
  final Map<String, dynamic> item;

  const _ResearchCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      width: screenWidth * 0.80,
      // card takes 80% width — side card peeks
      margin: EdgeInsets.only(right: 12.w),
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.blue.shade300, width: 1),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // ── Left Image ──────────────────────────────
          ClipRRect(
            borderRadius: BorderRadius.circular(6.r),
            child: Image.asset(
              item['image'] ?? '',
              width: 80.w,
              height: 80.h,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 80.w,
                height: 80.h,
                color: Colors.grey.shade200,
                child: Icon(Icons.image, color: Colors.grey, size: 24.r),
              ),
            ),
          ),

          SizedBox(width: 12.w),

          // ── Title + Tag ─────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  item['title'] ?? '',
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.roboto(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF1A1A1A),
                    height: 1.4,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  item['tag'] ?? '',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget newsCard({
  required String image,
  required String title,
  required String description,
  required String author,
  String? avatar,
}) {
  return Container(
    width: 210.h,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // IMAGE
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
          child: Image.asset(
            image,
            height: 170.h,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),

        const SizedBox(height: 14),

        // PROFILE + TITLE
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),

          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              if (avatar != null && avatar.isNotEmpty)
                CircleAvatar(radius: 18, backgroundImage: AssetImage(avatar)),

              if (avatar != null && avatar.isNotEmpty)
                const SizedBox(width: 10),

              Expanded(
                child: Text(
                  title,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 14),

        // DESCRIPTION
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            description,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Color(0xfff666666),
              fontWeight: FontWeight.w400,
              height: 1.4,
              fontSize: 10,
            ),
          ),
        ),

        // const Spacer(),

        // AUTHOR
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            author,

            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Color(0xfff666666),
              fontWeight: FontWeight.w400,
              height: 1.4,
              fontSize: 7,
            ),
          ),
        ),
      ],
    ),
  );
}

Widget researchCard({
  required String image,
  required String title,
  required String category,
}) {
  return Container(
    width: 380.h,
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.grey.shade300),
    ),

    // 👇 ONLY ONE CHILD
    child: Column(
      children: [
        // ================= ROW =================
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                image,
                height: 94,
                width: 94,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 30),

                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      height: 1.3,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    category,
                    style: GoogleFonts.inter(
                      color: Color(0xffE21B22),
                      fontSize: 8,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
// ================= DOT =================

Widget dot({required bool isActive}) {
  return Container(
    width: isActive ? 8 : 6,
    height: isActive ? 8 : 6,
    decoration: BoxDecoration(
      color: isActive ? Colors.red : Colors.grey.shade400,
      shape: BoxShape.circle,
    ),
  );
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onSeeMore;

  const _SectionHeader({required this.title, required this.onSeeMore});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.roboto(fontWeight: FontWeight.w500, fontSize: 12),
        ),
        GestureDetector(
          onTap: onSeeMore,

          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text(
                'See more',
                style: TextStyle(
                  fontSize: 7,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              SizedBox(width: 2),
              Icon(Icons.chevron_right, size: 8, color: Colors.black87),
            ],
          ),
        ),
      ],
    );
  }
}

class _LatestNewsImageCard extends StatelessWidget {
  final Map<String, dynamic> item;

  const _LatestNewsImageCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// IMAGE
        ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: Image.asset(
            item['image'],
            height: 172.h,
            //   width: 320.w,
            fit: BoxFit.cover,
          ),
        ),

        const SizedBox(height: 6),

        /// CATEGORY
        Text(
          item['category'],
          style: const TextStyle(
            color: Colors.red,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 4),

        /// TITLE
        Text(
          item['title'],
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.inter(
            fontWeight: FontWeight.w400,
            color: Color(0xff383838),
            fontSize: 11,
            height: 1.4,
          ),
        ),

        const SizedBox(height: 4),

        /// DESCRIPTION
        Text(
          item['desc'],
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.inter(
            color: Colors.grey,
            fontSize: 8,
            fontWeight: FontWeight.w400,
            height: 1.3,
          ),
        ),
      ],
    );
  }
}

class _LatestNewsTextRow extends StatelessWidget {
  final Map<String, dynamic> item;

  const _LatestNewsTextRow({required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item['category'] ?? '',
          style: const TextStyle(
            color: Colors.red,
            fontSize: 8,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          item['title'] ?? '',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w400,
            color: Colors.black,
            height: 1.4,
          ),
        ),
        if (item['desc'] != null) ...[
          const SizedBox(height: 4),
          Text(
            item['desc'],
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.inter(
              color: Colors.grey,
              fontSize: 8,
              fontWeight: FontWeight.w400,
              height: 1.3,
            ),
          ),
        ],
      ],
    );
  }
}

class _AdBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 70.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        gradient: const LinearGradient(
          colors: [Color(0xFF1B2A6B), Color(0xFF3B4FBB)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Row(
        children: [
          const SizedBox(width: 16),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(4.r),
            ),
            child: const Text(
              'ADVERTISEMENT',
              style: TextStyle(
                color: Colors.white,
                fontSize: 7,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'GIRF',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                  ),
                ),
                Text(
                  'BIGGEST',
                  style: TextStyle(
                    color: const Color(0xFFFFD700),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'RESTAURANT FESTIVAL',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 8.sp,
                    letterSpacing: 0.5,
                  ),
                ),
                Text(
                  '21 JAN - 1 MAR',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 7.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PRPrimeSection extends StatelessWidget {
  final List<Map<String, dynamic>> items;

  const _PRPrimeSection({required this.items});

  Widget _storyItem(Map<String, dynamic> item, BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(6.r),
          child: Image.asset(
            item['image'],
            width: 60.w,
            height: 50.h,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              width: 60.w,
              height: 50.h,
              color: Colors.grey.shade200,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            item['title'],
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w500,
              height: 1.4,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF6EAEA),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Red IR logo box
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFE53935),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'IR',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),

              const SizedBox(width: 10),

              // Title + Subtitle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'IR Prime',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 9,
                        color: Color(0xFF111111),
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Top 3 stories of the day',
                      style: TextStyle(color: Colors.black54, fontSize: 7),
                    ),
                  ],
                ),
              ),

              // See more
              GestureDetector(
                onTap: () {},
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text(
                      'See more',
                      style: TextStyle(
                        fontSize: 7,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(width: 2),
                    Icon(Icons.chevron_right, size: 8, color: Colors.black87),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),
          const Divider(height: 1, thickness: 0.5, color: Color(0x1A000000)),
          const SizedBox(height: 12),

          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            separatorBuilder: (_, __) => const Divider(
              height: 14,
              thickness: 0.5,
              color: Color(0xFFEEEEEE),
            ),
            itemBuilder: (context, index) => _storyItem(items[index], context),
          ),

          // ── Article list ─────────────────────────────────────
        ],
      ),
    );
  }
}

class _WebSpecialsSection extends StatelessWidget {
  final String heroImage;
  final String heroTitle;
  final List<Map<String, dynamic>> bulletItems;

  const _WebSpecialsSection({
    required this.heroImage,
    required this.heroTitle,
    required this.bulletItems,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Title Row ─────────────────────────────────────
        Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Web Specials',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  width: 30,
                  height: 2.5,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {},
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text(
                    'See more',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(width: 2),
                  Icon(Icons.chevron_right, size: 16, color: Colors.black87),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // ── Hero Image ────────────────────────────────────
        ClipRRect(
          borderRadius: BorderRadius.circular(10.r),
          child: Stack(
            children: [
              Image.network(
                heroImage,
                width: double.infinity,
                height: 200.h,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: double.infinity,
                  height: 200.h,
                  color: Colors.grey.shade200,
                ),
              ),
              // Gradient overlay
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.65),
                      ],
                    ),
                  ),
                ),
              ),
              // Hero title text at bottom
              Positioned(
                bottom: 12,
                left: 12,
                right: 12,
                child: Text(
                  heroTitle,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // ── Bullet List ───────────────────────────────────
        // ListView.separated(
        //   shrinkWrap: true,
        //   physics: const NeverScrollableScrollPhysics(),
        //   itemCount: bulletItems.length,
        //   separatorBuilder: (_, __) => const Divider(
        //     height: 1,
        //     thickness: 0.5,
        //     color: Color(0xFFEEEEEE),
        //   ),
        //   itemBuilder: (context, index) {
        //     return _BulletRow(text: bulletItems[index]['title'] ?? '');
        //   },
        // ),
      ],
    );
  }
}

class _BulletRow extends StatelessWidget {
  final String text;

  const _BulletRow({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.red, width: 1.5),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.black87,
                fontSize: 11,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Trending Card ────────────────────────────────────────────────────────────
class _TrendingCard extends StatelessWidget {
  final Map<String, dynamic> item;

  const _TrendingCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: Image.network(
            item['image'],
            width: 100.w,
            height: 75.h,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              width: 100.w,
              height: 75.h,
              color: Colors.grey.shade200,
              child: const Icon(Icons.image, color: Colors.grey),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item['category'] ?? '',
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 8,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                item['title'],
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                item['desc'] ?? '',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey.shade600,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _WebSection extends StatelessWidget {
  final List<Map<String, dynamic>> bulletItems;

  const _WebSection({required this.bulletItems});

  @override
  Widget build(BuildContext context) {
    // Pull hero item from list
    final heroItem = bulletItems.firstWhere(
      (e) => e['isHero'] == true,
      orElse: () => {},
    );
    final heroTitle = heroItem['title'] ?? '';
    final heroImage = heroItem['image'] ?? '';

    // Remaining bullet items (non-hero)
    final bullets = bulletItems.where((e) => e['isHero'] != true).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Header ────────────────────────────────────────
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Web Specials',
                  style: GoogleFonts.roboto(
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  width: 30,
                  height: 2.5,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
            GestureDetector(
              onTap: () {},
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text(
                    'See more',
                    style: TextStyle(
                      fontSize: 7,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(width: 2),
                  Icon(Icons.chevron_right, size: 8, color: Colors.black87),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // ── Hero Image with title from data ───────────────
        if (heroImage.isNotEmpty)
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: SizedBox(
              width: double.infinity,
              child: Stack(
                children: [
                  Image.asset(
                    heroImage,
                    width: double.infinity,
                    height: 180.h,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: double.infinity,
                      height: 180.h,
                      color: Colors.grey.shade200,
                      child: const Icon(Icons.image, color: Colors.grey),
                    ),
                  ),
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.65),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Title comes from data — no hardcoding
                  if (heroTitle.isNotEmpty)
                    Positioned(
                      bottom: 12,
                      left: 12,
                      right: 12,
                      child: Text(
                        heroTitle,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          height: 1.4,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

        const SizedBox(height: 8),

        // ── Bullet List ───────────────────────────────────
        ...List.generate(bullets.length, (index) {
          final title = bullets[index]['title']?.toString() ?? '';
          return Column(
            children: [
              _BulletRow(text: title),
              if (index < bullets.length - 1)
                const Divider(
                  height: 1,
                  thickness: 0.5,
                  color: Color(0xFFEEEEEE),
                ),
            ],
          );
        }),
      ],
    );
  }
}
