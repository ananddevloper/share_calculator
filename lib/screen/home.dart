import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  var nameController1 = TextEditingController();
  var buyController1 = TextEditingController();
  var qtyController1 = TextEditingController();
  var mktprController1 = TextEditingController();

  var nameController2 = TextEditingController();
  var buyController2 = TextEditingController();
  var qtyController2 = TextEditingController();
  var mktprController2 = TextEditingController();

  var nameController3 = TextEditingController();
  var buyController3 = TextEditingController();
  var qtyController3 = TextEditingController();
  var mktprController3 = TextEditingController();

  var nameController4 = TextEditingController();
  var buyController4 = TextEditingController();
  var qtyController4 = TextEditingController();
  var mktprController4 = TextEditingController();

  var sharename1 = '';
  var sharename2 = '';
  var sharename3 = '';
  var sharename4 = '';

  var buyshare1 = '';
  var buyshare2 = '';
  var buyshare3 = '';
  var buyshare4 = '';

  var qtyshare1 = '';
  var qtyshare2 = '';
  var qtyshare3 = '';
  var qtyshare4 = '';

  var mktprshare1 = '';
  var mktprshare2 = '';
  var mktprshare3 = '';
  var mktprshare4 = '';

  var mktTotalvalue1 = 0.0;
  var mktTotalvalue2 = 0.0;
  var mktTotalvalue3 = 0.0;
  var mktTotalvalue4 = 0.0;

  var buyTotalPrice1 = 0.0;
  var buyTotalPrice2 = 0.0;
  var buyTotalPrice3 = 0.0;
  var buyTotalPrice4 = 0.0;

  var percentValue1 = 0.0;
  var percentValue2 = 0.0;
  var percentValue3 = 0.0;
  var percentValue4 = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Container(
          child: Center(
            child: Text(
              'SHARE MARKET CALCULATOR',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              getcardstock(
                nameController: nameController1,
                buyController: buyController1,
                qtyController: qtyController1,
                mktprController: mktprController1,
              ),
              SizedBox(height: 20),
              getcardstock(
                nameController: nameController2,
                buyController: buyController2,
                qtyController: qtyController2,
                mktprController: mktprController2,
              ),
              SizedBox(height: 20),
              getcardstock(
                nameController: nameController3,
                buyController: buyController3,
                qtyController: qtyController3,
                mktprController: mktprController3,
              ),
              SizedBox(height: 20),
              getcardstock(
                nameController: nameController4,
                buyController: buyController4,
                qtyController: qtyController4,
                mktprController: mktprController4,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  _calculateShare();
                },
                child: Text('Reports'),
              ),

              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Card(
                  child: Column(
                    children: [
                      getsharedetailsl(
                        sharename: sharename1,
                        shareMktPrice: mktTotalvalue1,
                        sharequantity: qtyshare1,
                        shareBuyPrice: buyTotalPrice1,
                        percentageChanged: percentValue1.toStringAsFixed(2),
                      ),

                      Divider(),
                      getsharedetailsl(
                        sharename: sharename2,
                        shareMktPrice: mktTotalvalue2,
                        sharequantity: qtyshare2,
                        shareBuyPrice: buyTotalPrice2,
                        percentageChanged: percentValue2.toStringAsFixed(2),
                      ),
                      Divider(),
                      getsharedetailsl(
                        sharename: sharename3,
                        shareMktPrice: mktTotalvalue3,
                        sharequantity: qtyshare3,
                        shareBuyPrice: buyTotalPrice3,
                        percentageChanged: percentValue3.toStringAsFixed(2),
                      ),
                      Divider(),
                      getsharedetailsl(
                        sharename: sharename4,
                        shareMktPrice: mktTotalvalue4,
                        sharequantity: qtyshare4,
                        shareBuyPrice: buyTotalPrice4,
                        percentageChanged: percentValue4.toStringAsFixed(2),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _calculateShare1() {
    sharename1 = nameController1.text;
    buyshare1 = buyController1.text;
    qtyshare1 = '${qtyController1.text} shares';
    mktprshare1 = mktprController1.text;

    double iMktPrice1 = double.parse(
      mktprshare1,
    ); // Yeha pe value ko iteger me convert kiye hai
    double iQty1 = double.parse(
      qtyController1.text,
    ); // Yeha pe value ko integer me convert kiye hai
    double iBuyPrice1 = double.parse(
      buyshare1,
    ); //Yeha pe value ko integer me convert kiye hai

    mktTotalvalue1 = iMktPrice1 * iQty1;
    buyTotalPrice1 = iQty1 * iBuyPrice1;
    percentValue1 = ((mktTotalvalue1 / buyTotalPrice1) * 100) - 100;
  }

  void _calculateShare2() {
    sharename2 = nameController2.text;
    buyshare2 = buyController2.text;
    qtyshare2 = "${qtyController2.text} shares";
    mktprshare2 = mktprController2.text;

  double iMktPrice2 = double.parse(mktprshare2);
    double iQty2 = double.parse(qtyController2.text);
    double iBuyPrice2 = double.parse(buyshare2);

    mktTotalvalue2 = iMktPrice2 * iQty2;
    buyTotalPrice2 = iQty2 * iBuyPrice2;
    percentValue2 = ((mktTotalvalue2 / buyTotalPrice2) * 100) - 100;
  }

  void _calculateShare3() {
    sharename3 = nameController3.text;
    buyshare3 = buyController3.text;
    qtyshare3 = "${qtyController3.text} shares";
    mktprshare3 = mktprController3.text;

    double iMktPrice3 = double.parse(mktprshare3);
    double iQty3 = double.parse(qtyController3.text);
    double iBuyPrice3 = double.parse(buyshare3);

    mktTotalvalue3 = iMktPrice3 * iQty3;
    buyTotalPrice3 = iQty3 * iBuyPrice3;
    percentValue3 = ((mktTotalvalue3 / buyTotalPrice3) * 100) - 100;
  }

  void _calculateShare4() {
    sharename4 = nameController4.text;
    buyshare4 = buyController4.text;
    qtyshare4 = "${qtyController4.text} shares";
    mktprshare4 = mktprController4.text;

    double iMktPrice4 = double.parse(mktprshare4);
    double iQty4 = double.parse(qtyController4.text);
    double iBuyprice4 = double.parse(buyshare4);

    mktTotalvalue4 = iMktPrice4 * iQty4;
    buyTotalPrice4 = iQty4 * iBuyprice4;
    percentValue4 = ((mktTotalvalue4 / buyTotalPrice4) * 100) - 100;
  }

  void _calculateShare() {
    _calculateShare1();
    _calculateShare2();
    _calculateShare3();
    _calculateShare4();

    setState(() {});
  }

  Container getsharedetailsl({
    required String sharename,
    required double shareMktPrice,
    required String sharequantity,
    required double shareBuyPrice,
    required String percentageChanged,
  }) {
    return Container(
      padding: EdgeInsets.all(18),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: Text(sharename,style: TextStyle(fontSize: 22),)),
              Text('$shareBuyPrice',style: TextStyle(fontSize: 22),),
            ],
          ),
          SizedBox(height: 5),
          Row(
            spacing: 5,
            children: [
              Expanded(child: Text('$sharequantity',style: TextStyle(fontSize: 16),)),
              Text(shareMktPrice.toStringAsFixed(2),style: TextStyle(fontSize: 16),),
              Text(
                '(${(shareMktPrice > shareBuyPrice) ? '+' : '-'} $percentageChanged% )',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: (shareMktPrice > shareBuyPrice)
                      ? Colors.green
                      : Colors.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Card getcardstock({
    required TextEditingController nameController,
    required TextEditingController buyController,
    required TextEditingController qtyController,
    required TextEditingController mktprController,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          spacing: 10,
          children: [
            Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: "Share Name",
                    border: const OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  spacing: 10,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: buyController,
                        keyboardType: TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: "Buy price",
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextField(
                        controller: qtyController,
                        keyboardType: TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: "Qty",
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextField(
                        controller: mktprController,
                        keyboardType: TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: 'Mkt price',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
