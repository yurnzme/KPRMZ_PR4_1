import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

const _blue1 = Color(0xFF1565C0);
const _blue2 = Color(0xFF0D47A1);
const _blue3 = Color(0xFF1976D2);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ПР №4 – КЗ Калькулятор',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _blue1),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tab;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _blue1,
        foregroundColor: Colors.white,
        title: const Text('ПР №4 – Розрахунок струмів КЗ'),
        bottom: TabBar(
          controller: _tab,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'Задача 1', icon: Icon(Icons.cable, size: 18)),
            Tab(text: 'Задача 2', icon: Icon(Icons.bolt, size: 18)),
            Tab(text: 'Задача 3', icon: Icon(Icons.electric_meter, size: 18)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tab,
        children: const [
          Task1Screen(),
          Task2Screen(),
          Task3Screen(),
        ],
      ),
    );
  }
}

Widget inputCard({
  required IconData icon,
  required Color color,
  required String label,
  required TextEditingController ctrl,
}) {
  return Card(
    elevation: 2,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextFormField(
              controller: ctrl,
              keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: label,
                border: const OutlineInputBorder(),
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
              ),
              validator: (v) {
                if (v == null || v.isEmpty) return 'Введіть значення';
                if (double.tryParse(v.replaceAll(',', '.')) == null) {
                  return 'Невірний формат';
                }
                return null;
              },
            ),
          ),
        ],
      ),
    ),
  );
}

Widget resultCard(Widget child) => Card(
  elevation: 3,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
    side: const BorderSide(color: _blue1, width: 1),
  ),
  child: Padding(
    padding: const EdgeInsets.all(16),
    child: child,
  ),
);

Widget sectionBar(Color color, String title) => Row(
  children: [
    Container(
      width: 4, height: 18,
      decoration:
      BoxDecoration(color: color, borderRadius: BorderRadius.circular(2)),
    ),
    const SizedBox(width: 8),
    Text(title,
        style: TextStyle(
            fontSize: 13, fontWeight: FontWeight.bold, color: color)),
  ],
);

Widget rowResult(String label, String value) => Padding(
  padding: const EdgeInsets.symmetric(vertical: 2),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Expanded(
          child: Text(label, style: const TextStyle(fontSize: 13))),
      Text(value,
          style: const TextStyle(
              fontSize: 13, fontWeight: FontWeight.w600)),
    ],
  ),
);

Widget rowBold(String label, String value, {Color color = _blue1}) => Padding(
  padding: const EdgeInsets.only(top: 4),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(label,
          style: TextStyle(
              fontSize: 14, fontWeight: FontWeight.bold, color: color)),
      Text(value,
          style: TextStyle(
              fontSize: 16, fontWeight: FontWeight.bold, color: color)),
    ],
  ),
);

Widget infoBox(String text) => Container(
  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
  decoration: BoxDecoration(
    color: _blue1.withOpacity(0.07),
    borderRadius: BorderRadius.circular(8),
    border: Border.all(color: _blue1.withOpacity(0.3)),
  ),
  child: Row(
    children: [
      const Icon(Icons.info_outline, color: _blue1, size: 20),
      const SizedBox(width: 10),
      Expanded(
        child: Text(text,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: _blue1)),
      ),
    ],
  ),
);

Row calcButtons({
  required VoidCallback onCalc,
  required VoidCallback onClear,
}) =>
    Row(
      children: [
        Expanded(
          flex: 2,
          child: ElevatedButton.icon(
            icon: const Icon(Icons.calculate),
            label:
            const Text('Розрахувати', style: TextStyle(fontSize: 16)),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              backgroundColor: _blue1,
              foregroundColor: Colors.white,
            ),
            onPressed: onCalc,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            icon: const Icon(Icons.clear),
            label: const Text('Очистити'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              foregroundColor: _blue1,
              side: const BorderSide(color: _blue1),
            ),
            onPressed: onClear,
          ),
        ),
      ],
    );

