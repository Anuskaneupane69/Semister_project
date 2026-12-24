import 'package:material_ui/material_ui.dart';
import 'package:semester_project/pages/dashboard_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  bool rememberMe = false;

  static const blue = Color(0xFF2454A6);
  static const ink = Color(0xFF222222);
  static const muted = Color(0xFF6B7280);
  static const border = Color(0xFFBDBDBD);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 22,
            vertical: 35,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              const SizedBox(height: 70),

              // LOGO IMAGE

              Container(
                height: 168,
                width: double.infinity,

                decoration: BoxDecoration(
                  border: Border.all(
                    color: border,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(3),
                ),

                child: Image.asset(
                  'assets/images/loginlogo.png',
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 22),

              // HEADING

              const Text(
                "Welcome back",
                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: ink,
                ),
              ),

              const SizedBox(height: 8),

              // SUBTITLE

             const SizedBox(height: 20),

Wrap(
  alignment: WrapAlignment.center,
  children: [
    const Text("Don't have an account? ", style: TextStyle(color: muted)),
    GestureDetector(
      onTap: () => Navigator.pop(context), // back to Signup
      child: const Text(
        "Sign up",
        style: TextStyle(color: blue, fontWeight: FontWeight.bold),
      ),
    ),
  ],
),

              const SizedBox(height: 32),

              // EMAIL LABEL

              const Text(
                "Email address",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: ink,
                ),
              ),

              const SizedBox(height: 8),

              // EMAIL TEXTFIELD

              TextField(
                keyboardType: TextInputType.emailAddress,

                decoration: InputDecoration(
                  hintText: "you@example.com",

                  hintStyle: const TextStyle(
                    color: muted,
                    fontSize: 17,
                  ),

                  prefixIcon: const Icon(
                    Icons.mail_outline,
                    color: muted,
                  ),

                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 18,
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(2),
                    borderSide: const BorderSide(
                      color: border,
                    ),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(2),
                    borderSide: const BorderSide(
                      color: blue,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 22),

              // PASSWORD LABEL

              const Text(
                "Password",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: ink,
                ),
              ),

              const SizedBox(height: 8),

              // PASSWORD TEXTFIELD

              TextField(
                obscureText: true,

                decoration: InputDecoration(
                  hintText: "Enter your password",

                  hintStyle: const TextStyle(
                    color: muted,
                    fontSize: 17,
                  ),

                  prefixIcon: const Icon(
                    Icons.lock_outline,
                    color: muted,
                  ),

                  suffixIcon: const Icon(
                    Icons.visibility_outlined,
                    color: muted,
                  ),

                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 18,
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(2),
                    borderSide: const BorderSide(
                      color: border,
                    ),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(2),
                    borderSide: const BorderSide(
                      color: blue,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // REMEMBER ME + FORGOT PASSWORD

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  Row(
                    children: [

                      Checkbox(
                        value: rememberMe,

                        activeColor: blue,

                        onChanged: (value) {
                          setState(() {
                            rememberMe = value!;
                          });
                        },
                      ),

                      const Text(
                        "Remember me",
                        style: TextStyle(
                          fontSize: 14,
                          color: ink,
                        ),
                      ),
                    ],
                  ),

                  const Text(
                    "Forgot password?",
                    style: TextStyle(
                      fontSize: 14,
                      color: blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // LOGIN BUTTON

              // LOGIN BUTTON
FilledButton(
  onPressed: () {
    // Clears Signup and Login so Back doesn't return to them
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => DashboardPage()),
      (route) => false,
    );
  },
  style: FilledButton.styleFrom(
    backgroundColor: blue,
    foregroundColor: Colors.white,
    padding: const EdgeInsets.symmetric(vertical: 19),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(3),
    ),
  ),
  child: const Text(
    "Log in →",
    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
  ),
),

            ],
          ),
        ),
      ),
    );
  }
}
