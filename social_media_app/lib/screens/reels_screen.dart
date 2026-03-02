import 'package:flutter/material.dart';

class ReelsScreen extends StatelessWidget {
  const ReelsScreen({super.key});

  final List<String> _reelImages = const [
    'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=800&q=80',
    'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=800&q=80',
    'https://images.unsplash.com/photo-1529139572177-393f923ffc40?auto=format&fit=crop&w=800&q=80',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          PageView.builder(
            scrollDirection: Axis.vertical,
            itemCount: _reelImages.length,
            itemBuilder: (context, index) => Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(_reelImages[index]),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          _buildGradientOverlay(),
          _buildTopControls(context),
          _buildRightSideActions(),
          _buildBottomInfo(),
        ],
      ),
    );
  }

  Widget _buildGradientOverlay() {
    return IgnorePointer(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.black.withOpacity(0.3), Colors.transparent, Colors.black.withOpacity(0.5)],
          ),
        ),
      ),
    );
  }

  Widget _buildTopControls(BuildContext context) {
    return Positioned(
      top: 50,
      left: 20,
      right: 20,
      child: Row(
        children: [
          const Icon(Icons.close, color: Colors.white),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              height: 3,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: 0.4,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 15),
          const Icon(Icons.more_vert, color: Colors.white),
        ],
      ),
    );
  }

  Widget _buildRightSideActions() {
    return Positioned(
      right: 15,
      bottom: 60,
      child: Column(
        children: [
          const CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=model'),
          ),
          const SizedBox(height: 25),
          _buildReelAction(Icons.favorite, '2k', isLiked: true),
          const SizedBox(height: 20),
          _buildReelAction(Icons.chat_bubble, '76'),
          const SizedBox(height: 20),
          _buildReelAction(Icons.send, '108'),
        ],
      ),
    );
  }

  Widget _buildReelAction(IconData icon, String count, {bool isLiked = false}) {
    return Column(
      children: [
        Icon(icon, color: isLiked ? const Color(0xFFFE4D67) : Colors.white, size: 28),
        const SizedBox(height: 4),
        Text(count,
            style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildBottomInfo() {
    return const Positioned(
      bottom: 40,
      left: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Trend ', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 10)),
              Icon(Icons.local_fire_department, color: Colors.orange, size: 14),
            ],
          ),
          SizedBox(height: 5),
          Text(
            'Morning Today\nwith special car\nfrom you',
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900, height: 1.1),
          ),
        ],
      ),
    );
  }
}
