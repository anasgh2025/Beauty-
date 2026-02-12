import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
        children: [
          _ProfileHeader(),
          const SizedBox(height: 24),
          _LoyaltyCard(),
          const SizedBox(height: 32),
          _SectionTitle('Upcoming Appointments', icon: Icons.calendar_today, action: 'View All History'),
          const SizedBox(height: 16),
          ..._appointments.map((item) => _AppointmentCard(item: item)),
          const SizedBox(height: 32),
          _SectionTitle('Salon Inspiration', icon: Icons.auto_awesome, subtitle: 'Explore our latest work and signature styles'),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            children: const [
              _FilterChip(label: 'All Work', selected: true),
              _FilterChip(label: 'Skincare'),
              _FilterChip(label: 'Nails'),
              _FilterChip(label: 'Hair'),
            ],
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _gallery.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
            ),
            itemBuilder: (context, index) => _GalleryCard(item: _gallery[index]),
          ),
          const SizedBox(height: 16),
          Center(
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: const StadiumBorder(),
              ),
              child: const Text('Load More Inspiration'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Stack(
          children: [
            CircleAvatar(radius: 38, backgroundImage: NetworkImage(_profileImage)),
            Positioned(
              bottom: 2,
              right: 2,
              child: Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: AppTheme.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Elena Rodriguez',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.verified, size: 16, color: AppTheme.primary),
                  const SizedBox(width: 6),
                  Text('Gold Tier Member since 2022', style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: const [
                  _PillLabel('Sensitive Skin'),
                  _PillLabel('Aromatherapy Fan'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PillLabel extends StatelessWidget {
  const _PillLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
    );
  }
}

class _LoyaltyCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Loyalty Points', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold, color: Colors.grey.shade600)),
              RichText(
                text: const TextSpan(
                  text: '850',
                  style: TextStyle(color: AppTheme.primary, fontSize: 22, fontWeight: FontWeight.bold),
                  children: [
                    TextSpan(text: '/1000', style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: 0.85,
              minHeight: 8,
              backgroundColor: Colors.grey.shade200,
              valueColor: const AlwaysStoppedAnimation(AppTheme.primary),
            ),
          ),
          const SizedBox(height: 8),
          Text('150 more points for a complimentary Facial Express!', style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(foregroundColor: AppTheme.primary),
            child: const Text('Redeem Rewards', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, {required this.icon, this.action, this.subtitle});

  final String title;
  final IconData icon;
  final String? action;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppTheme.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              if (subtitle != null)
                Text(subtitle!, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
            ],
          ),
        ),
        if (action != null)
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(foregroundColor: AppTheme.primary),
            child: Text(action!, style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
      ],
    );
  }
}

class _AppointmentCard extends StatelessWidget {
  const _AppointmentCard({required this.item});

  final _Appointment item;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 80,
            decoration: BoxDecoration(
              color: AppTheme.primary.withAlpha(26),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(item.month.toUpperCase(), style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold, fontSize: 12)),
                Text(item.day, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: item.statusColor.withAlpha(38),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(item.status, style: TextStyle(color: item.statusColor, fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(item.subtitle, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.schedule, size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(item.time, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                    const Spacer(),
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(foregroundColor: Colors.grey.shade500),
                      child: const Text('Reschedule'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, this.selected = false});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? Colors.black : Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Text(
        label,
        style: TextStyle(color: selected ? Colors.white : Colors.grey.shade600, fontSize: 11, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class _GalleryCard extends StatelessWidget {
  const _GalleryCard({required this.item});

  final _GalleryItem item;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(item.imageUrl, fit: BoxFit.cover),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black.withAlpha(179), Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                  Text(item.subtitle, style: TextStyle(color: AppTheme.primary, fontSize: 11)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Appointment {
  const _Appointment({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.month,
    required this.day,
    required this.status,
    required this.statusColor,
  });

  final String title;
  final String subtitle;
  final String time;
  final String month;
  final String day;
  final String status;
  final Color statusColor;
}

class _GalleryItem {
  const _GalleryItem({required this.title, required this.subtitle, required this.imageUrl});

  final String title;
  final String subtitle;
  final String imageUrl;
}

const _profileImage =
    'https://lh3.googleusercontent.com/aida-public/AB6AXuBTSzoG8Owk3L574FAoUUC6hR2JxNeklS8S1VAqykDrnjL59JjNs9DiNt8AhpeURLy5IeUgmocrY0hjk-trQWZjHJlzUWsnwIZX2PSrU-92Oqs3Ae-_ny6xb2XGJNPF3LYFCglHWysoNLtRXlqgxPaBGixJ8af7EMU1ohc2yR1mVwlF5s25CFNihrIdrhNo2EsC0Nq4fuynseNDyP5slP9KXEPtm9_BLYT9-9zKw8VgyMufA0gfuR6JhPqCq_rYHq0PIXUcByDPKbeZ';

const _appointments = [
  _Appointment(
    title: 'Deep Tissue Massage',
    subtitle: 'with Sarah Jenkins • 90 Minutes',
    time: '14:30 PM',
    month: 'Oct',
    day: '24',
    status: 'Confirmed',
    statusColor: Colors.green,
  ),
  _Appointment(
    title: 'HydraFacial Luxe',
    subtitle: 'with Dr. Michael Chen • 60 Minutes',
    time: '11:00 AM',
    month: 'Nov',
    day: '02',
    status: 'Pending',
    statusColor: Colors.orange,
  ),
];

const _gallery = [
  _GalleryItem(
    title: 'Oxygen Infusion Facial',
    subtitle: 'Skincare Specialists',
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuA_JFjTzOr0RgR2paXzsaG3UwHND0MZcXaueR3Vn5WaTQrz2qsSPjIAWB_BvfDnB_tNwyRLA2T5BmOm6x_JaoxONPmfI3QneuwfbcnM9w66oTP8dcD9cj5gvVirWvud0fC-x-NDZthi4eq3ATtzSdDaRpwwpd4pVtcd7Gi0oOTFgzeZuVJ6bEkUkutsym27PP0OGLo5niEwmymConVdlL5F2pAoqdA6LLD67cmF9cN-LeK7ZvA13C5Y8zJ5YAHaq-RVtUYmFv9cM0jX',
  ),
  _GalleryItem(
    title: 'Minimalist Matte Set',
    subtitle: 'Nail Artistry',
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuB7NgD667xl6x4NrvRfPP48jYUc-1THEkMHqUYoEQlgV5JtmwWl99XV8Xwku1RS-mA5v-9HqAgqP1geFTJM1C0PeLcv6-AImrW8M1x_GXoejJpHibB7euDA5Ye7xCZLsAEDJ7cHuzSXqnx44vl6IWwPEa_EZNsgTwstJ_uFI9x2rpnrYwtfQOHi6KBzRRm5th8qKYLUuIKoD8eZTyK1KLb9J63VeaOsZXZcnLvoVWVYKeogXuAIlUkv0eRoqfOhu0GcLjorFDzX2GER',
  ),
  _GalleryItem(
    title: 'The Zen Lounge',
    subtitle: 'Studio Tour',
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuDsq7c0LdqV5-tLkg_NMPZD0FeSqw3bAxO-EcLNpK1g4wMT8gFWs4vBcK4Yp10EmeW-foN2eGSxdgiCWlKQkGISEWXDQYuvkyDJ1IxKYFQp0nU2BqPkQSA_y_bohWitfUW9kN1PNF1Oz8g9TvU83k2oqt8kVu-9618ZgrtMNcgSDAoxYPJNBQxU_KlUj0ld1vuVIexbTkiojv9Voka2UR3SWJF0e-zybntDWCgE50G67uph0lSDsUyOFta8zr0josbkAZqmYMXub4QX',
  ),
  _GalleryItem(
    title: '24k Gold Mask Ritual',
    subtitle: 'Premium Skincare',
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuAfiInD-5f8CYOjOhELm6aYN7DncmEL-4xi7kmxQf97S--pazsfghEZgIjnXVuUWvDrlTogSIYgGDoDlYaVEsrttXrNkUNGT9lLSMb8XyBo_2M-U2OriF3GEfZcXDo4Z2Rgf8ilCJRRqSn5L37iZ9dwZA9Z-x7dljaeHWT_1AUiX0m8HO6cWorJnYJ1onkL7LsntArbOMGhmZ7lSNboCKmXtQMNONxRAqBFJJWo7dNVzULErZu_7mNmY0zzgj9uYLx6QyAtyAWsIG6G',
  ),
  _GalleryItem(
    title: 'Silk Blowout',
    subtitle: 'Hair Studio',
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuCufohSa2-Qfoe_acbRARmGnlzpZtqHKESPjV-n72W21fvNjoPEE6zQ2JMYufR9FYVU534itVCF5DawtoO1kAci6CvlKabK4yhSYEUZ4AoRiVuYW6ccVPSVr5z2IyhPbDcVMf_V_AwhTds76C7fN4z40b9ZRgMuXK6wpBwNGvcIded_CDjBMnrGQnbe6Ybz_jJ3yfK6vGDVopi2UnOgM4uTyLA7K0mZI8AzrrnnuZv6pUBsCPCga5wHN3uti_IoWwvZ3NBj-EN73Uht',
  ),
  _GalleryItem(
    title: 'Hot Stone Therapy',
    subtitle: 'Wellness Center',
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuBP_SVFahgkSRTit9E5zQrvblVI0W6ne6dnlhYihsrXsBPStzZYb8UtwaZNvH-URlBNel8o0r8hwJBI0ohpXdxARKcDe11EpToDIv4Sdxj_xN0OaibWo6eP3knnUniDECyEcFmb2hjOrgyWMzr4lOjvyVJMtEnpm3XIc4d7kzi4HLRL6kz1vZNfDp0QItE-14RvCCOutEzbdXOYrJ5bkm_qV5xM_W5d8h70Pr6H6oAa5LOWgXDtyKa9Yugfxuq8MDtofnhu4zL4guon',
  ),
];
