import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UI Components Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: UIComponentsListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
class UIComponentsListScreen extends StatelessWidget {
  UIComponentsListScreen({super.key});

  final List<Map<String, dynamic>> components = [
    {'title': 'Text', 'subtitle': 'Displays text', 'screen': () => const TextDetailScreen()},
    {'title': 'Image', 'subtitle': 'Displays an image', 'screen': () => const ImageDetailScreen()},
    {'title': 'TextField', 'subtitle': 'Input field for text', 'screen': () => const TextFieldDetailScreen()},
    {'title': 'PasswordField', 'subtitle': 'Input field for passwords', 'screen': () => const PasswordFieldDetailScreen()},
    {'title': 'Button', 'subtitle': 'Clickable button', 'screen': () => const ButtonDetailScreen()},
    {'title': 'Checkbox', 'subtitle': 'Toggle selection', 'screen': () => const CheckboxDetailScreen()},
    {'title': 'Radio', 'subtitle': 'Single choice selection', 'screen': () => const RadioDetailScreen()},
    {'title': 'Switch', 'subtitle': 'On/Off toggle', 'screen': () => const SwitchDetailScreen()},
    {'title': 'Slider', 'subtitle': 'Select value from range', 'screen': () => const SliderDetailScreen()},
    {'title': 'Row', 'subtitle': 'Arranges elements horizontally', 'screen': () => const RowDetailScreen()},
    {'title': 'Column', 'subtitle': 'Arranges elements vertically', 'screen': () => const ColumnDetailScreen()},
    {'title': 'Stack', 'subtitle': 'Overlays elements', 'screen': () => const StackDetailScreen()},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UI Components List'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: components.length,
        itemBuilder: (context, index) {
          final comp = components[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            elevation: 4,
            child: ListTile(
              leading: const Icon(Icons.touch_app, color: Colors.blue),
              title: Text(comp['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              subtitle: Text(comp['subtitle']),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => comp['screen']()),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
class TextDetailScreen extends StatelessWidget {
  const TextDetailScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Text Detail')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: RichText(
            textAlign: TextAlign.center,
            text: const TextSpan(
              style: TextStyle(fontSize: 28, color: Colors.black, height: 1.8),
              children: [
                TextSpan(text: 'The quick '),
                TextSpan(
                  text: 'Brown',
                  style: TextStyle(
                    fontSize: 44,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFD2691E), // Nâu cam giống slide
                  ),
                ),
                TextSpan(text: '\nfox jumps '),
                TextSpan(
                  text: 'over',
                  style: TextStyle(fontWeight: FontWeight.w900),
                ),
                TextSpan(text: '\n'),
                TextSpan(text: 'the ', style: TextStyle(fontStyle: FontStyle.italic)),
                TextSpan(
                  text: 'lazy',
                  style: TextStyle(
                    fontStyle: FontStyle.italic,
                    decoration: TextDecoration.underline,
                    decorationThickness: 2,
                  ),
                ),
                TextSpan(text: ' dog.', style: TextStyle(decoration: TextDecoration.lineThrough))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class ImageDetailScreen extends StatelessWidget {
  const ImageDetailScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Images')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/logo.UTH.png',
                height: 200,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 30),
              Image.asset(
                'assets/images/campus_uth.jpg',
                height: 300,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 20),
              const Text('In app', style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic)),
            ],
          ),
        ),
      ),
    );
  }
}
class TextFieldDetailScreen extends StatefulWidget {
  const TextFieldDetailScreen({super.key});
  @override
  State<TextFieldDetailScreen> createState() => _TextFieldDetailScreenState();
}

class _TextFieldDetailScreenState extends State<TextFieldDetailScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TextField')),
      body: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Thông tin nhập',
                hintText: 'Tự động cập nhật dữ liệu theo textfield',
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Đồng ý: ${_controller.text.isEmpty ? "trống" : _controller.text}')),
                );
              },
              child: const Text('Đồng ý', style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }
}

class PasswordFieldDetailScreen extends StatefulWidget {
  const PasswordFieldDetailScreen({super.key});
  @override
  State<PasswordFieldDetailScreen> createState() => _PasswordFieldDetailScreenState();
}

