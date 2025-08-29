import 'package:flip_card_swiper/flip_card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:tribe/features/user/yourevent/data/models/paidticket_model.dart';

import 'package:tribe/features/user/yourevent/presentation/widget/ticketcard.dart';

class AppleWalletWidget extends StatelessWidget {
  const AppleWalletWidget({required this.cards, super.key});

  final List<PaidTicket> cards;

  @override
  Widget build(BuildContext context) {
    return FlipCardSwiper(
      cardData: cards,
      onCardChange: (newIndex) {
        // Do something when the top card changes
      },
      onCardCollectionAnimationComplete: (value) {
        // Triggered when card collection animation finishes
      },
      topCardOffsetEnd: -40,
      secondCardOffsetStart: -40,
      secondCardOffsetEnd: 1,
      thirdCardOffsetStart: -80,
      cardBuilder: (context, index, visibleIndex) {
        final card = cards[index];
        return TicketCard(card: card, index: index);
      },
    );
  }
}