double _p(TextEditingController c) =>
    double.parse(c.text.replaceAll(',', '.'));

const _jEkTable = [
  [[2.5, 2.1, 1.8], [1.3, 1.1, 1.0]],
  [[3.0, 2.5, 2.0], [1.6, 1.4, 1.2]],
  [[3.5, 3.1, 2.7], [1.9, 1.7, 1.6]],
];

const _ctTable = [
  [141.0, 87.0],
  [141.0, 92.0],
  [116.0, 75.0],
];

double _getJek(int insulType, int material, double tM) {
  int col = tM <= 3000 ? 0 : (tM <= 5000 ? 1 : 2);
  return _jEkTable[insulType][material][col];
}

double _getCt(int insulType, int material) =>
    _ctTable[insulType][material];

class Task1Screen extends StatefulWidget {
  const Task1Screen({super.key});
  @override
  State<Task1Screen> createState() => _Task1ScreenState();
}

class _Task1ScreenState extends State<Task1Screen> {
  final _formKey = GlobalKey<FormState>();
  final _ikCtrl  = TextEditingController(text: '2.5');
  final _tfCtrl  = TextEditingController(text: '2.5');
  final _smCtrl  = TextEditingController(text: '1300');
  final _tmCtrl  = TextEditingController(text: '4000');

  int _insulType = 1;
  int _material  = 1;

  _Task1Result? _result;

  static const _insulLabels = ['Неізольовані', 'Паперова / ПВХ', 'Гумова / пластмасова'];
  static const _matLabels   = ['Мідь', 'Алюміній'];

  @override
  void dispose() {
    for (var c in [_ikCtrl, _tfCtrl, _smCtrl, _tmCtrl]) c.dispose();
    super.dispose();
  }

  void _calculate() {
    if (!_formKey.currentState!.validate()) return;
    final ik = _p(_ikCtrl) * 1000;
    final tf = _p(_tfCtrl);
    final sm = _p(_smCtrl);
    final tM = _p(_tmCtrl);

    final jek = _getJek(_insulType, _material, tM);
    final ct  = _getCt(_insulType, _material);

    const uNom = 10.0;
    final im   = (sm / 2) / (sqrt(3) * uNom);
    final imPa = 2 * im;

    final sEk  = im / jek;
    final sMin = (ik * sqrt(tf)) / ct;
    final sAdopt = sMin > sEk ? sMin : sEk;

    setState(() {
      _result = _Task1Result(
        im: im, imPa: imPa,
        jek: jek, ct: ct,
        sEk: sEk, sMin: sMin, sAdopt: sAdopt,
        thermalOk: sEk >= sMin,
      );
    });
  }

