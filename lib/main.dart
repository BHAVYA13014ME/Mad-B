import 'package:flutter/material.dart';

void main() {
  runApp(const ItemListApp());
}

// ─── App Root ────────────────────────────────────────────────────────────────

class ItemListApp extends StatelessWidget {
  const ItemListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ItemList Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6C63FF)),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const ItemListScreen(),
    );
  }
}

// ─── Data Model ──────────────────────────────────────────────────────────────

class ItemData {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final String detail;

  const ItemData({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.detail,
  });
}

// ─── 10 Distinct Items ────────────────────────────────────────────────────────

final List<ItemData> itemList = [
  const ItemData(
    title: 'Mountain Adventure',
    description: 'Explore breathtaking peaks and trails',
    icon: Icons.terrain,
    color: Color(0xFF4CAF50),
    detail:
        'Mountains offer some of the most stunning views on Earth. Hiking through rugged trails and reaching the summit gives a unique sense of achievement and freedom that few other activities can match.',
  ),
  const ItemData(
    title: 'Ocean Voyage',
    description: 'Sail through calm and deep blue waters',
    icon: Icons.waves,
    color: Color(0xFF2196F3),
    detail:
        'The ocean covers more than 70% of Earth\'s surface. Sailing across it means experiencing its vastness, diverse marine life, and the ever-changing rhythm of waves and weather patterns.',
  ),
  const ItemData(
    title: 'Desert Safari',
    description: 'Experience the golden rolling dunes',
    icon: Icons.wb_sunny,
    color: Color(0xFFFF9800),
    detail:
        'Deserts are fascinating ecosystems full of unique flora and fauna. A safari through shifting sand dunes at sunrise is a once-in-a-lifetime experience filled with colour, silence, and wonder.',
  ),
  const ItemData(
    title: 'City Lights',
    description: 'Discover the pulse of a vibrant metropolis',
    icon: Icons.location_city,
    color: Color(0xFF9C27B0),
    detail:
        'Cities never sleep. From towering skyscrapers to hidden street-food gems, urban exploration reveals the culture and energy that define modern civilization and connect millions of people daily.',
  ),
  const ItemData(
    title: 'Forest Retreat',
    description: 'Unwind in the heart of lush greenery',
    icon: Icons.forest,
    color: Color(0xFF009688),
    detail:
        'Forest bathing (Shinrin-yoku) is proven to reduce stress and boost immunity. The scent of pine and the sound of rustling leaves create a natural therapy that recharges body and mind.',
  ),
  const ItemData(
    title: 'Space Exploration',
    description: 'Journey beyond the stars and galaxies',
    icon: Icons.rocket_launch,
    color: Color(0xFF3F51B5),
    detail:
        'Humanity\'s quest to explore space has led to incredible discoveries. From the Moon landing to Mars rovers, each mission expands our understanding of the cosmos and our place within it.',
  ),
  const ItemData(
    title: 'Ancient History',
    description: 'Uncover secrets of civilisations past',
    icon: Icons.account_balance,
    color: Color(0xFF795548),
    detail:
        'Ancient civilisations like Egypt, Rome, and the Indus Valley left behind remarkable legacies. Archaeology continues to reveal the complexity of early human societies and their ingenuity.',
  ),
  const ItemData(
    title: 'Culinary Arts',
    description: 'Savour flavours from around the world',
    icon: Icons.restaurant,
    color: Color(0xFFF44336),
    detail:
        'Food is a universal language. From Italian pasta to Japanese sushi and Indian curry, culinary arts reflect the rich diversity of cultures and traditions that make the world so deliciously unique.',
  ),
  const ItemData(
    title: 'Music & Rhythm',
    description: 'Feel the beat of every genre and era',
    icon: Icons.music_note,
    color: Color(0xFFE91E63),
    detail:
        'Music transcends language barriers. Whether it\'s classical symphonies, jazz improvisations, or electronic beats, rhythm connects people across generations and cultures in a powerful way.',
  ),
  const ItemData(
    title: 'Technology Future',
    description: 'Glimpse the innovations shaping tomorrow',
    icon: Icons.memory,
    color: Color(0xFF00BCD4),
    detail:
        'AI, quantum computing, and biotechnology are transforming every aspect of life. Staying informed about emerging tech prepares us to embrace the future with confidence and curiosity.',
  ),
];

// ─── Main List Screen ─────────────────────────────────────────────────────────

class ItemListScreen extends StatelessWidget {
  const ItemListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'ItemList Flutter',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: Container(
            height: 4,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF6C63FF), Color(0xFFFF6584)],
              ),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          // Sub-header banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            color: const Color(0xFF6C63FF),
            child: const Text(
              '10 Unique Topics to Explore — Tap any item for details',
              style: TextStyle(color: Colors.white70, fontSize: 13),
              textAlign: TextAlign.center,
            ),
          ),
          // ListView
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              itemCount: itemList.length,
              itemBuilder: (context, index) {
                return _ItemCard(item: itemList[index], index: index);
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Item Card Widget ─────────────────────────────────────────────────────────

class _ItemCard extends StatelessWidget {
  final ItemData item;
  final int index;

  const _ItemCard({required this.item, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Card(
        elevation: 3,
        shadowColor: item.color.withValues(alpha: 0.3),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            // Show SnackBar toast feedback
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Opening: ${item.title}'),
                duration: const Duration(milliseconds: 800),
                backgroundColor: item.color,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
            // Navigate to detail screen
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ItemDetailScreen(item: item, index: index),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                // Icon with numbered badge
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: item.color.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(item.icon, color: item.color, size: 32),
                    ),
                    Positioned(
                      top: -6,
                      right: -6,
                      child: Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: item.color,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: Center(
                          child: Text(
                            '${index + 1}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 16),
                // Title & description
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A1A2E),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        item.description,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF6B7280),
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                // Arrow indicator
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: item.color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 14,
                    color: item.color,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Item Detail Screen ───────────────────────────────────────────────────────

class ItemDetailScreen extends StatelessWidget {
  final ItemData item;
  final int index;

  const ItemDetailScreen({super.key, required this.item, required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F8),
      appBar: AppBar(
        backgroundColor: item.color,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          item.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero icon
            Center(
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: item.color.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                  border: Border.all(color: item.color, width: 3),
                ),
                child: Icon(item.icon, color: item.color, size: 60),
              ),
            ),
            const SizedBox(height: 18),

            // Item number badge
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: item.color,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Item #${index + 1} of ${itemList.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 22),

            // Title
            Text(
              item.title,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const SizedBox(height: 6),

            // Subtitle
            Text(
              item.description,
              style: TextStyle(
                fontSize: 15,
                color: item.color,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 18),

            Divider(color: item.color.withValues(alpha: 0.3), thickness: 1.5),
            const SizedBox(height: 16),

            // Detail card
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: item.color.withValues(alpha: 0.25)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.info_outline, color: item.color, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'About This Topic',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: item.color,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      item.detail,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF374151),
                        height: 1.75,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 28),

            // Back button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: item.color,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                ),
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_rounded),
                label: const Text(
                  'Back to List',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
