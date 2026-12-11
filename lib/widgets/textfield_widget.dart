
import 'package:material_ui/material_ui.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final String hint;
  final IconData icon;
  final bool isPassword;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    this.isPassword = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            text: label,
            children: const [
              TextSpan(
                text: ' *',
                style: TextStyle(color: Colors.red),
              ),
            ],
          ),
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Color(0xFF111827),
          ),
        ),

        const SizedBox(height: 7),

        TextField(
          obscureText: isPassword,

          style: const TextStyle(fontSize: 14),

          decoration: InputDecoration(
            isDense: true,
            hintText: hint,

            hintStyle: const TextStyle(
              color: Color(0xFF9CA3AF),
            ),

            contentPadding: const EdgeInsets.symmetric(
              vertical: 14,
            ),

            prefixIcon: Icon(
              icon,
              size: 20,
              color: Color(0xFF9CA3AF),
            ),

            suffixIcon: isPassword
                ? const Icon(
                    Icons.visibility_off_outlined,
                    size: 20,
                    color: Color(0xFF6B7280),
                  )
                : null,

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: const BorderSide(
                color: Color(0xFF9CA3AF),
              ),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: const BorderSide(
                color: Color(0xFF2563EB),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