  void _clear() {
    setState(() {
      _ikCtrl.text = '2.5';
      _tfCtrl.text = '2.5';
      _smCtrl.text = '1300';
      _tmCtrl.text = '4000';
      _insulType = 1;
      _material  = 1;
      _result = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.cable, size: 56, color: _blue1),
            const SizedBox(height: 6),
            const Text(
              'Вибір кабелів для живлення двотрансформаторної підстанції 10 кВ',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Colors.black54),
            ),
            const SizedBox(height: 20),
            inputCard(icon: Icons.flash_on, color: _blue1,
                label: 'Струм КЗ I_к (кА)', ctrl: _ikCtrl),
            const SizedBox(height: 10),
            inputCard(icon: Icons.timer, color: _blue2,
                label: 'Фіктивний час вимкнення t_ф (с)', ctrl: _tfCtrl),
            const SizedBox(height: 10),
            inputCard(icon: Icons.power, color: _blue3,
                label: 'Потужність ТП S_M (кВА)', ctrl: _smCtrl),
            const SizedBox(height: 10),
            inputCard(icon: Icons.access_time, color: _blue1,
                label: 'Час використання максимуму T_M (год)', ctrl: _tmCtrl),
            const SizedBox(height: 14),
            _radioCard(
              icon: Icons.layers,
              color: _blue2,
              label: 'Тип ізоляції',
              labels: _insulLabels,
              value: _insulType,
              onChanged: (v) => setState(() { _insulType = v; _result = null; }),
            ),
            const SizedBox(height: 10),
            _radioCard(
              icon: Icons.circle,
              color: _blue3,
              label: 'Матеріал жили',
              labels: _matLabels,
              value: _material,
              onChanged: (v) => setState(() { _material = v; _result = null; }),
            ),
            const SizedBox(height: 20),
            calcButtons(onCalc: _calculate, onClear: _clear),
            if (_result != null) ...[
              const SizedBox(height: 20),
              _Task1ResultCard(result: _result!),
            ],
          ],
        ),
      ),
    );
  }

  Widget _radioCard({
    required IconData icon,
    required Color color,
    required String label,
    required List<String> labels,
    required int value,
    required ValueChanged<int> onChanged,
  }) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label.toUpperCase(),
                      style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade600,
                          letterSpacing: 0.5)),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 4,
                    children: List.generate(labels.length, (i) {
                      final selected = value == i;
                      return GestureDetector(
                        onTap: () => onChanged(i),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 4),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: selected
                                ? color.withOpacity(0.12)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: selected ? color : Colors.grey.shade400,
                              width: selected ? 1.5 : 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 10, height: 10,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: selected ? color : Colors.transparent,
                                  border: Border.all(
                                      color: selected
                                          ? color
                                          : Colors.grey.shade500,
                                      width: 1.5),
                                ),
                              ),
                              const SizedBox(width: 5),
                              Text(labels[i],
                                  style: TextStyle(
                                      fontSize: 13,
                                      color: selected ? color : Colors.black87,
                                      fontWeight: selected
                                          ? FontWeight.w600
                                          : FontWeight.normal)),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Task1Result {
  final double im, imPa, jek, ct, sEk, sMin, sAdopt;
  final bool thermalOk;
  const _Task1Result({
    required this.im, required this.imPa,
    required this.jek, required this.ct,
    required this.sEk, required this.sMin,
    required this.sAdopt, required this.thermalOk,
  });
}

class _Task1ResultCard extends StatelessWidget {
  final _Task1Result r;
  const _Task1ResultCard({super.key, required this.result}) : r = result;
  final _Task1Result result;

  @override
  Widget build(BuildContext context) {
    return resultCard(Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: const [
          Icon(Icons.analytics, color: _blue1, size: 20),
          SizedBox(width: 8),
          Text('Результати розрахунку',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: _blue1)),
        ]),
        const Divider(height: 20),
        sectionBar(_blue1, 'Табличні коефіцієнти'),
        const SizedBox(height: 6),
        rowResult('j_ек (з таблиці ПУЕ 7.1)', '${r.jek.toStringAsFixed(1)} А/мм²'),
        rowResult('C_T (термічний коефіцієнт)', '${r.ct.toStringAsFixed(0)} А·с⁰·⁵/мм²'),
        const SizedBox(height: 12),
        sectionBar(_blue2, 'Розрахункові струми'),
        const SizedBox(height: 6),
        rowResult('I_M (нормальний режим)', '${r.im.toStringAsFixed(1)} А'),
        rowResult('I_M.па (після аварійний)', '${r.imPa.toStringAsFixed(1)} А'),
        const SizedBox(height: 12),
        sectionBar(_blue3, 'Вибір перерізу жил'),
        const SizedBox(height: 6),
        rowResult('s_ек (за ек. густиною)', '${r.sEk.toStringAsFixed(1)} мм²'),
        rowResult('s_min (термічна стійкість)', '${r.sMin.toStringAsFixed(1)} мм²'),
        rowBold('s_прийнятий', '${r.sAdopt.toStringAsFixed(1)} мм²',
            color: r.thermalOk ? _blue3 : Colors.orange.shade700),
        const SizedBox(height: 12),
        infoBox(
          r.thermalOk
              ? 'Переріз за ек. густиною (${r.sEk.toStringAsFixed(1)} мм²) '
              'задовольняє термічну стійкість'
              : 'Переріз збільшено до ${r.sMin.toStringAsFixed(1)} мм² '
              'за умовою термічної стійкості',
        ),
      ],
    ));
  }
}

