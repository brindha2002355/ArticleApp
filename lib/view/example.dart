import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EcommerceNewsPage extends StatefulWidget {
  const EcommerceNewsPage({super.key});

  @override
  State<EcommerceNewsPage> createState() => _EcommerceNewsPageState();
}

class _EcommerceNewsPageState extends State<EcommerceNewsPage> {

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
      "image":
      "https://images.unsplash.com/photo-1496171367470-9ed9a91ea931",
    },
    {
      "category": "SHAILESH",
      "type": "FASHION",
      "title": "Fashion brand icons: Shailesh Chaturvedi of Arvind Fashions",
      "subtitle":
      "The Gucci loafer has been a signature style for 70 years.",
      "tag": "#fashion",
      "time": "1 min",
      "image":
      "https://images.unsplash.com/photo-1516321318423-f06f85e504b3",
    },
    {
      "category": "LIFESTYLE",
      "type": "FASHION",
      "title": "Fashion brand icons: Shailesh Chaturvedi of Arvind Fashions",
      "subtitle":
      "BTS attended the 2022 Grammy Awards in complementary ...",
      "tag": "#fashion",
      "time": "1 min",
      "image":
      "https://images.unsplash.com/photo-1519741497674-611481863552",
    },
  ];

  int selectedIndex = 0;

  final List<String> tabs = [
    "E-commerce",
    "People",
    "D2C",
    "remove Buzz",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffEAEAEA),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [

              /// TOP BLUE LINE
              Container(
                height: 3,
                color: Colors.blue,
              ),

              const SizedBox(height: 18),

              /// TAB BAR
              Row(
                children: List.generate(
                  tabs.length,
                      (index) {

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
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? Colors.red
                                    : Colors.grey,
                              ),
                            ),
                          ),

                          const SizedBox(height: 4),

                          if (isSelected)
                            Container(
                              width: 28,
                              height: 2,
                              color: Colors.red,
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              /// NEWS LIST
              Expanded(
                child: ListView.builder(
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
                                borderRadius: BorderRadius.circular(14),
                                child: Image.network(
                                  item["image"],
                                  width: 115,
                                  height: 115,
                                  fit: BoxFit.cover,
                                ),
                              ),

                              Positioned(
                                bottom: 8,
                                left: 8,
                                child: Row(
                                  children: [

                                    const Icon(
                                      Icons.volume_up,
                                      size: 14,
                                      color: Colors.white,
                                    ),

                                    const SizedBox(width: 4),

                                    Text(
                                      item["time"],
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(width: 14),

                          /// TEXT SECTION
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [

                                /// CATEGORY
                                Row(
                                  children: [
                                    Text(
                                      item["category"],
                                      style: GoogleFonts.poppins(
                                        color: Colors.red,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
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
                                  style: GoogleFonts.poppins(
                                    fontSize: 19,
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
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: Colors.grey.shade700,
                                    height: 1.5,
                                  ),
                                ),

                                const SizedBox(height: 6),

                                /// TAG
                                Text(
                                  item["tag"],
                                  style: GoogleFonts.poppins(
                                    fontSize: 11,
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
              ),
            ],
          ),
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

                  const Icon(
                    Icons.menu_book,
                    color: Colors.white,
                    size: 18,
                  ),

                  const SizedBox(width: 4),

                  Text(
                    item["time"],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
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