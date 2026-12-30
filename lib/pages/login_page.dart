
import 'package:material_ui/material_ui.dart';
import 'package:semester_project/pages/dashboard_page.dart';
import 'package:semester_project/pages/signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  bool rememberMe = false;

  static const blue = Color(0xFF2563EB);
  static const ink = Color(0xFF111827);
  static const muted = Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 22,
            vertical: 40,
          ),

          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 420,
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [

                  const SizedBox(height: 20),

                  // LOGO

                  Center(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: "Saman",
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: ink,
                            ),
                          ),
                          TextSpan(
                            text: "Hub",
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: blue,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // HEADING

                  const Text(
                    "Welcome back",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: ink,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "Log in to continue exploring SamanHub.",
                    style: TextStyle(
                      fontSize: 14,
                      color: muted,
                    ),
                  ),

                  const SizedBox(height: 32),

                  // LOGIN CARD

                  Container(
                    padding: const EdgeInsets.all(22),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 15,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [

                        // EMAIL

                        const Text(
                          "Email Address",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: ink,
                          ),
                        ),

                        const SizedBox(height: 9),

                        TextField(
                          keyboardType: TextInputType.emailAddress,

                          decoration: InputDecoration(
                            hintText: "Enter your email",

                            prefixIcon: const Icon(
                              Icons.mail_outline,
                              color: muted,
                              size: 20,
                            ),

                            filled: true,
                            fillColor: const Color(0xFFF9FAFB),

                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 15,
                            ),

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(
                                color: Color(0xFFE5E7EB),
                              ),
                            ),

                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(
                                color: Color(0xFFE5E7EB),
                              ),
                            ),

                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(
                                color: blue,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 22),

                        // PASSWORD

                        const Text(
                          "Password",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: ink,
                          ),
                        ),

                        const SizedBox(height: 9),

                        TextField(
                          obscureText: true,

                          decoration: InputDecoration(
                            hintText: "Enter your password",

                            prefixIcon: const Icon(
                              Icons.lock_outline,
                              color: muted,
                              size: 20,
                            ),

                            suffixIcon: const Icon(
                              Icons.visibility_outlined,
                              color: muted,
                              size: 20,
                            ),

                            filled: true,
                            fillColor: const Color(0xFFF9FAFB),

                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 15,
                            ),

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(
                                color: Color(0xFFE5E7EB),
                              ),
                            ),

                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(
                                color: Color(0xFFE5E7EB),
                              ),
                            ),

                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(
                                color: blue,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // REMEMBER ME + FORGOT PASSWORD

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [

                            Row(
                              children: [

                                SizedBox(
                                  height: 35,
                                  width: 35,

                                  child: Checkbox(
                                    value: rememberMe,
                                    activeColor: blue,

                                    onChanged: (value) {
                                      setState(() {
                                        rememberMe = value ?? false;
                                      });
                                    },
                                  ),
                                ),

                                const Text(
                                  "Remember me",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: muted,
                                  ),
                                ),
                              ],
                            ),

                            GestureDetector(
                              onTap: () {},

                              child: const Text(
                                "Forgot password?",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: blue,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 22),

                        // LOGIN BUTTON

                        SizedBox(
                          height: 50,

                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DashboardPage(),
                                ),
                                (route) => false,
                              );
                            },

                            style: ElevatedButton.styleFrom(
                              backgroundColor: blue,
                              foregroundColor: Colors.white,
                              elevation: 0,

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),

                            child: const Text(
                              "Log in",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  // SIGNUP NAVIGATION

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      const Text(
                        "Don't have an account?",
                        style: TextStyle(
                          fontSize: 13,
                          color: muted,
                        ),
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SignupPage(),
                            ),
                          );
                        },

                        child: const Text(
                          "Sign up",
                          style: TextStyle(
                            fontSize: 13,
                            color: blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
