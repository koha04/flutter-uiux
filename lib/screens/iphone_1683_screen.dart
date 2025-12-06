import 'package:flutter/material.dart';
import '../widgets/iphone1683/product_card.dart';
import '../widgets/iphone1683/payment_method_item.dart';

class Iphone1683 extends StatefulWidget {
  const Iphone1683({super.key});

  @override
  State<Iphone1683> createState() => _Iphone1683State();
}

class _Iphone1683State extends State<Iphone1683> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  int _quantity = 1;
  String _selectedPaymentMethod = 'credit-card';
  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();
  final _voucherController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    _voucherController.dispose();
    super.dispose();
  }

  void _incrementQuantity() {
    setState(() {
      _quantity++;
    });
  }

  void _decrementQuantity() {
    if (_quantity > 1) {
      setState(() {
        _quantity--;
      });
    }
  }

  Widget _buildAnimatedWidget(Widget child, int index) {
    final delay = index * 200;
    return FadeTransition(
      opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: Interval(
            delay / 1500,
            (delay + 500) / 1500,
            curve: Curves.easeOut,
          ),
        ),
      ),
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, -0.3),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Interval(
              delay / 1500,
              (delay + 500) / 1500,
              curve: Curves.easeOut,
            ),
          ),
        ),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 24),
                    _buildAnimatedWidget(
                      ProductCard(
                        quantity: _quantity,
                        onIncrement: _incrementQuantity,
                        onDecrement: _decrementQuantity,
                      ),
                      2,
                    ),
                    const SizedBox(height: 24),
                    _buildAnimatedWidget(_buildInputFields(), 3),
                    const SizedBox(height: 24),
                    _buildAnimatedWidget(_buildMapLocation(), 4),
                    const SizedBox(height: 24),
                    _buildAnimatedWidget(_buildPaymentMethods(), 5),
                    const SizedBox(height: 24),
                    _buildAnimatedWidget(_buildSummary(), 6),
                    const SizedBox(height: 24),
                    _buildAnimatedWidget(_buildPaymentButton(), 7),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return _buildAnimatedWidget(
      Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            IconButton(
              icon: Image.network(
                'https://c.animaapp.com/mitpox6tT1zHun/img/btn-back.svg',
                width: 30,
                height: 30,
              ),
              onPressed: () {},
            ),
            Expanded(
              child: ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [Color(0xFF7C5FFB), Color(0xFFC3B7F6)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ).createShader(bounds),
                child: const Text(
                  'Thanh Toán',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 46),
          ],
        ),
      ),
      0,
    );
  }

  Widget _buildInputFields() {
    return Column(
      children: [
        _buildTextField('Địa chỉ', _addressController),
        const SizedBox(height: 13),
        _buildTextField('Số điện thoại', _phoneController),
        const SizedBox(height: 13),
        _buildTextField('Voucher', _voucherController),
      ],
    );
  }

  Widget _buildTextField(String placeholder, TextEditingController controller) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFCED2DA)),
      ),
      child: TextField(
        controller: controller,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: Color(0xFF8391A1),
        ),
        decoration: InputDecoration(
          hintText: placeholder,
          hintStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Color(0xFF8391A1),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 19),
        ),
      ),
    );
  }

  Widget _buildMapLocation() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        'https://c.animaapp.com/mitpox6tT1zHun/img/image-5.png',
        width: double.infinity,
        height: 181,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _buildPaymentMethods() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Phương Thức Thanh Toán',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 16),
        PaymentMethodItem(
          id: 'credit-card',
          label: 'Thẻ Tín Dụng/Ghi Nợ',
          icon: 'https://c.animaapp.com/mitpox6tT1zHun/img/decrease-1.png',
          isSelected: _selectedPaymentMethod == 'credit-card',
          onChanged: (value) {
            setState(() {
              _selectedPaymentMethod = value!;
            });
          },
        ),
        const SizedBox(height: 16),
        PaymentMethodItem(
          id: 'e-wallet',
          label: 'Ví Điện Tử',
          icon: 'https://c.animaapp.com/mitpox6tT1zHun/img/decrease-1.png',
          isSelected: _selectedPaymentMethod == 'e-wallet',
          onChanged: (value) {
            setState(() {
              _selectedPaymentMethod = value!;
            });
          },
        ),
        const SizedBox(height: 16),
        PaymentMethodItem(
          id: 'cash-on-delivery',
          label: 'Thanh toán khi nhận hàng',
          icon: 'https://c.animaapp.com/mitpox6tT1zHun/img/scales.png',
          isSelected: _selectedPaymentMethod == 'cash-on-delivery',
          onChanged: (value) {
            setState(() {
              _selectedPaymentMethod = value!;
            });
          },
        ),
      ],
    );
  }

  Widget _buildSummary() {
    return Column(
      children: [
        _buildSummaryRow('Thuế', '0 VND'),
        const SizedBox(height: 16),
        _buildSummaryRow('Voucher áp dụng', '0 VND'),
        const SizedBox(height: 16),
        _buildSummaryRow('Thành tiền', '10.000 VND'),
      ],
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentButton() {
    return Container(
      height: 57,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xCCE6E1FD),
            Color(0xFF7C5FFB),
          ],
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Thanh Toán',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                Text(
                  '${_quantity * 10000} đ',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFD20004),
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
