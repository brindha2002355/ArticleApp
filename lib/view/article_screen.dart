// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_fonts/google_fonts.dart';
//
//
//
// class ArticleModel {
//   final String category;
//   final String title;
//   final String body;
//   final String? heroImage;
//   final List<String> galleryImages;
//   final String authorName;
//   final String authorAvatar;
//   final String date;
//   final int likes;
//   final int comments;
//
//   const ArticleModel({
//     required this.category,
//     required this.title,
//     required this.body,
//     this.heroImage,
//     this.galleryImages = const [],
//     required this.authorName,
//     required this.authorAvatar,
//     required this.date,
//     this.likes = 0,
//     this.comments = 0,
//   });
// }
//
// class RelatedArticle {
//   final String image;
//   final String category;
//   final String title;
//   final String date;
//
//   const RelatedArticle({
//     required this.image,
//     required this.category,
//     required this.title,
//     required this.date,
//   });
// }
//
// // ─── Sample Data ─────────────────────────────────────────────────────────────
//
// final ArticleModel heroArticle = ArticleModel(
//   category: 'FOOD & BEVERAGE',
//   title: 'Pooja Hegde Comes to promote India with Lybil',
//   heroImage: 'https://picsum.photos/seed/art1/600/380',
//   body:
//   'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.\n\nDuis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium totam rem aperiam.',
//   authorName: 'Riya Sharma',
//   authorAvatar: 'https://picsum.photos/seed/av1/80/80',
//   date: 'June 12, 2024',
//   likes: 24,
//   comments: 8,
//   galleryImages: [
//     'https://picsum.photos/seed/g1/200/140',
//     'https://picsum.photos/seed/g2/200/140',
//     'https://picsum.photos/seed/g3/200/140',
//   ],
// );
//
// final ArticleModel secondArticle = ArticleModel(
//   category: 'RETAIL NEWS',
//   title: 'Azkar Furnitures rebrands to Furno, makes vibrant debut in Chennai',
//   heroImage: 'https://picsum.photos/seed/art2/600/360',
//   body:
//   'Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Vestibulum tortor quam feugiat vitae, ultricies eget, tempor sit amet, ante.\n\nDonec eu libero sit amet quam egestas semper. Aenean ultricies mi vitae est. Mauris placerat eleifend leo. Quisque sit amet est et sapien ullamcorper pharetra.',
//   authorName: 'Karan Mehta',
//   authorAvatar: 'https://picsum.photos/seed/av2/80/80',
//   date: 'June 11, 2024',
//   likes: 18,
//   comments: 5,
//   galleryImages: [
//     'https://picsum.photos/seed/g4/200/140',
//     'https://picsum.photos/seed/g5/200/140',
//     'https://picsum.photos/seed/g6/200/140',
//   ],
// );
//
// final ArticleModel thirdArticle = ArticleModel(
//   category: 'SELECT CITYWALK',
//   title: 'Select Citywalk opens 4 new stores in June amid festive push',
//   heroImage: 'https://picsum.photos/seed/art3/600/340',
//   body:
//   'Nam liber tempor cum soluta nobis eligend optio congue nihil imperdiet doming id quod mazim placerat facer possim assum. Typi non habent claritatem insitam est usus legentis in iis qui facit eorum claritatem.',
//   authorName: 'Priya Nair',
//   authorAvatar: 'https://picsum.photos/seed/av3/80/80',
//   date: 'June 10, 2024',
//   likes: 12,
//   comments: 3,
// );
//
// final List<RelatedArticle> relatedArticles = [
//   RelatedArticle(
//     image: 'https://picsum.photos/seed/rel1/160/110',
//     category: 'FOOD & BEVERAGE',
//     title: 'Croma opens 58 outlets in 8 cities retail more than 16,000',
//     date: 'June 10',
//   ),
//   RelatedArticle(
//     image: 'https://picsum.photos/seed/rel2/160/110',
//     category: 'SELECT CITYWALK',
//     title: 'Select Citywalk opens 4 new stores in June',
//     date: 'June 9',
//   ),
//   RelatedArticle(
//     image: 'https://picsum.photos/seed/rel3/160/110',
//     category: 'RETAIL',
//     title: 'Joom Marketplace offers a global window for sellers',
//     date: 'June 8',
//   ),
// ];
//
//
//
// class ArticleDetailPage extends StatefulWidget {
//   const ArticleDetailPage({super.key});
//
//   @override
//   State<ArticleDetailPage> createState() => _ArticleDetailPageState();
// }
//
// class _ArticleDetailPageState extends State<ArticleDetailPage> {
//   bool _isBookmarked = false;
//   bool _isLiked = false;
//
//   // Responsive helpers
//   bool get _isTablet => MediaQuery.of(context).size.width >= 600;
//   bool get _isDesktop => MediaQuery.of(context).size.width >= 1024;
//
//   double get _hPad {
//     if (_isDesktop) return MediaQuery.of(context).size.width * 0.15;
//     if (_isTablet) return 32;
//     return 16;
//   }
//
//   double get _bodyFontSize => _isTablet ? 15 : 13;
//   double get _titleFontSize => _isTablet ? 22 : 17;
//   double get _heroHeight => _isDesktop ? 400 : _isTablet ? 300 : 210;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: _buildAppBar(),
//       body: _isDesktop ? _buildDesktopLayout() : _buildScrollBody(),
//     );
//   }
//
//
//   PreferredSizeWidget _buildAppBar() {
//     return   AppBar(
//     backgroundColor: Colors.white,
//     elevation: 0,
//     scrolledUnderElevation: 0,
//     surfaceTintColor: Colors.white,
//
//     leading: Padding(
//     padding: const EdgeInsets.all(14),
//     child: Image.asset(
//     'assets/images/vector.png',
//     scale: 4,
//     //  fit: BoxFit.contain,
//     ),
//     ),
//
//     centerTitle: true,
//
//     title: Image.asset(
//     'assets/images/appbar_name.png',
//     height: 40.h,
//     ),
//
//     actions: [
//     Padding(
//     padding: const EdgeInsets.only(right: 12),
//     child: Image.asset(
//     'assets/images/search.png',
//     scale: 4,
//     fit: BoxFit.contain,
//     ),
//     ),
//     ],
//     );
//   }
//
//
//   Widget _buildDesktopLayout() {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // Main content
//         Expanded(
//           flex: 7,
//           child: _buildScrollBody(),
//         ),
//         // Sidebar
//         SizedBox(
//           width: 280,
//           child: _buildSidebar(),
//         ),
//         const SizedBox(width: 16),
//       ],
//     );
//   }
//
//   // ── Sidebar (desktop only) ────────────────────────────────────────────────
//   Widget _buildSidebar() {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.fromLTRB(0, 16, 16, 16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text('Related Articles',
//               style: Theme.of(context).textTheme.titleSmall?.copyWith(
//                 fontWeight: FontWeight.bold,
//               )),
//           const SizedBox(height: 12),
//           ...relatedArticles.map((r) => _SidebarRelatedCard(article: r)),
//         ],
//       ),
//     );
//   }
//
//   // ── Main scroll body ──────────────────────────────────────────────────────
//   Widget _buildScrollBody() {
//     return SingleChildScrollView(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // ── Top Ad Banner ────────────────────────────────────────────────
//           Center(
//             child: Text(
//               "Advertisement",
//               style: GoogleFonts.inter(
//                 fontSize: 7,
//                 color: Colors.grey,
//               ),
//             ),
//           ),Image.asset(
//             'assets/images/banner.png',
//             width: double.infinity,
//             fit: BoxFit.cover,
//           ),
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: _hPad),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 16),
//
//                 // ── Hero Article ─────────────────────────────────────────
//                 _ArticleBlock(
//                   article: heroArticle,
//                   heroHeight: _heroHeight,
//                   titleFontSize: _titleFontSize,
//                   bodyFontSize: _bodyFontSize,
//                   isBookmarked: _isBookmarked,
//                   isLiked: _isLiked,
//                   onBookmark: () => setState(() => _isBookmarked = !_isBookmarked),
//                   onLike: () => setState(() => _isLiked = !_isLiked),
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 // ── Related Articles (horizontal scroll) ─────────────────
//                 if (!_isDesktop) ...[
//                   _RelatedSection(articles: relatedArticles),
//                   const SizedBox(height: 20),
//                 ],
//
//                 // ── Mid Ad Banner ────────────────────────────────────────
//                 _AdBannerLybil(),
//
//                 const SizedBox(height: 20),
//
//                 // ── Second Article ───────────────────────────────────────
//                 _ArticleBlock(
//                   article: secondArticle,
//                   heroHeight: _heroHeight,
//                   titleFontSize: _titleFontSize,
//                   bodyFontSize: _bodyFontSize,
//                   showGallery: true,
//                 ),
//
//                 const SizedBox(height: 20),
//                 const Divider(color: Color(0xFFEEEEEE), thickness: 1),
//                 const SizedBox(height: 20),
//
//                 // ── Third Article ────────────────────────────────────────
//                 _ArticleBlock(
//                   article: thirdArticle,
//                   heroHeight: _heroHeight * 0.85,
//                   titleFontSize: _titleFontSize,
//                   bodyFontSize: _bodyFontSize,
//                 ),
//
//                 const SizedBox(height: 30),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ─── Article Block ────────────────────────────────────────────────────────────
// class _ArticleBlock extends StatelessWidget {
//   final ArticleModel article;
//   final double heroHeight;
//   final double titleFontSize;
//   final double bodyFontSize;
//   final bool isBookmarked;
//   final bool isLiked;
//   final bool showGallery;
//   final VoidCallback? onBookmark;
//   final VoidCallback? onLike;
//
//   const _ArticleBlock({
//     required this.article,
//     required this.heroHeight,
//     required this.titleFontSize,
//     required this.bodyFontSize,
//     this.isBookmarked = false,
//     this.isLiked = false,
//     this.showGallery = false,
//     this.onBookmark,
//     this.onLike,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // Category tag
//         _CategoryTag(label: article.category),
//         const SizedBox(height: 8),
//         // Category tag
//
//
// // ── Stats Row (BIG GRID | views | shares | read time) ──
//         Row(
//           children: [
//             Text(
//               'BIG GRID',
//               style: TextStyle(
//                 fontSize: 9,
//                 fontWeight: FontWeight.w700,
//                 color: Colors.black87,
//               ),
//             ),
//             const SizedBox(width: 6),
//             _statItem(Icons.bar_chart, '${article.likes * 10} views'),
//             const SizedBox(width: 6),
//             _statItem(Icons.share, '${article.likes} shares'),
//             const SizedBox(width: 6),
//             _statItem(Icons.access_time, '2 minute read'),
//           ],
//         ),
//         const SizedBox(height: 8),
//
// // Title
//         Text(
//           article.title,
//           style: TextStyle(
//             fontSize: titleFontSize,
//             fontWeight: FontWeight.bold,
//             color: Colors.black,
//             height: 1.35,
//           ),
//         ),
//         const SizedBox(height: 12),
//
// // ── Author Row ──
//         Row(
//           children: [
//             ClipOval(
//               child: Image.network(
//                 article.authorAvatar,
//                 width: 28,
//                 height: 28,
//                 fit: BoxFit.cover,
//                 errorBuilder: (_, __, ___) => CircleAvatar(
//                   radius: 14,
//                   backgroundColor: Colors.grey.shade300,
//                   child: const Icon(Icons.person, size: 14, color: Colors.grey),
//                 ),
//               ),
//             ),
//             const SizedBox(width: 8),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   article.authorName,
//                   style: const TextStyle(
//                     fontSize: 11,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.black87,
//                   ),
//                 ),
//                 Text(
//                   article.date,
//                   style: const TextStyle(fontSize: 9, color: Colors.grey),
//                 ),
//               ],
//             ),
//             const Spacer(),
//             // Share icon right side
//             const Icon(Icons.share_outlined, size: 18, color: Colors.grey),
//           ],
//         ),
//         const SizedBox(height: 12),
//
//         // Title
//         Text(
//           article.title,
//           style: TextStyle(
//             fontSize: titleFontSize,
//             fontWeight: FontWeight.bold,
//             color: Colors.black,
//             height: 1.35,
//           ),
//         ),
//         const SizedBox(height: 12),
//
//         // Hero image
//         if (article.heroImage != null)
//           ClipRRect(
//             borderRadius: BorderRadius.circular(10.r),
//             child: Image.network(
//               article.heroImage!,
//               height: heroHeight,
//               width: double.infinity,
//               fit: BoxFit.cover,
//               errorBuilder: (_, __, ___) => _ImagePlaceholder(height: heroHeight),
//               loadingBuilder: (_, child, progress) =>
//               progress == null ? child : _ImagePlaceholder(height: heroHeight),
//             ),
//           ),
//         const SizedBox(height: 14),
//
//         // Body text
//         Text(
//           article.body,
//           style: TextStyle(
//             fontSize: bodyFontSize,
//             color: const Color(0xFF444444),
//             height: 1.65,
//             fontWeight: FontWeight.w400,
//           ),
//         ),
//
//         // Gallery images
//         if (showGallery && article.galleryImages.isNotEmpty) ...[
//           const SizedBox(height: 14),
//           _GalleryRow(images: article.galleryImages),
//         ],
//
//         const SizedBox(height: 14),
//
//         // Author + action row
//         _AuthorActionRow(
//           article: article,
//           isBookmarked: isBookmarked,
//           isLiked: isLiked,
//           onBookmark: onBookmark,
//           onLike: onLike,
//         ),
//       ],
//     );
//   }
// }
//
// // ─── Category Tag ─────────────────────────────────────────────────────────────
// class _CategoryTag extends StatelessWidget {
//   final String label;
//   const _CategoryTag({required this.label});
//
//   @override
//   Widget build(BuildContext context) {
//     return Text(
//       label,
//       style: const TextStyle(
//         color: Colors.red,
//         fontSize: 9,
//         fontWeight: FontWeight.w700,
//         letterSpacing: 0.8,
//       ),
//     );
//   }
// }
//
// // ─── Author + Action Row ──────────────────────────────────────────────────────
// class _AuthorActionRow extends StatelessWidget {
//   final ArticleModel article;
//   final bool isBookmarked;
//   final bool isLiked;
//   final VoidCallback? onBookmark;
//   final VoidCallback? onLike;
//
//   const _AuthorActionRow({
//     required this.article,
//     this.isBookmarked = false,
//     this.isLiked = false,
//     this.onBookmark,
//     this.onLike,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         // Avatar
//         ClipOval(
//           child: Image.network(
//             article.authorAvatar,
//             width: 32,
//             height: 32,
//             fit: BoxFit.cover,
//             errorBuilder: (_, __, ___) => CircleAvatar(
//               radius: 16,
//               backgroundColor: Colors.grey.shade300,
//               child: const Icon(Icons.person, size: 16, color: Colors.grey),
//             ),
//           ),
//         ),
//         const SizedBox(width: 8),
//         // Author name + date
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(article.authorName,
//                   style: const TextStyle(
//                       fontSize: 11,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.black87)),
//               Text(article.date,
//                   style: const TextStyle(fontSize: 9, color: Colors.grey)),
//             ],
//           ),
//         ),
//         // Like
//         GestureDetector(
//           onTap: onLike,
//           child: Row(
//             children: [
//               Icon(
//                 isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
//                 size: 16,
//                 color: isLiked ? Colors.red : Colors.grey,
//               ),
//               const SizedBox(width: 3),
//               Text('${article.likes}',
//                   style: const TextStyle(fontSize: 10, color: Colors.grey)),
//             ],
//           ),
//         ),
//         const SizedBox(width: 12),
//         // Comment
//         Row(
//           children: [
//             const Icon(Icons.chat_bubble_outline, size: 15, color: Colors.grey),
//             const SizedBox(width: 3),
//             Text('${article.comments}',
//                 style: const TextStyle(fontSize: 10, color: Colors.grey)),
//           ],
//         ),
//         const SizedBox(width: 12),
//         // Bookmark
//         GestureDetector(
//           onTap: onBookmark,
//           child: Icon(
//             isBookmarked ? Icons.bookmark : Icons.bookmark_border,
//             size: 18,
//             color: isBookmarked ? Colors.red : Colors.grey,
//           ),
//         ),
//         const SizedBox(width: 10),
//         // Share
//         const Icon(Icons.share_outlined, size: 18, color: Colors.grey),
//       ],
//     );
//   }
// }
//
// // ─── Gallery Row ──────────────────────────────────────────────────────────────
// class _GalleryRow extends StatelessWidget {
//   final List<String> images;
//   const _GalleryRow({required this.images});
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: images.asMap().entries.map((e) {
//         return Expanded(
//           child: Padding(
//             padding: EdgeInsets.only(right: e.key < images.length - 1 ? 6 : 0),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(8.r),
//               child: Image.network(
//                 e.value,
//                 height: 80.h,
//                 fit: BoxFit.cover,
//                 errorBuilder: (_, __, ___) => _ImagePlaceholder(height: 80.h),
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }
//
// // ─── Related Section (mobile/tablet horizontal scroll) ────────────────────────
// class _RelatedSection extends StatelessWidget {
//   final List<RelatedArticle> articles;
//   const _RelatedSection({required this.articles});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text('More Articles',
//                 style: Theme.of(context).textTheme.titleSmall?.copyWith(
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black,
//                 )),
//             Text('See all >',
//                 style: Theme.of(context)
//                     .textTheme
//                     .bodySmall
//                     ?.copyWith(color: Colors.red)),
//           ],
//         ),
//         const SizedBox(height: 10),
//         SizedBox(
//           height: 180,
//           child: ListView.separated(
//             scrollDirection: Axis.horizontal,
//             itemCount: articles.length,
//             separatorBuilder: (_, __) => const SizedBox(width: 10),
//             itemBuilder: (_, i) => _RelatedCard(article: articles[i]),
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// // ─── Related Card ─────────────────────────────────────────────────────────────
// class _RelatedCard extends StatelessWidget {
//   final RelatedArticle article;
//   const _RelatedCard({required this.article});
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: 155,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           ClipRRect(
//             borderRadius: BorderRadius.circular(8.r),
//             child: Image.network(
//               article.image,
//               height: 100,
//               width: 155,
//               fit: BoxFit.cover,
//               errorBuilder: (_, __, ___) => const _ImagePlaceholder(height: 100),
//             ),
//           ),
//           const SizedBox(height: 6),
//           Text(article.category,
//               style: const TextStyle(
//                   color: Colors.red, fontSize: 8, fontWeight: FontWeight.w600)),
//           const SizedBox(height: 3),
//           Text(article.title,
//               maxLines: 2,
//               overflow: TextOverflow.ellipsis,
//               style: const TextStyle(
//                   fontSize: 11, fontWeight: FontWeight.w600, height: 1.35)),
//           const SizedBox(height: 3),
//           Text(article.date,
//               style: const TextStyle(fontSize: 9, color: Colors.grey)),
//         ],
//       ),
//     );
//   }
// }
//
// // ─── Sidebar Related Card (desktop) ──────────────────────────────────────────
// class _SidebarRelatedCard extends StatelessWidget {
//   final RelatedArticle article;
//   const _SidebarRelatedCard({required this.article});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           ClipRRect(
//             borderRadius: BorderRadius.circular(6.r),
//             child: Image.network(
//               article.image,
//               width: 70,
//               height: 55,
//               fit: BoxFit.cover,
//               errorBuilder: (_, __, ___) =>
//               const _ImagePlaceholder(height: 55, width: 70),
//             ),
//           ),
//           const SizedBox(width: 8),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(article.category,
//                     style: const TextStyle(
//                         color: Colors.red,
//                         fontSize: 8,
//                         fontWeight: FontWeight.w600)),
//                 const SizedBox(height: 3),
//                 Text(article.title,
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis,
//                     style: const TextStyle(
//                         fontSize: 11,
//                         fontWeight: FontWeight.w600,
//                         height: 1.3)),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ─── Ad Banners ───────────────────────────────────────────────────────────────
//
// class _AdBannerGIRF extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       height: 64.h,
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Color(0xFF1B2A6B), Color(0xFF3A50C2)],
//           begin: Alignment.centerLeft,
//           end: Alignment.centerRight,
//         ),
//       ),
//       child: Row(
//         children: [
//           const SizedBox(width: 14),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
//             decoration: BoxDecoration(
//               color: Colors.red,
//               borderRadius: BorderRadius.circular(3),
//             ),
//             child: const Text('AD',
//                 style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 8,
//                     fontWeight: FontWeight.bold)),
//           ),
//           const SizedBox(width: 12),
//           Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text('GIRF',
//                   style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20.sp,
//                       fontWeight: FontWeight.w900,
//                       letterSpacing: 2)),
//               Text('BIGGEST RESTAURANT FESTIVAL',
//                   style: TextStyle(
//                       color: const Color(0xFFFFD700),
//                       fontSize: 8.sp,
//                       fontWeight: FontWeight.bold)),
//               Text('21 JAN – 1 MAR',
//                   style: TextStyle(color: Colors.white70, fontSize: 7.sp)),
//             ],
//           ),
//           const Spacer(),
//           Padding(
//             padding: const EdgeInsets.only(right: 14),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(Icons.restaurant_menu,
//                     color: Colors.white.withOpacity(0.7), size: 28),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _AdBannerLybil extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Image.asset(
//       'assets/images/banner.png',
//       width: double.infinity,
//       fit: BoxFit.cover,
//     );
//   }
// }
//
// // ─── Helpers ──────────────────────────────────────────────────────────────────
//
// class _ImagePlaceholder extends StatelessWidget {
//   final double height;
//   final double? width;
//   const _ImagePlaceholder({required this.height, this.width});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: height,
//       width: width ?? double.infinity,
//       color: Colors.grey.shade200,
//       child: const Icon(Icons.image, color: Colors.grey, size: 32),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ArticleModel {
  final String category;
  final String title;
  final String? body;              // ← was required String, now optional
  final List<String> paragraphs;  // ← NEW
  final String? heroImage;
  final List<String> galleryImages;
  final String authorName;
  final String authorAvatar;
  final String date;
  final int likes;
  final int comments;

  const ArticleModel({
    required this.category,
    required this.title,
    this.body,                        // ← now optional
    this.paragraphs = const [],       // ← NEW
    this.heroImage,
    this.galleryImages = const [],
    required this.authorName,
    required this.authorAvatar,
    required this.date,
    this.likes = 0,
    this.comments = 0,
  });
}
class RelatedArticle {
  final String image;
  final String category;
  final String title;
  final String date;

  const RelatedArticle({
    required this.image,
    required this.category,
    required this.title,
    required this.date,
  });
}



final ArticleModel heroArticle = ArticleModel(
  category: 'Big Grid',
  title: 'Ikea\'s Ingka Centre to brand its India malls Lykli',
  heroImage: "assets/images/heroimage1.png",
  paragraphs: [
    'The first shopping centre by the name Lykli is slated to open at Gurugram in 2025 New Delhi: Ingka Group, the parent company of Ikea, on Wednesday announced that it plans to brand its upcoming shopping centres in the country as Lykli.',
    'New Delhi: Ingka Group, the parent company of Ikea, on Wednesday announced that it plans to brand its upcoming shopping centres in the country as Lykli.',
    'Ikea\'s sister concern, Ingka Centres, is planning to build a slew of malls in India to tap the growing market for modern retailing in India amid an explosion of global brands heading to India in recent years.',
  ],
  authorName: 'Riya Sharma',
  authorAvatar: 'assets/images/profile.png',
  date: 'June 12, 2024',
  likes: 24,
  comments: 8,
  galleryImages: [
    'https://picsum.photos/seed/g1/200/140',
    'https://picsum.photos/seed/g2/200/140',
    'https://picsum.photos/seed/g3/200/140',
  ],
);

final ArticleModel secondArticle = ArticleModel(
  category: 'RETAIL NEWS',
  title: 'Azkar Furnitures rebrands to Furno, makes vibrant debut in Chennai',
  heroImage: 'https://picsum.photos/seed/art2/600/360',
  body:
  'Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Vestibulum tortor quam feugiat vitae, ultricies eget, tempor sit amet, ante.\n\nDonec eu libero sit amet quam egestas semper. Aenean ultricies mi vitae est. Mauris placerat eleifend leo. Quisque sit amet est et sapien ullamcorper pharetra.',
  authorName: 'Karan Mehta',
  authorAvatar: 'https://picsum.photos/seed/av2/80/80',
  date: 'June 11, 2024',
  likes: 18,
  comments: 5,
  galleryImages: [
    'https://picsum.photos/seed/g4/200/140',
    'https://picsum.photos/seed/g5/200/140',
    'https://picsum.photos/seed/g6/200/140',
  ],
);

final ArticleModel thirdArticle = ArticleModel(
  category: 'SELECT CITYWALK',
  title: 'Select Citywalk opens 4 new stores in June amid festive push',
  heroImage: 'https://picsum.photos/seed/art3/600/340',
  body:
  'Nam liber tempor cum soluta nobis eligend optio congue nihil imperdiet doming id quod mazim placerat facer possim assum. Typi non habent claritatem insitam est usus legentis in iis qui facit eorum claritatem.',
  authorName: 'Priya Nair',
  authorAvatar: 'https://picsum.photos/seed/av3/80/80',
  date: 'June 10, 2024',
  likes: 12,
  comments: 3,
);

final List<RelatedArticle> relatedArticles = [
  RelatedArticle(
    image: 'https://picsum.photos/seed/rel1/160/110',
    category: 'FOOD & BEVERAGE',
    title: 'Croma opens 58 outlets in 8 cities retail more than 16,000',
    date: 'June 10',
  ),
  RelatedArticle(
    image: 'https://picsum.photos/seed/rel2/160/110',
    category: 'SELECT CITYWALK',
    title: 'Select Citywalk opens 4 new stores in June',
    date: 'June 9',
  ),
  RelatedArticle(
    image: 'https://picsum.photos/seed/rel3/160/110',
    category: 'RETAIL',
    title: 'Joom Marketplace offers a global window for sellers',
    date: 'June 8',
  ),
];

// ─── Main Page ────────────────────────────────────────────────────────────────

class ArticleDetailPage extends StatefulWidget {
  const ArticleDetailPage({super.key});

  @override
  State<ArticleDetailPage> createState() => _ArticleDetailPageState();
}

class _ArticleDetailPageState extends State<ArticleDetailPage> {
  bool _isBookmarked = false;
  bool _isLiked = false;

  bool get _isTablet => MediaQuery.of(context).size.width >= 600;
  bool get _isDesktop => MediaQuery.of(context).size.width >= 1024;

  double get _hPad {
    if (_isDesktop) return MediaQuery.of(context).size.width * 0.15;
    if (_isTablet) return 32;
    return 16;
  }

  double get _bodyFontSize => _isTablet ? 15 : 13;
  double get _titleFontSize => _isTablet ? 22 : 17;
  double get _heroHeight => _isDesktop ? 400 : _isTablet ? 300 : 210;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: _isDesktop ? _buildDesktopLayout() : _buildScrollBody(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.white,
      leading: Padding(
        padding: const EdgeInsets.all(14),
        child: Image.asset(
          'assets/images/vector.png',
          scale: 4,
        ),
      ),
      centerTitle: true,
      title: Image.asset(
        'assets/images/appbar_name.png',
        height: 40.h,
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Image.asset(
            'assets/images/search.png',
            scale: 4,
            fit: BoxFit.contain,
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 7, child: _buildScrollBody()),
        SizedBox(width: 280, child: _buildSidebar()),
        const SizedBox(width: 16),
      ],
    );
  }

  Widget _buildSidebar() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(0, 16, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Related Articles',
            style: Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...relatedArticles.map((r) => _SidebarRelatedCard(article: r)),
        ],
      ),
    );
  }

  Widget _buildScrollBody() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Center(
            child: Text(
              "Advertisement",
              style: GoogleFonts.inter(fontSize: 7, color: Colors.grey),
            ),
          ),
          Image.asset(
            'assets/images/banner.png',
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: _hPad),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),


                _ArticleBlock(
                  article: heroArticle,
                  heroHeight: _heroHeight,
                  titleFontSize: _titleFontSize,
                  bodyFontSize: _bodyFontSize,
                  isBookmarked: _isBookmarked,
                  isLiked: _isLiked,
                  onBookmark: () =>
                      setState(() => _isBookmarked = !_isBookmarked),
                  onLike: () => setState(() => _isLiked = !_isLiked),
                ),

                const SizedBox(height: 20),

                // ── Related Articles (mobile/tablet) ───────────────────
                if (!_isDesktop) ...[
                  _RelatedSection(articles: relatedArticles),
                  const SizedBox(height: 20),
                ],

                // ── Mid Ad Banner ──────────────────────────────────────
                Center(
                  child: Text(
                    "Advertisement",
                    style: GoogleFonts.inter(fontSize: 7, color: Colors.grey),
                  ),
                ),
                _AdBannerLybil(),
                const SizedBox(height: 20),

                // ── Second Article ─────────────────────────────────────
                _ArticleBlock(
                  article: secondArticle,
                  heroHeight: _heroHeight,
                  titleFontSize: _titleFontSize,
                  bodyFontSize: _bodyFontSize,
                  showGallery: true,
                ),

                const SizedBox(height: 20),
                const Divider(color: Color(0xFFEEEEEE), thickness: 1),
                const SizedBox(height: 20),

                // ── Third Article ──────────────────────────────────────
                _ArticleBlock(
                  article: thirdArticle,
                  heroHeight: _heroHeight * 0.85,
                  titleFontSize: _titleFontSize,
                  bodyFontSize: _bodyFontSize,
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Article Block ────────────────────────────────────────────────────────────

class _ArticleBlock extends StatelessWidget {
  final ArticleModel article;
  final double heroHeight;
  final double titleFontSize;
  final double bodyFontSize;
  final bool isBookmarked;
  final bool isLiked;
  final bool showGallery;
  final VoidCallback? onBookmark;
  final VoidCallback? onLike;

  const _ArticleBlock({
    required this.article,
    required this.heroHeight,
    required this.titleFontSize,
    required this.bodyFontSize,
    this.isBookmarked = false,
    this.isLiked = false,
    this.showGallery = false,
    this.onBookmark,
    this.onLike,
  });

  // ── Stat helper ──────────────────────────────────────────────────────────
  Widget _statItem(IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 10, color: Colors.grey),
        const SizedBox(width: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 9, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _divider() => Container(
    width: 1,
    height: 10,
    color: Colors.grey.shade400,
    margin: const EdgeInsets.symmetric(horizontal: 4),
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── 1. Category Tag ────────────────────────────────────────────────


        // ── 2. Stats Row: BIG GRID | views | shares | read time ────────────
        Row(
          children: [
            Text(
              'BIG GRID',
              style: GoogleFonts.inter(
                fontSize: 9,
                fontWeight: FontWeight.w700,
                color: Colors.red,
              ),
            ),
            _divider(),
            _statItem(Icons.bar_chart, '${article.likes * 10} views'),
            const SizedBox(width: 8),
            _statItem(Icons.share, '${article.likes} shares'),
            const SizedBox(width: 8),
            _statItem(Icons.access_time, '2 minute read'),
          ],
        ),
        const SizedBox(height: 8),

        // ── 3. Title ───────────────────────────────────────────────────────
        Text(
          article.title,
          style: TextStyle(
            fontSize: titleFontSize,
            fontWeight: FontWeight.bold,
            color: Colors.black,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 10),

        // ── 4. Author Row + Share icon ─────────────────────────────────────
        Row(
          children: [
            ClipOval(
              child: Image.network(
                article.authorAvatar,
                width: 28,
                height: 28,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => CircleAvatar(
                  radius: 14,
                  backgroundColor: Colors.grey.shade300,
                  child:
                  const Icon(Icons.person, size: 14, color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  article.authorName,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  article.date,
                  style: const TextStyle(fontSize: 9, color: Colors.grey),
                ),
              ],
            ),
            const Spacer(),
            const Icon(Icons.share_outlined, size: 18, color: Colors.grey),
          ],
        ),
        const SizedBox(height: 12),

        // ── 5. Hero Image ──────────────────────────────────────────────────
        if (article.heroImage != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: Image.network(
              article.heroImage!,
              height: heroHeight,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  _ImagePlaceholder(height: heroHeight),
              loadingBuilder: (_, child, progress) =>
              progress == null ? child : _ImagePlaceholder(height: heroHeight),
            ),
          ),
        const SizedBox(height: 14),



        // ── 7. Gallery ─────────────────────────────────────────────────────
        if (showGallery && article.galleryImages.isNotEmpty) ...[
          const SizedBox(height: 14),
          _GalleryRow(images: article.galleryImages),
        ],

        const SizedBox(height: 14),

        // ── 8. Like / Comment / Bookmark / Share action row ────────────────
        _AuthorActionRow(
          article: article,
          isBookmarked: isBookmarked,
          isLiked: isLiked,
          onBookmark: onBookmark,
          onLike: onLike,
        ),
      ],
    );
  }
}

// ─── Category Tag ─────────────────────────────────────────────────────────────

class _CategoryTag extends StatelessWidget {
  final String label;
  const _CategoryTag({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: Colors.red,
        fontSize: 9,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.8,
      ),
    );
  }
}

// ─── Author + Action Row ──────────────────────────────────────────────────────

class _AuthorActionRow extends StatelessWidget {
  final ArticleModel article;
  final bool isBookmarked;
  final bool isLiked;
  final VoidCallback? onBookmark;
  final VoidCallback? onLike;

  const _AuthorActionRow({
    required this.article,
    this.isBookmarked = false,
    this.isLiked = false,
    this.onBookmark,
    this.onLike,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Avatar
        ClipOval(
          child: Image.network(
            article.authorAvatar,
            width: 32,
            height: 32,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => CircleAvatar(
              radius: 16,
              backgroundColor: Colors.grey.shade300,
              child: const Icon(Icons.person, size: 16, color: Colors.grey),
            ),
          ),
        ),
        const SizedBox(width: 8),
        // Author name + date
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                article.authorName,
                style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87),
              ),
              Text(
                article.date,
                style: const TextStyle(fontSize: 9, color: Colors.grey),
              ),
            ],
          ),
        ),
        // Like
        GestureDetector(
          onTap: onLike,
          child: Row(
            children: [
              Icon(
                isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                size: 16,
                color: isLiked ? Colors.red : Colors.grey,
              ),
              const SizedBox(width: 3),
              Text('${article.likes}',
                  style: const TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
        ),
        const SizedBox(width: 12),
        // Comment
        Row(
          children: [
            const Icon(Icons.chat_bubble_outline, size: 15, color: Colors.grey),
            const SizedBox(width: 3),
            Text('${article.comments}',
                style: const TextStyle(fontSize: 10, color: Colors.grey)),
          ],
        ),
        const SizedBox(width: 12),
        // Bookmark
        GestureDetector(
          onTap: onBookmark,
          child: Icon(
            isBookmarked ? Icons.bookmark : Icons.bookmark_border,
            size: 18,
            color: isBookmarked ? Colors.red : Colors.grey,
          ),
        ),
        const SizedBox(width: 10),
        // Share
        const Icon(Icons.share_outlined, size: 18, color: Colors.grey),
      ],
    );
  }
}

