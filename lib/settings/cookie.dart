import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' hide TextFormField;
import 'package:flutter/services.dart';
import 'package:webview_cookie_manager_plus/webview_cookie_manager_plus.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../components/components.dart';
import '../constants.dart';
import '../l10n/app_localizations.dart';
import '../platform_api.dart';
import '../utils/utils.dart';

class SettingsCookie extends StatefulWidget {
  const SettingsCookie({super.key});

  @override
  State<SettingsCookie> createState() => _SettingsCookieState();
}

class _SettingsCookieState extends State<SettingsCookie> {
  final _formKey = GlobalKey<FormState>();
  late final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return EditPage(
      title: Text(AppLocalizations.of(context)!.settingsItemCookie),
      onConfirmButtonPressed: () => _onSubmit(context),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                autofocus: true,
                controller: _controller,
                decoration: const InputDecoration(labelText: '请输入网址', prefixIcon: Icon(Icons.link)),
                validator: (value) {
                  if (_controller.text.trim().isEmpty) {
                    return AppLocalizations.of(context)!.formValidatorRequired;
                  }
                  final Uri? uri = Uri.tryParse(_controller.text);
                  if (uri == null) {
                    return AppLocalizations.of(context)!.formValidatorUrl;
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onSubmit(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      if (kIsWeb) {
        context.pushReplacementNamed(.external, arguments: _controller.text.trim());
      } else {
        Navigator.of(
          context,
          rootNavigator: true,
        ).pushReplacement(MaterialPageRoute(builder: (context) => _CookiePage(url: _controller.text.trim())));
      }
    }
  }
}

class _CookiePage extends StatefulWidget {
  const _CookiePage({required this.url});

  final String url;

  @override
  State<_CookiePage> createState() => _CookiePageState();
}

class _CookiePageState extends State<_CookiePage> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    if (!kIsWeb) {
      Uri uri = Uri.parse(widget.url);
      if (uri.scheme == '') {
        uri = uri.replace(scheme: 'https');
      }
      _controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setUserAgent(ua)
        ..loadRequest(uri);
      final cookieManager = WebviewCookieManager();
      cookieManager.clearCookies();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.small(onPressed: _getCookie, child: const Icon(Icons.cookie_outlined)),
      body: WebViewWidget(controller: _controller),
    );
  }

  Future<void> _getCookie() async {
    final cookieManager = WebviewCookieManager();
    final List<Cookie> gotCookies = await cookieManager.getCookies(await _controller.currentUrl());
    final String cookies = gotCookies.map((c) => '${c.name}=${c.value}').join('; ');
    await Clipboard.setData(ClipboardData(text: cookies));
    if (mounted) {
      await PlatformApi.showToast(AppLocalizations.of(context)!.tipCopiedSuccessfully);
    }
  }
}