class Task2Screen extends StatefulWidget {
  const Task2Screen({super.key});
  @override
  State<Task2Screen> createState() => _Task2ScreenState();
}

class _Task2ScreenState extends State<Task2Screen> {
  final _formKey  = GlobalKey<FormState>();
  final _skCtrl   = TextEditingController(text: '200');
  final _usnCtrl  = TextEditingController(text: '10.5');
  final _ukPctCtrl= TextEditingController(text: '10.5');
  final _snomTCtrl= TextEditingController(text: '6.3');

  _Task2Result? _result;

  @override
  void dispose() {
    for (var c in [_skCtrl,_usnCtrl,_ukPctCtrl,_snomTCtrl]) c.dispose();
    super.dispose();
  }

  void _calculate() {
    if (!_formKey.currentState!.validate()) return;
    final sk    = _p(_skCtrl);
    final usn   = _p(_usnCtrl);
    final ukPct = _p(_ukPctCtrl);
    final snomT = _p(_snomTCtrl);

    final xc = (usn * usn) / sk;
    final xt = (ukPct / 100.0) * (usn * usn) / snomT;
    final xSum = xc + xt;
    final ip0 = usn / (sqrt(3) * xSum);
    const ta = 0.05;
    final iUd = sqrt(2) * ip0 * (1 + exp(-0.01 / ta));
    final i2 = ip0 * sqrt(3) / 2;

    setState(() {
      _result = _Task2Result(
        xc: xc, xt: xt, xSum: xSum,
        ip0: ip0, iUd: iUd, i2: i2,
      );
    });
  }

  void _clear() {
    setState(() {
      _skCtrl.text    = '200';
      _usnCtrl.text   = '10.5';
      _ukPctCtrl.text = '10.5';
      _snomTCtrl.text = '6.3';
      _result = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.bolt, size: 56, color: _blue1),
            const SizedBox(height: 6),
            const Text(
              'Визначення струмів КЗ на шинах 10 кВ ГПП',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Colors.black54),
            ),
            const SizedBox(height: 20),
            inputCard(icon: Icons.electric_bolt, color: _blue1,
                label: 'Потужність КЗ S_к (МВА)', ctrl: _skCtrl),
            const SizedBox(height: 10),
            inputCard(icon: Icons.power_input, color: _blue2,
                label: 'Середня номінальна напруга U_с.н (кВ)', ctrl: _usnCtrl),
            const SizedBox(height: 10),
            inputCard(icon: Icons.percent, color: _blue3,
                label: 'Напруга КЗ трансформатора U_к% (%)', ctrl: _ukPctCtrl),
            const SizedBox(height: 10),
            inputCard(icon: Icons.device_hub, color: _blue1,
                label: 'Номінальна потужність трансформатора S_ном.Т (МВА)', ctrl: _snomTCtrl),
            const SizedBox(height: 20),
            calcButtons(onCalc: _calculate, onClear: _clear),
            if (_result != null) ...[
              const SizedBox(height: 20),
              _Task2ResultCard(result: _result!),
            ],
          ],
        ),
      ),
    );
  }
}

class _Task2Result {
  final double xc, xt, xSum, ip0, iUd, i2;
  const _Task2Result({
    required this.xc, required this.xt, required this.xSum,
    required this.ip0, required this.iUd, required this.i2,
  });
}

