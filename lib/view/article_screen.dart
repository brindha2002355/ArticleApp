


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../model/news_model.dart';



final ArticleModel heroArticle = ArticleModel(
  category: 'BIG GRID',
  title: 'Ikea\'s Ingka Centre to brand its India malls Lykli',
  heroImage: "assets/images/heroimage1.png",
  paragraphs: [
    'The first shopping centre by the name Lykli is slated to open at Gurugram in 2025 New Delhi: Ingka Group, the parent company of Ikea, on Wednesday announced that it plans to brand its upcoming shopping centres in the country as Lykli.',
    'New Delhi: Ingka Group, the parent company of Ikea, on Wednesday announced that it plans to brand its upcoming shopping centres in the country as Lykli.',
    'Ikea\'s sister concern, Ingka Centres, is planning to build a slew of malls in India to tap the growing market for modern retailing in India amid an explosion of global brands heading to India in recent years.',
  ],
  authorName: 'Barkha Dutt',
  authorAvatar: "assets/images/heroimage1.png",
  date: '2 days ago',
  likes: 427,
  comments: 8,
);

final ArticleModel secondArticle = ArticleModel(
  category: 'REVIEWS',
  title: 'Asian Footwears onboards cricketer MS Dhoni as brand ambassador',
  heroImage: 'assets/images/dhoni_image.png', // Fixed typo here to match your assets
  paragraphs: [
    'In addition to MS Dhoni, former Indian cricketer Virender Sehwag is also one of the ambassadors for the Asian Footwears brand',
    'Mumbai: Asian Footwears, a Delhi-based homegrown full-stack footwear brand, has recently signed the Indian cricketing legend Mahendra Singh Dhoni as its brand ambassador to elevate and strengthen its position in the footwear market, the company announced in a press release.',
    '"With this association, Asian Footwears aims to connect with its customers on a deeper level, leveraging Dhoni\'s iconic status and inspiring persona to reinforce the brand\'s values and elevate its presence in the market," Aayush Jindal, chief executive officer, Asian Footwears, said about the association.',
    'The association between the footwear brand and MS Dhoni is being managed by Midas.'
  ],
  authorName: 'Barkha Dutt',
  authorAvatar:  'assets/images/dhoni_image.png',
  date: '2 days ago',
  likes: 427,
  comments: 5,
);

final List<RelatedArticle> relatedArticles = [
  const RelatedArticle(
    image: "assets/images/news1.png",
    title: "Wow! Momo Foods enters Bhopal",
    category: "SELECT CITYWALK",
    tags: "# Beverage  #reel stories podcast",
  ),
  const RelatedArticle(
    image: "assets/images/news2.png",
    title: "KFC opens another outlet in Punjab",
    category: "FOOD & BEVERAGE",
    tags: "# Beverage  #reel stories podcast",
  ),
  const RelatedArticle(
    image: "assets/images/news1.png",
    title: "FNP appoints Ashish Goel",
    category: "SELECT CITYWALK",
    tags: "# Citywalk  #reel stories podcast",
  ),
];

// ─── MAIN UI PAGE ────────────────────────────────────────────────────────────

class ArticleDetailPage extends StatefulWidget {
  const ArticleDetailPage({super.key});

  @override
  State<ArticleDetailPage> createState() => _ArticleDetailPageState();
}

class _ArticleDetailPageState extends State<ArticleDetailPage> {
  final Color _brandRed = const Color(0xFFE52823);

  // Helper widget to constrain max width on large screens (Tablets/Desktops)
  Widget _buildResponsiveContainer({required Widget child}) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.white,

