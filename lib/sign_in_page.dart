import 'package:flutter/material.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {

  final _formKey = GlobalKey<FormState>;
  final _emailCtrl = TextEditingController();
  final _

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(24)
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    "Entrar",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28, fontWeight: FontWeight.w700 
                    ),
                  )
                  SizedBox(height: 24,),
                  Form(
                      //key: _formKey
                    child: Column(
                    children: [
                      TextFormField(
                        controller: _emailCtrl,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) => (value == null || !value.contains('@')) ?
                        'Infome um e-mail válido!' : null,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder()
                          labelText: "Email",
                          
                        ),
                      )
                    ],
                  ) 
                  )
                ],
              ),    
            ),
          )
        )
      ),
    );
  }
}