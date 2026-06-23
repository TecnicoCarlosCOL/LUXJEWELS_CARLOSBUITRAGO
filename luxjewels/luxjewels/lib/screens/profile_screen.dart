import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../config/theme.dart';
import '../providers/cart_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notificaciones = true;
  bool _ofertas = false;
  bool _modoOscuro = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi perfil'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () =>
              context.canPop() ? context.pop() : context.go('/home'),
        ),
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 48,
                    backgroundColor: AppTheme.secondaryColor.withValues(alpha: 0.5),
                    child: const Icon(Icons.person,
                        size: 48, color: AppTheme.accentDark),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Cliente LuxJewels',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const ListTile(
            title: Text('usuario@demo.com'),
            leading: Icon(Icons.email_outlined, color: AppTheme.primaryColor),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 0, 4),
            child: Text(
              'PREFERENCIAS',
              style: TextStyle(
                  fontSize: 12,
                  color: AppTheme.textSecondary,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.6),
            ),
          ),
          SwitchListTile(
            activeThumbColor: AppTheme.primaryColor,
            title: const Text('Notificaciones'),
            subtitle: const Text('Recibir alertas de pedidos'),
            value: _notificaciones,
            onChanged: (v) => setState(() => _notificaciones = v),
          ),
          SwitchListTile(
            activeThumbColor: AppTheme.primaryColor,
            title: const Text('Ofertas y promociones'),
            subtitle: const Text('Nuevas colecciones y descuentos'),
            value: _ofertas,
            onChanged: (v) => setState(() => _ofertas = v),
          ),
          SwitchListTile(
            activeThumbColor: AppTheme.primaryColor,
            title: const Text('Modo oscuro'),
            subtitle: const Text('Próximamente disponible'),
            value: _modoOscuro,
            onChanged: (v) => setState(() => _modoOscuro = v),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Cerrar sesión',
                style: TextStyle(color: Colors.red)),
            onTap: () {
              context.read<CartProvider>().clear();
              context.go('/login');
            },
          ),
        ],
      ),
    );
  }
}
