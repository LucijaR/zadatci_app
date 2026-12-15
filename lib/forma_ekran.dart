import 'package:flutter/material.dart';

class FormaEkran extends StatefulWidget {
  const FormaEkran({super.key});

  @override
  State<FormaEkran> createState() => _FormaEkranState();
}

class _FormaEkranState extends State<FormaEkran> {
  final _kljuc = GlobalKey<FormState>();
  final _naslov = TextEditingController();
  DateTime? _odabraniRok;

  @override
  void dispose() {
    _naslov.dispose();
    super.dispose();
  }

  String? _provjeriNaslov(String? vrijednost) {
    final tekst = vrijednost?.trim() ?? '';
    if (tekst.isEmpty) return 'Unesite naslov';
    if (tekst.length < 3) return 'Naslov mora imati najmanje 3 znaka';
    return null;
  }

  Future<void> _odaberiRok() async {
    final sada = DateTime.now();
    final odabrani = await showDatePicker(
      context: context,
      initialDate: _odabraniRok ?? sada,
      firstDate: DateTime(sada.year - 1),
      lastDate: DateTime(sada.year + 10),
    );
    if (odabrani != null) {
      setState(() => _odabraniRok = odabrani);
    }
  }

  String _formatDatum(DateTime d) => '${d.day}.${d.month}.${d.year}.';

  void _spremi() {
    if (!_kljuc.currentState!.validate()) return;
    Navigator.pop(context, <String, dynamic>{
      'naslov': _naslov.text.trim(),
      'rok': _odabraniRok,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Novi zadatak')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _kljuc,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _naslov,
                decoration: const InputDecoration(
                  labelText: 'Naslov',
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.done,
                validator: _provjeriNaslov,
                onFieldSubmitted: (_) => _spremi(),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _odabraniRok == null
                          ? 'Rok: nije odabran'
                          : 'Rok: ${_formatDatum(_odabraniRok!)}',
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _odaberiRok,
                    icon: const Icon(Icons.calendar_today),
                    label: const Text('Odaberi rok'),
                  ),
                  if (_odabraniRok != null)
                    IconButton(
                      onPressed: () => setState(() => _odabraniRok = null),
                      icon: const Icon(Icons.clear),
                      tooltip: 'Ukloni rok',
                    ),
                ],
              ),
              const SizedBox(height: 16),
              FilledButton(onPressed: _spremi, child: const Text('Spremi')),
            ],
          ),
        ),
      ),
    );
  }
}