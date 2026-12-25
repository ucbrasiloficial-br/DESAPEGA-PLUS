import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: 'AIzaSyApI8OkU_BtyziMdBDOksyAuIXml480U3w',
      appId: '1:555920490618:android:054995e1525bfa0a437bc3',
      messagingSenderId: '555920490618',
      projectId: 'desapega-plus-f9366',
      storageBucket: 'desapega-plus-f9366.firebasestorage.app',
    ),
  );
  runApp(const DesapegaApp());
}

const ink = Color(0xFF29213D);
const purple = Color(0xFF9255E8);
const lilac = Color(0xFFF4EEFF);
const muted = Color(0xFF8B8498);
const mint = Color(0xFFE2F5EC);
const peach = Color(0xFFFFEDE5);
const canvas = Color(0xFFFCFAFF);

class DesapegaApp extends StatelessWidget {
  const DesapegaApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Desapega+',
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: canvas,
          colorScheme: ColorScheme.fromSeed(seedColor: purple, surface: canvas),
          fontFamily: 'Roboto',
          appBarTheme: const AppBarTheme(backgroundColor: canvas, surfaceTintColor: Colors.transparent),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: const Color(0xFFF5F1FA),
            hintStyle: const TextStyle(color: Color(0xFFA59EAF), fontSize: 13),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          ),
        ),
        home: const SplashScreen(),
      );
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(vsync: this, duration: const Duration(seconds: 9))..forward();
  late final Animation<double> _scale = CurvedAnimation(parent: _controller, curve: Curves.easeOutBack);
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 9), () {
      if (mounted) Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const WelcomeScreen()));
    });
  }
  @override
  void dispose() { _controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(
        body: Container(
          decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Colors.white, Color(0xFFF4EDFF), Color(0xFFEDE3FF)])),
          child: Stack(children: [
            Positioned(top: -80, right: -60, child: _orb(230, const Color(0x55C9A7FF))),
            Positioned(bottom: -100, left: -60, child: _orb(260, const Color(0x44BFA0F5))),
            Center(child: AnimatedBuilder(animation: _scale, builder: (_, __) => Transform.scale(scale: _scale.value, child: Column(mainAxisSize: MainAxisSize.min, children: [
              Container(width: 104, height: 104, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(32), boxShadow: [BoxShadow(color: purple.withValues(alpha: .18), blurRadius: 35, offset: const Offset(0, 15))]), child: const Icon(Icons.shopping_bag_rounded, color: purple, size: 57)),
              const SizedBox(height: 20),
              RichText(text: const TextSpan(style: TextStyle(fontSize: 38, fontWeight: FontWeight.w900, letterSpacing: -1.8, color: ink), children: [TextSpan(text: 'Desapega'), TextSpan(text: '+', style: TextStyle(color: purple))])),
              const SizedBox(height: 8),
              const Text('RENOVE SEU MUNDO', style: TextStyle(color: muted, fontSize: 11, letterSpacing: 3, fontWeight: FontWeight.w700)),
            ])))),
            Positioned(bottom: 58, left: 34, right: 34, child: Column(children: [
              const Text('Preparando novas descobertas...', style: TextStyle(color: ink, fontWeight: FontWeight.w600)),
              const SizedBox(height: 15),
              ClipRRect(borderRadius: BorderRadius.circular(20), child: AnimatedBuilder(animation: _controller, builder: (_, __) => LinearProgressIndicator(value: _controller.value, minHeight: 4, backgroundColor: Colors.white, color: purple))),
              const SizedBox(height: 10),
              const Text('UM NOVO JEITO DE ENCONTRAR O QUE VOCÊ AMA', textAlign: TextAlign.center, style: TextStyle(fontSize: 9, color: muted, letterSpacing: 1.1)),
            ])),
          ]),
        ),
      );
}

Widget _orb(double size, Color color) => Container(width: size, height: size, decoration: BoxDecoration(shape: BoxShape.circle, color: color));

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(body: SafeArea(child: Padding(padding: const EdgeInsets.all(26), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Spacer(),
    Center(child: Container(width: 170, height: 170, decoration: BoxDecoration(color: lilac, borderRadius: BorderRadius.circular(52)), child: const Icon(Icons.shopping_bag_rounded, size: 92, color: purple))),
    const SizedBox(height: 34),
    const Text('Coisas incríveis\nmerecem uma\nsegunda história.', style: TextStyle(fontSize: 34, height: 1.12, fontWeight: FontWeight.w900, color: ink, letterSpacing: -1.2)),
    const SizedBox(height: 14),
    const Text('Descubra achados especiais, conheça pessoas e dê um novo destino ao que você não usa mais.', style: TextStyle(color: muted, fontSize: 15, height: 1.5)),
    const Spacer(),
    SizedBox(width: double.infinity, height: 56, child: FilledButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EmailAuthScreen())), child: const Text('Entrar com e-mail', style: TextStyle(fontWeight: FontWeight.bold)))),
    const SizedBox(height: 12),
    SizedBox(width: double.infinity, height: 52, child: OutlinedButton(onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const AppShell())), child: const Text('Explorar como visitante'))),
    const SizedBox(height: 18),
    const Center(child: Text('Ao continuar, você concorda com nossos Termos e Política de Privacidade.', textAlign: TextAlign.center, style: TextStyle(fontSize: 10, color: muted))),
    const SizedBox(height: 10),
  ]))));
}


class EmailAuthScreen extends StatefulWidget {
  const EmailAuthScreen({super.key});
  @override State<EmailAuthScreen> createState() => _EmailAuthScreenState();
}
class _EmailAuthScreenState extends State<EmailAuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _register = false, _loading = false, _hidePassword = true;

  @override void dispose() { _name.dispose(); _email.dispose(); _password.dispose(); super.dispose(); }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final auth = FirebaseAuth.instance;
      if (_register) {
        final credential = await auth.createUserWithEmailAndPassword(email: _email.text.trim(), password: _password.text);
        final displayName = _name.text.trim();
        if (displayName.isNotEmpty) await credential.user?.updateDisplayName(displayName);
      } else {
        await auth.signInWithEmailAndPassword(email: _email.text.trim(), password: _password.text);
      }
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (_) => const AppShell()), (route) => false);
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      const messages = {
        'invalid-email': 'O e-mail informado não é válido.',
        'user-disabled': 'Esta conta foi desativada.',
        'user-not-found': 'Não encontramos uma conta com esse e-mail.',
        'wrong-password': 'Senha incorreta.',
        'invalid-credential': 'E-mail ou senha incorretos.',
        'email-already-in-use': 'Este e-mail já possui uma conta.',
        'weak-password': 'Escolha uma senha com pelo menos 6 caracteres.',
        'network-request-failed': 'Verifique sua conexão com a internet.',
        'too-many-requests': 'Muitas tentativas. Aguarde um pouco e tente novamente.',
      };
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(messages[e.code] ?? 'Não foi possível acessar. Tente novamente.')));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Não foi possível conectar ao Firebase. Confira a configuração.')));
    } finally { if (mounted) setState(() => _loading = false); }
  }

  Future<void> _resetPassword() async {
    final email = _email.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Informe seu e-mail para receber o link de recuperação.')));
      return;
    }
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enviamos um link de recuperação para seu e-mail.')));
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.code == 'user-not-found' ? 'Não encontramos uma conta com esse e-mail.' : 'Não foi possível enviar o link agora.')));
    }
  }

  @override Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(_register ? 'Criar conta' : 'Entrar')),
    body: SafeArea(child: Center(child: SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Form(key: _formKey, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Container(width: 76, height: 76, alignment: Alignment.center, decoration: BoxDecoration(color: lilac, borderRadius: BorderRadius.circular(24)), child: const Icon(Icons.lock_person_rounded, color: purple, size: 38)),
        const SizedBox(height: 22),
        Text(_register ? 'Crie sua conta' : 'Que bom ter você de volta!', style: const TextStyle(fontSize: 25, color: ink, fontWeight: FontWeight.w900)),
        const SizedBox(height: 7),
        Text(_register ? 'Preencha seus dados para fazer parte da comunidade.' : 'Entre com seu e-mail e sua senha.', style: const TextStyle(color: muted, fontSize: 13)),
        const SizedBox(height: 25),
        if (_register) ...[
          TextFormField(controller: _name, textCapitalization: TextCapitalization.words, decoration: const InputDecoration(labelText: 'Nome', prefixIcon: Icon(Icons.person_outline)), validator: (v) => (v == null || v.trim().isEmpty) ? 'Informe seu nome.' : null),
          const SizedBox(height: 13),
        ],
        TextFormField(controller: _email, keyboardType: TextInputType.emailAddress, autocorrect: false, decoration: const InputDecoration(labelText: 'E-mail', prefixIcon: Icon(Icons.mail_outline)), validator: (v) => (v == null || !RegExp(r'^[^@\\s]+@[^@\\s]+\\.[^@\\s]+
  Listing(this.title, this.price, this.category, this.location, this.emoji, this.bg,
      {this.isNew = false, this.condition = 'Seminovo', this.description = 'Produto bem cuidado, conservado e pronto para ganhar uma nova história.', this.seller = 'Mariana Alves', this.negotiable = true, this.delivery = 'Combinar com vendedor'});
  final String title, price, category, location, emoji, condition, description, seller, delivery;
  final Color bg;
  final bool isNew, negotiable;
}

final listings = <Listing>[
  Listing('Bolsa tiracolo minimalista', 'R\$ 79,90', 'Bolsas', 'Sobral, CE', '👜', peach, condition: 'Seminovo', seller: 'Ana Souza', description: 'Bolsa versátil para o dia a dia. Possui ótimo espaço interno, alça ajustável e está muito bem conservada.'),
  Listing('Tênis casual branco', 'R\$ 119,00', 'Calçados', 'Tianguá, CE', '👟', const Color(0xFFEAF1FF), isNew: true, condition: 'Novo com etiqueta', seller: 'Pedro Costa', description: 'Tênis casual confortável, nunca usado. Ideal para compor looks leves.'),
  Listing('Vestido floral', 'R\$ 69,90', 'Moda', 'Sobral, CE', '👗', const Color(0xFFFFEAF1), seller: 'Mariana Lima', description: 'Vestido floral leve, ótimo caimento e tecido confortável.'),
  Listing('Fone bluetooth', 'R\$ 89,90', 'Eletrônicos', 'Fortaleza, CE', '🎧', lilac, condition: 'Seminovo', seller: 'Lucas Mendes', description: 'Fone bluetooth funcionando perfeitamente. Acompanha estojo de carregamento.'),
  Listing('Óculos de sol', 'R\$ 45,00', 'Acessórios', 'Sobral, CE', '🕶️', mint, seller: 'Ana Souza'),
  Listing('Cafeteira compacta', 'R\$ 135,00', 'Casa', 'Tianguá, CE', '☕', const Color(0xFFFFF2DC), seller: 'João Ribeiro'),
  Listing('Jaqueta jeans', 'R\$ 95,00', 'Moda', 'Sobral, CE', '🧥', const Color(0xFFE8F0FA), seller: 'Bia Rocha'),
  Listing('Mochila urbana', 'R\$ 72,00', 'Acessórios', 'Tianguá, CE', '🎒', const Color(0xFFEDE9FF), seller: 'Rafa Nunes'),
];

class Story {
  const Story(this.name, this.initials, this.color, this.caption, this.product);
  final String name, initials, caption, product;
  final Color color;
}
final stories = <Story>[
  const Story('Ana Souza', 'AS', Color(0xFFE6B4C8), 'Achadinhos que merecem uma nova história ✨', 'Bolsa tiracolo'),
  const Story('Mariana', 'ML', Color(0xFFB9A5E8), 'Novidades na minha vitrine hoje!', 'Moda feminina'),
  const Story('Pedro', 'PC', Color(0xFFA6CDB8), 'Tênis em ótimo estado 👟', 'Calçados'),
  const Story('Bia Rocha', 'BR', Color(0xFFF0C5A8), 'Peças selecionadas com carinho', 'Jaqueta jeans'),
  const Story('Rafa', 'RN', Color(0xFFA9C8E8), 'Desapegos da semana', 'Acessórios'),
];

class AppShell extends StatefulWidget {
  const AppShell({super.key});
  @override
  State<AppShell> createState() => _AppShellState();
}
class _AppShellState extends State<AppShell> {
  int tab = 0;
  final Set<int> favorites = {};
  final List<Listing> myListings = [];
  void toggleFav(int i) => setState(() => favorites.contains(i) ? favorites.remove(i) : favorites.add(i));
  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(favorites: favorites, onFavorite: toggleFav, onExplore: () => setState(() => tab = 1), onStory: (i) => _openStory(context, i)),
      ExplorePage(favorites: favorites, onFavorite: toggleFav),
      SellPage(onPublish: (item) { setState(() { myListings.insert(0, item); tab = 4; }); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Anúncio adicionado à sua vitrine!'))); }),
      const ChatsPage(),
      ProfilePage(myListings: myListings, favoritesCount: favorites.length, onSell: () => setState(() => tab = 2)),
    ];
    return Scaffold(
      body: IndexedStack(index: tab, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab, onDestinationSelected: (v) => setState(() => tab = v),
        backgroundColor: Colors.white, indicatorColor: lilac, height: 72,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Início'),
          NavigationDestination(icon: Icon(Icons.search_rounded), selectedIcon: Icon(Icons.travel_explore_rounded), label: 'Explorar'),
          NavigationDestination(icon: Icon(Icons.add_circle_outline_rounded), selectedIcon: Icon(Icons.add_circle_rounded), label: 'Anunciar'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline_rounded), selectedIcon: Icon(Icons.chat_bubble_rounded), label: 'Chats'),
          NavigationDestination(icon: Icon(Icons.person_outline_rounded), selectedIcon: Icon(Icons.person_rounded), label: 'Perfil'),
        ],
      ),
    );
  }
  void _openStory(BuildContext context, int index) => showDialog(context: context, barrierColor: Colors.black87, builder: (_) => StoryViewer(initialIndex: index));
}

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.favorites, required this.onFavorite, required this.onExplore, required this.onStory});
  final Set<int> favorites; final ValueChanged<int> onFavorite; final VoidCallback onExplore; final ValueChanged<int> onStory;
  @override
  Widget build(BuildContext context) => SafeArea(child: CustomScrollView(slivers: [
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 18, 20, 8), child: Row(children: [
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Olá, tudo bem? 👋', style: TextStyle(color: muted, fontSize: 13)), SizedBox(height: 3), Text('O que vamos descobrir?', style: TextStyle(color: ink, fontSize: 21, fontWeight: FontWeight.w900, letterSpacing: -.5))])),
      IconButton(onPressed: () => _info(context, 'Notificações', 'Você está em uma versão demonstrativa. Suas notificações aparecerão aqui quando o serviço estiver conectado.'), icon: const Icon(Icons.notifications_none_rounded, color: ink)),
    ]))),
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(18, 8, 18, 5), child: Row(children: [const Text('Comunidade', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17, color: ink)), const Spacer(), TextButton(onPressed: () => onStory(0), child: const Text('Ver stories'))]))),
    SliverToBoxAdapter(child: SizedBox(height: 108, child: ListView.separated(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 17), itemCount: stories.length + 1, separatorBuilder: (_, __) => const SizedBox(width: 13), itemBuilder: (_, i) {
      if (i == 0) return GestureDetector(onTap: () => _info(context, 'Seu story', 'A publicação de stories com fotos será habilitada quando o aplicativo receber o serviço de imagens.'), child: SizedBox(width: 66, child: Column(children: [Container(width: 62, height: 62, decoration: BoxDecoration(color: lilac, borderRadius: BorderRadius.circular(22)), child: const Icon(Icons.add_rounded, color: purple, size: 30)), const SizedBox(height: 6), const Text('Seu story', style: TextStyle(fontSize: 10, color: ink, fontWeight: FontWeight.w600))])));
      final s = stories[i - 1];
      return GestureDetector(onTap: () => onStory(i - 1), child: SizedBox(width: 66, child: Column(children: [Container(padding: const EdgeInsets.all(3), decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: purple, width: 2)), child: CircleAvatar(radius: 26, backgroundColor: s.color, child: Text(s.initials, style: const TextStyle(color: ink, fontWeight: FontWeight.w800, fontSize: 12)))), const SizedBox(height: 6), Text(s.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10, color: ink, fontWeight: FontWeight.w600))])));
    }))),
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12), child: Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF9B68EC), Color(0xFF7541D0)]), borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: purple.withValues(alpha: .18), blurRadius: 18, offset: const Offset(0, 8))]), child: Row(children: [
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('SEU PRÓXIMO ACHADO', style: TextStyle(color: Color(0xFFE8D9FF), fontSize: 9, letterSpacing: 1.5, fontWeight: FontWeight.bold)), SizedBox(height: 8), Text('Encontre algo\nque é a sua cara.', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900, height: 1.12)), SizedBox(height: 12), Text('Peças únicas esperando por você.', style: TextStyle(color: Colors.white70, fontSize: 11))])),
      const Text('🛍️', style: TextStyle(fontSize: 62)),
    ])))),
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 8, 20, 12), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Categorias', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: ink)), TextButton(onPressed: onExplore, child: const Text('Ver todas'))]))),
    SliverToBoxAdapter(child: SizedBox(height: 88, child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16), children: const [_Category('👚','Moda'), _Category('👟','Calçados'), _Category('👜','Bolsas'), _Category('🎧','Tech'), _Category('🏡','Casa'), _Category('✨','Beleza')]))),
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 18, 20, 12), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Achados para você', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: ink)), TextButton(onPressed: onExplore, child: const Text('Explorar'))]))),
    SliverPadding(padding: const EdgeInsets.symmetric(horizontal: 16), sliver: SliverGrid(delegate: SliverChildBuilderDelegate((context, i) => ProductCard(item: listings[i], liked: favorites.contains(i), onLike: () => onFavorite(i)), childCount: listings.length), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 14, crossAxisSpacing: 12, childAspectRatio: .69))),
    const SliverToBoxAdapter(child: SizedBox(height: 24)),
  ]));
}