class _Task2ResultCard extends StatelessWidget {
  final _Task2Result r;
  const _Task2ResultCard({super.key, required this.result}) : r = result;
  final _Task2Result result;

  @override
  Widget build(BuildContext context) {
    return resultCard(Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: const [
          Icon(Icons.analytics, color: _blue1, size: 20),
          SizedBox(width: 8),
          Text('Результати розрахунку',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: _blue1)),
        ]),
        const Divider(height: 20),
        sectionBar(_blue1, 'Опори елементів схеми'),
        const SizedBox(height: 6),
        rowResult('X_c (опір системи)', '${r.xc.toStringAsFixed(3)} Ом'),
        rowResult('X_T (опір трансформатора)', '${r.xt.toStringAsFixed(3)} Ом'),
        rowBold('X_Σ (сумарний опір)', '${r.xSum.toStringAsFixed(3)} Ом'),
        const SizedBox(height: 12),
        sectionBar(_blue2, 'Струми КЗ'),
        const SizedBox(height: 6),
        rowResult('I_п0 (трифазний КЗ)', '${r.ip0.toStringAsFixed(2)} кА'),
        rowResult('I⁽²⁾ (двофазний КЗ)', '${r.i2.toStringAsFixed(2)} кА'),
        rowBold('i_уд (ударний струм)', '${r.iUd.toStringAsFixed(2)} кА', color: _blue2),
        const SizedBox(height: 12),
        infoBox(
          'I⁽³⁾ = ${r.ip0.toStringAsFixed(2)} кА  |  '
              'I⁽²⁾ = ${r.i2.toStringAsFixed(2)} кА  |  '
              'i_уд = ${r.iUd.toStringAsFixed(2)} кА',
        ),
      ],
    ));
  }
}

class Task3Screen extends StatefulWidget {
  const Task3Screen({super.key});
  @override
  State<Task3Screen> createState() => _Task3ScreenState();
}

class _Task3ScreenState extends State<Task3Screen> {
  final _formKey    = GlobalKey<FormState>();
  final _rcnCtrl    = TextEditingController(text: '10.65');
  final _xcnCtrl    = TextEditingController(text: '24.02');
  final _rcMinCtrl  = TextEditingController(text: '34.88');
  final _xcMinCtrl  = TextEditingController(text: '65.68');
  final _ukMaxCtrl  = TextEditingController(text: '11.1');
  final _ubnCtrl    = TextEditingController(text: '115');
  final _snomTCtrl  = TextEditingController(text: '6.3');
  final _unnCtrl    = TextEditingController(text: '11');

  _Task3Result? _result;

  @override
  void dispose() {
    for (var c in [_rcnCtrl,_xcnCtrl,_rcMinCtrl,_xcMinCtrl,
      _ukMaxCtrl,_ubnCtrl,_snomTCtrl,_unnCtrl]) {
      c.dispose();
    }
    super.dispose();
  }

