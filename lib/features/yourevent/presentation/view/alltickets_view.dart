import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_animatedlist.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_emptystate.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/features/yourevent/data/models/paidticket_model.dart';
import 'package:tribe/l10n/l10n.dart';

import '../widget/ticketcard.dart';

class AllticketsView extends StatelessWidget {
  const AllticketsView({required this.cards, super.key});
  final List<PaidTicket> cards;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return CustomScaffold(
      appBar: const CustomAppBar(),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(
          children: [
            if (cards.isEmpty)
              Expanded(
                child: CustomEmptyState(
                  icon: Icons.confirmation_num,
                  title: l10n.youHaveNoTicketPurchased,
                ),
              )
            else
              Expanded(
                child: ListView.separated(
                  padding: EdgeInsets.zero,
                  itemCount: cards.length,
                  separatorBuilder: (context, index) => AppSizes.h(20),
                  itemBuilder: (context, index) {
                    final card = cards[index];
                    return CustomAnimatedListItem(
                        position: index,
                        child: TicketCard(
                          card: card,
                          index: index,
                          showAll: true,
                        ));
                  },
                ),
              )
          ],
        ),
      ),
    );
  }
}
