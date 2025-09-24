import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shoopingapp/checkout/payment_succespage.dart';

// Payment status provider
final paymentStatusProvider = StateProvider<String>((ref) => "pending");

class PaymentPage extends ConsumerWidget {
  final double totalAmount;

  const PaymentPage({super.key, required this.totalAmount});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String paymentStatus = ref.watch(paymentStatusProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Order Summary",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("Total Amount: ₹$totalAmount", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 24),
            const Text(
              "Select Payment Method",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const PaymentOptionCard(
              title: "Credit/Debit Card",
              icon: Icons.credit_card,
            ),
            const PaymentOptionCard(
              title: "UPI",
              icon: Icons.account_balance_wallet,
            ),
            const PaymentOptionCard(
              title: "Cash on Delivery (COD)",
              icon: Icons.money,
            ),
            const Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: paymentStatus == "pending"
                    ? () {
                        // Mock payment success
                        ref.read(paymentStatusProvider.notifier).state =
                            "success";

                        // Navigate to success page
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PaymentSuccessPage(),
                          ),
                        );
                      }
                    : null,
                child: const Text("Pay Now"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PaymentOptionCard extends StatelessWidget {
  final String title;
  final IconData icon;

  const PaymentOptionCard({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        trailing: Radio(
          value: title,
          groupValue:
              null, // You can manage selected payment method using Riverpod
          onChanged: (val) {},
        ),
      ),
    );
  }
}