class StoryViewer extends StatefulWidget {
  const StoryViewer({super.key, required this.initialIndex});
  final int initialIndex;
  @override State<StoryViewer> createState() => _StoryViewerState();
}
class _StoryViewerState extends State<StoryViewer> {
  late int index;
  @override void initState() { super.initState(); index = widget.initialIndex; }
  @override
  Widget build(BuildContext context) {
    final story = stories[index];
    return Dialog(backgroundColor: Colors.transparent, insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 28), child: ClipRRect(borderRadius: BorderRadius.circular(28), child: Container(height: MediaQuery.of(context).size.height * .78, decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [story.color, const Color(0xFF6E50A8), const Color(0xFF32254D)])), child: Stack(children: [
      Positioned.fill(child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Text(story.product, style: const TextStyle(color: Colors.white70, fontSize: 13, letterSpacing: 1.5, fontWeight: FontWeight.w700)), const SizedBox(height: 18), Text(_storyEmoji(index), style: const TextStyle(fontSize: 112)), const SizedBox(height: 22), Padding(padding: const EdgeInsets.symmetric(horizontal: 30), child: Text(story.caption, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 23, height: 1.25, fontWeight: FontWeight.w800)))]))),
      Positioned(top: 14, left: 14, right: 14, child: Row(children: [Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(5), child: const LinearProgressIndicator(value: 1, minHeight: 3, backgroundColor: Colors.white38, color: Colors.white))), const SizedBox(width: 10), IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close, color: Colors.white))])),
      Positioned(left: 14, bottom: 18, child: Row(children: [CircleAvatar(backgroundColor: Colors.white, child: Text(story.initials, style: const TextStyle(color: ink, fontWeight: FontWeight.bold))), const SizedBox(width: 9), Text(story.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))])),
      Positioned(right: 12, bottom: 14, child: Row(children: [IconButton(onPressed: () => setState(() => index = (index - 1 + stories.length) % stories.length), icon: const Icon(Icons.chevron_left, color: Colors.white, size: 30)), IconButton(onPressed: () => setState(() => index = (index + 1) % stories.length), icon: const Icon(Icons.chevron_right, color: Colors.white, size: 30))])),
    ]))));
  }
  String _storyEmoji(int i) => const ['👜', '👗', '👟', '🧥', '🎒'][i];
}

