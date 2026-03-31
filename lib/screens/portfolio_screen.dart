import 'package:flutter/material.dart';

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  final List<Map<String, String>> portfolios = const [
    {
      "title": "E-Commerce App UI",
      "subtitle": "Flutter UI/UX Design",
      "image":
          "https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?auto=format&fit=crop&w=800&q=80",
    },
    {
      "title": "Smart Home Dashboard",
      "subtitle": "IoT Integration App",
      "image":
          "https://images.unsplash.com/photo-1558002038-1055907df827?auto=format&fit=crop&w=800&q=80",
    },
    {
      "title": "Health Tracker",
      "subtitle": "State Management & APIs",
      "image":
          "https://images.unsplash.com/photo-1434493789847-2f02dc6ca35d?auto=format&fit=crop&w=800&q=80",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text(
          "PORTFOLIO",
          style: TextStyle(
            color: Colors.white,
            letterSpacing: 4.0,
            fontWeight: FontWeight.w900,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: portfolios.length,
        itemBuilder: (context, index) {
          // Creates a cool "01", "02" editorial number for each item
          String listNumber = (index + 1).toString().padLeft(2, '0');

          return Container(
            margin: const EdgeInsets.only(bottom: 25),
            height: 220, // Fixed height for a cinematic widescreen look
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: const Color(0xFF2C2C2C), width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.8),
                  blurRadius: 15,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(13),
              child: Stack(
                children: [
                  // 1. Background Image
                  Positioned.fill(
                    child: Image.network(
                      portfolios[index]["image"]!,
                      fit: BoxFit.cover,
                    ),
                  ),

                  // 2. Dark Gradient Overlay (Makes white text readable over any image)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            const Color(
                              0xFF121212,
                            ).withOpacity(0.95), // Pitch black at bottom
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ),

                  // 3. Editorial Number (Top Right)
                  Positioned(
                    top: 15,
                    right: 20,
                    child: Text(
                      listNumber,
                      style: const TextStyle(
                        color: Color(0xFF8B0000), // Blood red
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        fontStyle: FontStyle.italic,
                        letterSpacing: 2.0,
                      ),
                    ),
                  ),

                  // 4. Text & Accent Content (Bottom)
                  Positioned(
                    bottom: 20,
                    left: 20,
                    right: 20,
                    child: Row(
                      children: [
                        // Blood red vertical accent bar
                        Container(
                          height: 40,
                          width: 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFF8B0000),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        const SizedBox(width: 15),
                        // Title and Subtitle
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                portfolios[index]["title"]!.toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  letterSpacing: 2.0,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                portfolios[index]["subtitle"]!,
                                style: TextStyle(
                                  color: Colors.grey.shade400,
                                  fontStyle: FontStyle.italic,
                                  letterSpacing: 1.0,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Edgy arrow icon
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.grey.shade800),
                            color: Colors.black45,
                          ),
                          child: const Icon(
                            Icons.arrow_outward_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