  void _calculate() {
    if (!_formKey.currentState!.validate()) return;
    final rcn   = _p(_rcnCtrl);
    final xcn   = _p(_xcnCtrl);
    final rcMin = _p(_rcMinCtrl);
    final xcMin = _p(_xcMinCtrl);
    final ukMax = _p(_ukMaxCtrl);
    final ubn   = _p(_ubnCtrl);
    final snomT = _p(_snomTCtrl);
    final unn   = _p(_unnCtrl);

    final xt = (ukMax / 100.0) * (ubn * ubn) / snomT;

    final rNorm = rcn;
    final xNorm = xcn + xt;
    final zNorm = sqrt(rNorm * rNorm + xNorm * xNorm);

    final rMin = rcMin;
    final xMin = xcMin + xt;
    final zMin = sqrt(rMin * rMin + xMin * xMin);

    final kPr = (unn * unn) / (ubn * ubn);

    final rNormNn = rNorm * kPr;
    final xNormNn = xNorm * kPr;
    final zNormNn = sqrt(rNormNn * rNormNn + xNormNn * xNormNn);

    final rMinNn  = rMin * kPr;
    final xMinNn  = xMin * kPr;
    final zMinNn  = sqrt(rMinNn * rMinNn + xMinNn * xMinNn);

    final i3Norm    = (ubn * 1000) / (sqrt(3) * zNorm);
    final i2Norm    = i3Norm * sqrt(3) / 2;
    final i3Min     = (ubn * 1000) / (sqrt(3) * zMin);
    final i2Min     = i3Min * sqrt(3) / 2;

    final i3NormNn  = (unn * 1000) / (sqrt(3) * zNormNn);
    final i2NormNn  = i3NormNn * sqrt(3) / 2;
    final i3MinNn   = (unn * 1000) / (sqrt(3) * zMinNn);
    final i2MinNn   = i3MinNn * sqrt(3) / 2;

    setState(() {
      _result = _Task3Result(
        xt: xt,
        zNorm: zNorm, zMin: zMin,
        i3Norm: i3Norm, i2Norm: i2Norm,
        i3Min:  i3Min,  i2Min:  i2Min,
        kPr: kPr,
        zNormNn: zNormNn, zMinNn: zMinNn,
        i3NormNn: i3NormNn, i2NormNn: i2NormNn,
        i3MinNn: i3MinNn, i2MinNn: i2MinNn,
      );
    });
  }

  void _clear() {
    setState(() {
      _rcnCtrl.text   = '10.65';
      _xcnCtrl.text   = '24.02';
      _rcMinCtrl.text = '34.88';
      _xcMinCtrl.text = '65.68';
      _ukMaxCtrl.text = '11.1';
      _ubnCtrl.text   = '115';
      _snomTCtrl.text = '6.3';
      _unnCtrl.text   = '11';
      _result = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.electric_meter, size: 56, color: _blue1),
            const SizedBox(height: 6),
            const Text(
              'Струми КЗ підстанції (нормальний та мінімальний режими)',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Colors.black54),
            ),
            const SizedBox(height: 20),
            _sectionHeader('Нормальний режим (опори системи на ВН)'),
            const SizedBox(height: 8),
            inputCard(icon: Icons.horizontal_rule, color: _blue1,
                label: 'R_с.н (Ом)', ctrl: _rcnCtrl),
            const SizedBox(height: 10),
            inputCard(icon: Icons.show_chart, color: _blue2,
                label: 'X_с.н (Ом)', ctrl: _xcnCtrl),
            const SizedBox(height: 14),
            _sectionHeader('Мінімальний режим (опори системи на ВН)'),
            const SizedBox(height: 8),
            inputCard(icon: Icons.horizontal_rule, color: _blue1,
                label: 'R_с.min (Ом)', ctrl: _rcMinCtrl),
            const SizedBox(height: 10),
            inputCard(icon: Icons.show_chart, color: _blue2,
                label: 'X_с.min (Ом)', ctrl: _xcMinCtrl),
            const SizedBox(height: 14),
            _sectionHeader('Параметри трансформатора'),
            const SizedBox(height: 8),
            inputCard(icon: Icons.percent, color: _blue3,
                label: 'U_к.max% (напруга КЗ, %)', ctrl: _ukMaxCtrl),
            const SizedBox(height: 10),
            inputCard(icon: Icons.electric_bolt, color: _blue1,
                label: 'U_В.Н (напруга ВН, кВ)', ctrl: _ubnCtrl),
            const SizedBox(height: 10),
            inputCard(icon: Icons.device_hub, color: _blue2,
                label: 'S_ном.Т (МВА)', ctrl: _snomTCtrl),
            const SizedBox(height: 10),
            inputCard(icon: Icons.power_input, color: _blue3,
                label: 'U_Н.Н (напруга НН, кВ)', ctrl: _unnCtrl),
            const SizedBox(height: 20),
            calcButtons(onCalc: _calculate, onClear: _clear),
            if (_result != null) ...[
              const SizedBox(height: 20),
              _Task3ResultCard(result: _result!),
            ],
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Text(text,
        style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: _blue2,
            letterSpacing: 0.3)),
  );
}