class _Category extends StatelessWidget {
  const _Category(this.emoji, this.label); final String emoji, label;
  @override Widget build(BuildContext context) => Container(width: 75, margin: const EdgeInsets.symmetric(horizontal: 5), child: Column(children: [Container(width: 54, height: 54, decoration: BoxDecoration(color: lilac, borderRadius: BorderRadius.circular(18)), child: Center(child: Text(emoji, style: const TextStyle(fontSize: 25)))), const SizedBox(height: 6), Text(label, style: const TextStyle(fontSize: 11, color: ink, fontWeight: FontWeight.w600))]));
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.item, required this.liked, required this.onLike});
  final Listing item; final bool liked; final VoidCallback onLike;
  @override
  Widget build(BuildContext context) => InkWell(onTap: () => showModalBottomSheet(context: context, isScrollControlled: true, backgroundColor: Colors.white, builder: (_) => ProductDetails(item: item)), borderRadius: BorderRadius.circular(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Expanded(child: Stack(children: [
      Container(width: double.infinity, decoration: BoxDecoration(color: item.bg, borderRadius: BorderRadius.circular(19)), child: Center(child: Text(item.emoji, style: const TextStyle(fontSize: 65)))),
      if (item.isNew) Positioned(left: 9, top: 9, child: Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5), decoration: BoxDecoration(color: mint, borderRadius: BorderRadius.circular(20)), child: const Text('NOVO', style: TextStyle(fontSize: 8, fontWeight: FontWeight.w900, color: Color(0xFF347C58))))),
      Positioned(right: 8, top: 8, child: InkWell(onTap: onLike, child: CircleAvatar(radius: 16, backgroundColor: Colors.white.withValues(alpha: .92), child: Icon(liked ? Icons.favorite : Icons.favorite_border, size: 17, color: liked ? Colors.pink : ink)))),
    ])),
    const SizedBox(height: 8),
    Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: ink, fontWeight: FontWeight.w700)),
    const SizedBox(height: 3),
    Text(item.price, style: const TextStyle(fontSize: 15, color: purple, fontWeight: FontWeight.w900)),
    const SizedBox(height: 3),
    Row(children: [const Icon(Icons.location_on_outlined, size: 12, color: muted), const SizedBox(width: 2), Expanded(child: Text(item.location, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10, color: muted)))]),
  ]));
}

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key, required this.item}); final Listing item;
  @override
  Widget build(BuildContext context) => SafeArea(child: SingleChildScrollView(child: Padding(padding: const EdgeInsets.fromLTRB(20, 12, 20, 26), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Center(child: Container(width: 42, height: 4, decoration: BoxDecoration(color: const Color(0xFFE7E1EF), borderRadius: BorderRadius.circular(4)))),
    const SizedBox(height: 16),
    Container(height: 235, width: double.infinity, decoration: BoxDecoration(color: item.bg, borderRadius: BorderRadius.circular(24)), child: Stack(children: [Center(child: Text(item.emoji, style: const TextStyle(fontSize: 105))), Positioned(left: 12, top: 12, child: _pill(item.condition, Colors.white)), Positioned(right: 12, top: 12, child: _pill('Destaque', Colors.white))])),
    const SizedBox(height: 18),
    Row(children: [Expanded(child: Text(item.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: ink, letterSpacing: -.5))), IconButton(onPressed: () => _info(context, 'Compartilhar', 'O compartilhamento estará disponível quando a publicação tiver um link público.'), icon: const Icon(Icons.ios_share_rounded, color: muted))]),
    Text(item.price, style: const TextStyle(fontSize: 25, color: purple, fontWeight: FontWeight.w900)),
    const SizedBox(height: 8),
    Wrap(spacing: 12, runSpacing: 6, children: [ _detailIcon(Icons.category_outlined, item.category), _detailIcon(Icons.location_on_outlined, item.location), _detailIcon(Icons.verified_outlined, item.condition)]),
    const SizedBox(height: 20),
    const Text('Sobre este item', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: ink)),
    const SizedBox(height: 8), Text(item.description, style: const TextStyle(color: muted, height: 1.55, fontSize: 13)),
    const SizedBox(height: 18),
    Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: const Color(0xFFF8F5FC), borderRadius: BorderRadius.circular(18)), child: Column(children: [
      _infoRow(Icons.handshake_outlined, 'Negociação', item.negotiable ? 'Aceita propostas' : 'Preço definido'), const Divider(height: 18),
      _infoRow(Icons.local_shipping_outlined, 'Entrega', item.delivery), const Divider(height: 18),
      _infoRow(Icons.schedule_outlined, 'Publicado', 'Há poucos dias'),
    ])),
    const SizedBox(height: 18),
    const Text('Vendedor', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: ink)),
    const SizedBox(height: 10),
    Row(children: [CircleAvatar(radius: 23, backgroundColor: lilac, child: Text(_initials(item.seller), style: const TextStyle(color: purple, fontWeight: FontWeight.w900))), const SizedBox(width: 11), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(item.seller, style: const TextStyle(color: ink, fontWeight: FontWeight.bold)), const SizedBox(height: 3), const Row(children: [Icon(Icons.star_rounded, color: Color(0xFFFFB547), size: 15), Text(' 4,9 • Vendedor demonstrativo', style: TextStyle(color: muted, fontSize: 11))])])), TextButton(onPressed: () => _info(context, 'Vitrine do vendedor', 'A página pública do vendedor será conectada ao perfil quando houver contas reais.'), child: const Text('Ver perfil'))]),
    const SizedBox(height: 20),
    Row(children: [Expanded(child: OutlinedButton.icon(onPressed: () => _info(context, 'Favorito', 'Adicione este item aos seus favoritos pela página inicial ou pela aba Explorar.'), icon: const Icon(Icons.favorite_border), label: const Text('Favoritar'))), const SizedBox(width: 10), Expanded(child: FilledButton.icon(onPressed: () { Navigator.pop(context); _openChat(context, item.seller, item); }, icon: const Icon(Icons.chat_bubble_outline), label: const Text('Tenho interesse')))]),
  ]))));
}
Widget _pill(String text, Color bg) => Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: bg.withValues(alpha: .92), borderRadius: BorderRadius.circular(20)), child: Text(text, style: const TextStyle(fontSize: 10, color: ink, fontWeight: FontWeight.bold)));
Widget _detailIcon(IconData icon, String text) => Row(mainAxisSize: MainAxisSize.min, children: [Icon(icon, size: 14, color: purple), const SizedBox(width: 4), Text(text, style: const TextStyle(fontSize: 11, color: muted))]);
Widget _infoRow(IconData icon, String title, String value) => Row(children: [Icon(icon, color: purple, size: 19), const SizedBox(width: 10), Expanded(child: Text(title, style: const TextStyle(color: ink, fontSize: 12, fontWeight: FontWeight.w600))), Text(value, style: const TextStyle(color: muted, fontSize: 11))]);
String _initials(String name) => name.split(' ').take(2).map((e) => e.isNotEmpty ? e[0] : '').join().toUpperCase();
void _openChat(BuildContext context, String seller, Listing item) => Navigator.push(context, MaterialPageRoute(builder: (_) => ChatRoom(name: seller, item: item)));

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key, required this.favorites, required this.onFavorite});
  final Set<int> favorites; final ValueChanged<int> onFavorite;
  @override State<ExplorePage> createState() => _ExplorePageState();
}
class _ExplorePageState extends State<ExplorePage> {
  String query = ''; String category = 'Tudo'; String sort = 'Relevantes';
  final categories = const [('Tudo','✨'),('Moda','👚'),('Calçados','👟'),('Bolsas','👜'),('Eletrônicos','🎧'),('Casa','🏡'),('Acessórios','🕶️')];
  @override
  Widget build(BuildContext context) {
    var filtered = listings.asMap().entries.where((e) => (category == 'Tudo' || e.value.category == category) && ('${e.value.title} ${e.value.category} ${e.value.location}'.toLowerCase().contains(query.toLowerCase()))).toList();
    if (sort == 'Menor preço') filtered.sort((a,b) => _price(a.value.price).compareTo(_price(b.value.price)));
    if (sort == 'Maior preço') filtered.sort((a,b) => _price(b.value.price).compareTo(_price(a.value.price)));
    return SafeArea(child: Column(children: [
      Padding(padding: const EdgeInsets.fromLTRB(20, 20, 20, 12), child: Row(children: [const Expanded(child: Text('Explore novidades', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: ink))), IconButton(onPressed: () => _info(context, 'Filtros', 'Use as categorias e a ordenação para refinar os achados desta demonstração.'), icon: const Icon(Icons.tune_rounded))])),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: TextField(onChanged: (v) => setState(() => query = v), decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Buscar roupas, acessórios, itens...'))),
      const SizedBox(height: 15),
      const Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Align(alignment: Alignment.centerLeft, child: Text('Categorias', style: TextStyle(fontWeight: FontWeight.w900, color: ink, fontSize: 15)))),
      const SizedBox(height: 10),
      SizedBox(height: 96, child: ListView.separated(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 17), itemCount: categories.length, separatorBuilder: (_, __) => const SizedBox(width: 10), itemBuilder: (_, i) { final c = categories[i]; final selected = category == c.$1; return GestureDetector(onTap: () => setState(() => category = c.$1), child: SizedBox(width: 68, child: Column(children: [AnimatedContainer(duration: const Duration(milliseconds: 180), width: 58, height: 58, decoration: BoxDecoration(color: selected ? purple : lilac, borderRadius: BorderRadius.circular(19)), child: Center(child: Text(c.$2, style: const TextStyle(fontSize: 25)))), const SizedBox(height: 6), Text(c.$1, maxLines: 1, style: TextStyle(fontSize: 10, color: selected ? purple : ink, fontWeight: FontWeight.w700))]))); })),
      Padding(padding: const EdgeInsets.fromLTRB(20, 5, 20, 8), child: Row(children: [Text('${filtered.length} achados', style: const TextStyle(color: muted, fontSize: 12, fontWeight: FontWeight.w600)), const Spacer(), DropdownButton<String>(value: sort, underline: const SizedBox(), style: const TextStyle(color: ink, fontSize: 12, fontWeight: FontWeight.w700), items: const ['Relevantes','Menor preço','Maior preço'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v) => setState(() => sort = v ?? 'Relevantes'))])),
      Expanded(child: filtered.isEmpty ? const Center(child: Text('Nenhum item encontrado.', style: TextStyle(color: muted))) : GridView.builder(padding: const EdgeInsets.fromLTRB(16, 4, 16, 18), itemCount: filtered.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 14, crossAxisSpacing: 12, childAspectRatio: .69), itemBuilder: (_, i) { final e = filtered[i]; return ProductCard(item: e.value, liked: widget.favorites.contains(e.key), onLike: () => widget.onFavorite(e.key)); })),
    ]));
  }
}
double _price(String value) => double.tryParse(value.replaceAll('R\$', '').replaceAll('.', '').replaceAll(',', '.').trim()) ?? 0;

class SellPage extends StatefulWidget {
  const SellPage({super.key, required this.onPublish}); final ValueChanged<Listing> onPublish;
  @override State<SellPage> createState() => _SellPageState();
}
class _SellPageState extends State<SellPage> {
  final title = TextEditingController(), price = TextEditingController(), description = TextEditingController();
  String category = 'Moda'; String condition = 'Usado'; bool negotiable = true;
  @override void dispose() { title.dispose(); price.dispose(); description.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
    const Text('Anuncie seu desapego', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: ink)),
    const SizedBox(height: 6), const Text('Seu próximo ciclo começa com uma publicação.', style: TextStyle(color: muted)),
    const SizedBox(height: 20),
    Container(height: 145, decoration: BoxDecoration(color: lilac, borderRadius: BorderRadius.circular(22), border: Border.all(color: const Color(0xFFDCCBFA))), child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.add_a_photo_outlined, size: 36, color: purple), SizedBox(height: 8), Text('Adicionar fotos do produto', style: TextStyle(color: ink, fontWeight: FontWeight.bold)), Text('Upload de imagens será conectado ao serviço de armazenamento', style: TextStyle(color: muted, fontSize: 10))])),
    const SizedBox(height: 18), const _FieldLabel('Título do anúncio'), TextField(controller: title, decoration: const InputDecoration(hintText: 'Ex.: Bolsa em ótimo estado')),
    const SizedBox(height: 14), const _FieldLabel('Preço (R\$)'), TextField(controller: price, keyboardType: TextInputType.number, decoration: const InputDecoration(hintText: 'Ex.: 79,90')),
    const SizedBox(height: 14), const _FieldLabel('Categoria'), DropdownButtonFormField<String>(initialValue: category, items: ['Moda','Bolsas','Calçados','Eletrônicos','Casa','Acessórios'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v) => setState(() => category = v ?? 'Moda')),
    const SizedBox(height: 14), const _FieldLabel('Estado do produto'), Wrap(spacing: 8, children: ['Novo','Seminovo','Usado'].map((e) => ChoiceChip(label: Text(e), selected: condition == e, onSelected: (_) => setState(() => condition = e))).toList()),
    SwitchListTile(contentPadding: EdgeInsets.zero, value: negotiable, activeThumbColor: purple, title: const Text('Aceito propostas', style: TextStyle(color: ink, fontWeight: FontWeight.w600, fontSize: 13)), onChanged: (v) => setState(() => negotiable = v)),
    const SizedBox(height: 8), const _FieldLabel('Descrição'), TextField(controller: description, maxLines: 4, decoration: const InputDecoration(hintText: 'Conte detalhes importantes sobre o item...')),
    const SizedBox(height: 22), SizedBox(height: 54, child: FilledButton(onPressed: () {
      if (title.text.trim().isEmpty || price.text.trim().isEmpty) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Informe o título e o preço.'))); return; }
      final normalized = price.text.trim().replaceAll('R\$', '').trim();
      widget.onPublish(Listing(title.text.trim(), 'R\$ $normalized', category, 'Sua cidade', '✨', lilac, isNew: condition == 'Novo', condition: condition, description: description.text.trim().isEmpty ? 'Descrição não informada.' : description.text.trim(), seller: 'Você', negotiable: negotiable));
      title.clear(); price.clear(); description.clear();
    }, child: const Text('Publicar anúncio', style: TextStyle(fontWeight: FontWeight.bold)))),
  ]));
}
class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text); final String text;
  @override Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 7), child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, color: ink, fontSize: 13)));
}

