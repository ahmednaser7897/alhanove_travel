import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:alhanove_travel/core/app_sized_box.dart';
import 'package:alhanove_travel/core/extensions.dart';

import '../../../componnents/custom_app_bar.dart';
import '../../../componnents/search_bar.dart';
import '../widgets/notification_card.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late final TextEditingController searchController;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
  }

  @override
  void dispose() {
    searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  final List<NotificationData> notifications = [
    NotificationData(
      title: 'New Car Added'.tr(),
      body: 'Kia K4 2024 has been added to our collection. Check it out now!'
          .tr(),
      date: '2 min ago'.tr(),
      type: NotificationType.newCar,
      isRead: false,
    ),
    NotificationData(
      title: 'Price Drop'.tr(),
      body:
          'The price of Kia Sportage has been reduced by 15%. Don\'t miss this offer!'
              .tr(),
      date: '1 hour ago'.tr(),
      type: NotificationType.offer,
      isRead: false,
    ),
    NotificationData(
      title: 'Purchase Request Update'.tr(),
      body:
          'Your purchase request #1234 has been approved. Our team will contact you soon.'
              .tr(),
      date: '3 hours ago'.tr(),
      type: NotificationType.purchaseUpdate,
      isRead: true,
    ),
    NotificationData(
      title: 'New Package Available'.tr(),
      body: 'Check out our new VIP maintenance package with exclusive benefits.'
          .tr(),
      date: 'Yesterday'.tr(),
      type: NotificationType.newPackage,
      isRead: true,
    ),
    NotificationData(
      title: 'Welcome to Al Hanove Travel!'.tr(),
      body:
          'Thank you for joining us. Explore our wide range of cars and services.'
              .tr(),
      date: '2 days ago'.tr(),
      type: NotificationType.general,
      isRead: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Notifications'.tr()),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: 24,
              ),
              child: AppSearchBar(
                controller: searchController,
                onChange: (value) {
                  if (_debounce?.isActive ?? false) {
                    _debounce!.cancel();
                  }
                  _debounce = Timer(const Duration(milliseconds: 500), () {
                    // Search not wired to API yet (matches OffersScreen).
                  });
                },
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 2.w),
            sliver: SliverList.separated(
              itemCount: notifications.length,
              separatorBuilder: (context, index) => AppSizedBox.h1,
              itemBuilder: (context, index) {
                return NotificationCard(
                  notification: notifications[index],
                  onTap: () {
                    setState(() {
                      notifications[index] = notifications[index].copyWith(
                        isRead: true,
                      );
                    });
                  },
                  onDismiss: () {
                    setState(() {
                      notifications.removeAt(index);
                    });
                  },
                );
              },
            ),
          ),
          SliverToBoxAdapter(child: AppSizedBox.h4),
        ],
      ),
    );
  }
}