class _Task3Result {
  final double xt;
  final double zNorm, zMin;
  final double i3Norm, i2Norm, i3Min, i2Min;
  final double kPr;
  final double zNormNn, zMinNn;
  final double i3NormNn, i2NormNn, i3MinNn, i2MinNn;

  const _Task3Result({
    required this.xt,
    required this.zNorm, required this.zMin,
    required this.i3Norm, required this.i2Norm,
    required this.i3Min,  required this.i2Min,
    required this.kPr,
    required this.zNormNn, required this.zMinNn,
    required this.i3NormNn, required this.i2NormNn,
    required this.i3MinNn, required this.i2MinNn,
  });
}

class _Task3ResultCard extends StatelessWidget {
  final _Task3Result r;
  const _Task3ResultCard({super.key, required this.result}) : r = result;
  final _Task3Result result;

  @override
  Widget build(BuildContext context) {
    return resultCard(Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: const [
          Icon(Icons.analytics, color: _blue1, size: 20),
          SizedBox(width: 8),
          Text('Результати розрахунку',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: _blue1)),
        ]),
        const Divider(height: 20),
        sectionBar(_blue1, 'Опір трансформатора та k_пр'),
        const SizedBox(height: 6),
        rowResult('X_T (реактивний)', '${r.xt.toStringAsFixed(2)} Ом'),
        rowResult('k_пр (коефіцієнт приведення)', r.kPr.toStringAsFixed(4)),
        const SizedBox(height: 12),
        sectionBar(_blue2, 'Струми КЗ на шинах ВН'),
        const SizedBox(height: 6),
        rowResult('Z_Σ норм.', '${r.zNorm.toStringAsFixed(2)} Ом'),
        rowResult('I⁽³⁾ норм.', '${r.i3Norm.toStringAsFixed(0)} А'),
        rowResult('I⁽²⁾ норм.', '${r.i2Norm.toStringAsFixed(0)} А'),
        const SizedBox(height: 6),
        rowResult('Z_Σ min', '${r.zMin.toStringAsFixed(2)} Ом'),
        rowResult('I⁽³⁾ min', '${r.i3Min.toStringAsFixed(0)} А'),
        rowResult('I⁽²⁾ min', '${r.i2Min.toStringAsFixed(0)} А'),
        const SizedBox(height: 12),
        sectionBar(_blue3, 'Струми КЗ на шинах НН (приведені)'),
        const SizedBox(height: 6),
        rowResult('Z_Σ.н норм.', '${r.zNormNn.toStringAsFixed(2)} Ом'),
        rowBold('I⁽³⁾_н норм.', '${r.i3NormNn.toStringAsFixed(0)} А'),
        rowResult('I⁽²⁾_н норм.', '${r.i2NormNn.toStringAsFixed(0)} А'),
        const SizedBox(height: 6),
        rowResult('Z_Σ.н min', '${r.zMinNn.toStringAsFixed(2)} Ом'),
        rowBold('I⁽³⁾_н min', '${r.i3MinNn.toStringAsFixed(0)} А',
            color: _blue2),
        rowResult('I⁽²⁾_н min', '${r.i2MinNn.toStringAsFixed(0)} А'),
        const SizedBox(height: 12),
        infoBox(
          'Норм.: I⁽³⁾=${r.i3NormNn.toStringAsFixed(0)} А, '
              'I⁽²⁾=${r.i2NormNn.toStringAsFixed(0)} А\n'
              'Min:   I⁽³⁾=${r.i3MinNn.toStringAsFixed(0)} А, '
              'I⁽²⁾=${r.i2MinNn.toStringAsFixed(0)} А',
        ),
      ],
    ));
  }
}