class ChatPreview {
  ChatPreview(this.name, this.initials, this.color, this.message, this.time, this.item, {this.unread = 1});
  final String name, initials, message, time; final Color color; final Listing item; final int unread;
}
class ChatsPage extends StatefulWidget {
  const ChatsPage({super.key});
  @override State<ChatsPage> createState() => _ChatsPageState();
}
class _ChatsPageState extends State<ChatsPage> {
  late final chats = <ChatPreview>[
    ChatPreview('Ana Souza', 'AS', const Color(0xFFE8B6CB), 'O tênis ainda está disponível?', 'Agora', listings[1]),
    ChatPreview('Mariana Lima', 'ML', const Color(0xFFC8B8ED), 'Posso retirar amanhã?', 'Ontem', listings[2], unread: 0),
    ChatPreview('Pedro Costa', 'PC', const Color(0xFFB7D8C7), 'Obrigado pela negociação!', 'Seg', listings[0], unread: 0),
  ];
  String filter = 'Todas';
  @override
  Widget build(BuildContext context) => SafeArea(child: Column(children: [
    Padding(padding: const EdgeInsets.fromLTRB(20, 20, 20, 12), child: Row(children: [const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Mensagens', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: ink)), SizedBox(height: 4), Text('Converse, negocie e faça bons encontros.', style: TextStyle(color: muted, fontSize: 12))])), IconButton(onPressed: () => _info(context, 'Nova conversa', 'Abra um anúncio e toque em “Tenho interesse” para iniciar uma conversa demonstrativa.'), icon: const Icon(Icons.edit_square, color: purple))])),
    Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: TextField(onChanged: (v) => setState(() => filter = v), decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Buscar conversa...'))),
    const SizedBox(height: 14),
    Expanded(
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(18, 4, 18, 18),
        itemCount: chats.where((c) => c.name.toLowerCase().contains(filter.toLowerCase())).length,
        separatorBuilder: (_, __) => const Divider(height: 1, indent: 76),
        itemBuilder: (_, i) {
          final filteredChats = chats.where((e) => e.name.toLowerCase().contains(filter.toLowerCase())).toList();
          final c = filteredChats[i];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(vertical: 9, horizontal: 2),
            leading: Stack(
              children: [
                CircleAvatar(
                  radius: 27,
                  backgroundColor: c.color,
                  child: Text(c.initials, style: const TextStyle(color: ink, fontWeight: FontWeight.w800)),
                ),
                const Positioned(
                  right: 0,
                  bottom: 0,
                  child: CircleAvatar(radius: 6, backgroundColor: Color(0xFF56B98A)),
                ),
              ],
            ),
            title: Row(
              children: [
                Expanded(child: Text(c.name, style: const TextStyle(fontWeight: FontWeight.w800, color: ink))),
                Text(c.time, style: const TextStyle(color: muted, fontSize: 10)),
              ],
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      c.message,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: c.unread > 0 ? ink : muted,
                        fontWeight: c.unread > 0 ? FontWeight.w700 : FontWeight.normal,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  if (c.unread > 0)
                    Container(
                      width: 19,
                      height: 19,
                      decoration: const BoxDecoration(color: purple, shape: BoxShape.circle),
                      child: Center(
                        child: Text('${c.unread}', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                    ),
                ],
              ),
            ),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ChatRoom(name: c.name, item: c.item)),
            ),
          );
        },
      ),
    ),
  ]));
}

class ChatRoom extends StatefulWidget {
  const ChatRoom({super.key, required this.name, required this.item});
  final String name; final Listing item;
  @override State<ChatRoom> createState() => _ChatRoomState();
}
class _ChatRoomState extends State<ChatRoom> {
  final controller = TextEditingController();
  final messages = <(String, bool, String)>[];
  @override void initState() { super.initState(); messages.add(('Olá! Tenho interesse no produto. Ainda está disponível?', true, '10:42')); messages.add(('Oi! Está sim 😊 Posso te passar mais detalhes.', false, '10:44')); }
  @override void dispose() { controller.dispose(); super.dispose(); }
  void send() { final value = controller.text.trim(); if (value.isEmpty) return; setState(() { messages.add((value, true, 'Agora')); controller.clear(); }); }
  @override
  Widget build(BuildContext context) => Scaffold(backgroundColor: const Color(0xFFF9F7FC), appBar: AppBar(titleSpacing: 0, title: Row(children: [const CircleAvatar(backgroundColor: lilac, child: Icon(Icons.person, color: purple)), const SizedBox(width: 9), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(widget.name, style: const TextStyle(color: ink, fontSize: 15, fontWeight: FontWeight.w800)), const Text('Vendedor demonstrativo', style: TextStyle(color: muted, fontSize: 10))])]), actions: [IconButton(onPressed: () => _info(context, 'Opções da conversa', 'Nesta demonstração, bloqueio, denúncia e sincronização de mensagens ainda não estão conectados.'), icon: const Icon(Icons.more_vert))]), body: Column(children: [
    Container(margin: const EdgeInsets.fromLTRB(14, 8, 14, 12), padding: const EdgeInsets.all(11), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Row(children: [Container(width: 48, height: 48, decoration: BoxDecoration(color: widget.item.bg, borderRadius: BorderRadius.circular(12)), child: Center(child: Text(widget.item.emoji, style: const TextStyle(fontSize: 25)))), const SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(widget.item.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: ink, fontWeight: FontWeight.bold, fontSize: 12)), Text(widget.item.price, style: const TextStyle(color: purple, fontWeight: FontWeight.w900))])), TextButton(onPressed: () => showModalBottomSheet(context: context, isScrollControlled: true, builder: (_) => ProductDetails(item: widget.item)), child: const Text('Ver item', style: TextStyle(fontSize: 11)))])),
    const Padding(padding: EdgeInsets.symmetric(vertical: 8), child: Text('HOJE', style: TextStyle(color: muted, fontSize: 9, letterSpacing: 1.5, fontWeight: FontWeight.bold))),
    Expanded(child: ListView.builder(padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8), itemCount: messages.length, itemBuilder: (_, i) { final m = messages[i]; return Align(alignment: m.$2 ? Alignment.centerRight : Alignment.centerLeft, child: Container(constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * .78), margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.fromLTRB(14, 11, 14, 8), decoration: BoxDecoration(color: m.$2 ? purple : Colors.white, borderRadius: BorderRadius.only(topLeft: const Radius.circular(17), topRight: const Radius.circular(17), bottomLeft: Radius.circular(m.$2 ? 17 : 4), bottomRight: Radius.circular(m.$2 ? 4 : 17))), child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text(m.$1, style: TextStyle(color: m.$2 ? Colors.white : ink, fontSize: 13, height: 1.35)), const SizedBox(height: 4), Text(m.$3, style: TextStyle(color: m.$2 ? Colors.white70 : muted, fontSize: 9))]))); })),
    SafeArea(top: false, child: Container(padding: const EdgeInsets.fromLTRB(10, 9, 10, 9), color: Colors.white, child: Row(children: [IconButton(onPressed: () => _info(context, 'Anexar', 'O envio de imagens e arquivos será conectado ao armazenamento na próxima etapa.'), icon: const Icon(Icons.add_circle_outline, color: purple)), Expanded(child: TextField(controller: controller, onSubmitted: (_) => send(), decoration: InputDecoration(hintText: 'Escreva uma mensagem...', filled: true, fillColor: const Color(0xFFF5F1FA), contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11), border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none)))), const SizedBox(width: 8), CircleAvatar(backgroundColor: purple, child: IconButton(onPressed: send, icon: const Icon(Icons.send_rounded, color: Colors.white, size: 18)))]))),
  ]));
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, required this.myListings, required this.favoritesCount, required this.onSell});
  final List<Listing> myListings; final int favoritesCount; final VoidCallback onSell;
  @override State<ProfilePage> createState() => _ProfilePageState();
}
class _ProfilePageState extends State<ProfilePage> {
  String name = 'Larissa'; String bio = 'Apaixonada por bons achados e novas histórias ✨'; String city = 'Sobral, Ceará'; int profileTab = 0;
  @override
  Widget build(BuildContext context) => SafeArea(child: ListView(padding: const EdgeInsets.fromLTRB(18, 12, 18, 24), children: [
    Row(children: [const Expanded(child: Text('Meu perfil', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: ink))), IconButton(onPressed: _editProfile, icon: const Icon(Icons.edit_outlined, color: purple)), IconButton(onPressed: _settings, icon: const Icon(Icons.settings_outlined, color: ink))]),
    Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFF4EEFF), Color(0xFFFFF7FB)]), borderRadius: BorderRadius.circular(24)), child: Column(children: [
      Stack(children: [const CircleAvatar(radius: 42, backgroundColor: Colors.white, child: Icon(Icons.person_rounded, color: purple, size: 48)), Positioned(right: 0, bottom: 0, child: Container(padding: const EdgeInsets.all(5), decoration: const BoxDecoration(color: purple, shape: BoxShape.circle), child: const Icon(Icons.camera_alt_rounded, size: 13, color: Colors.white)))]),
      const SizedBox(height: 10), Text(name, style: const TextStyle(fontSize: 21, color: ink, fontWeight: FontWeight.w900)), const SizedBox(height: 4), Text(city, style: const TextStyle(color: muted, fontSize: 11)), const SizedBox(height: 9), Text(bio, textAlign: TextAlign.center, style: const TextStyle(color: ink, fontSize: 12, height: 1.4)),
      const SizedBox(height: 17), Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [_profileStat('${widget.myListings.length}', 'Anúncios'), _profileStat('$favoritesCountSafe', 'Favoritos'), _profileStat('128', 'Seguidores'), _profileStat('86', 'Seguindo')]),
      const SizedBox(height: 15), SizedBox(width: double.infinity, child: OutlinedButton(onPressed: _editProfile, child: const Text('Editar perfil'))),
    ])),
    const SizedBox(height: 20),
    Row(children: [Expanded(child: _profileAction(Icons.inventory_2_outlined, 'Meus anúncios', '${widget.myListings.length}', () => setState(() => profileTab = 0))), const SizedBox(width: 9), Expanded(child: _profileAction(Icons.favorite_border, 'Favoritos', '$favoritesCountSafe', () => setState(() => profileTab = 1)))]),
    const SizedBox(height: 20),
    Row(children: [Expanded(child: GestureDetector(onTap: () => setState(() => profileTab = 0), child: _profileTab('Minha vitrine', profileTab == 0))), Expanded(child: GestureDetector(onTap: () => setState(() => profileTab = 1), child: _profileTab('Salvos', profileTab == 1)))]),
    const SizedBox(height: 12),
    if (profileTab == 0) ...[
      if (widget.myListings.isEmpty) Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: lilac, borderRadius: BorderRadius.circular(20)), child: Column(children: [const Icon(Icons.storefront_outlined, color: purple, size: 34), const SizedBox(height: 8), const Text('Sua vitrine está esperando!', style: TextStyle(fontWeight: FontWeight.bold, color: ink)), const SizedBox(height: 4), const Text('Publique seu primeiro desapego e mostre seus achados.', textAlign: TextAlign.center, style: TextStyle(color: muted, fontSize: 11)), const SizedBox(height: 12), FilledButton.tonal(onPressed: widget.onSell, child: const Text('Criar anúncio'))]))
      else ...widget.myListings.map((e) => Card(color: Colors.white, elevation: 0, child: ListTile(leading: CircleAvatar(backgroundColor: e.bg, child: Text(e.emoji)), title: Text(e.title, style: const TextStyle(fontWeight: FontWeight.bold, color: ink)), subtitle: Text(e.price, style: const TextStyle(color: purple, fontWeight: FontWeight.bold)), trailing: const Icon(Icons.chevron_right))))
    ] else Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: lilac, borderRadius: BorderRadius.circular(20)), child: const Column(children: [Icon(Icons.favorite_border, color: purple, size: 32), SizedBox(height: 8), Text('Seus favoritos ficam aqui', style: TextStyle(color: ink, fontWeight: FontWeight.bold)), Text('Salve itens interessantes enquanto explora.', style: TextStyle(color: muted, fontSize: 11))])),
    const SizedBox(height: 20),
    const Text('Minha conta', style: TextStyle(color: ink, fontWeight: FontWeight.w900, fontSize: 16)), const SizedBox(height: 8),
    _menuTile(Icons.star_outline_rounded, 'Avaliações', 'Sua reputação na comunidade', () => _info(context, 'Avaliações', 'As avaliações demonstrativas serão exibidas aqui quando houver transações concluídas.')),
    _menuTile(Icons.notifications_none_rounded, 'Notificações', 'Alertas e novidades', () => _info(context, 'Notificações', 'As notificações serão conectadas ao serviço de mensagens do aplicativo.')),
    _menuTile(Icons.shield_outlined, 'Segurança e privacidade', 'Controle sua experiência', () => _info(context, 'Segurança e privacidade', 'As opções de segurança serão vinculadas à conta após a integração de autenticação.')),
    _menuTile(Icons.help_outline_rounded, 'Central de ajuda', 'Dúvidas e suporte', () => _info(context, 'Central de ajuda', 'Entre em contato com o suporte quando o serviço estiver habilitado.')),
    _menuTile(Icons.info_outline_rounded, 'Sobre o Desapega+', 'Versão 1.1 • Comunidade de desapegos', () => _info(context, 'Sobre o Desapega+', 'Renove seu mundo. Dê uma nova vida ao que você ama.')),
  ]));
  int get favoritesCountSafe => widget.favoritesCount;
  Widget _profileStat(String value, String label) => Column(children: [Text(value, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: ink)), const SizedBox(height: 2), Text(label, style: const TextStyle(fontSize: 10, color: muted))]);
  Widget _profileAction(IconData icon, String title, String value, VoidCallback tap) => InkWell(onTap: tap, borderRadius: BorderRadius.circular(16), child: Container(padding: const EdgeInsets.all(13), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFEFEAF5))), child: Row(children: [Icon(icon, color: purple, size: 20), const SizedBox(width: 8), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(color: ink, fontSize: 11, fontWeight: FontWeight.bold)), Text(value, style: const TextStyle(color: muted, fontSize: 10))]))])));
  Widget _profileTab(String text, bool selected) => Container(padding: const EdgeInsets.only(bottom: 11), decoration: BoxDecoration(border: Border(bottom: BorderSide(color: selected ? purple : const Color(0xFFEAE5F0), width: selected ? 2 : 1))), child: Center(child: Text(text, style: TextStyle(color: selected ? purple : muted, fontWeight: FontWeight.w800, fontSize: 12))));
  Widget _menuTile(IconData icon, String title, String subtitle, VoidCallback tap) => ListTile(contentPadding: const EdgeInsets.symmetric(horizontal: 2), leading: Container(width: 40, height: 40, decoration: BoxDecoration(color: lilac, borderRadius: BorderRadius.circular(13)), child: Icon(icon, color: purple, size: 20)), title: Text(title, style: const TextStyle(color: ink, fontWeight: FontWeight.w700, fontSize: 12)), subtitle: Text(subtitle, style: const TextStyle(color: muted, fontSize: 10)), trailing: const Icon(Icons.chevron_right, color: muted), onTap: tap);
  void _editProfile() { final n = TextEditingController(text: name); final b = TextEditingController(text: bio); final c = TextEditingController(text: city); showDialog(context: context, builder: (ctx) => AlertDialog(title: const Text('Editar perfil'), content: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [TextField(controller: n, decoration: const InputDecoration(labelText: 'Nome')), const SizedBox(height: 10), TextField(controller: b, maxLines: 2, decoration: const InputDecoration(labelText: 'Sobre você')), const SizedBox(height: 10), TextField(controller: c, decoration: const InputDecoration(labelText: 'Cidade'))])), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')), FilledButton(onPressed: () { setState(() { name = n.text.trim().isEmpty ? name : n.text.trim(); bio = b.text.trim(); city = c.text.trim(); }); Navigator.pop(ctx); }, child: const Text('Salvar'))])); }
  void _settings() => showModalBottomSheet(context: context, builder: (ctx) => SafeArea(child: Column(mainAxisSize: MainAxisSize.min, children: [const ListTile(title: Text('Configurações', style: TextStyle(fontWeight: FontWeight.w900))), ListTile(leading: const Icon(Icons.lock_outline), title: const Text('Privacidade'), onTap: () { Navigator.pop(ctx); _info(context, 'Privacidade', 'Controles de privacidade estarão disponíveis com a conta conectada.'); }), ListTile(leading: const Icon(Icons.logout), title: const Text('Sair'), onTap: () { Navigator.pop(ctx); _info(context, 'Sessão visitante', 'Você está usando o aplicativo em modo demonstrativo.'); })])));
}

