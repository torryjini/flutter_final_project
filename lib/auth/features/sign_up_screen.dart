import 'package:flutter/material.dart';
import 'package:flutter_final_project/auth/view_models/sign_up_view_model.dart';
import 'package:flutter_final_project/auth/widgets/auth_text_field.dart';
import 'package:flutter_final_project/auth/widgets/pink_button.dart';
import 'package:flutter_final_project/constant/gaps.dart';
import 'package:flutter_final_project/constant/sizes.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  static const routeUrl = "/signup";
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => SignUpScreenState();
}

class SignUpScreenState extends ConsumerState<SignUpScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Map<String, String> formData = {};

  void _onSignUnTap() {
    if (_formKey.currentState != null) {
      if (_formKey.currentState!.validate()) {
        _formKey.currentState!.save();
        ref
            .read(signUpProvider.notifier)
            .signUp(formData["email"]!, formData["password"]!, context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "MOOD",
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          color: Theme.of(context).scaffoldBackgroundColor,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: Sizes.size84,
            ),
            child: PinkButton(
              title: "Log in →",
              onTap: () {
                context.go("/login");
              },
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Sizes.size100),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Gaps.v96,
                Text(
                  "Join!",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Gaps.v36,
                Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AuthTextField(
                        hint: "Email",
                        obscure: false,
                        validator: (value) {
                          if (value != null && value.isEmpty) {
                            return "Please write your email";
                          }
                          return null;
                        },
                        onSaved: (newValue) {
                          if (newValue != null) {
                            formData["email"] = newValue;
                          }
                        },
                      ),
                      Gaps.v16,
                      AuthTextField(
                        hint: "Password",
                        obscure: true,
                        validator: (value) {
                          if (value != null && value.isEmpty) {
                            return "Please write your password";
                          }
                          return null;
                        },
                        onSaved: (newValue) {
                          if (newValue != null) {
                            formData["password"] = newValue;
                          }
                        },
                      ),
                    ],
                  ),
                ),
                Gaps.v16,
                PinkButton(
                  onTap: _onSignUnTap,
                  title: "Create account",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