        leading: InkWell(
          onTap:(){
            Navigator.pop(context);
          },
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Image.asset(
              'assets/images/vector.png',
              scale: 4,
              //  fit: BoxFit.contain,
            ),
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
        child: _buildResponsiveContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Advertisement Banner
              _buildAdBannerTop(),

              // First Article (Lykli)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildArticleMeta(heroArticle),
                    SizedBox(height: 8.h),
                    _buildArticleTitle(heroArticle.title),
                    SizedBox(height: 12.h),
                    _buildAuthorRow(heroArticle),
                    SizedBox(height: 14.h),
                  ],
                ),
              ),
              // _buildHeroImage(heroArticle.heroImage),

              // _buildHeroImage(heroArticle.heroImage, fit: BoxFit.cover),       // 1. heroImage.png (Lykli)
              _buildHeroImage('assets/images/heroimage1.png', fit: BoxFit.cover),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                child: Column(
                  children: [
                    _buildParagraph(heroArticle.paragraphs[0]),
                    _buildParagraph(heroArticle.paragraphs[1]),
                  ],
                ),
              ),

              // Must Read Section
              _buildMustReadSection(),

              // First Article - Middle Paragraphs
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  children: [
                    _buildParagraph(
                        "Ingka Centres is the commercial real estate arm of Ingka Group, the Swedish giant that runs Ikea furniture chain globally and it will be the newest entrant in the Indian shopping centre industry. Anticipated to surge at an annual growth rate of 29%, the retail sales within the shopping malls of the top eight cities are poised to reach an impressive \$39 billion by 2027."),
                    _buildParagraph(
                        "Earlier this year, Ingka Centres announced that PVR Ltd. became its first tenant for the mall, which the company terms as a 'meeting place'. PVR will operate a nine-screen movie multiplex at Lykli."),
                  ],
                ),
              ),

              // Mid Content Advertisement
              _buildMidAd(),

              // First Article - Final Paragraph
              Padding(
                padding: EdgeInsets.all(16.w),
                child: _buildParagraph(heroArticle.paragraphs[2]),
              ),

              // Comments Section
              _buildCommentsSection(),
              SizedBox(height: 24.h),

              // Latest News Section
              _buildLatestNewsSection(),
              SizedBox(height: 24.h),

              // Second Article (Dhoni)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildArticleMeta(secondArticle),
                    SizedBox(height: 8.h),
                    _buildArticleTitle(secondArticle.title),
                    SizedBox(height: 12.h),
                    _buildAuthorRow(secondArticle),
                    SizedBox(height: 14.h),
                  ],
                ),
              ),
              _buildHeroImage(secondArticle.heroImage),

              // Second Article - Paragraphs
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  children: [
                    _buildParagraph(secondArticle.paragraphs[0]),
                    _buildParagraph(secondArticle.paragraphs[1]),
                  ],
                ),
              ),

              // Social Embed / Advertisement
              _buildSocialEmbed(),

              // Second Article - Final Paragraphs
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  children: [
                    _buildParagraph(secondArticle.paragraphs[2]),
                    _buildParagraph(secondArticle.paragraphs[3]),
                  ],
                ),
              ),

              // Final Comments Section
              _buildCommentsSection(),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }



  Widget _buildAdBannerTop() {
    return Column(
      children: [
        SizedBox(height: 10.h),
        Center(
          child: Text("- Advertisement -", style: TextStyle(fontSize: 9.sp, color: Colors.grey.shade500)),
        ),
        SizedBox(height: 4.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Image.asset(
              'assets/images/banner.png',
              width: 300.w,
              height: 90.h,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 90.h,
                color: const Color(0xFF384B9A),
                child: const Center(child: Text("GIRF AD", style: TextStyle(color: Colors.white))),
              ),
            ),
          ),
        ),
        SizedBox(height: 20.h),
      ],
    );
  }

  Widget _buildArticleMeta(ArticleModel article) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          article.category.toUpperCase(),
          style: GoogleFonts.inter(color: _brandRed, fontSize: 11.sp, fontWeight: FontWeight.bold),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 6.w),
          child: const Icon(Icons.circle, size: 3, color: Colors.grey),
        ),
        _statItem(Icons.local_fire_department_outlined, '419 views'),
        Text("  ·  ", style: TextStyle(color: Colors.grey.shade400)),
        _statItem(Icons.share, '${article.likes} shares'),
        Text("  ·  ", style: TextStyle(color: Colors.grey.shade400)),
        _statItem(Icons.access_time, '2 minute read'),
      ],
    );
  }

  Widget _statItem(IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12.sp, color: Colors.grey.shade600),
        SizedBox(width: 4.w),
        Text(
          label,
          style: GoogleFonts.inter(fontSize: 10.sp, color: Colors.grey.shade600),
        ),
      ],
    );
  }

  Widget _buildArticleTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.inter(
        fontSize: 22.sp,
        fontWeight: FontWeight.w600,
        color: Colors.black,
        height: 1.3,
      ),
    );
  }

  Widget _buildAuthorRow(ArticleModel article) {
    return Row(
      children: [
        ClipOval(
          child: Image.asset(
            article.authorAvatar,
            width: 36.r,
            height: 36.r,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => CircleAvatar(
              radius: 18.r,
              backgroundColor: Colors.grey.shade300,
              child: const Icon(Icons.person, color: Colors.grey),
            ),
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                article.authorName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.inter(fontSize: 12.sp, fontWeight: FontWeight.bold, color: Colors.black),
              ),
              Text(
                article.date,
                style: GoogleFonts.inter(fontSize: 11.sp, color: Colors.grey.shade500),
              ),
            ],
          ),
        ),
        Icon(Icons.share_outlined, size: 20.sp, color: Colors.grey.shade600),
        SizedBox(width: 12.w),
        Icon(Icons.more_vert, size: 20.sp, color: Colors.grey.shade600),
      ],
    );
  }

  Widget _buildHeroImage(String assetPath, {BoxFit fit = BoxFit.cover}) {
    return Image.asset(
      assetPath,
      width: double.infinity,
      height: 220.h,
      fit: fit,
      errorBuilder: (_, __, ___) => _buildImagePlaceholder(220.h),
    );
  }

  Widget _buildParagraph(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Text(
        text,
        style: GoogleFonts.inter(
          fontSize: 13.sp,
          color: Colors.black87,
          height: 1.6,
        ),
      ),
    );
  }

  // ─── MUST READ SECTION ─────────────────────────────────────────────────────

  Widget _buildMustReadSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Must Read",
                style: GoogleFonts.inter(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.black),
              ),
              Container(
                margin: EdgeInsets.only(top: 4.h, bottom: 12.h),
                height: 2,
                width: 24.w,
                color: _brandRed,
              ),
            ],
          ),
        ),
        SizedBox(
          height: 110.h, // Increased slightly to prevent bottom text overflow
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            scrollDirection: Axis.horizontal,
            itemCount: relatedArticles.length,
            separatorBuilder: (_, __) => SizedBox(width: 12.w),
            itemBuilder: (context, index) {
              final item = relatedArticles[index];
              return Container(
                width: 290.w,
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4.r),
                      child: Image.asset(
                        item.image,
                        width: 110.w,
                        height: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _buildImagePlaceholder(double.infinity, width: 110.w),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            item.category,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(fontSize: 10.sp, color: _brandRed, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            item.title,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(fontSize: 13.sp, fontWeight: FontWeight.w600, height: 1.3),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.circle, size: 6.sp, color: Colors.grey.shade300),
            SizedBox(width: 4.w),
            Icon(Icons.circle, size: 6.sp, color: _brandRed),
            SizedBox(width: 4.w),
            Icon(Icons.circle, size: 6.sp, color: Colors.grey.shade300),
          ],
        ),
        SizedBox(height: 16.h),
      ],
    );
  }

  // ─── LATEST NEWS SECTION ───────────────────────────────────────────────────

  Widget _buildLatestNewsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Latest News",
                style: GoogleFonts.inter(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.black),
              ),
              Container(
                margin: EdgeInsets.only(top: 4.h, bottom: 12.h),
                height: 2,
                width: 24.w,
                color: _brandRed,
              ),
            ],
          ),
        ),
        SizedBox(
          height: 250.h, // Increased to prevent overflowing tags
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            scrollDirection: Axis.horizontal,
            itemCount: relatedArticles.length,
            separatorBuilder: (_, __) => SizedBox(width: 16.w),
            itemBuilder: (context, index) {
              final item = relatedArticles[index];
              return Container(
                width: 200.w,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(10.r)),
                      child: Image.asset(
                        item.image,
                        height: 130.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _buildImagePlaceholder(130.h),
                      ),
                    ),
                    Expanded( // Wraps text section to ensure it fits securely
                      child: Padding(
                        padding: EdgeInsets.all(12.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.inter(fontSize: 13.sp, fontWeight: FontWeight.w600, height: 1.3),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              item.tags,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.inter(fontSize: 11.sp, color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.circle, size: 6.sp, color: _brandRed),
            SizedBox(width: 4.w),
            Icon(Icons.circle, size: 6.sp, color: Colors.grey.shade300),
          ],
        ),
      ],
    );
  }

  // ─── MID AD BANNER ─────────────────────────────────────────────────────────

  Widget _buildMidAd() {
    return Column(
      children: [
        SizedBox(height: 10.h),
        Center(
          child: Text("- Advertisement -", style: TextStyle(fontSize: 9.sp, color: Colors.grey.shade500)),
        ),
        SizedBox(height: 4.h),
    Container(                                    // ← wrap with Container
    margin: EdgeInsets.symmetric(horizontal: 16.w),
    height: 250.h,                              // ← fixed height
    width: double.infinity,
    child: ClipRRect(
    borderRadius: BorderRadius.circular(8.r),
    child: Image.asset(
    'assets/images/samanthaImage.png',      // ← use news_headline, not samanthaImage
    width: double.infinity,
    height: double.infinity,
    fit: BoxFit.cover,                      // ← cover fills the box
    errorBuilder: (_, __, ___) => _buildImagePlaceholder(250.h),
    ),
    ),),
        SizedBox(height: 20.h),
      ],
    );
  }

  // ─── SOCIAL EMBED (AD) ─────────────────────────────────────────────────────

  Widget _buildSocialEmbed() {
    return Column(
      children: [
        Center(
          child: Text("- Advertisement -", style: TextStyle(fontSize: 9.sp, color: Colors.grey.shade500)),
        ),
        SizedBox(height: 4.h),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade200),
            borderRadius: BorderRadius.circular(8.r),
            color: Colors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header ──
              Padding(
                padding: EdgeInsets.all(12.w),
                child: Row(
                  children: [
                    Image.asset(
                      'assets/images/IR_image.png',  // logo icon
                      width: 36.r,
                      height: 36.r,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(width: 8.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("indiaretailing.com",
                            style: GoogleFonts.inter(fontWeight: FontWeight.w500, fontSize: 13.sp)),
                        Text("19,114 followers",
                            style: GoogleFonts.inter(fontSize: 10.sp, color: Colors.grey)),
                      ],
                    ),
                  ],
                ),
              ),

              // ── Body text with colored words ──
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: RichText(
                  text: TextSpan(
                    style: GoogleFonts.inter(fontSize: 12.sp, color: Colors.black),
                    children: [
                      const TextSpan(text: "Japanese global "),
                      TextSpan(text: "#apparel", style: TextStyle(color: Colors.blue.shade700)),
                      const TextSpan(text: " retailer, "),
                      TextSpan(text: "UNIQLO", style: TextStyle(color: Colors.blue.shade700)),
                      const TextSpan(text: " is set to enter Faridabad.."),
                      TextSpan(text: "see more",
                          style: TextStyle(color: Colors.blue.shade700, fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10.h),

              // ── Full width image ──
              Image.asset(
                "assets/images/indiaretailing.png",
                width: double.infinity,
                height: 180.h,
                fit: BoxFit.cover,   // ← fills full width like screenshot
                errorBuilder: (_, __, ___) => _buildImagePlaceholder(180.h),
              ),

              // ── Caption below image ──
              Padding(
                padding: EdgeInsets.all(12.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("UNIQLO is set to enter Faridabad",
                        style: GoogleFonts.inter(fontSize: 12.sp, fontWeight: FontWeight.bold)),
                    Text("indiaretailing.com · 2 min read",
                        style: GoogleFonts.inter(fontSize: 10.sp, color: Colors.grey)),
                  ],
                ),
              ),

    Divider(color: Colors.grey.shade200, height: 1),

// ── Reactions row (👍 7  ·  1 comment) ──
    Padding(
    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
    child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
    Row(
    children: [
    Icon(Icons.thumb_up, size: 14.sp, color: Colors.blue.shade700),
    SizedBox(width: 4.w),
    Text("7",
    style: GoogleFonts.inter(fontSize: 11.sp, color: Colors.grey.shade600)),
    ],
    ),
    Text("1 comment",
    style: GoogleFonts.inter(fontSize: 11.sp, color: Colors.grey.shade600)),
    ],
    ),
    ),

    Divider(color: Colors.grey.shade200, height: 1),

// ── Action buttons ──
    Padding(
    padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
    child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: [
    _socialAction(Icons.thumb_up_alt_outlined, "Like"),
    _socialAction(Icons.chat_bubble_outline, "Comment"),
    _socialAction(Icons.repeat, "Repost"),
    _socialAction(Icons.send_outlined, "Send"),
    ],
    ),
    ),

            ],
          ),
        ),
        SizedBox(height: 16.h),
      ],
    );
  }

