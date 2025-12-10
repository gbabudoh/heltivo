import 'package:flutter/material.dart';

class HeltivoLogo extends StatelessWidget {
  final double size;
  final Color? color;
  final bool showText;
  final double? textSize;

  const HeltivoLogo({
    super.key,
    this.size = 60,
    this.color,
    this.showText = true,
    this.textSize,
  });

  @override
  Widget build(BuildContext context) {
    final logoColor = color ?? Theme.of(context).primaryColor;
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Logo Icon
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                logoColor,
                logoColor.withValues(alpha: 0.7),
              ],
            ),
            borderRadius: BorderRadius.circular(size * 0.2),
            boxShadow: [
              BoxShadow(
                color: logoColor.withValues(alpha: 0.3),
                blurRadius: size * 0.1,
                offset: Offset(0, size * 0.05),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Medical Cross
              Center(
                child: Icon(
                  Icons.medical_services_rounded,
                  size: size * 0.5,
                  color: Colors.white,
                ),
              ),
              // Health Plus Accent
              Positioned(
                top: size * 0.15,
                right: size * 0.15,
                child: Container(
                  width: size * 0.2,
                  height: size * 0.2,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.9),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.add,
                    size: size * 0.12,
                    color: logoColor,
                  ),
                ),
              ),
            ],
          ),
        ),
        
        // App Name
        if (showText) ...[
          SizedBox(height: size * 0.15),
          Text(
            'Heltivo',
            style: TextStyle(
              fontSize: textSize ?? size * 0.35,
              fontWeight: FontWeight.bold,
              color: logoColor,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ],
    );
  }
}

class HeltivoLogoIcon extends StatelessWidget {
  final double size;
  final Color? color;

  const HeltivoLogoIcon({
    super.key,
    this.size = 24,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return HeltivoLogo(
      size: size,
      color: color,
      showText: false,
    );
  }
}