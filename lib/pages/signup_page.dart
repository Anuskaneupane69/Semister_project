
import 'package:material_ui/material_ui.dart';
import 'package:semester_project/pages/login_page.dart';
import '../widgets/textfield_widget.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {

  static const blue = Color(0xFF2563EB);
  static const ink = Color(0xFF111827);
  static const muted = Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 24,
          ),

          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 480,
              ),

              child: Container(
                padding: const EdgeInsets.all(24),

                decoration: BoxDecoration(
                  color: Colors.white,

                  border: Border.all(
                    color: const Color(0xFFD1D5DB),
                    width: 2,
                  ),

                  borderRadius: BorderRadius.circular(5),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,

                  children: [

                    // Heading

                    const Text(
                      "Create New Account",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: ink,
                      ),
                    ),

                    const SizedBox(height: 35),

                    // Divider

                    const Divider(
                      height: 1,
                      color: Color(0xFFE5E7EB),
                    ),

                    const SizedBox(height: 24),

                    // Full Name

                    const CustomTextField(
                      label: "Full Name",
                      hint: "e.g. Aarav Shrestha",
                      icon: Icons.person_outline,
                    ),

                    const SizedBox(height: 18),

                    // Email

                    const CustomTextField(
                      label: "Email Address",
                      hint: "name@domain.com",
                      icon: Icons.mail_outline,
                    ),

                    const SizedBox(height: 18),

                    // Password

                    const CustomTextField(
                      label: "Password",
                      hint: "Enter 8+ characters",
                      icon: Icons.lock_outline,
                      isPassword: true,
                    ),

                    const SizedBox(height: 26),

                    // Signup Button

                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                      ),

                      decoration: BoxDecoration(
                        color: blue,
                        borderRadius: BorderRadius.circular(4),
                      ),

                      alignment: Alignment.center,

                      child: const Text(
                        "Sign Up →",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    // Divider

                    const Divider(
                      height: 1,
                      color: Color(0xFFE5E7EB),
                    ),

                    const SizedBox(height: 12),

                    // Login Text

                   Wrap(
  alignment: WrapAlignment.center,
  children: [
    const Text(
      "Already have an account?  ",
      style: TextStyle(fontSize: 13, color: muted),
    ),
    GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const LoginPage()),
        );
      },
      child: const Text(
        "Log in here",
        style: TextStyle(
          fontSize: 13,
          color: blue,
          fontWeight: FontWeight.bold,
          decoration: TextDecoration.underline,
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
      ),
    );
  }
}
