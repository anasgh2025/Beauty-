import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.onProfileTap});

  final VoidCallback? onProfileTap;

  @override
  Widget build(BuildContext context) {
    final offers = _offers;
    final categories = _categories;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
        children: [
          _HomeHeader(onProfileTap: onProfileTap),
          const SizedBox(height: 24),
          Text(
            'Your next moment of peace is just a click away.',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w400,
                  height: 1.3,
                ),
          ),
          const SizedBox(height: 28),
          _SectionHeader(
            title: 'Special Offers',
            actionLabel: 'View All',
            onTap: () {},
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final cardWidth = constraints.maxWidth / 1.5;
                return ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: offers.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 16),
                  itemBuilder: (context, index) => SizedBox(
                    width: cardWidth,
                    child: _OfferCard(offer: offers[index]),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 28),
          const _SectionHeader(title: 'Service Categories'),
          const SizedBox(height: 16),
          SizedBox(
            height: 240,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final cardWidth = constraints.maxWidth / 1.5;
                return ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 16),
                  itemBuilder: (context, index) => SizedBox(
                    width: cardWidth,
                    child: _CategoryCard(category: categories[index]),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          _LastBookingCard(),
        ],
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({this.onProfileTap});

  final VoidCallback? onProfileTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppTheme.primary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.spa, color: Colors.white),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'AURA',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                  ),
            ),
            Text(
              'Wellness & Beauty',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppTheme.primary,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2,
                  ),
            ),
          ],
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'Good Morning,',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Colors.grey.shade600,
                  ),
            ),
            Text(
              'Elena Rodriguez',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: onProfileTap,
          child: Stack(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundImage: NetworkImage(_profileImage),
              ),
              Positioned(
                bottom: 2,
                right: 2,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: AppTheme.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    this.actionLabel,
    this.onTap,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title.toUpperCase(),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w700,
                letterSpacing: 1.5,
              ),
        ),
        if (actionLabel != null)
          TextButton.icon(
            onPressed: onTap,
            icon: const Icon(Icons.arrow_forward, size: 16),
            label: Text(actionLabel!),
            style: TextButton.styleFrom(
              foregroundColor: AppTheme.primary,
              textStyle: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
      ],
    );
  }
}

class _OfferCard extends StatelessWidget {
  const _OfferCard({required this.offer});

  final _Offer offer;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(offer.imageUrl, fit: BoxFit.cover),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black.withAlpha(204), Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withAlpha((offer.badgeOpacity * 255).round()),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      offer.badge.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    offer.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    offer.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.white.withAlpha(204)),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                    child: Text(offer.cta),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category});

  final _Category category;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.network(category.imageUrl, fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: Container(color: Colors.black.withAlpha(64)),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(230),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(category.icon, color: AppTheme.primary),
                  const SizedBox(height: 8),
                  Text(
                    category.title,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    category.subtitle,
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LastBookingCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
  color: AppTheme.primary.withAlpha(31),
        borderRadius: BorderRadius.circular(20),
  border: Border.all(color: AppTheme.primary.withAlpha(51)),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppTheme.primary.withAlpha(51),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.event_available, color: AppTheme.primary),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Last Booking Summary',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Deep Tissue Massage • Tomorrow at 10:00 AM',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            ),
            child: const Text(
              'View Receipt',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}

class _Offer {
  const _Offer({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.badge,
    required this.badgeOpacity,
    required this.cta,
  });

  final String title;
  final String subtitle;
  final String imageUrl;
  final String badge;
  final double badgeOpacity;
  final String cta;
}

