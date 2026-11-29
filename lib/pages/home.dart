import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}
class NumberInputField extends StatelessWidget{
  final String label;
  final String hintText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final bool allowDecimal;
  final Widget? suffixIcon;

  const NumberInputField({
    super.key,
    required this.label,
    this.hintText = '0',
    this.controller,
    this.onChanged,
    this.allowDecimal = false,
    this.suffixIcon,
  });

  @override Widget build(BuildContext context) {
    // TODO: implement build
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 20,),
          TextField(
            controller: controller,
            onChanged: onChanged,
            autocorrect: false,
            enableSuggestions: false,
            keyboardType: TextInputType.numberWithOptions(decimal: allowDecimal),
            inputFormatters: <TextInputFormatter>[
              allowDecimal
              ? FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))
              : FilteringTextInputFormatter.digitsOnly,
            ],
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              hintText: hintText,
              suffixIcon: suffixIcon,
              suffixIconColor: Colors.blue,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: const Color.fromARGB(255, 117, 117, 117)),
                borderRadius: BorderRadius.circular(12),
            ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.blue)
              ),
              
           ),
          )
        ],
      ),
    );
  }

}
class _HomePageState extends State<HomePage> {
  final TextEditingController _billController = TextEditingController();
  final TextEditingController _friendsController = TextEditingController();
  double? splitAmt;

  void calculation () {
    double bill = double.tryParse(_billController.text) ?? 0.0;
    int friends = int.tryParse(_friendsController.text) ?? 1;

    splitAmt = friends > 0 ?  bill/friends : 0.0;
  }
  @override 
  void dispose() {
    _billController.dispose();
    _friendsController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 77, 76, 76),
        centerTitle: true,
        title: Text('Split-Bill Calculator',
                 style: const TextStyle(
                   color: Colors.white,
                   fontWeight: FontWeight.w600,
                   fontSize: 30,),
                  ),
                  
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(20),
          child: Divider(height: 1.0, color: const Color.fromARGB(255, 104, 103, 103),)
          ),
        ),
      
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            NumberInputField(
              label: 'Enter bill/amount',
              hintText: '0.0',
              controller: _billController,
              allowDecimal: true,
              suffixIcon: Icon(Icons.currency_rupee),
            ),
            SizedBox(height: 20,),
            NumberInputField(
              label: 'Number of friends ',
              hintText: '0',
              controller: _friendsController,
              allowDecimal: false,
            ),
            SizedBox(height: 20,),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                elevation: 6,
                shadowColor: const Color.fromARGB(255, 114, 113, 113),
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
                padding: EdgeInsets.all(20)
              ),
              onPressed: () {
                setState(() {
                  calculation();
                });
              },
              child: Text('Calculate',
              style: TextStyle(
                fontSize: 20
              ),),
            ),
            if(splitAmt != null) ...[
            SizedBox(height: 20,),
            Text('Per person: ₹${splitAmt!.toStringAsFixed(2)}',
            style: TextStyle(
              color: Colors.blue,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),),
            ],
          ],
        ),
      ),
      
    );
  }
}