import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iptv_client/core/util/theme_ext.dart';
import 'package:iptv_client/features/search/cubit/search_cubit.dart';

class SearchPage extends StatelessWidget {
  final IndexedWidgetBuilder itemBuilder;

  const SearchPage({super.key, required this.itemBuilder});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: SearchBar(
          onChanged: (value) => context.read<SearchCubit>().search(value),
          backgroundColor: WidgetStatePropertyAll(
            context.scheme.primaryContainer.withAlpha(150),
          ),
          elevation: WidgetStatePropertyAll(0),
          hintText: 'Search...',
          hintStyle: WidgetStatePropertyAll(
            TextStyle(color: context.scheme.onSurface.withAlpha(120)),
          ),
        ),
      ),
      body: BlocBuilder<SearchCubit, SearchState>(
        builder: (context, state) {
          if (state.filtered.isEmpty) {
            return Center(
              child: Text(
                'There is no matched result',
                style: context.textTheme.bodyLarge,
              ),
            );
          }

          return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5 / 2,
            ),
            padding: EdgeInsets.all(12),
            itemCount: state.filtered.length,
            itemBuilder: itemBuilder,
          );
        },
      ),
    );
  }
}
