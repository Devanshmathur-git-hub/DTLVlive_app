import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/business_model.dart';

class BusinessRow extends StatefulWidget {
  final int rank;
  final BusinessModel model;

  const BusinessRow({super.key, required this.rank, required this.model});

  @override
  State<BusinessRow> createState() => _BusinessRowState();
}

class _BusinessRowState extends State<BusinessRow> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          color: _isHovered ? const Color(0xFFF8F9FC) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            // Rank
            SizedBox(
              width: 28,
              child: Text(
                '${widget.rank}',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF8A94A6),
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(width: 10),
            // Avatar
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: const Color(0xFFEAF2FF),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: widget.model.imageUrl.isNotEmpty
                    ? Image.network(
                        widget.model.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stack) => _initials(),
                      )
                    : _initials(),
              ),
            ),
            const SizedBox(width: 12),
            // Name and category
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.model.name,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF1A1D2E),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    widget.model.category,
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: const Color(0xFF8A94A6),
                    ),
                  ),
                ],
              ),
            ),
            // Rating
            Row(
              children: [
                const Icon(Icons.star_rounded, color: Color(0xFFFFBE21), size: 16),
                const SizedBox(width: 3),
                Text(
                  widget.model.rating.toStringAsFixed(1),
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1A1D2E),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _initials() {
    final initials = widget.model.name.isNotEmpty
        ? widget.model.name.trim().split(' ').take(2).map((w) => w[0]).join()
        : '?';
    return Center(
      child: Text(
        initials,
        style: GoogleFonts.poppins(
          color: const Color(0xFF4E9CFF),
          fontWeight: FontWeight.w700,
          fontSize: 14,
        ),
      ),
    );
  }
}
