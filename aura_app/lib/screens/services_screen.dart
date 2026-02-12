import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final treatments = _treatments;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
        children: [
          Text(
            'Service Menu',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 12),
          Text(
            'Personalized treatments for every skin type and concern.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey.shade600,
                ),
          ),
          const SizedBox(height: 20),
          _SearchBar(),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: const [
              _CategoryChip(label: 'Facial Care', selected: true),
              _CategoryChip(label: 'Massages'),
              _CategoryChip(label: 'Hair Styling'),
              _CategoryChip(label: 'Nail Studio'),
              _CategoryChip(label: 'Laser Therapy'),
            ],
          ),
          const SizedBox(height: 24),
          _SectionTitle('Signature Treatments'),
          const SizedBox(height: 12),
          ...treatments.take(2).map((item) => _TreatmentCard(item: item)),
          const SizedBox(height: 24),
          _SectionTitle('Advanced Therapy'),
          const SizedBox(height: 12),
          ...treatments.skip(2).map((item) => _TreatmentCard(item: item)),
          const SizedBox(height: 32),
          _StickySummaryCard(),
        ],
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.search),
        hintText: 'Search for treatments...',
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.label, this.selected = false});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor: selected ? AppTheme.secondaryBlue.withAlpha(38) : Colors.white,
      label: Text(label),
      labelStyle: TextStyle(
        color: selected ? AppTheme.secondaryBlue : Colors.grey.shade600,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(color: Colors.grey.shade300)),
        const SizedBox(width: 8),
        Text(
          title.toUpperCase(),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade500,
              ),
        ),
        const SizedBox(width: 8),
        Expanded(child: Divider(color: Colors.grey.shade300)),
      ],
    );
  }
}

class _TreatmentCard extends StatelessWidget {
  const _TreatmentCard({required this.item});

  final _Treatment item;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(10),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              item.imageUrl,
              width: 90,
              height: 90,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 6),
                Text(
                  item.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.schedule, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(item.duration, style: TextStyle(color: Colors.grey.shade600)),
                    const SizedBox(width: 12),
                    Icon(item.icon, size: 16, color: AppTheme.secondaryBlue.withAlpha(179)),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        item.tag,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                item.price,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add, size: 16),
                label: const Text('Add'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.secondaryBlue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StickySummaryCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF101322),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Selected Treatments (2)',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Colors.white70,
                        letterSpacing: 1.2,
                      ),
                ),
                const SizedBox(height: 4),
                const Text(
                  '230.00',
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF101322),
            ),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }
}

class _Treatment {
  const _Treatment({
    required this.title,
    required this.description,
    required this.duration,
    required this.tag,
    required this.price,
    required this.imageUrl,
    required this.icon,
  });

  final String title;
  final String description;
  final String duration;
  final String tag;
  final String price;
  final String imageUrl;
  final IconData icon;
}

const _treatments = [
  _Treatment(
    title: 'HydraFacial Elite Glow',
    description:
        'A multi-step treatment that cleanses, exfoliates, and extracts to remove impurities while replenishing nutrients.',
    duration: '60 Minutes',
    tag: 'All Skin Types',
    price: '\$185',
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuCj77gj70Q8FMkyHC5UsKpv6OCb1mea8WmmA5LYcaQD8QOp8llFqTR4NlKElIw2DslL3JeHK07eAILWn6kXeqCTwvDzCsw_R-NfgDsoZs9hVqQtH2zw3plIbKzFvOixrFBrTQGrdAphlpNWXT6b0Jmny-zo8eiWwBc9j6RhpZ9kA3aQ_HvlS2FHi-1-00stdLvk3uH-TZxKmANTu7RTeWKqDO_y31DcaQ_JHQjGl7HG9UdiqM_vDwWVPUD4ei0RbWBSqi9XxaNse4-d',
    icon: Icons.verified,
  ),
  _Treatment(
    title: 'Vitamin C Brightening',
    description:
        'Infuse your skin with antioxidants to reverse environmental damage and restore radiance.',
    duration: '45 Minutes',
    tag: 'Hyper-pigmentation',
    price: '\$140',
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuDUZocrpfMGdLVIlahhyKHFWfy6AHcRjaVOO48HKMoIZsCWelHzAxANq-VEk7Um-8NKxDsnJ_fw9lUUnDcFA76dEe8SOIn26B3Dm8siXh-ZZav8Bow__5v_t_ULTTBEmpeyBWVqfSpp6nIUPwm7qo5uL0-3ZIv_zR27VewrM9iAAk2D1TJQxEPJhxmiLIeGkYdFrClgSqQVXV1XH5qsMFriooBclTgJ-kVMfpfQ5oTtEN5nb96HfI-VfJsbcVhgT-clqAM3r-_yhAq8',
    icon: Icons.wb_sunny,
  ),
  _Treatment(
    title: 'LED Light Therapy',
    description:
        'Therapeutic light wavelengths stimulate collagen production and eliminate acne-causing bacteria.',
    duration: '30 Minutes',
    tag: 'Regenerative',
    price: '\$95',
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuAh28_brU2Z429PByJgKOSecFFsC5KshktF3ZQKWJCgCdvJ3YvK3J25sQNcFLTIVgak0yPnb-UsjwHJFypl18Qghlk8VjV0eXXMhBi-ahy7T2V0Mx1pgAF1OgHbiyA1XilWcAoNGbggvy5HnAt4O4qi3gJFuaW1LUENnQBBJj58LMoP6huSbMmzAKLFPcGRLtBAMB3dTXHQD0Jdkw2vtymm5ReGdCC-f7RmZELPq_I7ZxKgMnigdpkglyOjjfBnuQ8iyxX_z1nbu7BH',
    icon: Icons.auto_awesome,
  ),
  _Treatment(
    title: 'Microdermabrasion Sculpt',
    description:
        'A non-invasive procedure that gently sands your skin, removing the thicker uneven outer layer.',
    duration: '50 Minutes',
    tag: 'Resurfacing',
    price: '\$165',
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuAZMd4iF4o0nH_dBcS1_vuJQ3BOV7a9SLsiK9mOK4AT1ti8wP6NcZlW7FxoOJ7BUtL3wAKiL-HlbQnXbLL3RolkcscFACLQp7HWPUIvdyBCrTqmpyfU_8edIiOak2IZjqUdq-IQJHbNB2mashbOHXLF0metJuM1YrBrRfHTAtYMk-9n5FzbU5Kv9gQPpwo5d2trdoEy3hnA7wxu7KSiZS7mmA76vKHJUSS-nGJhs34GlcKIsrJVlZ5wyRU6s567rlKe9bUEDgUpqW2I',
    icon: Icons.bolt,
  ),
];
