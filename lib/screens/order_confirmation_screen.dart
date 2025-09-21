import 'dart:async';
import 'package:flutter/material.dart';
import 'package:app_lanchonet/screens/main_wrapper.dart';

class OrderConfirmationScreen extends StatefulWidget {
  final List<String> items;
  final int? queuePosition; // se nulo, gera um número aleatório

  const OrderConfirmationScreen({
    super.key,
    required this.items,
    this.queuePosition,
  });

  @override
  State<OrderConfirmationScreen> createState() =>
      _OrderConfirmationScreenState();
}

class _OrderConfirmationScreenState extends State<OrderConfirmationScreen> {
  late final List<int> _itemTimes; // segundos por item
  late int _totalSeconds;
  int _elapsed = 0;
  Timer? _timer;
  late int _queuePos;

  @override
  void initState() {
    super.initState();
    _itemTimes = widget.items.map(_estimateTimeForItem).toList();
    _totalSeconds = _itemTimes.fold(0, (a, b) => a + b);
    _queuePos =
        widget.queuePosition ?? (1 + DateTime.now().millisecondsSinceEpoch % 5);
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  int _estimateTimeForItem(String name) {
    final s = name.toLowerCase();
    if (s.contains('refrigerante') ||
        s.contains('suco') ||
        s.contains('bebida') ||
        s.contains('lata')) {
      return 5; // bebida rápida
    }
    if (s.contains('batata') || s.contains('fritas') || s.contains('frita')) {
      return 8; // acompanhamento rápido
    }
    if (s.contains('anel') || s.contains('cebola')) {
      return 7;
    }
    if (s.contains('x-burger') ||
        s.contains('hambúrguer') ||
        s.contains('burger') ||
        s.contains('bacon')) {
      return 20; // hambúrgueres demoram mais
    }
    if (s.contains('vegetariano') || s.contains('veggie')) {
      return 18;
    }
    // fallback
    return 10;
  }

  void _startTimer() {
    if (_totalSeconds <= 0) return;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() {
        _elapsed++;
        if (_elapsed >= _totalSeconds) {
          _timer?.cancel();
        }
      });
    });
  }

  int get _remainingSeconds =>
      (_totalSeconds - _elapsed).clamp(0, _totalSeconds);

  String _formatSeconds(int secs) {
    final minutes = secs ~/ 60;
    final seconds = secs % 60;
    if (minutes > 0) return '${minutes}m ${seconds}s';
    return '${seconds}s';
  }

  // Calcula o tempo restante para cada item assumindo enfileiramento sequencial
  int _remainingForItem(int index) {
    int before = 0;
    for (var i = 0; i < index; i++) {
      before += _itemTimes[i];
    }
    final elapsedForThis = (_elapsed - before).clamp(0, _itemTimes[index]);
    return (_itemTimes[index] - elapsedForThis).clamp(0, _itemTimes[index]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(
              _remainingSeconds == 0
                  ? Icons.done_all
                  : Icons.check_circle_outline,
              color: _remainingSeconds == 0 ? Colors.blue : Colors.green,
              size: 100,
            ),
            const SizedBox(height: 24),
            Text(
              _remainingSeconds == 0 ? 'Pedido Pronto!' : 'Pedido Recebido',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            Text(
              'Você é o #$_queuePos na fila',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Text(
              _remainingSeconds == 0
                  ? 'Seu pedido está pronto. Bom apetite!'
                  : 'Tempo estimado restante: ${_formatSeconds(_remainingSeconds)}',
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(color: Colors.grey[700]),
            ),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 12),
            Text(
              'Itens (tempo restante por item):',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.separated(
                itemCount: widget.items.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (ctx, i) {
                  final name = widget.items[i];
                  final original = _itemTimes[i];
                  final remaining = _remainingForItem(i);
                  return ListTile(
                    title: Text(name),
                    subtitle: Text('Estimado: ${_formatSeconds(original)}'),
                    trailing: Text(
                      remaining == 0 ? 'Pronto' : _formatSeconds(remaining),
                      style: TextStyle(
                        color:
                            remaining == 0 ? Colors.blue : Colors.orange[800],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                // Remove todas as rotas anteriores e abre o MainWrapper na aba "Pedidos"
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                      builder: (_) => const MainWrapper(initialIndex: 3)),
                  (route) => false,
                );
              },
              child:
                  const Text('Ir para Pedidos', style: TextStyle(fontSize: 16)),
            ),
            SizedBox(height: kBottomNavigationBarHeight), // Adiciona espaço para compensar a BottomNavigationBar
          ],
        ),
      ),
    );
  }
}