class _PasswordFieldDetailScreenState extends State<PasswordFieldDetailScreen> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PasswordField')),
      body: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              obscureText: _obscureText,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                labelText: 'Password',
                hintText: 'Nhập mật khẩu',
                suffixIcon: IconButton(
                  icon: Icon(_obscureText ? Icons.visibility_off : Icons.visibility),
                  onPressed: () => setState(() => _obscureText = !_obscureText),
                ),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Đăng nhập thành công!')),
                );
              },
              child: const Text('Đồng ý', style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }
}

class ButtonDetailScreen extends StatelessWidget {
  const ButtonDetailScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Button')),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 25)),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Button pressed! 🎉')),
            );
          },
          child: const Text('I\'m ready!', style: TextStyle(fontSize: 28)),
        ),
      ),
    );
  }
}

class CheckboxDetailScreen extends StatefulWidget {
  const CheckboxDetailScreen({super.key});
  @override
  State<CheckboxDetailScreen> createState() => _CheckboxDetailScreenState();
}

class _CheckboxDetailScreenState extends State<CheckboxDetailScreen> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkbox')),
      body: Center(
        child: CheckboxListTile(
          title: const Text('I agree to the terms and conditions', style: TextStyle(fontSize: 18)),
          value: isChecked,
          onChanged: (value) => setState(() => isChecked = value ?? false),
          controlAffinity: ListTileControlAffinity.leading,
        ),
      ),
    );
  }
}
class RadioDetailScreen extends StatefulWidget {
  const RadioDetailScreen({super.key});
  @override
  State<RadioDetailScreen> createState() => _RadioDetailScreenState();
}

class _RadioDetailScreenState extends State<RadioDetailScreen> {
  String? selected = 'Option 1';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Radio')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            RadioListTile<String>(
              title: const Text('Option 1'),
              value: 'Option 1',
              groupValue: selected,
              onChanged: (value) => setState(() => selected = value),
            ),
            RadioListTile<String>(
              title: const Text('Option 2'),
              value: 'Option 2',
              groupValue: selected,
              onChanged: (value) => setState(() => selected = value),
            ),
            RadioListTile<String>(
              title: const Text('Option 3'),
              value: 'Option 3',
              groupValue: selected,
              onChanged: (value) => setState(() => selected = value),
            ),
          ],
        ),
      ),
    );
  }
}
class SwitchDetailScreen extends StatefulWidget {
  const SwitchDetailScreen({super.key});
  @override
  State<SwitchDetailScreen> createState() => _SwitchDetailScreenState();
}

class _SwitchDetailScreenState extends State<SwitchDetailScreen> {
  bool isOn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Switch')),
      body: Center(
        child: SwitchListTile(
          title: const Text('Enable notifications', style: TextStyle(fontSize: 18)),
          value: isOn,
          onChanged: (value) => setState(() => isOn = value),
        ),
      ),
    );
  }
}

class SliderDetailScreen extends StatefulWidget {
  const SliderDetailScreen({super.key});
  @override
  State<SliderDetailScreen> createState() => _SliderDetailScreenState();
}

class _SliderDetailScreenState extends State<SliderDetailScreen> {
  double value = 50;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Slider')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Value: ${value.round()}', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 40),
              Slider(
                value: value,
                min: 0,
                max: 100,
                divisions: 100,
                label: value.round().toString(),
                onChanged: (v) => setState(() => value = v),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RowDetailScreen extends StatelessWidget {
  const RowDetailScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Row Layout')),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(color: Colors.lightBlue[100], width: 70, height: 70),
            Container(color: Colors.blue, width: 70, height: 70),
            Container(color: Colors.lightBlue[100], width: 70, height: 70),
            Container(color: Colors.blue, width: 70, height: 70),
            Container(color: Colors.lightBlue[100], width: 70, height: 70),
          ],
        ),
      ),
    );
  }
}

class ColumnDetailScreen extends StatelessWidget {
  const ColumnDetailScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Column Layout')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(color: Colors.lightBlue[100], width: 100, height: 80),
            Container(color: Colors.blue, width: 100, height: 80),
            Container(color: Colors.lightBlue[100], width: 100, height: 80),
            Container(color: Colors.blue, width: 100, height: 80),
          ],
        ),
      ),
    );
  }
}

class StackDetailScreen extends StatelessWidget {
  const StackDetailScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stack (Box)')),
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(color: Colors.red[200], width: 250, height: 250),
            Container(color: Colors.orange[300], width: 200, height: 200),
            Container(color: Colors.yellow[400], width: 150, height: 150),
            Container(color: Colors.green[400], width: 100, height: 100),
          ],
        ),
      ),
    );
  }
}