void _info(BuildContext context, String title, String message) => showDialog(context: context, builder: (_) => AlertDialog(title: Text(title), content: Text(message), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Entendi'))]));
).hasMatch(v.trim())) ? 'Informe um e-mail válido.' : null),
        const SizedBox(height: 13),
        TextFormField(controller: _password, obscureText: _hidePassword, decoration: InputDecoration(labelText: 'Senha', prefixIcon: const Icon(Icons.lock_outline), suffixIcon: IconButton(onPressed: () => setState(() => _hidePassword = !_hidePassword), icon: Icon(_hidePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined))), validator: (v) => (v == null || v.length < 6) ? 'A senha deve ter pelo menos 6 caracteres.' : null),
        if (!_register) Align(alignment: Alignment.centerRight, child: TextButton(onPressed: _resetPassword, child: const Text('Esqueci minha senha'))),
        const SizedBox(height: 12),
        SizedBox(height: 54, child: FilledButton(onPressed: _loading ? null : _submit, child: _loading ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : Text(_register ? 'Criar minha conta' : 'Entrar', style: const TextStyle(fontWeight: FontWeight.bold)))),
        const SizedBox(height: 14),
        TextButton(onPressed: _loading ? null : () => setState(() => _register = !_register), child: Text(_register ? 'Já tenho uma conta • Entrar' : 'Ainda não tem conta? Criar agora')),
      ])),
    ))),
  );
}

class Listing {
  Listing(this.title, this.price, this.category, this.location, this.emoji, this.bg,
      {this.isNew = false, this.condition = 'Seminovo', this.description = 'Produto bem cuidado, conservado e pronto para ganhar uma nova história.', this.seller = 'Mariana Alves', this.negotiable = true, this.delivery = 'Combinar com vendedor'});
  final String title, price, category, location, emoji, condition, description, seller, delivery;
  final Color bg;
  final bool isNew, negotiable;
}

final listings = <Listing>[
  Listing('Bolsa tiracolo minimalista', 'R\$ 79,90', 'Bolsas', 'Sobral, CE', '👜', peach, condition: 'Seminovo', seller: 'Ana Souza', description: 'Bolsa versátil para o dia a dia. Possui ótimo espaço interno, alça ajustável e está muito bem conservada.'),
  Listing('Tênis casual branco', 'R\$ 119,00', 'Calçados', 'Tianguá, CE', '👟', const Color(0xFFEAF1FF), isNew: true, condition: 'Novo com etiqueta', seller: 'Pedro Costa', description: 'Tênis casual confortável, nunca usado. Ideal para compor looks leves.'),
  Listing('Vestido floral', 'R\$ 69,90', 'Moda', 'Sobral, CE', '👗', const Color(0xFFFFEAF1), seller: 'Mariana Lima', description: 'Vestido floral leve, ótimo caimento e tecido confortável.'),
  Listing('Fone bluetooth', 'R\$ 89,90', 'Eletrônicos', 'Fortaleza, CE', '🎧', lilac, condition: 'Seminovo', seller: 'Lucas Mendes', description: 'Fone bluetooth funcionando perfeitamente. Acompanha estojo de carregamento.'),
  Listing('Óculos de sol', 'R\$ 45,00', 'Acessórios', 'Sobral, CE', '🕶️', mint, seller: 'Ana Souza'),
  Listing('Cafeteira compacta', 'R\$ 135,00', 'Casa', 'Tianguá, CE', '☕', const Color(0xFFFFF2DC), seller: 'João Ribeiro'),
  Listing('Jaqueta jeans', 'R\$ 95,00', 'Moda', 'Sobral, CE', '🧥', const Color(0xFFE8F0FA), seller: 'Bia Rocha'),
  Listing('Mochila urbana', 'R\$ 72,00', 'Acessórios', 'Tianguá, CE', '🎒', const Color(0xFFEDE9FF), seller: 'Rafa Nunes'),
];

class Story {
  const Story(this.name, this.initials, this.color, this.caption, this.product);
  final String name, initials, caption, product;
  final Color color;
}
final stories = <Story>[
  const Story('Ana Souza', 'AS', Color(0xFFE6B4C8), 'Achadinhos que merecem uma nova história ✨', 'Bolsa tiracolo'),
  const Story('Mariana', 'ML', Color(0xFFB9A5E8), 'Novidades na minha vitrine hoje!', 'Moda feminina'),
  const Story('Pedro', 'PC', Color(0xFFA6CDB8), 'Tênis em ótimo estado 👟', 'Calçados'),
  const Story('Bia Rocha', 'BR', Color(0xFFF0C5A8), 'Peças selecionadas com carinho', 'Jaqueta jeans'),
  const Story('Rafa', 'RN', Color(0xFFA9C8E8), 'Desapegos da semana', 'Acessórios'),
];

class AppShell extends StatefulWidget {
  const AppShell({super.key});
  @override
  State<AppShell> createState() => _AppShellState();
}
class _AppShellState extends State<AppShell> {
  int tab = 0;
  final Set<int> favorites = {};
  final List<Listing> myListings = [];
  void toggleFav(int i) => setState(() => favorites.contains(i) ? favorites.remove(i) : favorites.add(i));
  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(favorites: favorites, onFavorite: toggleFav, onExplore: () => setState(() => tab = 1), onStory: (i) => _openStory(context, i)),
      ExplorePage(favorites: favorites, onFavorite: toggleFav),
      SellPage(onPublish: (item) { setState(() { myListings.insert(0, item); tab = 4; }); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Anúncio adicionado à sua vitrine!'))); }),
      const ChatsPage(),
      ProfilePage(myListings: myListings, favoritesCount: favorites.length, onSell: () => setState(() => tab = 2)),
    ];
    return Scaffold(
      body: IndexedStack(index: tab, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab, onDestinationSelected: (v) => setState(() => tab = v),
        backgroundColor: Colors.white, indicatorColor: lilac, height: 72,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Início'),
          NavigationDestination(icon: Icon(Icons.search_rounded), selectedIcon: Icon(Icons.travel_explore_rounded), label: 'Explorar'),
          NavigationDestination(icon: Icon(Icons.add_circle_outline_rounded), selectedIcon: Icon(Icons.add_circle_rounded), label: 'Anunciar'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline_rounded), selectedIcon: Icon(Icons.chat_bubble_rounded), label: 'Chats'),
          NavigationDestination(icon: Icon(Icons.person_outline_rounded), selectedIcon: Icon(Icons.person_rounded), label: 'Perfil'),
        ],
      ),
    );
  }
  void _openStory(BuildContext context, int index) => showDialog(context: context, barrierColor: Colors.black87, builder: (_) => StoryViewer(initialIndex: index));
}

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.favorites, required this.onFavorite, required this.onExplore, required this.onStory});
  final Set<int> favorites; final ValueChanged<int> onFavorite; final VoidCallback onExplore; final ValueChanged<int> onStory;
  @override
  Widget build(BuildContext context) => SafeArea(child: CustomScrollView(slivers: [
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 18, 20, 8), child: Row(children: [
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Olá, tudo bem? 👋', style: TextStyle(color: muted, fontSize: 13)), SizedBox(height: 3), Text('O que vamos descobrir?', style: TextStyle(color: ink, fontSize: 21, fontWeight: FontWeight.w900, letterSpacing: -.5))])),
      IconButton(onPressed: () => _info(context, 'Notificações', 'Você está em uma versão demonstrativa. Suas notificações aparecerão aqui quando o serviço estiver conectado.'), icon: const Icon(Icons.notifications_none_rounded, color: ink)),
    ]))),
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(18, 8, 18, 5), child: Row(children: [const Text('Comunidade', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17, color: ink)), const Spacer(), TextButton(onPressed: () => onStory(0), child: const Text('Ver stories'))]))),
    SliverToBoxAdapter(child: SizedBox(height: 108, child: ListView.separated(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 17), itemCount: stories.length + 1, separatorBuilder: (_, __) => const SizedBox(width: 13), itemBuilder: (_, i) {
      if (i == 0) return GestureDetector(onTap: () => _info(context, 'Seu story', 'A publicação de stories com fotos será habilitada quando o aplicativo receber o serviço de imagens.'), child: SizedBox(width: 66, child: Column(children: [Container(width: 62, height: 62, decoration: BoxDecoration(color: lilac, borderRadius: BorderRadius.circular(22)), child: const Icon(Icons.add_rounded, color: purple, size: 30)), const SizedBox(height: 6), const Text('Seu story', style: TextStyle(fontSize: 10, color: ink, fontWeight: FontWeight.w600))])));
      final s = stories[i - 1];
      return GestureDetector(onTap: () => onStory(i - 1), child: SizedBox(width: 66, child: Column(children: [Container(padding: const EdgeInsets.all(3), decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: purple, width: 2)), child: CircleAvatar(radius: 26, backgroundColor: s.color, child: Text(s.initials, style: const TextStyle(color: ink, fontWeight: FontWeight.w800, fontSize: 12)))), const SizedBox(height: 6), Text(s.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10, color: ink, fontWeight: FontWeight.w600))])));
    }))),
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12), child: Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF9B68EC), Color(0xFF7541D0)]), borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: purple.withValues(alpha: .18), blurRadius: 18, offset: const Offset(0, 8))]), child: Row(children: [
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('SEU PRÓXIMO ACHADO', style: TextStyle(color: Color(0xFFE8D9FF), fontSize: 9, letterSpacing: 1.5, fontWeight: FontWeight.bold)), SizedBox(height: 8), Text('Encontre algo\nque é a sua cara.', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900, height: 1.12)), SizedBox(height: 12), Text('Peças únicas esperando por você.', style: TextStyle(color: Colors.white70, fontSize: 11))])),
      const Text('🛍️', style: TextStyle(fontSize: 62)),
    ])))),
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 8, 20, 12), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Categorias', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: ink)), TextButton(onPressed: onExplore, child: const Text('Ver todas'))]))),
    SliverToBoxAdapter(child: SizedBox(height: 88, child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16), children: const [_Category('👚','Moda'), _Category('👟','Calçados'), _Category('👜','Bolsas'), _Category('🎧','Tech'), _Category('🏡','Casa'), _Category('✨','Beleza')]))),
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 18, 20, 12), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Achados para você', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: ink)), TextButton(onPressed: onExplore, child: const Text('Explorar'))]))),
    SliverPadding(padding: const EdgeInsets.symmetric(horizontal: 16), sliver: SliverGrid(delegate: SliverChildBuilderDelegate((context, i) => ProductCard(item: listings[i], liked: favorites.contains(i), onLike: () => onFavorite(i)), childCount: listings.length), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 14, crossAxisSpacing: 12, childAspectRatio: .69))),
    const SliverToBoxAdapter(child: SizedBox(height: 24)),
  ]));
}

