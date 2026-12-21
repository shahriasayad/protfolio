import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_portfolio/core/constants/app_tokens.dart';
import 'package:my_portfolio/core/theme/app_text_styles.dart';
import '../../../models/experience_model.dart';
import '../../../viewmodels/portfolio_controller.dart';
import '../common/hover_builder.dart';

/// Architectural work-history dossier card with role metadata and numbered deliverables.
class TimelineItem extends StatelessWidget {
  final ExperienceModel item;
  final int index;
  final bool isLast;

  const TimelineItem({
    super.key,
    required this.item,
    this.index = 0,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<PortfolioController>();
    final indexLabel = (index + 1).toString().padLeft(2, '0');

    return HoverBuilder(
      hoverId: 'exp_${item.company}_${item.period}',
      cursor: MouseCursor.defer,
      builder: (context, hovered) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          decoration: BoxDecoration(
            color: hovered ? AppTokens.surfaceAlt : AppTokens.surface,
            borderRadius: BorderRadius.circular(AppTokens.r12),
            border: Border.all(
              color: hovered ? AppTokens.borderStrong : AppTokens.border,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _ExperienceTopBar(
                indexLabel: indexLabel,
                period: item.period,
                employmentType: item.employmentType,
                hovered: hovered,
              ),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 760;

                  if (!isWide) {
                    return Padding(
                      padding: const EdgeInsets.all(AppTokens.s20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _RoleIdentityPane(item: item, ctrl: ctrl),
                          const SizedBox(height: AppTokens.s20),
                          const Divider(height: 1, color: AppTokens.border),
                          const SizedBox(height: AppTokens.s20),
                          _RoleDeliverablesPane(item: item),
                          if (item.stack.isNotEmpty) ...[
                            const SizedBox(height: AppTokens.s20),
                            _StackChips(stack: item.stack),
                          ],
                        ],
                      ),
                    );
                  }

                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          flex: 4,
                          child: Padding(
                            padding: const EdgeInsets.all(AppTokens.s28),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _RoleIdentityPane(item: item, ctrl: ctrl),
                                if (item.stack.isNotEmpty) ...[
                                  const SizedBox(height: AppTokens.s24),
                                  _StackChips(stack: item.stack),
                                ],
                              ],
                            ),
                          ),
                        ),
                        const VerticalDivider(
                          width: 1,
                          thickness: 1,
                          color: AppTokens.border,
                        ),
                        Expanded(
                          flex: 7,
                          child: Padding(
                            padding: const EdgeInsets.all(AppTokens.s28),
                            child: _RoleDeliverablesPane(item: item),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ExperienceTopBar extends StatelessWidget {
  final String indexLabel;
  final String period;
  final String? employmentType;
  final bool hovered;

  const _ExperienceTopBar({
    required this.indexLabel,
    required this.period,
    required this.employmentType,
    required this.hovered,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTokens.s20,
        vertical: AppTokens.s12,
      ),
      decoration: const BoxDecoration(
        color: AppTokens.surfaceSoft,
        border: Border(bottom: BorderSide(color: AppTokens.border)),
      ),
      child: Wrap(
        spacing: AppTokens.s12,
        runSpacing: AppTokens.s8,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  color: hovered ? AppTokens.accent : AppTokens.statusLive,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: AppTokens.s8),
              Text(
                'ROLE $indexLabel',
                style: AppTextStyles.mono(
                  fontSize: 11,
                  color: AppTokens.textMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (employmentType != null) ...[
                const SizedBox(width: AppTokens.s10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTokens.s8,
                    vertical: AppTokens.s2,
                  ),
                  decoration: BoxDecoration(
                    color: AppTokens.bg,
                    borderRadius: BorderRadius.circular(AppTokens.r4),
                    border: Border.all(color: AppTokens.border),
                  ),
                  child: Text(
                    employmentType!.toUpperCase(),
                    style: AppTextStyles.mono(
                      fontSize: 10,
                      color: AppTokens.textSecondary,
                      letterSpacing: 0.7,
                    ),
                  ),
                ),
              ],
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTokens.s10,
              vertical: AppTokens.s4,
            ),
            decoration: BoxDecoration(
              color: AppTokens.accentSoft,
              borderRadius: BorderRadius.circular(AppTokens.r6),
              border: Border.all(
                color: AppTokens.accent.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.schedule_outlined,
                  size: 12,
                  color: AppTokens.accent,
                ),
                const SizedBox(width: AppTokens.s6),
                Text(
                  period,
                  style: AppTextStyles.mono(
                    fontSize: 11,
                    color: AppTokens.accent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RoleIdentityPane extends StatelessWidget {
  final ExperienceModel item;
  final PortfolioController ctrl;

  const _RoleIdentityPane({required this.item, required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.role,
          style: AppTextStyles.cardTitle(fontSize: 23),
        ),
        const SizedBox(height: AppTokens.s10),
        if (item.companyUrl != null)
          HoverBuilder(
            hoverId: 'exp_link_${item.company}',
            onTap: () => ctrl.openUrl(item.companyUrl, external: true),
            builder: (context, linkHovered) => Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTokens.s12,
                vertical: AppTokens.s8,
              ),
              decoration: BoxDecoration(
                color: AppTokens.bg,
                borderRadius: BorderRadius.circular(AppTokens.r8),
                border: Border.all(
                  color: linkHovered ? AppTokens.accent : AppTokens.border,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.business_outlined,
                    size: 14,
                    color: linkHovered
                        ? AppTokens.accent
                        : AppTokens.textSecondary,
                  ),
                  const SizedBox(width: AppTokens.s8),
                  Flexible(
                    child: Text(
                      item.company,
                      style: AppTextStyles.getTextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: linkHovered
                            ? AppTokens.accent
                            : AppTokens.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppTokens.s6),
                  Icon(
                    Icons.north_east_rounded,
                    size: 13,
                    color: linkHovered ? AppTokens.accent : AppTokens.textMuted,
                  ),
                ],
              ),
            ),
          )
        else
          Text(
            item.company,
            style: AppTextStyles.body(
              fontSize: 14,
              color: AppTokens.accent,
              fontWeight: FontWeight.w600,
              height: 1.3,
            ),
          ),
        if (item.location != null) ...[
          const SizedBox(height: AppTokens.s12),
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 14,
                color: AppTokens.textMuted,
              ),
              const SizedBox(width: AppTokens.s6),
              Expanded(
                child: Text(
                  item.location!,
                  style: AppTextStyles.mono(
                    fontSize: 11.5,
                    color: AppTokens.textMuted,
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _StackChips extends StatelessWidget {
  final List<String> stack;

  const _StackChips({required this.stack});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'CORE STACK',
          style: AppTextStyles.mono(
            fontSize: 10.5,
            color: AppTokens.textMuted,
            letterSpacing: 0.9,
          ),
        ),
        const SizedBox(height: AppTokens.s10),
        Wrap(
          spacing: AppTokens.s6,
          runSpacing: AppTokens.s6,
          children: stack
              .map(
                (tech) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTokens.s8,
                    vertical: AppTokens.s4,
                  ),
                  decoration: BoxDecoration(
                    color: AppTokens.bg,
                    borderRadius: BorderRadius.circular(AppTokens.r6),
                    border: Border.all(color: AppTokens.border),
                  ),
                  child: Text(
                    tech,
                    style: AppTextStyles.mono(
                      fontSize: 11,
                      color: AppTokens.textSecondary,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class _RoleDeliverablesPane extends StatelessWidget {
  final ExperienceModel item;

  const _RoleDeliverablesPane({required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.description,
          style: AppTextStyles.body(
            fontSize: 15,
            color: AppTokens.textPrimary,
            height: 1.65,
          ),
        ),
        if (item.highlights.isNotEmpty) ...[
          const SizedBox(height: AppTokens.s20),
          Text(
            'KEY CONTRIBUTIONS',
            style: AppTextStyles.mono(
              fontSize: 10.5,
              color: AppTokens.accent,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.9,
            ),
          ),
          const SizedBox(height: AppTokens.s12),
          for (var i = 0; i < item.highlights.length; i++)
            Container(
              padding: const EdgeInsets.symmetric(vertical: AppTokens.s10),
              decoration: BoxDecoration(
                border: Border(
                  top: const BorderSide(color: AppTokens.border),
                  bottom: i == item.highlights.length - 1
                      ? const BorderSide(color: AppTokens.border)
                      : BorderSide.none,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 28,
                    child: Text(
                      (i + 1).toString().padLeft(2, '0'),
                      style: AppTextStyles.mono(
                        fontSize: 11,
                        color: AppTokens.accent,
                        fontWeight: FontWeight.w600,
                        height: 1.6,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      item.highlights[i],
                      style: AppTextStyles.body(
                        fontSize: 13.5,
                        color: AppTokens.textSecondary,
                        height: 1.55,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ],
    );
  }
}