// ─── Gallery Row ──────────────────────────────────────────────────────────────

class _GalleryRow extends StatelessWidget {
  final List<String> images;
  const _GalleryRow({required this.images});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: images.asMap().entries.map((e) {
        return Expanded(
          child: Padding(
            padding:
            EdgeInsets.only(right: e.key < images.length - 1 ? 6 : 0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: Image.network(
                e.value,
                height: 80.h,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    _ImagePlaceholder(height: 80.h),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ─── Related Section ──────────────────────────────────────────────────────────

class _RelatedSection extends StatelessWidget {
  final List<RelatedArticle> articles;
  const _RelatedSection({required this.articles});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'More Articles',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Text(
              'See all >',
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: Colors.red),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 180,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: articles.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (_, i) => _RelatedCard(article: articles[i]),
          ),
        ),
      ],
    );
  }
}

// ─── Related Card ─────────────────────────────────────────────────────────────

class _RelatedCard extends StatelessWidget {
  final RelatedArticle article;
  const _RelatedCard({required this.article});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 155,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: Image.network(
              article.image,
              height: 100,
              width: 155,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
              const _ImagePlaceholder(height: 100),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            article.category,
            style: const TextStyle(
                color: Colors.red, fontSize: 8, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 3),
          Text(
            article.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
                fontSize: 11, fontWeight: FontWeight.w600, height: 1.35),
          ),
          const SizedBox(height: 3),
          Text(
            article.date,
            style: const TextStyle(fontSize: 9, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

// ─── Sidebar Related Card ─────────────────────────────────────────────────────

class _SidebarRelatedCard extends StatelessWidget {
  final RelatedArticle article;
  const _SidebarRelatedCard({required this.article});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6.r),
            child: Image.network(
              article.image,
              width: 70,
              height: 55,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
              const _ImagePlaceholder(height: 55, width: 70),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  article.category,
                  style: const TextStyle(
                      color: Colors.red,
                      fontSize: 8,
                      fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 3),
                Text(
                  article.title,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 11, fontWeight: FontWeight.w600, height: 1.3),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Ad Banner ────────────────────────────────────────────────────────────────

class _AdBannerLybil extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/banner.png',
      width: double.infinity,
      fit: BoxFit.cover,
    );
  }
}

// ─── Image Placeholder ────────────────────────────────────────────────────────

class _ImagePlaceholder extends StatelessWidget {
  final double height;
  final double? width;
  const _ImagePlaceholder({required this.height, this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width ?? double.infinity,
      color: Colors.grey.shade200,
      child: const Icon(Icons.image, color: Colors.grey, size: 32),
    );
  }
}