class StoryViewer extends StatefulWidget {
  const StoryViewer({super.key, required this.initialIndex});
  final int initialIndex;
  @override State<StoryViewer> createState() => _StoryViewerState();
}
class _StoryViewerState extends State<StoryViewer> {
  late int index;
  @override void initState() { super.initState(); index = widget.initialIndex; }
  @override
  Widget build(BuildContext context) {
    final story = stories[index];
    return Dialog(backgroundColor: Colors.transparent, insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 28), child: ClipRRect(borderRadius: BorderRadius.circular(28), child: Container(height: MediaQuery.of(context).size.height * .78, decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [story.color, const Color(0xFF6E50A8), const Color(0xFF32254D)])), child: Stack(children: [
      Positioned.fill(child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Text(story.product, style: const TextStyle(color: Colors.white70, fontSize: 13, letterSpacing: 1.5, fontWeight: FontWeight.w700)), const SizedBox(height: 18), Text(_storyEmoji(index), style: const TextStyle(fontSize: 112)), const SizedBox(height: 22), Padding(padding: const EdgeInsets.symmetric(horizontal: 30), child: Text(story.caption, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 23, height: 1.25, fontWeight: FontWeight.w800)))]))),
      Positioned(top: 14, left: 14, right: 14, child: Row(children: [Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(5), child: const LinearProgressIndicator(value: 1, minHeight: 3, backgroundColor: Colors.white38, color: Colors.white))), const SizedBox(width: 10), IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close, color: Colors.white))])),
      Positioned(left: 14, bottom: 18, child: Row(children: [CircleAvatar(backgroundColor: Colors.white, child: Text(story.initials, style: const TextStyle(color: ink, fontWeight: FontWeight.bold))), const SizedBox(width: 9), Text(story.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))])),
      Positioned(right: 12, bottom: 14, child: Row(children: [IconButton(onPressed: () => setState(() => index = (index - 1 + stories.length) % stories.length), icon: const Icon(Icons.chevron_left, color: Colors.white, size: 30)), IconButton(onPressed: () => setState(() => index = (index + 1) % stories.length), icon: const Icon(Icons.chevron_right, color: Colors.white, size: 30))])),
    ]))));
  }
  String _storyEmoji(int i) => const ['👜', '👗', '👟', '🧥', '🎒'][i];
}

class _Category extends StatelessWidget {
  const _Category(this.emoji, this.label); final String emoji, label;
  @override Widget build(BuildContext context) => Container(width: 75, margin: const EdgeInsets.symmetric(horizontal: 5), child: Column(children: [Container(width: 54, height: 54, decoration: BoxDecoration(color: lilac, borderRadius: BorderRadius.circular(18)), child: Center(child: Text(emoji, style: const TextStyle(fontSize: 25)))), const SizedBox(height: 6), Text(label, style: const TextStyle(fontSize: 11, color: ink, fontWeight: FontWeight.w600))]));
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.item, required this.liked, required this.onLike});
  final Listing item; final bool liked; final VoidCallback onLike;
  @override
  Widget build(BuildContext context) => InkWell(onTap: () => showModalBottomSheet(context: context, isScrollControlled: true, backgroundColor: Colors.white, builder: (_) => ProductDetails(item: item)), borderRadius: BorderRadius.circular(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Expanded(child: Stack(children: [
      Container(width: double.infinity, decoration: BoxDecoration(color: item.bg, borderRadius: BorderRadius.circular(19)), child: Center(child: Text(item.emoji, style: const TextStyle(fontSize: 65)))),
      if (item.isNew) Positioned(left: 9, top: 9, child: Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5), decoration: BoxDecoration(color: mint, borderRadius: BorderRadius.circular(20)), child: const Text('NOVO', style: TextStyle(fontSize: 8, fontWeight: FontWeight.w900, color: Color(0xFF347C58))))),
      Positioned(right: 8, top: 8, child: InkWell(onTap: onLike, child: CircleAvatar(radius: 16, backgroundColor: Colors.white.withValues(alpha: .92), child: Icon(liked ? Icons.favorite : Icons.favorite_border, size: 17, color: liked ? Colors.pink : ink)))),
    ])),
    const SizedBox(height: 8),
    Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: ink, fontWeight: FontWeight.w700)),
    const SizedBox(height: 3),
    Text(item.price, style: const TextStyle(fontSize: 15, color: purple, fontWeight: FontWeight.w900)),
    const SizedBox(height: 3),
    Row(children: [const Icon(Icons.location_on_outlined, size: 12, color: muted), const SizedBox(width: 2), Expanded(child: Text(item.location, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10, color: muted)))]),
  ]));
}

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key, required this.item}); final Listing item;
  @override
  Widget build(BuildContext context) => SafeArea(child: SingleChildScrollView(child: Padding(padding: const EdgeInsets.fromLTRB(20, 12, 20, 26), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Center(child: Container(width: 42, height: 4, decoration: BoxDecoration(color: const Color(0xFFE7E1EF), borderRadius: BorderRadius.circular(4)))),
    const SizedBox(height: 16),
    Container(height: 235, width: double.infinity, decoration: BoxDecoration(color: item.bg, borderRadius: BorderRadius.circular(24)), child: Stack(children: [Center(child: Text(item.emoji, style: const TextStyle(fontSize: 105))), Positioned(left: 12, top: 12, child: _pill(item.condition, Colors.white)), Positioned(right: 12, top: 12, child: _pill('Destaque', Colors.white))])),
    const SizedBox(height: 18),
    Row(children: [Expanded(child: Text(item.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: ink, letterSpacing: -.5))), IconButton(onPressed: () => _info(context, 'Compartilhar', 'O compartilhamento estará disponível quando a publicação tiver um link público.'), icon: const Icon(Icons.ios_share_rounded, color: muted))]),
    Text(item.price, style: const TextStyle(fontSize: 25, color: purple, fontWeight: FontWeight.w900)),
    const SizedBox(height: 8),
    Wrap(spacing: 12, runSpacing: 6, children: [ _detailIcon(Icons.category_outlined, item.category), _detailIcon(Icons.location_on_outlined, item.location), _detailIcon(Icons.verified_outlined, item.condition)]),
    const SizedBox(height: 20),
    const Text('Sobre este item', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: ink)),
    const SizedBox(height: 8), Text(item.description, style: const TextStyle(color: muted, height: 1.55, fontSize: 13)),
    const SizedBox(height: 18),
    Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: const Color(0xFFF8F5FC), borderRadius: BorderRadius.circular(18)), child: Column(children: [
      _infoRow(Icons.handshake_outlined, 'Negociação', item.negotiable ? 'Aceita propostas' : 'Preço definido'), const Divider(height: 18),
      _infoRow(Icons.local_shipping_outlined, 'Entrega', item.delivery), const Divider(height: 18),
      _infoRow(Icons.schedule_outlined, 'Publicado', 'Há poucos dias'),
    ])),
    const SizedBox(height: 18),
    const Text('Vendedor', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: ink)),
    const SizedBox(height: 10),
    Row(children: [CircleAvatar(radius: 23, backgroundColor: lilac, child: Text(_initials(item.seller), style: const TextStyle(color: purple, fontWeight: FontWeight.w900))), const SizedBox(width: 11), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(item.seller, style: const TextStyle(color: ink, fontWeight: FontWeight.bold)), const SizedBox(height: 3), const Row(children: [Icon(Icons.star_rounded, color: Color(0xFFFFB547), size: 15), Text(' 4,9 • Vendedor demonstrativo', style: TextStyle(color: muted, fontSize: 11))])])), TextButton(onPressed: () => _info(context, 'Vitrine do vendedor', 'A página pública do vendedor será conectada ao perfil quando houver contas reais.'), child: const Text('Ver perfil'))]),
    const SizedBox(height: 20),
    Row(children: [Expanded(child: OutlinedButton.icon(onPressed: () => _info(context, 'Favorito', 'Adicione este item aos seus favoritos pela página inicial ou pela aba Explorar.'), icon: const Icon(Icons.favorite_border), label: const Text('Favoritar'))), const SizedBox(width: 10), Expanded(child: FilledButton.icon(onPressed: () { Navigator.pop(context); _openChat(context, item.seller, item); }, icon: const Icon(Icons.chat_bubble_outline), label: const Text('Tenho interesse')))]),
  ]))));
}
Widget _pill(String text, Color bg) => Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: bg.withValues(alpha: .92), borderRadius: BorderRadius.circular(20)), child: Text(text, style: const TextStyle(fontSize: 10, color: ink, fontWeight: FontWeight.bold)));
Widget _detailIcon(IconData icon, String text) => Row(mainAxisSize: MainAxisSize.min, children: [Icon(icon, size: 14, color: purple), const SizedBox(width: 4), Text(text, style: const TextStyle(fontSize: 11, color: muted))]);
Widget _infoRow(IconData icon, String title, String value) => Row(children: [Icon(icon, color: purple, size: 19), const SizedBox(width: 10), Expanded(child: Text(title, style: const TextStyle(color: ink, fontSize: 12, fontWeight: FontWeight.w600))), Text(value, style: const TextStyle(color: muted, fontSize: 11))]);
String _initials(String name) => name.split(' ').take(2).map((e) => e.isNotEmpty ? e[0] : '').join().toUpperCase();
void _openChat(BuildContext context, String seller, Listing item) => Navigator.push(context, MaterialPageRoute(builder: (_) => ChatRoom(name: seller, item: item)));

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key, required this.favorites, required this.onFavorite});
  final Set<int> favorites; final ValueChanged<int> onFavorite;
  @override State<ExplorePage> createState() => _ExplorePageState();
}
class _ExplorePageState extends State<ExplorePage> {
  String query = ''; String category = 'Tudo'; String sort = 'Relevantes';
  final categories = const [('Tudo','✨'),('Moda','👚'),('Calçados','👟'),('Bolsas','👜'),('Eletrônicos','🎧'),('Casa','🏡'),('Acessórios','🕶️')];
  @override
  Widget build(BuildContext context) {
    var filtered = listings.asMap().entries.where((e) => (category == 'Tudo' || e.value.category == category) && ('${e.value.title} ${e.value.category} ${e.value.location}'.toLowerCase().contains(query.toLowerCase()))).toList();
    if (sort == 'Menor preço') filtered.sort((a,b) => _price(a.value.price).compareTo(_price(b.value.price)));
    if (sort == 'Maior preço') filtered.sort((a,b) => _price(b.value.price).compareTo(_price(a.value.price)));
    return SafeArea(child: Column(children: [
      Padding(padding: const EdgeInsets.fromLTRB(20, 20, 20, 12), child: Row(children: [const Expanded(child: Text('Explore novidades', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: ink))), IconButton(onPressed: () => _info(context, 'Filtros', 'Use as categorias e a ordenação para refinar os achados desta demonstração.'), icon: const Icon(Icons.tune_rounded))])),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: TextField(onChanged: (v) => setState(() => query = v), decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Buscar roupas, acessórios, itens...'))),
      const SizedBox(height: 15),
      const Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Align(alignment: Alignment.centerLeft, child: Text('Categorias', style: TextStyle(fontWeight: FontWeight.w900, color: ink, fontSize: 15)))),
      const SizedBox(height: 10),
      SizedBox(height: 96, child: ListView.separated(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 17), itemCount: categories.length, separatorBuilder: (_, __) => const SizedBox(width: 10), itemBuilder: (_, i) { final c = categories[i]; final selected = category == c.$1; return GestureDetector(onTap: () => setState(() => category = c.$1), child: SizedBox(width: 68, child: Column(children: [AnimatedContainer(duration: const Duration(milliseconds: 180), width: 58, height: 58, decoration: BoxDecoration(color: selected ? purple : lilac, borderRadius: BorderRadius.circular(19)), child: Center(child: Text(c.$2, style: const TextStyle(fontSize: 25)))), const SizedBox(height: 6), Text(c.$1, maxLines: 1, style: TextStyle(fontSize: 10, color: selected ? purple : ink, fontWeight: FontWeight.w700))]))); })),
      Padding(padding: const EdgeInsets.fromLTRB(20, 5, 20, 8), child: Row(children: [Text('${filtered.length} achados', style: const TextStyle(color: muted, fontSize: 12, fontWeight: FontWeight.w600)), const Spacer(), DropdownButton<String>(value: sort, underline: const SizedBox(), style: const TextStyle(color: ink, fontSize: 12, fontWeight: FontWeight.w700), items: const ['Relevantes','Menor preço','Maior preço'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v) => setState(() => sort = v ?? 'Relevantes'))])),
      Expanded(child: filtered.isEmpty ? const Center(child: Text('Nenhum item encontrado.', style: TextStyle(color: muted))) : GridView.builder(padding: const EdgeInsets.fromLTRB(16, 4, 16, 18), itemCount: filtered.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 14, crossAxisSpacing: 12, childAspectRatio: .69), itemBuilder: (_, i) { final e = filtered[i]; return ProductCard(item: e.value, liked: widget.favorites.contains(e.key), onLike: () => widget.onFavorite(e.key)); })),
    ]));
  }
}
double _price(String value) => double.tryParse(value.replaceAll('R\$', '').replaceAll('.', '').replaceAll(',', '.').trim()) ?? 0;

