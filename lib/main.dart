import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora SENAI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const CalculadoraPage(),
    );
  }
}

class CalculadoraPage extends StatefulWidget {
  const CalculadoraPage({super.key});

  @override
  State<CalculadoraPage> createState() => _CalculadoraPageState();
}

class _CalculadoraPageState extends State<CalculadoraPage> {
  // Variável que guarda o número que aparece na tela
  double _valorAtual = 0;
  
  // Variáveis para fazer contas com dois números
  double _primeiroNumero = 0;
  String _operacao = '';
  bool _aguardandoSegundoNumero = false;

  // Método que soma
  void _somar() {
    setState(() {
      if (_operacao.isNotEmpty && _aguardandoSegundoNumero) {
        _calcular();
      }
      _primeiroNumero = _valorAtual;
      _operacao = '+';
      _aguardandoSegundoNumero = true;
    });
  }

  // Método que subtrai
  void _subtrair() {
    setState(() {
      if (_operacao.isNotEmpty && _aguardandoSegundoNumero) {
        _calcular();
      }
      _primeiroNumero = _valorAtual;
      _operacao = '-';
      _aguardandoSegundoNumero = true;
    });
  }

  // Método que multiplica
  void _multiplicar() {
    setState(() {
      if (_operacao.isNotEmpty && _aguardandoSegundoNumero) {
        _calcular();
      }
      _primeiroNumero = _valorAtual;
      _operacao = '×';
      _aguardandoSegundoNumero = true;
    });
  }

  // Método que faz o cálculo
  void _calcular() {
    setState(() {
      switch (_operacao) {
        case '+':
          _valorAtual = _primeiroNumero + _valorAtual;
          break;
        case '-':
          _valorAtual = _primeiroNumero - _valorAtual;
          break;
        case '×':
          _valorAtual = _primeiroNumero * _valorAtual;
          break;
      }
      _operacao = '';
      _aguardandoSegundoNumero = false;
    });
  }

  // Método que limpa (volta para 0)
  void _limpar() {
    setState(() {
      _valorAtual = 0;
      _primeiroNumero = 0;
      _operacao = '';
      _aguardandoSegundoNumero = false;
    });
  }

  // Método para números de 1 a 9
  void _adicionarNumero(int numero) {
    setState(() {
      if (_aguardandoSegundoNumero) {
        _valorAtual = numero.toDouble();
        _aguardandoSegundoNumero = false;
      } else {
        // Se for o primeiro número, começa do zero
        if (_valorAtual == 0) {
          _valorAtual = numero.toDouble();
        } else {
          // Concatena os números (ex: 1 + 2 = 12)
          _valorAtual = _valorAtual * 10 + numero;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar com o título
      appBar: AppBar(
        title: const Text(
          'Calculadora SENAI',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      
      // Corpo da tela
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // DISPLAY - Onde mostra o número
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey[400]!),
              ),
              child: Text(
                _valorAtual.toString().endsWith('.0')
                    ? _valorAtual.toInt().toString()
                    : _valorAtual.toString(),
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            
            const SizedBox(height: 30), // Espaçamento
            
            // PRIMEIRA LINHA DE BOTÕES: SOMA e SUBTRAÇÃO
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Botão SOMA (+)
                Expanded(
                  child: ElevatedButton(
                    onPressed: _somar,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      textStyle: const TextStyle(fontSize: 24),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('+'),
                  ),
                ),
                
                const SizedBox(width: 15), // Espaço entre botões
                
                // Botão SUBTRAÇÃO (-)
                Expanded(
                  child: ElevatedButton(
                    onPressed: _subtrair,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      textStyle: const TextStyle(fontSize: 24),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('-'),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 15), // Espaçamento
            
            // SEGUNDA LINHA DE BOTÕES: MULTIPLICAÇÃO e LIMPAR
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Botão MULTIPLICAÇÃO (×)
                Expanded(
                  child: ElevatedButton(
                    onPressed: _multiplicar,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      textStyle: const TextStyle(fontSize: 24),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('×'),
                  ),
                ),
                
                const SizedBox(width: 15), // Espaço entre botões
                
                // Botão LIMPAR (C)
                Expanded(
                  child: ElevatedButton(
                    onPressed: _limpar,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      textStyle: const TextStyle(fontSize: 24),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('C'),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 30), // Espaçamento
            
            // TECLADO NUMÉRICO (1 a 9)
            const Text(
              'Digite os números:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            
            const SizedBox(height: 10),
            
            // Linha 1: 1 2 3
            Row(
              children: [
                _botaoNumero(1),
                const SizedBox(width: 10),
                _botaoNumero(2),
                const SizedBox(width: 10),
                _botaoNumero(3),
              ],
            ),
            
            const SizedBox(height: 10),
            
            // Linha 2: 4 5 6
            Row(
              children: [
                _botaoNumero(4),
                const SizedBox(width: 10),
                _botaoNumero(5),
                const SizedBox(width: 10),
                _botaoNumero(6),
              ],
            ),
            
            const SizedBox(height: 10),
            
            // Linha 3: 7 8 9
            Row(
              children: [
                _botaoNumero(7),
                const SizedBox(width: 10),
                _botaoNumero(8),
                const SizedBox(width: 10),
                _botaoNumero(9),
              ],
            ),
            
            const SizedBox(height: 10),
            
            // Linha 4: 0 e IGUAL (=)
            Row(
              children: [
                _botaoNumero(0),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _calcular,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      textStyle: const TextStyle(fontSize: 24),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('='),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget que cria os botões de número (reutilizável)
  Widget _botaoNumero(int numero) {
    return Expanded(
      child: ElevatedButton(
        onPressed: () => _adicionarNumero(numero),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey[300],
          foregroundColor: Colors.black87,
          padding: const EdgeInsets.symmetric(vertical: 20),
          textStyle: const TextStyle(fontSize: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(numero.toString()),
      ),
    );
  }
}