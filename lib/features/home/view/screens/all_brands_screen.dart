import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:alhanove_travel/core/app_sized_box.dart';
import 'package:alhanove_travel/core/di/di.dart';

import '../../../componnents/app_shimmers.dart';
import '../../../componnents/custom_app_bar.dart';
import '../../../componnents/screen_builder/screen_builder.dart';
import '../../../componnents/search_bar.dart';
import '../../controller/home_screen_cubit.dart';
import '../../controller/home_screen_state.dart';
import '../../view/widgets/brand_item.dart';
class AllBrandsScreen extends StatelessWidget {
  const AllBrandsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<HomeScreenCubit>(),
      child: const _AllBrandsView(),
    );
  }
}

class _AllBrandsView extends StatefulWidget {
  const _AllBrandsView();

  @override
  State<_AllBrandsView> createState() => _AllBrandsViewState();
}

class _AllBrandsViewState extends State<_AllBrandsView> {
  late final TextEditingController searchController;
  late final ScrollController scrollController;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
    scrollController = ScrollController();
    scrollController.addListener(_onScroll);

    // Initial call
    WidgetsBinding.instance.addPostFrameCallback((_) {
      HomeScreenCubit.get(context).getAllBrands();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    scrollController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onScroll() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent * 0.9) {
      HomeScreenCubit.get(
        context,
      ).getAllBrands(loadMore: true, search: searchController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Brands'.tr()),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            AppSearchBar(
              controller: searchController,
              hint: "Search with brand".tr(),
              onChange: (value) {
                if (_debounce?.isActive ?? false) {
                  _debounce!.cancel();
                }
                _debounce = Timer(const Duration(milliseconds: 500), () {
                  HomeScreenCubit.get(context).getAllBrands(search: value);
                });
              },
            ),
            AppSizedBox.h2,
            Expanded(
              child: BlocBuilder<HomeScreenCubit, HomeScreenState>(
                buildWhen: (previous, current) {
                  return current is GetAllBrandsLoading ||
                      current is GetAllBrandsLoaded ||
                      current is GetAllBrandsError ||
                      current is PaginationLoading;
                },
                builder: (context, state) {
                  var cubit = HomeScreenCubit.get(context);
                  return RefreshIndicator(
                    onRefresh: () async {
                      await cubit.getAllBrands(search: searchController.text);
                    },
                    child: CustomApiBuilderView(
                      isLoading: state is GetAllBrandsLoading,
                      isError: state is GetAllBrandsError,
                      isEmpty: cubit.brands.isEmpty,
                      contentBuilder: () => CustomScrollView(
                        controller: scrollController,
                        slivers: [
                          SliverGrid.builder(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: 1,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 15,
                                ),
                            itemCount: cubit.brands.length,
                            itemBuilder: (context, index) {
                              final brand = cubit.brands[index];
                              return BrandWidget(
                                brandModel: brand,
                                onTap: () {
                                  Navigator.pop(context, brand);
                                },
                              );
                            },
                          ),
                          if (state is PaginationLoading)
                            const SliverToBoxAdapter(
                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 20),
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              ),
                            ),
                          SliverToBoxAdapter(child: AppSizedBox.h4),
                        ],
                      ),
                      loadingWidget: AppShimmer.grid(childAspectRatio: 1),
                      onRetry: () =>
                          cubit.getAllBrands(search: searchController.text),
                      errorMessage: state is GetAllBrandsError
                          ? state.error
                          : null,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
