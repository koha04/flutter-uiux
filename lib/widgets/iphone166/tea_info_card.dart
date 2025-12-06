import 'package:flutter/material.dart';
import 'gradient_badge.dart';
import 'star_rating.dart';
import 'gradient_button.dart';

class TeaInfoCard extends StatelessWidget {
  const TeaInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 40,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(32, 36, 32, 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Trà xanh pha loãng',
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                GradientBadge(text: 'Trà'),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 34),
            child: Text(
              'Trà xanh pha loãng là một loại đồ uống có hương vị nhẹ nhàng và thuần tự nhiên, được pha từ lá trà xanh với lượng nước nhiều hơn bình thường, giúp giảm vị chát và đắng đặc trưng của trà. Nhờ vậy, trà dễ uống hơn, phù hợp để dùng hằng ngày mà không gây cảm giác khó chịu hay kích thích dạ dày.',
              style: TextStyle(
                fontFamily: 'Roboto',
                fontSize: 14,
                color: Color(0xFF9A9A9A),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 42),
            child: StarRating(rating: 4.0),
          ),
          const SizedBox(height: 24),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 38),
            child: Text(
              '🍃  Cách nấu trà xanh tươi (lá trà xanh tươi)\n'
              'Nguyên liệu\n'
              '1 nắm lá trà xanh tươi (khoảng 20–30g)\n'
              '1–1.5 lít nước lọc\n'
              '1 ít muối (tùy chọn)\n'
              '1–2 lát gừng (tùy chọn)\n'
              'Các bước\n'
              'Rửa sạch lá trà xanh\n'
              'Rửa nhiều lần, vò nhẹ để loại bụi.\n'
              'Nếu thích có thể bỏ 1 nhúm muối vào nước rửa cuối.\n'
              'Chần lá trà\n'
              'Đun sôi nước, cho lá trà vào trụng 3–5 giây rồi vớt ra.\n'
              'Mục đích: loại vị hăng, giúp nước trà xanh và trong hơn.\n'
              'Nấu trà\n'
              'Đun sôi 1–1.5 lít nước.\n'
              'Khi nước vừa sôi, cho lá trà vào.\n'
              'Tiếp tục đun nhỏ lửa 3–5 phút.\n'
              'Tắt bếp, ủ thêm 10 phút để trà ra hết vị.\n'
              'Lọc và thưởng thức\n'
              'Lọc lấy nước.\n'
              'Có thể uống nóng hoặc cho đá.\n'
              'Thêm chút đường nếu muốn.',
              style: TextStyle(
                fontFamily: 'Roboto',
                fontSize: 14,
                color: Color(0xFF9A9A9A),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 21),
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFFA471F6).withOpacity(0.5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Center(
                child: Text(
                  'Giá : 10.000 VND',
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 24,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.fromLTRB(21, 0, 21, 24),
            child: GradientButton(onPressed: () {}, text: 'Thanh Toán'),
          ),
        ],
      ),
    );
  }
}
