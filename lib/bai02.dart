import 'package:flutter/material.dart';

class bai2 extends StatefulWidget {
  const bai2({super.key});

  @override
  State<bai2> createState() => _MomoScreenState();
}

class _MomoScreenState extends State<bai2> {
  int currentIndex = 0;

  final List<Map<String, dynamic>> quickServices = [
    {'label': 'Chuyển tiền', 'icon': Icons.monetization_on_outlined, 'iconColor': const Color(0xFFE23D59), 'bgColor': const Color(0xFFFFEEF1),},
    {'label': 'Thanh toán\nhóa đơn', 'icon': Icons.receipt_long_outlined, 'iconColor': const Color(0xFF4CC0B1), 'bgColor': const Color(0xFFEAFBF8),},
    {'label': 'Nạp tiền điện\nthoại', 'icon': Icons.phone_android_outlined, 'iconColor': const Color(0xFF54B4F4), 'bgColor': const Color(0xFFEAF5FF),},
    {'label': 'Mua mã thẻ di\nđộng', 'icon': Icons.credit_card_outlined, 'iconColor': const Color(0xFFF28A45), 'bgColor': const Color(0xFFFFF2EA),},
    {'label': 'Heo Đất MoMo', 'icon': Icons.savings_outlined, 'iconColor': const Color(0xFFF07A2A), 'bgColor': const Color(0xFFFFF3E6),},
    {'label': 'Đi bộ cùng\nMoMo', 'icon': Icons.directions_walk_outlined, 'iconColor': const Color(0xFF4CBF41), 'bgColor': const Color(0xFFF0FBEF),},
    {'label': 'Thanh toán\nnước', 'icon': Icons.water_drop_outlined, 'iconColor': const Color(0xFF4AA8E9), 'bgColor': const Color(0xFFEFF8FF),},
    {'label': 'Quản lý chi\ntiêu', 'icon': Icons.account_balance_wallet_outlined, 'iconColor': const Color(0xFF57C7C5), 'bgColor': const Color(0xFFECFCFB),},
    {'label': 'Quỹ nhóm', 'icon': Icons.groups_2_outlined, 'iconColor': const Color(0xFFD85CA3), 'bgColor': const Color(0xFFFDEFFA),},
    {'label': 'Chứng Khoán', 'icon': Icons.stacked_line_chart_outlined, 'iconColor': const Color(0xFF4EA8DB), 'bgColor': const Color(0xFFEFF8FE),},
    {'label': 'Vietlott SMS', 'icon': Icons.sms_outlined, 'iconColor': const Color(0xFFEA5455), 'bgColor': const Color(0xFFFFF0F0),},
    {'label': 'Xem thêm\ndịch vụ', 'icon': Icons.apps_outlined, 'iconColor': const Color(0xFFB3B3B3), 'bgColor': const Color(0xFFF3F3F3),},
  ];

  final List<Map<String, dynamic>> suggestions = [
    {'label': 'Vay Nhanh','icon': Icons.handshake_outlined, 'iconColor': const Color(0xFFE2A243), 'bgColor': const Color(0xFFFFF6EA),},
    {'label': 'Mua vé xem ...', 'icon': Icons.movie_filter_outlined, 'iconColor': const Color(0xFFD79738), 'bgColor': const Color(0xFFFFF4E5),},
    {'label': 'Túi Thần Tài', 'icon': Icons.account_balance_outlined, 'iconColor': const Color(0xFFF08A2A), 'bgColor': const Color(0xFFFFF2E8),},
    {'label': 'Ví Trả Sau', 'icon': Icons.wallet_giftcard_outlined, 'iconColor': const Color(0xFFE56BB5), 'bgColor': const Color(0xFFFFF0FA)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(8, 8, 8, 2),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20),
                  ),
                  child: GridView.builder(
                    itemCount: quickServices.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 8,
                      childAspectRatio: 0.9,
                    ),
                    itemBuilder: (context, index) {
                      final item = quickServices[index];
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(color: item['bgColor'], borderRadius: BorderRadius.circular(16),),
                            child: Icon(item['icon'], color: item['iconColor'], size: 28,),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item['label'],
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF5B5B5B),
                              height: 1.25,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 12),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Sự kiện đang diễn ra',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF1B1B1B),),
                ),
              ),

              const SizedBox(height: 12),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset('anh/panner.jpg', width: double.infinity, height: 90, fit: BoxFit.cover,),
                ),
              ),

              const SizedBox(height: 18),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'MoMo đề xuất',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF1B1B1B),),
                ),
              ),

              const SizedBox(height: 12),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Row(
                  children: suggestions.map((item) {
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Column(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(color: item['bgColor'], borderRadius: BorderRadius.circular(16),),
                              child: Icon(item['icon'], color: item['iconColor'], size: 28,),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item['label'],
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 12, color: Color(0xFF6A6A6A), fontWeight: FontWeight.w500,),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 18),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset('anh/fortune_banner.png', width: double.infinity, height: 66, fit: BoxFit.cover,),
                ),
              ),

              const SizedBox(height: 18),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Có thể bạn quan tâm',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF1B1B1B),),
                ),
              ),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        elevation: 8,
        color: Colors.white,
        shape: const CircularNotchedRectangle(),
        notchMargin: 6,
        child: SizedBox(
          height: 72,
          child: Row(
            children: [
              _buildBottomItem(icon: Icons.home_filled, label: 'MoMo', index: 0,),
              _buildBottomItem(icon: Icons.local_offer_outlined, label: 'Ưu đãi', index: 1),
              Expanded(
                child: InkWell(
                  onTap: () {
                    setState(() {
                      currentIndex = 2;
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(top: 28),
                    child: Text(
                      'Quét mọi QR',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: currentIndex == 2
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: currentIndex == 2
                            ? const Color(0xFFD81B7D)
                            : const Color(0xFF9A9A9A),
                      ),
                    ),
                  ),
                ),
              ),
              _buildBottomItem(icon: Icons.history, label: 'Lịch sử GD', index: 3,),
              _buildBottomItem(icon: Icons.person_outline, label: 'Tôi', index: 4,
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Transform.translate(
        offset: const Offset(0, 10),
        child: Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 6),
            color: const Color(0xFFE91E8A),
            boxShadow: const [
              BoxShadow(color: Color(0x26000000), blurRadius: 12, offset: Offset(0, 4),),
            ],
          ),
          child: const Icon(Icons.qr_code_scanner_rounded, color: Colors.white, size: 30,),
        ),
      ),
    );
  }

  Widget _buildBottomItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final bool selected = currentIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            currentIndex = index;
          });
        },
        child: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 24,
                color: selected
                    ? const Color(0xFFD81B7D)
                    : const Color(0xFFA9A9A9),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: selected
                      ? const Color(0xFFD81B7D)
                      : const Color(0xFF9A9A9A),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}