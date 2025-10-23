import 'package:flutter/material.dart';
import 'contact_page.dart';


class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  Widget _buildSection(String title, List<String> items) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 12),
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  item,
                  style: const TextStyle(fontSize: 16),
                ),
              )),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Page'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  'About Spotify',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.green),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Spotify is a digital music service that gives you access to millions of songs. Founded in 2006, Spotify has revolutionized the way people listen to music, offering personalized playlists, podcasts, and more.',
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              _buildSection(
                'Why Choose Spotify?',
                [
                  '• Over 100 million tracks at your fingertips',
                  '• Personalized music recommendations',
                  '• Create and share unlimited playlists',
                  '• High-quality audio streaming',
                  '• Download music for offline listening',
                  '• Collaborative playlists with friends',
                ],
              ),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Our Mission',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'To unlock the potential of human creativity by giving a million creative artists the opportunity to live off their art and billions of fans the opportunity to enjoy and be inspired by it.',
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              _buildSection(
                'Global Reach',
                [
                  '• Available in 180+ countries',
                  '• 500+ million active users',
                  '• 3+ billion playlists created',
                  '• Supporting 1+ million artists',
                ],
              ),
              const SizedBox(height: 30),
              _buildSection(
                'Features You\'ll Love',
                [
                  '• Discover Weekly: Your personal soundtrack updated every Monday',
                  '• Spotify Connect: Seamlessly switch between devices',
                  '• Real-time lyrics: Sing along with synchronized lyrics',
                  '• Podcast Hub: Your favorite shows, all in one place',
                  '• Group Session: Listen together in real-time',
                ],
              ),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.green.withOpacity(0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Awards & Recognition',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      '• Best Music Streaming Service 2025\n'
                      '• Innovation in Audio Technology Award\n'
                      '• Best User Experience in Music Apps\n'
                      '• Global Leader in Music Streaming',
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'Join millions of music lovers worldwide and discover your next favorite song with Spotify.',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.green,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Center(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ContactPage()),
                    );
                  },
                  icon: const Icon(Icons.contact_mail),
                  label: const Text('Contact Us'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}