// ── Helper for action buttons ──
  Widget _socialAction(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 16.sp, color: Colors.grey.shade600),
        SizedBox(width: 4.w),
        Text(label, style: GoogleFonts.inter(fontSize: 11.sp, color: Colors.grey.shade600)),
      ],
    );
  }

  // ─── COMMENTS SECTION ──────────────────────────────────────────────────────

  Widget _buildCommentsSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Comments",
            style: GoogleFonts.inter(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.black),
          ),
          SizedBox(height: 12.h),

          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: const Color(0xFFF9F9F9),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipOval(
                  child: Image.asset(
                    'assets/images/profile.png',
                    width: 32.r,
                    height: 32.r,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => CircleAvatar(
                      radius: 16.r,
                      backgroundColor: Colors.grey.shade300,
                      child: const Icon(Icons.person, color: Colors.grey),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap( // Prevents overflow on very tiny phones
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text("samantha", style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 12.sp)),
                          Text(" • 2 hours ago", style: GoogleFonts.inter(fontSize: 10.sp, color: Colors.grey)),
                        ],
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        "Lorem Ipsum is simply dummy text of the printing and typesetting industry",
                        style: GoogleFonts.inter(fontSize: 12.sp, color: Colors.black87),
                      ),
                      SizedBox(height: 10.h),
                      Wrap( // Wrap handles spacing dynamically
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 12.w,
                        children: [
                          Icon(Icons.thumb_up_alt_outlined, size: 14.sp, color: Colors.grey),
                          Icon(Icons.thumb_down_alt_outlined, size: 14.sp, color: Colors.grey),
                          Text("Share", style: GoogleFonts.inter(fontSize: 11.sp, color: Colors.grey)),
                          Text("Reply", style: GoogleFonts.inter(fontSize: 11.sp, color: Colors.grey)),
                        ],
                      )
                    ],
                  ),
                ),
                Icon(Icons.more_vert, size: 14.sp, color: Colors.grey),
              ],
            ),
          ),
          SizedBox(height: 16.h),

          // Using Flex layout ensures buttons take equal space but don't crash
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _brandRed,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.r)),
                    elevation: 0,
                    padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 4.w),
                  ),
                  child: Text(
                    "Read all comments ^",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.sp),
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.grey.shade300),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.r)),
                    padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 4.w),
                  ),
                  child: Text(
                    "Post a comment",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(color: _brandRed, fontWeight: FontWeight.bold, fontSize: 11.sp),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }



  Widget _buildImagePlaceholder(double height, {double? width}) {
    return Container(
      height: height,
      width: width ?? double.infinity,
      color: Colors.grey.shade200,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.image_outlined, color: Colors.grey.shade400, size: 30),
          SizedBox(height: 4.h),
          Text("No Image", style: GoogleFonts.inter(fontSize: 10.sp, color: Colors.grey.shade500)),
        ],
      ),
    );
  }
}