class SellPage extends StatefulWidget {
  const SellPage({super.key, required this.onPublish}); final ValueChanged<Listing> onPublish;
  @override State<SellPage> createState() => _SellPageState();
}
class _SellPageState extends State<SellPage> {
  final title = TextEditingController(), price = TextEditingController(), description = TextEditingController();
  String category = 'Moda'; String condition = 'Usado'; bool negotiable = true;
  @override void dispose() { title.dispose(); price.dispose(); description.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
    const Text('Anuncie seu desapego', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: ink)),
    const SizedBox(height: 6), const Text('Seu próximo ciclo começa com uma publicação.', style: TextStyle(color: muted)),
    const SizedBox(height: 20),
    Container(height: 145, decoration: BoxDecoration(color: lilac, borderRadius: BorderRadius.circular(22), border: Border.all(color: const Color(0xFFDCCBFA))), child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.add_a_photo_outlined, size: 36, color: purple), SizedBox(height: 8), Text('Adicionar fotos do produto', style: TextStyle(color: ink, fontWeight: FontWeight.bold)), Text('Upload de imagens será conectado ao serviço de armazenamento', style: TextStyle(color: muted, fontSize: 10))])),
    const SizedBox(height: 18), const _FieldLabel('Título do anúncio'), TextField(controller: title, decoration: const InputDecoration(hintText: 'Ex.: Bolsa em ótimo estado')),
    const SizedBox(height: 14), const _FieldLabel('Preço (R\$)'), TextField(controller: price, keyboardType: TextInputType.number, decoration: const InputDecoration(hintText: 'Ex.: 79,90')),
    const SizedBox(height: 14), const _FieldLabel('Categoria'), DropdownButtonFormField<String>(initialValue: category, items: ['Moda','Bolsas','Calçados','Eletrônicos','Casa','Acessórios'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v) => setState(() => category = v ?? 'Moda')),
    const SizedBox(height: 14), const _FieldLabel('Estado do produto'), Wrap(spacing: 8, children: ['Novo','Seminovo','Usado'].map((e) => ChoiceChip(label: Text(e), selected: condition == e, onSelected: (_) => setState(() => condition = e))).toList()),
    SwitchListTile(contentPadding: EdgeInsets.zero, value: negotiable, activeThumbColor: purple, title: const Text('Aceito propostas', style: TextStyle(color: ink, fontWeight: FontWeight.w600, fontSize: 13)), onChanged: (v) => setState(() => negotiable = v)),
    const SizedBox(height: 8), const _FieldLabel('Descrição'), TextField(controller: description, maxLines: 4, decoration: const InputDecoration(hintText: 'Conte detalhes importantes sobre o item...')),
    const SizedBox(height: 22), SizedBox(height: 54, child: FilledButton(onPressed: () {
      if (title.text.trim().isEmpty || price.text.trim().isEmpty) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Informe o título e o preço.'))); return; }
      final normalized = price.text.trim().replaceAll('R\$', '').trim();
      widget.onPublish(Listing(title.text.trim(), 'R\$ $normalized', category, 'Sua cidade', '✨', lilac, isNew: condition == 'Novo', condition: condition, description: description.text.trim().isEmpty ? 'Descrição não informada.' : description.text.trim(), seller: 'Você', negotiable: negotiable));
      title.clear(); price.clear(); description.clear();
    }, child: const Text('Publicar anúncio', style: TextStyle(fontWeight: FontWeight.bold)))),
  ]));
}
class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text); final String text;
  @override Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 7), child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, color: ink, fontSize: 13)));
}

class ChatPreview {
  ChatPreview(this.name, this.initials, this.color, this.message, this.time, this.item, {this.unread = 1});
  final String name, initials, message, time; final Color color; final Listing item; final int unread;
}
class ChatsPage extends StatefulWidget {
  const ChatsPage({super.key});
  @override State<ChatsPage> createState() => _ChatsPageState();
}
class _ChatsPageState extends State<ChatsPage> {
  late final chats = <ChatPreview>[
    ChatPreview('Ana Souza', 'AS', const Color(0xFFE8B6CB), 'O tênis ainda está disponível?', 'Agora', listings[1]),
    ChatPreview('Mariana Lima', 'ML', const Color(0xFFC8B8ED), 'Posso retirar amanhã?', 'Ontem', listings[2], unread: 0),
    ChatPreview('Pedro Costa', 'PC', const Color(0xFFB7D8C7), 'Obrigado pela negociação!', 'Seg', listings[0], unread: 0),
  ];
  String filter = 'Todas';
  @override
  Widget build(BuildContext context) => SafeArea(child: Column(children: [
    Padding(padding: const EdgeInsets.fromLTRB(20, 20, 20, 12), child: Row(children: [const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Mensagens', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: ink)), SizedBox(height: 4), Text('Converse, negocie e faça bons encontros.', style: TextStyle(color: muted, fontSize: 12))])), IconButton(onPressed: () => _info(context, 'Nova conversa', 'Abra um anúncio e toque em “Tenho interesse” para iniciar uma conversa demonstrativa.'), icon: const Icon(Icons.edit_square, color: purple))])),
    Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: TextField(onChanged: (v) => setState(() => filter = v), decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Buscar conversa...'))),
    const SizedBox(height: 14),
    Expanded(
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(18, 4, 18, 18),
        itemCount: chats.where((c) => c.name.toLowerCase().contains(filter.toLowerCase())).length,
        separatorBuilder: (_, __) => const Divider(height: 1, indent: 76),
        itemBuilder: (_, i) {
          final filteredChats = chats.where((e) => e.name.toLowerCase().contains(filter.toLowerCase())).toList();
          final c = filteredChats[i];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(vertical: 9, horizontal: 2),
            leading: Stack(
              children: [
                CircleAvatar(
                  radius: 27,
                  backgroundColor: c.color,
                  child: Text(c.initials, style: const TextStyle(color: ink, fontWeight: FontWeight.w800)),
                ),
                const Positioned(
                  right: 0,
                  bottom: 0,
                  child: CircleAvatar(radius: 6, backgroundColor: Color(0xFF56B98A)),
                ),
              ],
            ),
            title: Row(
              children: [
                Expanded(child: Text(c.name, style: const TextStyle(fontWeight: FontWeight.w800, color: ink))),
                Text(c.time, style: const TextStyle(color: muted, fontSize: 10)),
              ],
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      c.message,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: c.unread > 0 ? ink : muted,
                        fontWeight: c.unread > 0 ? FontWeight.w700 : FontWeight.normal,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  if (c.unread > 0)
                    Container(
                      width: 19,
                      height: 19,
                      decoration: const BoxDecoration(color: purple, shape: BoxShape.circle),
                      child: Center(
                        child: Text('${c.unread}', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                    ),
                ],
              ),
            ),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ChatRoom(name: c.name, item: c.item)),
            ),
          );
        },
      ),
    ),
  ]));
}

