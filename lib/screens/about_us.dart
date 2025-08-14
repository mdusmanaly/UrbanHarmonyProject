import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AboutUs extends StatelessWidget {
  const AboutUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Urban Harmony'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Hero(
                tag: 'logo',
                child: SvgPicture.asset(
                  'assets/aboutus.jpg', // Replace with your logo asset
                  height: 120,
                ),
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'Redefining Spaces, Elevating Lives',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Urban Harmony is not just an interior design firm - we are spatial storytellers creating environments that inspire, comfort, and transform.',
              style: TextStyle(
                fontSize: 16,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 40),
            _buildSectionTitle('Our Philosophy'),
            const SizedBox(height: 16),
            const Text(
              'We believe interiors should be a harmonious blend of form and function. Each space we design tells a unique story through:',
              style: TextStyle(fontSize: 16, height: 1.6),
            ),
            const SizedBox(height: 16),
            _buildBulletPoint('Thoughtful spatial planning'),
            _buildBulletPoint('Bespoke material selections'),
            _buildBulletPoint('Innovative lighting solutions'),
            _buildBulletPoint('Timeless yet contemporary aesthetics'),
            const SizedBox(height: 40),
            _buildSectionTitle('Why Choose Urban Harmony'),
            const SizedBox(height: 16),
            _buildFeatureCard(
              icon: Icons.star,
              title: 'Award-Winning Designs',
              description:
                  'Recipient of 12 international design awards including the prestigious A\'Design Award',
            ),
            _buildFeatureCard(
              icon: Icons.people,
              title: 'Client-Centric Approach',
              description:
                  'We listen first, then design - ensuring your personality shines through every detail',
            ),
            _buildFeatureCard(
              icon: Icons.eco,
              title: 'Sustainable Practices',
              description:
                  'Eco-conscious designs using sustainable materials and energy-efficient solutions',
            ),
            const SizedBox(height: 40),
            _buildSectionTitle('Our Team'),
            const SizedBox(height: 16),
            const Text(
              'Our collective of 25+ design specialists includes:\n\n'
              '- Certified interior architects\n'
              '- Feng shui consultants\n'
              '- Lighting experts\n'
              '- Material scientists\n'
              '- Project managers',
              style: TextStyle(fontSize: 16, height: 1.6),
            ),
            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Text(
                    'Ready to transform your space?',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Schedule a complimentary design consultation with our experts',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                    ),
                    onPressed: () {
                      // Add navigation to contact screen
                    },
                    child: const Text(
                      'Book Consultation',
                      style: TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.deepPurple,
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 4, right: 12),
            child: Icon(
              Icons.circle,
              size: 8,
              color: Colors.deepPurple,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.deepPurple.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: Colors.deepPurple,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade700,
                    height: 1.4,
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
