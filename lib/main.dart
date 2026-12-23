
import 'package:flutter/material.dart';

void main() {
  runApp(const EverydayIndia());
}

class EverydayIndia extends StatefulWidget {
  const EverydayIndia({super.key});

  @override
  State<EverydayIndia> createState() => _EverydayIndiaState();
}

class _EverydayIndiaState extends State<EverydayIndia> {
  ThemeMode themeMode = ThemeMode.light;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Everyday India',
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF2457C5),
        brightness: Brightness.light,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: const Color(0xFF7DA5FF),
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      home: HomeScreen(
        isDark: themeMode == ThemeMode.dark,
        onThemeChanged: (value) {
          setState(() {
            themeMode = value ? ThemeMode.dark : ThemeMode.light;
          });
        },
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  const HomeScreen({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });

  final List<Map<String, dynamic>> tools = const [
    {'name': 'Smart Calculator', 'icon': Icons.calculate, 'color': Colors.blue},
    {'name': 'Daily Expenses', 'icon': Icons.account_balance_wallet, 'color': Colors.green},
    {'name': 'Bill Reminders', 'icon': Icons.notifications_active, 'color': Colors.orange},
    {'name': 'Shopping List', 'icon': Icons.shopping_cart, 'color': Colors.purple},
    {'name': 'Discount Calculator', 'icon': Icons.percent, 'color': Colors.red},
    {'name': 'Useful Information', 'icon': Icons.info, 'color': Colors.teal},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Everyday India 🇮🇳',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => onThemeChanged(!isDark),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('NAMASTE 🙏',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Text(
                  'Make Everyday Easier.',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                const Text('Your smart everyday companion.'),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text('Everyday Tools',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: tools.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 13,
              mainAxisSpacing: 13,
              childAspectRatio: 1.12,
            ),
            itemBuilder: (context, index) {
              final tool = tools[index];
              return Card(
                elevation: 1,
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ToolScreen(
                          name: tool['name'],
                        ),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(tool['icon'], size: 38, color: tool['color']),
                        const SizedBox(height: 12),
                        Text(
                          tool['name'],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 25),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Column(
              children: [
                Icon(Icons.campaign, size: 28),
                SizedBox(height: 6),
                Text('Advertisement space',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Text('Ads will be added after testing.'),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Center(
            child: Text('Everyday India • Version 1.0'),
          ),
        ],
      ),
    );
  }
}

class ToolScreen extends StatefulWidget {
  final String name;

  const ToolScreen({super.key, required this.name});

  @override
  State<ToolScreen> createState() => _ToolScreenState();
}

class _ToolScreenState extends State<ToolScreen> {
  final TextEditingController first = TextEditingController();
  final TextEditingController second = TextEditingController();
  final TextEditingController item = TextEditingController();

  final List<String> expenses = [];
  final List<String> shopping = [];
  final List<bool> checked = [];

  double result = 0;

  @override
  void dispose() {
    first.dispose();
    second.dispose();
    item.dispose();
    super.dispose();
  }

  Widget field(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  void addExpense() {
    if (item.text.trim().isEmpty || first.text.trim().isEmpty) return;
    setState(() {
      expenses.add('${item.text} - ₹${first.text}');
      item.clear();
      first.clear();
    });
  }

  void addShopping() {
    if (item.text.trim().isEmpty) return;
    setState(() {
      shopping.add(item.text.trim());
      checked.add(false);
      item.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final name = widget.name;

    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (name == 'Smart Calculator') ...[
            field('First number', first),
            field('Second number', second),
            Wrap(
              spacing: 10,
              children: [
                for (final op in ['+', '-', '×', '÷'])
                  ElevatedButton(
                    onPressed: () {
                      final a = double.tryParse(first.text) ?? 0;
                      final b = double.tryParse(second.text) ?? 0;
                      setState(() {
                        if (op == '+') result = a + b;
                        if (op == '-') result = a - b;
                        if (op == '×') result = a * b;
                        if (op == '÷') result = b == 0 ? 0 : a / b;
                      });
                    },
                    child: Text(op),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            Text('Result: $result',
                style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
          ] else if (name == 'Daily Expenses') ...[
            TextField(
              controller: item,
              decoration: const InputDecoration(
                labelText: 'Expense name',
                border: OutlineInputBorder(),
              ),
            ),
            field('Amount in ₹', first),
            ElevatedButton(
              onPressed: addExpense,
              child: const Text('Add Expense'),
            ),
            const SizedBox(height: 15),
            for (final expense in expenses)
              ListTile(
                leading: const Icon(Icons.receipt_long),
                title: Text(expense),
              ),
            Text('Total entries: ${expenses.length}'),
          ] else if (name == 'Shopping List') ...[
            TextField(
              controller: item,
              decoration: const InputDecoration(
                labelText: 'Enter shopping item',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: addShopping,
              child: const Text('Add Item'),
            ),
            const SizedBox(height: 12),
            for (int i = 0; i < shopping.length; i++)
              CheckboxListTile(
                value: checked[i],
                title: Text(shopping[i]),
                onChanged: (value) {
                  setState(() => checked[i] = value ?? false);
                },
              ),
          ] else if (name == 'Discount Calculator') ...[
            field('Original price ₹', first),
            field('Discount percentage', second),
            ElevatedButton(
              onPressed: () {
                final price = double.tryParse(first.text) ?? 0;
                final discount = double.tryParse(second.text) ?? 0;
                setState(() {
                  result = price - (price * discount / 100);
                });
              },
              child: const Text('Calculate'),
            ),
            const SizedBox(height: 20),
            Text('Final Price: ₹${result.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
          ] else if (name == 'Bill Reminders') ...[
            const Icon(Icons.notifications_active, size: 65),
            const SizedBox(height: 15),
            const Text(
              'Keep track of your important bills.',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const ListTile(
              leading: Icon(Icons.electric_bolt),
              title: Text('Electricity Bill'),
              subtitle: Text('Remember to note your due date.'),
            ),
            const ListTile(
              leading: Icon(Icons.phone_android),
              title: Text('Mobile Recharge'),
              subtitle: Text('Remember your recharge date.'),
            ),
            const ListTile(
              leading: Icon(Icons.water_drop),
              title: Text('Water Bill'),
              subtitle: Text('Remember your payment date.'),
            ),
            const Text('Automatic notifications will be added in a future update.'),
          ] else ...[
            const Icon(Icons.public, size: 65),
            const SizedBox(height: 15),
            const Text(
              'Useful India Information',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const ListTile(
              leading: Icon(Icons.language),
              title: Text('Government services'),
              subtitle: Text('Visit official government websites for verified information.'),
            ),
            const ListTile(
              leading: Icon(Icons.health_and_safety),
              title: Text('Emergency number'),
              subtitle: Text('112 – India emergency response number.'),
            ),
            const ListTile(
              leading: Icon(Icons.account_balance),
              title: Text('Digital India'),
              subtitle: Text('Explore official digital services.'),
            ),
            const Text('More verified information will be added in future updates.'),
          ],
        ],
      ),
    );
  }
}