class ChatRoom extends StatefulWidget {
  const ChatRoom({super.key, required this.name, required this.item});
  final String name; final Listing item;
  @override State<ChatRoom> createState() => _ChatRoomState();
}
class _ChatRoomState extends State<ChatRoom> {
  final controller = TextEditingController();
  final messages = <(String, bool, String)>[];
  @override void initState() { super.initState(); messages.add(('Olá! Tenho interesse no produto. Ainda está disponível?', true, '10:42')); messages.add(('Oi! Está sim 😊 Posso te passar mais detalhes.', false, '10:44')); }
  @override void dispose() { controller.dispose(); super.dispose(); }
  void send() { final value = controller.text.trim(); if (value.isEmpty) return; setState(() { messages.add((value, true, 'Agora')); controller.clear(); }); }
  @override
  Widget build(BuildContext context) => Scaffold(backgroundColor: const Color(0xFFF9F7FC), appBar: AppBar(titleSpacing: 0, title: Row(children: [const CircleAvatar(backgroundColor: lilac, child: Icon(Icons.person, color: purple)), const SizedBox(width: 9), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(widget.name, style: const TextStyle(color: ink, fontSize: 15, fontWeight: FontWeight.w800)), const Text('Vendedor demonstrativo', style: TextStyle(color: muted, fontSize: 10))])]), actions: [IconButton(onPressed: () => _info(context, 'Opções da conversa', 'Nesta demonstração, bloqueio, denúncia e sincronização de mensagens ainda não estão conectados.'), icon: const Icon(Icons.more_vert))]), body: Column(children: [
    Container(margin: const EdgeInsets.fromLTRB(14, 8, 14, 12), padding: const EdgeInsets.all(11), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Row(children: [Container(width: 48, height: 48, decoration: BoxDecoration(color: widget.item.bg, borderRadius: BorderRadius.circular(12)), child: Center(child: Text(widget.item.emoji, style: const TextStyle(fontSize: 25)))), const SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(widget.item.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: ink, fontWeight: FontWeight.bold, fontSize: 12)), Text(widget.item.price, style: const TextStyle(color: purple, fontWeight: FontWeight.w900))])), TextButton(onPressed: () => showModalBottomSheet(context: context, isScrollControlled: true, builder: (_) => ProductDetails(item: widget.item)), child: const Text('Ver item', style: TextStyle(fontSize: 11)))])),
    const Padding(padding: EdgeInsets.symmetric(vertical: 8), child: Text('HOJE', style: TextStyle(color: muted, fontSize: 9, letterSpacing: 1.5, fontWeight: FontWeight.bold))),
    Expanded(child: ListView.builder(padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8), itemCount: messages.length, itemBuilder: (_, i) { final m = messages[i]; return Align(alignment: m.$2 ? Alignment.centerRight : Alignment.centerLeft, child: Container(constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * .78), margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.fromLTRB(14, 11, 14, 8), decoration: BoxDecoration(color: m.$2 ? purple : Colors.white, borderRadius: BorderRadius.only(topLeft: const Radius.circular(17), topRight: const Radius.circular(17), bottomLeft: Radius.circular(m.$2 ? 17 : 4), bottomRight: Radius.circular(m.$2 ? 4 : 17))), child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text(m.$1, style: TextStyle(color: m.$2 ? Colors.white : ink, fontSize: 13, height: 1.35)), const SizedBox(height: 4), Text(m.$3, style: TextStyle(color: m.$2 ? Colors.white70 : muted, fontSize: 9))]))); })),
    SafeArea(top: false, child: Container(padding: const EdgeInsets.fromLTRB(10, 9, 10, 9), color: Colors.white, child: Row(children: [IconButton(onPressed: () => _info(context, 'Anexar', 'O envio de imagens e arquivos será conectado ao armazenamento na próxima etapa.'), icon: const Icon(Icons.add_circle_outline, color: purple)), Expanded(child: TextField(controller: controller, onSubmitted: (_) => send(), decoration: InputDecoration(hintText: 'Escreva uma mensagem...', filled: true, fillColor: const Color(0xFFF5F1FA), contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11), border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none)))), const SizedBox(width: 8), CircleAvatar(backgroundColor: purple, child: IconButton(onPressed: send, icon: const Icon(Icons.send_rounded, color: Colors.white, size: 18)))]))),
  ]));
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, required this.myListings, required this.favoritesCount, required this.onSell});
  final List<Listing> myListings; final int favoritesCount; final VoidCallback onSell;
  @override State<ProfilePage> createState() => _ProfilePageState();
}
class _ProfilePageState extends State<ProfilePage> {
  String name = 'Larissa'; String bio = 'Apaixonada por bons achados e novas histórias ✨'; String city = 'Sobral, Ceará'; int profileTab = 0;
  @override
  Widget build(BuildContext context) => SafeArea(child: ListView(padding: const EdgeInsets.fromLTRB(18, 12, 18, 24), children: [
    Row(children: [const Expanded(child: Text('Meu perfil', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: ink))), IconButton(onPressed: _editProfile, icon: const Icon(Icons.edit_outlined, color: purple)), IconButton(onPressed: _settings, icon: const Icon(Icons.settings_outlined, color: ink))]),
    Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFF4EEFF), Color(0xFFFFF7FB)]), borderRadius: BorderRadius.circular(24)), child: Column(children: [
      Stack(children: [const CircleAvatar(radius: 42, backgroundColor: Colors.white, child: Icon(Icons.person_rounded, color: purple, size: 48)), Positioned(right: 0, bottom: 0, child: Container(padding: const EdgeInsets.all(5), decoration: const BoxDecoration(color: purple, shape: BoxShape.circle), child: const Icon(Icons.camera_alt_rounded, size: 13, color: Colors.white)))]),
      const SizedBox(height: 10), Text(name, style: const TextStyle(fontSize: 21, color: ink, fontWeight: FontWeight.w900)), const SizedBox(height: 4), Text(city, style: const TextStyle(color: muted, fontSize: 11)), const SizedBox(height: 9), Text(bio, textAlign: TextAlign.center, style: const TextStyle(color: ink, fontSize: 12, height: 1.4)),
      const SizedBox(height: 17), Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [_profileStat('${widget.myListings.length}', 'Anúncios'), _profileStat('$favoritesCountSafe', 'Favoritos'), _profileStat('128', 'Seguidores'), _profileStat('86', 'Seguindo')]),
      const SizedBox(height: 15), SizedBox(width: double.infinity, child: OutlinedButton(onPressed: _editProfile, child: const Text('Editar perfil'))),
    ])),
    const SizedBox(height: 20),
    Row(children: [Expanded(child: _profileAction(Icons.inventory_2_outlined, 'Meus anúncios', '${widget.myListings.length}', () => setState(() => profileTab = 0))), const SizedBox(width: 9), Expanded(child: _profileAction(Icons.favorite_border, 'Favoritos', '$favoritesCountSafe', () => setState(() => profileTab = 1)))]),
    const SizedBox(height: 20),
    Row(children: [Expanded(child: GestureDetector(onTap: () => setState(() => profileTab = 0), child: _profileTab('Minha vitrine', profileTab == 0))), Expanded(child: GestureDetector(onTap: () => setState(() => profileTab = 1), child: _profileTab('Salvos', profileTab == 1)))]),
    const SizedBox(height: 12),
    if (profileTab == 0) ...[
      if (widget.myListings.isEmpty) Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: lilac, borderRadius: BorderRadius.circular(20)), child: Column(children: [const Icon(Icons.storefront_outlined, color: purple, size: 34), const SizedBox(height: 8), const Text('Sua vitrine está esperando!', style: TextStyle(fontWeight: FontWeight.bold, color: ink)), const SizedBox(height: 4), const Text('Publique seu primeiro desapego e mostre seus achados.', textAlign: TextAlign.center, style: TextStyle(color: muted, fontSize: 11)), const SizedBox(height: 12), FilledButton.tonal(onPressed: widget.onSell, child: const Text('Criar anúncio'))]))
      else ...widget.myListings.map((e) => Card(color: Colors.white, elevation: 0, child: ListTile(leading: CircleAvatar(backgroundColor: e.bg, child: Text(e.emoji)), title: Text(e.title, style: const TextStyle(fontWeight: FontWeight.bold, color: ink)), subtitle: Text(e.price, style: const TextStyle(color: purple, fontWeight: FontWeight.bold)), trailing: const Icon(Icons.chevron_right))))
    ] else Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: lilac, borderRadius: BorderRadius.circular(20)), child: const Column(children: [Icon(Icons.favorite_border, color: purple, size: 32), SizedBox(height: 8), Text('Seus favoritos ficam aqui', style: TextStyle(color: ink, fontWeight: FontWeight.bold)), Text('Salve itens interessantes enquanto explora.', style: TextStyle(color: muted, fontSize: 11))])),
    const SizedBox(height: 20),
    const Text('Minha conta', style: TextStyle(color: ink, fontWeight: FontWeight.w900, fontSize: 16)), const SizedBox(height: 8),
    _menuTile(Icons.star_outline_rounded, 'Avaliações', 'Sua reputação na comunidade', () => _info(context, 'Avaliações', 'As avaliações demonstrativas serão exibidas aqui quando houver transações concluídas.')),
    _menuTile(Icons.notifications_none_rounded, 'Notificações', 'Alertas e novidades', () => _info(context, 'Notificações', 'As notificações serão conectadas ao serviço de mensagens do aplicativo.')),
    _menuTile(Icons.shield_outlined, 'Segurança e privacidade', 'Controle sua experiência', () => _info(context, 'Segurança e privacidade', 'As opções de segurança serão vinculadas à conta após a integração de autenticação.')),
    _menuTile(Icons.help_outline_rounded, 'Central de ajuda', 'Dúvidas e suporte', () => _info(context, 'Central de ajuda', 'Entre em contato com o suporte quando o serviço estiver habilitado.')),
    _menuTile(Icons.info_outline_rounded, 'Sobre o Desapega+', 'Versão 1.1 • Comunidade de desapegos', () => _info(context, 'Sobre o Desapega+', 'Renove seu mundo. Dê uma nova vida ao que você ama.')),
  ]));
  int get favoritesCountSafe => widget.favoritesCount;
  Widget _profileStat(String value, String label) => Column(children: [Text(value, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: ink)), const SizedBox(height: 2), Text(label, style: const TextStyle(fontSize: 10, color: muted))]);
  Widget _profileAction(IconData icon, String title, String value, VoidCallback tap) => InkWell(onTap: tap, borderRadius: BorderRadius.circular(16), child: Container(padding: const EdgeInsets.all(13), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFEFEAF5))), child: Row(children: [Icon(icon, color: purple, size: 20), const SizedBox(width: 8), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(color: ink, fontSize: 11, fontWeight: FontWeight.bold)), Text(value, style: const TextStyle(color: muted, fontSize: 10))]))])));
  Widget _profileTab(String text, bool selected) => Container(padding: const EdgeInsets.only(bottom: 11), decoration: BoxDecoration(border: Border(bottom: BorderSide(color: selected ? purple : const Color(0xFFEAE5F0), width: selected ? 2 : 1))), child: Center(child: Text(text, style: TextStyle(color: selected ? purple : muted, fontWeight: FontWeight.w800, fontSize: 12))));
  Widget _menuTile(IconData icon, String title, String subtitle, VoidCallback tap) => ListTile(contentPadding: const EdgeInsets.symmetric(horizontal: 2), leading: Container(width: 40, height: 40, decoration: BoxDecoration(color: lilac, borderRadius: BorderRadius.circular(13)), child: Icon(icon, color: purple, size: 20)), title: Text(title, style: const TextStyle(color: ink, fontWeight: FontWeight.w700, fontSize: 12)), subtitle: Text(subtitle, style: const TextStyle(color: muted, fontSize: 10)), trailing: const Icon(Icons.chevron_right, color: muted), onTap: tap);
  void _editProfile() { final n = TextEditingController(text: name); final b = TextEditingController(text: bio); final c = TextEditingController(text: city); showDialog(context: context, builder: (ctx) => AlertDialog(title: const Text('Editar perfil'), content: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [TextField(controller: n, decoration: const InputDecoration(labelText: 'Nome')), const SizedBox(height: 10), TextField(controller: b, maxLines: 2, decoration: const InputDecoration(labelText: 'Sobre você')), const SizedBox(height: 10), TextField(controller: c, decoration: const InputDecoration(labelText: 'Cidade'))])), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')), FilledButton(onPressed: () { setState(() { name = n.text.trim().isEmpty ? name : n.text.trim(); bio = b.text.trim(); city = c.text.trim(); }); Navigator.pop(ctx); }, child: const Text('Salvar'))])); }
  void _settings() => showModalBottomSheet(context: context, builder: (ctx) => SafeArea(child: Column(mainAxisSize: MainAxisSize.min, children: [const ListTile(title: Text('Configurações', style: TextStyle(fontWeight: FontWeight.w900))), ListTile(leading: const Icon(Icons.lock_outline), title: const Text('Privacidade'), onTap: () { Navigator.pop(ctx); _info(context, 'Privacidade', 'Controles de privacidade estarão disponíveis com a conta conectada.'); }), ListTile(leading: const Icon(Icons.logout), title: const Text('Sair'), onTap: () { Navigator.pop(ctx); _info(context, 'Sessão visitante', 'Você está usando o aplicativo em modo demonstrativo.'); })])));
}

void _info(BuildContext context, String title, String message) => showDialog(context: context, builder: (_) => AlertDialog(title: Text(title), content: Text(message), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Entendi'))]));
