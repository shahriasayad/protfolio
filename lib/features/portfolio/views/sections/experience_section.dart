import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_tokens.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../viewmodels/portfolio_controller.dart';
import '../widgets/cards/timeline_item.dart';
import '../widgets/common/portfolio_section_header.dart';
import '../widgets/common/section_wrapper.dart';

/// Experience section - architectural role dossier cards.
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<PortfolioController>();

    return SectionWrapper(
      tone: SectionTone.base,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PortfolioSectionHeader(
            sectionIndex: '02',
            title: 'Experience',
            subtitle: 'The roles that shaped how I think about building products.',
            description:
                'Focused on shipping reliable mobile releases, clean architecture, and real-time product experiences.',
            trailing: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTokens.s12,
                vertical: AppTokens.s6,
              ),
              decoration: BoxDecoration(
                color: AppTokens.accentSoft,
                borderRadius: BorderRadius.circular(AppTokens.r6),
                border: Border.all(
                  color: AppTokens.accent.withValues(alpha: 0.35),
                ),
              ),
              child: Text(
                '1+ YR  ·  4 APPS SHIPPED',
                style: AppTextStyles.mono(
                  fontSize: 11,
                  color: AppTokens.accent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppTokens.s36),
          Column(
            children: [
              for (var i = 0; i < ctrl.experience.length; i++) ...[
                TimelineItem(
                  item: ctrl.experience[i],
                  index: i,
                  isLast: i == ctrl.experience.length - 1,
                ),
                if (i < ctrl.experience.length - 1)
                  const SizedBox(height: AppTokens.s24),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