class _Category {
  const _Category({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final String imageUrl;
  final IconData icon;
}

const _profileImage =
    'https://lh3.googleusercontent.com/aida-public/AB6AXuCq9zTR7-S09nwUsoVmP6QUJ43hzkpuJmqdNMB8puSzxDU1FMXBlTRx2Liyj01KicmnCscKPd1cEkhk8GX974pO-NmMAXfzHQIpWtFBpfKK3eEPG5slt-XhEDJG7bqOQSLGEkPV4o0w9v9kSaSOWXjxS1xxC59As6Tlv4_KubsCG_XA14zUDi7iPz1X7eeZj-fpQcI37sleoxKGFDx3tPDiLNIpGSxuz_FSc4foSy_HuHcLumWKDP09AytwJnn0mFhuIjLovStxuT0m';

const _offers = [
  _Offer(
    title: 'Summer Glow Facial',
    subtitle: 'Refresh your skin with our signature 15% off deal.',
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuBDyAxlNroT-vrDrk_nPPTgTn8mFZmWbmTCRqEhYKBOlg8qz0zidQBIgv59PpfUbzuxgXHrhGBLNn7A0No5LXau4nT9DadxvB7Fsz1kEPJd2cJLqphdntUGg1a87bCxISeksxvEN3cPPxoOouv_R0zPlFY04nmMnO4lqsB3bJTEbQ37MS_SYrr4rP_CYU708saY3a9iBQRfrpqpI3LSgT6WcxTJIXCyMakCH0M-XRs1mA6PR5tp_SMaRat9mehaWfBwUGCN_qLelxfq',
    badge: 'New',
    badgeOpacity: 1,
    cta: 'Claim Offer',
  ),
  _Offer(
    title: 'Vegan Hair Spa',
    subtitle: 'Revitalize with 100% organic treatments.',
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuCNyLkS4Sw1ZlN0RXfkcSxZTiSNwynyTsmiDERe0RPpYW_15XEICeynM_xJd8XpGcz-vDII9-sksZbakHdFBR7V8KaB9PeEZq-P9Z2hgqKWwdszZ3GZeUSVQiw7AfUBqCGwxlLerIA3ymANYmOlkqWWc47BkBEQSortiahOXo-F_tyZPITEELBS7XurCgXvPZoxqthtWTxDjAQfW8KANrR4LBmP8FvtTA3JYnH4bF_tMQ8oXP4Sb64Q-cihWmMVjipxBSAnTX4zQiL9',
    badge: 'Limited',
    badgeOpacity: 0.4,
    cta: 'Learn More',
  ),
  _Offer(
    title: "Couple's Retreat",
    subtitle: 'Special package for the ultimate bond.',
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuB11oMZIUm3ATSStSTXdEmI0m_QqIWHDajbiUohfzYSDmLkEWUb4TeO9cbPUcm5QTRgZHeywHsKkVAyaw4GiZcsdPyMaLkYfVKnnNm-VrdagR1FAfIdBGgomsK7mmrzdz_l3AwYw24SV4rfU1Me6KbQjsy6zHjk34RlVTD35BWrBfgSgeVJRuisTePw90nsMKJBsHXVsvF8gq-rYS2TOWt3LRBn0-PsqfJlqZBKwo1XBZc7BrKtDiVyalScFlTFL1c31qUkeDPdxtQm',
    badge: 'New',
    badgeOpacity: 0.3,
    cta: 'Book Now',
  ),
];

const _categories = [
  _Category(
    title: 'Skincare',
    subtitle: 'Rejuvenation & Health',
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuBoi2OWImNJre4kpCMSNG32m_sI0J8SgbUZgmM2OvKcItJH3gGouSLLNqYwVfA1Lu-T3EsfOyBrpCBNbaJMUM6zI985rx-ZiYWC_ql9GpmbDyq6WVQ5mfoyWHiPvWXuUjNqpxTl-8bgpm0O9zzwjOfm-OpXPQZBHsgvo8bQP0ZENtM2tkZii7hD4002VkpMArgm2bP4RLHXB65XsVvwMTgfqDC3Q-Pn0yDg-CehY8aKN5MAXQNQvJnWmY8emi1igldvr0wlPtzlHxSN',
    icon: Icons.face,
  ),
  _Category(
    title: 'Massage',
    subtitle: 'Therapeutic Relaxation',
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuDy3IqNqpo36AlwCDt_GxKT6YxgSlooQRQYFNMZZblWS9bYxQo6SFKS0YOnCFQJkOsutC059perSO0pIIhNwn8gyJZpzmkPZXD7x4CLmB87YBPwGZZa9J6TBXU2WSQJhmrmmmdJEgyesCdNaTUmssevS5B4KuuV48NfrlPMcRmGF1giGn-5EmuNtV1cBaJsnts9aHMoIy5eKO1NmbtbWTTw5M95aCoJsCWFm3dOxN-Ay6-AcsDSG9UHaQ-d4ML5OpEOctyx6BIzAcle',
    icon: Icons.self_improvement,
  ),
  _Category(
    title: 'Hair',
    subtitle: 'Styling & Treatments',
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuChbyr4PCej4viGAOgssyd4ydQqSxvwuMyFZe1O0TrR3pT5tmITTT7576xvnaZ3iyy-_Ne7c4YSplCrkY0ojMEbfuRJKWwHL3NhUUUXff9PiTpBKjieV3dRzRlD8gy7QOhgsrH--mxn0arbkpZ8vSHF7A84h89_Qzn37ycX9Z1GGTEorAdr3OboH5k2Fn3xO_aQ621iiLBHyu0cps5W2kpn8B29jVQEP4aXaz_pTiHNnBqPoQOnsVl8IQsZh9z7mRrFecLZrWsSs9Oq',
    icon: Icons.content_cut,
  ),
];
