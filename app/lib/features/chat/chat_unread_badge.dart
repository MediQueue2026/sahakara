import 'package:material_ui/material_ui.dart';

class ChatUnreadBadge extends StatelessWidget {
  final Widget child;
  final bool show;

  const ChatUnreadBadge({
    super.key,
    required this.child,
    required this.show,
  });

  @override
  Widget build(BuildContext context) => Stack(
        clipBehavior: Clip.none,
        children: [
          child,
          Positioned(
            top: -2,
            right: -2,
            child: AnimatedScale(
              scale: show ? 1 : 0,
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOutBack,
              child: Container(
                width: 11,
                height: 11,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.error,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Theme.of(context).colorScheme.surface,
                    width: 1.5,
                  ),
                ),
              ),
            ),
          ),
        ],
      );
}
