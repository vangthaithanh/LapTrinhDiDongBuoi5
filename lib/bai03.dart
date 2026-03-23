import 'package:flutter/material.dart';

class bai3 extends StatefulWidget {
  const bai3({super.key});

  @override
  State<bai3> createState() => _Bai3State();
}

class _Bai3State extends State<bai3> {
  final List<Map<String, dynamic>> vouchers = [
    {'title': 'CGV', 'desc': 'Đồng giá 79K khi mua vé CGV', 'date': 'HSD: 28/02/2025',
      'brand': 'CGV', 'action': 'Dùng ngay', 'favorite': false, 'tag': '', 'tagColor': const Color(0xFF999999),
      'icon': Icons.local_movies_outlined, 'iconColor': const Color(0xFFE53935),},
    {'title': 'Giảm 100K', 'desc': 'Cho đơn từ 0đ', 'date': 'HSD: 28/02/2025',
      'brand': 'Mua Sim\nchính chủ', 'action': 'Dùng ngay', 'favorite': true, 'tag': '', 'tagColor': const Color(0xFF999999),
      'icon': Icons.sim_card_outlined, 'iconColor': const Color(0xFFE91E63),
    },
    {
      'title': 'Tặng 100k', 'desc': 'Khi mở thẻ VIB Online Plus 2in1 (*)', 'date': 'HSD: 31/03/2025',
      'brand': 'Ngân hàng\nQuốc Tế VIB', 'action': 'Dùng ngay', 'favorite': false, 'tag': 'Quà hiện vật',
      'tagColor': const Color(0xFF777777), 'icon': Icons.account_balance_outlined, 'iconColor': const Color(0xFF1E88E5),
    },
    {'title': 'Hoà 15K', 'desc': 'Cho hóa đơn từ 3.000.000đ', 'date': 'Hết hạn sau 5 ngày',
      'brand': 'Thanh toán\nBảo hiểm', 'action': 'Dùng ngay', 'favorite': false, 'tag': '',
      'tagColor': const Color(0xFF999999), 'icon': Icons.umbrella_outlined, 'iconColor': const Color(0xFF29B6F6),
    },
    {
      'title': 'Giảm 10K', 'desc': 'Cho đơn từ 100K', 'date': '',
      'brand': 'Phí không\ndừng', 'action': 'Thu thập', 'favorite': false, 'tag': 'KM đã tặng',
      'tagColor': const Color(0xFF888888), 'icon': Icons.card_giftcard_outlined, 'iconColor': const Color(0xFFFF9800),
    },
  ];

  final List<String> filters = ['Sắp xếp', 'Dịch vụ', 'Gần tôi', 'Yêu thích',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildFilterBar(),
            _buildTopBanner(),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                itemCount: vouchers.length,
                itemBuilder: (context, index) {
                  final item = vouchers[index];
                  return _buildVoucherCard(
                    title: item['title'],
                    desc: item['desc'],
                    date: item['date'],
                    brand: item['brand'],
                    action: item['action'],
                    favorite: item['favorite'],
                    tag: item['tag'],
                    tagColor: item['tagColor'],
                    icon: item['icon'],
                    iconColor: item['iconColor'],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 58,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFCE4EC), Color(0xFFF9DCE7)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Row(
        children: [
          _buildCircleIcon(Icons.arrow_back_ios_new, 18),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              'Quà của Tôi (7)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF333333),),
            ),
          ),
          _buildCircleIcon(Icons.headset_mic_outlined, 18),
          const SizedBox(width: 6),
          _buildCircleIcon(Icons.close, 18),
        ],
      ),
    );
  }

  Widget _buildFilterBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(color: const Color(0xFFF7F7F7), borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE4E4E4)),),
              child: const Icon(Icons.filter_alt_outlined, size: 18, color: Color(0xFF666666),),
            ),
            const SizedBox(width: 8),
            ...filters.map((item) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9,),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F7F7),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: const Color(0xFFE4E4E4)),
                  ),
                  child: Row(
                    children: [
                      Text(
                        item,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF555555),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (item == 'Sắp xếp' || item == 'Dịch vụ') ...[
                        const SizedBox(width: 4),
                        const Icon(Icons.keyboard_arrow_down, size: 18, color: Color(0xFF777777),),
                      ],
                    ],
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBanner() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF8ED),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFF1D39D)),
              ),
              child: Row(
                children: [
                  Container(width: 30, height: 30,
                    decoration: const BoxDecoration(color: Color(0xFFFFC547), shape: BoxShape.circle,),
                    child: const Center(
                      child: Text(
                        'm', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800,),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Đang có',
                          style: TextStyle(fontSize: 12, color: Color(0xFF7A6A46),),
                        ),
                        Text('1.955 Xu',
                          style: TextStyle(fontSize: 22, height: 1, fontWeight: FontWeight.w800, color: Color(0xFF5A4A23),),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Color(0xFFC29A45),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF2E6BE6),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                children: [
                  Text('', style: TextStyle(fontSize: 22)),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Bỏ túi ngay\n4 thẻ quà',
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.2,
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Icon(Icons.chevron_right, color: Colors.white),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVoucherCard({
    required String title,
    required String desc,
    required String date,
    required String brand,
    required String action,
    required bool favorite,
    required String tag,
    required Color tagColor,
    required IconData icon,
    required Color iconColor,
  }) {
    final bool outlinedButton = action == 'Thu thập';

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: const Color(0xFFF8F8F8),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFF0F0F0)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (tag.isNotEmpty) ...[
                  Text(tag, textAlign: TextAlign.center,
                    style: TextStyle( fontSize: 11, color: tagColor, fontWeight: FontWeight.w600,),
                  ),
                  const SizedBox(height: 6),
                ],
                Icon(icon, color: iconColor, size: 28,),
                const SizedBox(height: 8),
                Text(brand, textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12, height: 1.15, fontWeight: FontWeight.w700, color: Color(0xFF3D3D3D),),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: SizedBox(
              height: 96,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(title,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF3A3A3A),),
                        ),
                      ),
                      Icon(
                        favorite
                            ? Icons.favorite
                            : Icons.favorite_border_outlined,
                        color: favorite
                            ? const Color(0xFFE91E63)
                            : const Color(0xFF666666),
                        size: 20,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    desc,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 14, color: Color(0xFF666666), fontWeight: FontWeight.w500,),
                  ),
                  const SizedBox(height: 4),
                  if (date.isNotEmpty)
                    Text(
                      date,
                      style: TextStyle(
                        fontSize: 12,
                        color: date.contains('Hết hạn')
                            ? const Color(0xFFD48A3A)
                            : const Color(0xFF8A8A8A),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  const Spacer(),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: outlinedButton
                        ? Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF7FB),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFE58CC0),),
                      ),
                      child: const Text(
                        'Thu thập',
                        style: TextStyle(
                          color: Color(0xFFD9489A),
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    )
                        : const Text(
                      'Dùng ngay',
                      style: TextStyle(
                        color: Color(0xFFD9489A),
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCircleIcon(IconData icon, double size) {
    return Container(
      width: 32,
      height: 32,
      decoration: const BoxDecoration(color: Color(0xFFF9EEF2), shape: BoxShape.circle,),
      child: Icon(icon, size: size, color: const Color(0xFF555555),),
    );
  }
}