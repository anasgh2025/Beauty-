import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
        children: [
          _BookingHeader(),
          const SizedBox(height: 24),
          Text(
            'Select Specialist',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade600,
                ),
          ),
          const SizedBox(height: 12),
          _SpecialistCard(),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'October 2023',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade600,
                    ),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.calendar_today, size: 16),
                label: const Text('View Calendar'),
                style: TextButton.styleFrom(foregroundColor: AppTheme.primary),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 90,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _dates.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) => _DateCard(date: _dates[index]),
            ),
          ),
          const SizedBox(height: 24),
          _SlotSection(title: 'Morning Slots', icon: Icons.light_mode, slots: _morningSlots),
          const SizedBox(height: 24),
          _SlotSection(title: 'Afternoon Slots', icon: Icons.wb_sunny, slots: _afternoonSlots),
          const SizedBox(height: 24),
          _SlotSection(title: 'Evening Slots', icon: Icons.nights_stay, slots: _eveningSlots),
          const SizedBox(height: 28),
          _BookingSummaryCard(),
        ],
      ),
    );
  }
}

class _BookingHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _CircleButton(icon: Icons.arrow_back),
            Column(
              children: [
                Text(
                  'Aura Wellness',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                ),
                Text(
                  'LUXURY BEAUTY CENTER',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Colors.grey.shade500,
                        letterSpacing: 2,
                      ),
                ),
              ],
            ),
            _CircleButton(icon: Icons.info_outline),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _StepLabel('Service', active: false),
            _StepLabel('Schedule', active: true),
            _StepLabel('Payment', active: false),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Row(
            children: [
              Expanded(child: Container(height: 6, color: AppTheme.primary)),
              Expanded(child: Container(height: 6, color: AppTheme.primary.withAlpha(179))),
              Expanded(child: Container(height: 6, color: Colors.grey.shade200)),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Step 2 of 3: Choose Date & Time',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.grey.shade600),
    );
  }
}

class _StepLabel extends StatelessWidget {
  const _StepLabel(this.title, {required this.active});

  final String title;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: active ? AppTheme.primary : Colors.grey.shade400,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.3,
          ),
    );
  }
}

class _SpecialistCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 22, backgroundImage: NetworkImage(_specialistImage)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Elena Rodriguez', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('Senior Esthetician', style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
              ],
            ),
          ),
          Icon(Icons.expand_more, color: Colors.grey.shade500),
        ],
      ),
    );
  }
}

class _DateCard extends StatelessWidget {
  const _DateCard({required this.date});

  final _Date date;

  @override
  Widget build(BuildContext context) {
    final isActive = date.active;
    return Container(
      width: 64,
      decoration: BoxDecoration(
        color: isActive ? AppTheme.primary : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            date.day,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: isActive ? Colors.black87 : Colors.grey.shade500,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            date.date,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isActive ? Colors.black87 : Colors.grey.shade800,
            ),
          ),
          const SizedBox(height: 6),
          if (isActive)
            Container(width: 6, height: 6, decoration: const BoxDecoration(color: Colors.black87, shape: BoxShape.circle)),
        ],
      ),
    );
  }
}

class _SlotSection extends StatelessWidget {
  const _SlotSection({required this.title, required this.icon, required this.slots});

  final String title;
  final IconData icon;
  final List<_Slot> slots;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 16, color: Colors.grey.shade500),
            const SizedBox(width: 6),
            Text(
              title.toUpperCase(),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Colors.grey.shade500,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: slots.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 2.4,
          ),
          itemBuilder: (context, index) => _SlotChip(slot: slots[index]),
        ),
      ],
    );
  }
}

class _SlotChip extends StatelessWidget {
  const _SlotChip({required this.slot});

  final _Slot slot;

  @override
  Widget build(BuildContext context) {
    Color bgColor = Colors.grey.shade50;
    Color textColor = Colors.grey.shade700;
    if (slot.selected) {
  bgColor = AppTheme.primary.withAlpha(51);
      textColor = AppTheme.primary;
    } else if (slot.disabled) {
      bgColor = Colors.grey.shade200;
      textColor = Colors.grey.shade400;
    }

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: slot.selected ? AppTheme.primary : Colors.grey.shade200),
      ),
      child: Center(
        child: Text(
          slot.label,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: textColor,
            decoration: slot.disabled ? TextDecoration.lineThrough : null,
          ),
        ),
      ),
    );
  }
}

class _BookingSummaryCard extends StatelessWidget {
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
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Selection Summary',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: Colors.grey.shade500,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Glow Facial & Massage',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text('Oct 17 • 09:45 AM', style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    '120',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppTheme.primary),
                  ),
                  const SizedBox(height: 4),
                  Text('60 mins', style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Continue to Payment'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Date {
  const _Date({required this.day, required this.date, this.active = false});

  final String day;
  final String date;
  final bool active;
}

class _Slot {
  const _Slot(this.label, {this.selected = false, this.disabled = false});

  final String label;
  final bool selected;
  final bool disabled;
}

const _specialistImage =
    'https://lh3.googleusercontent.com/aida-public/AB6AXuBb41siYYAsVRuFtPo-8lLJKDGj_euldVJsjpekVITSdAjkzyaM_QYzWUU2IGcU6Rny1F5ZFlCUItHS4wBFcyyOzlNkGmvzPEgJ3Z8SeMQoG2T5o61-yrm0e_8YfIwjhiDlFb8KFRcWQZqxCJEqmqiahBmNoYGNiTsvFz5MR93CR8qKymyndXpz8z7kb2Wv-0oxuESdVrUyVvJQELB3Qa2dIW0R-8eSMFtgFaunAPajnZwn8btHvJSp3YlyCkh-LM7BCNBo3dNA7o4l';

const _dates = [
  _Date(day: 'Mon', date: '16'),
  _Date(day: 'Tue', date: '17', active: true),
  _Date(day: 'Wed', date: '18'),
  _Date(day: 'Thu', date: '19'),
  _Date(day: 'Fri', date: '20'),
];

const _morningSlots = [
  _Slot('09:00'),
  _Slot('09:45', selected: true),
  _Slot('10:30'),
  _Slot('11:15', disabled: true),
];

const _afternoonSlots = [
  _Slot('13:00'),
  _Slot('14:30'),
  _Slot('15:15'),
  _Slot('16:00'),
  _Slot('17:00'),
];

const _eveningSlots = [
  _Slot('18:30'),
  _Slot('19:15'),
];
