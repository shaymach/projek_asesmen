import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<Map<String, dynamic>> serviceList = [
    {
      "name": "Expert Plumbing",
      "price": "\$45",
      "tag": "Plumber",
      "rating": "4.5 (120 reviews)",
      "image": "assets/images/profile.jpg",
    },
    {
      "name": "Electrical Services",
      "price": "\$40/day",
      "tag": "Electrocution",
      "rating": "4.9 (210 reviews)",
      "image": "assets/images/profile.jpg",
    },
    {
      "name": "Deep Home Cleaning",
      "price": "\$55/session",
      "tag": "Cleaner",
      "rating": "4.5 (120 reviews)",
      "image": "assets/images/profile.jpg",
    },
  ];

  final List<Map<String, dynamic>> mostBooked = [
    {"icon": Icons.plumbing, "label": "Plumber"},
    {"icon": Icons.electrical_services, "label": "Electrician"},
    {"icon": Icons.construction, "label": "Carpenter"},
    {"icon": Icons.format_paint, "label": "Painter"},
    {"icon": Icons.foundation, "label": "Mason"},
    {"icon": Icons.build, "label": "Welder"},
    {"icon": Icons.home_work, "label": "Roofer"},
    {"icon": Icons.more_horiz, "label": "More"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),

                // ---------- HEADER ----------
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 24,
                      backgroundImage: AssetImage("assets/images/profile.jpg"),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text("Hello 👋",
                            style: TextStyle(
                                fontSize: 14, color: Colors.grey)),
                        Text("Alex Carter",
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const Spacer(),
                    Stack(
                      alignment: Alignment.topRight,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.notifications_outlined),
                          onPressed: () {},
                        ),
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                              shape: BoxShape.circle, color: Colors.blue),
                          child: const Text(
                            "2",
                            style: TextStyle(
                                color: Colors.white, fontSize: 10),
                          ),
                        )
                      ],
                    )
                  ],
                ),

                const SizedBox(height: 20),

                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: const [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "Search for any service...",
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      Icon(Icons.search),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ---------- BANNER (TEXT + BUTTON) ----------
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    height: 160,
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("assets/images/1.jpg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Save 25% Today!",
                          style: TextStyle(
                              color: Color.fromARGB(255, 255, 156, 35),
                              fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          "Exclusive discounts\non home service",
                          style: TextStyle(
                              color: Color.fromARGB(255, 0, 0, 0), fontSize: 16),
                        ),
                        const Spacer(),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {},
                          child: const Text("Book Now"),
                        )
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Most Booked Services",
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text("View all", style: TextStyle(color: Colors.blue))
                  ],
                ),

                const SizedBox(height: 16),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: mostBooked.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 20,
                  ),
                  itemBuilder: (_, i) {
                    return Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(mostBooked[i]["icon"]),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          mostBooked[i]["label"],
                          style: const TextStyle(fontSize: 13),
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 24),

                // ---------- POPULAR NEAR YOU ----------
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Popular Near You",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "View all",
                      style: TextStyle(color: Colors.blue),
                    )
                  ],
                ),

                const SizedBox(height: 16),

                ListView.builder(
                  itemCount: serviceList.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (_, index) {
                    final item = serviceList[index];
                    return _buildServiceCard(
                      name: item["name"],
                      price: item["price"],
                      tag: item["tag"],
                      rating: item["rating"],
                      image: item["image"],
                    );
                  },
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildServiceCard({
    required String name,
    required String price,
    required String tag,
    required String rating,
    required String image,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ROW ATAS
          Row(
            children: [
              CircleAvatar(radius: 26, backgroundImage: AssetImage(image)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    Text(price,
                        style: const TextStyle(
                            fontSize: 14, color: Colors.blue)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star,
                            size: 18, color: Colors.amber),
                        const SizedBox(width: 4),
                        Text(rating,
                            style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: const LinearGradient(
                    colors: [Colors.orange, Colors.deepOrange],
                  ),
                ),
                child: Text(
                  tag,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.remove_red_eye),
                  label: const Text("View Profile"),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.calendar_today),
                  label: const Text("Book Now"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
