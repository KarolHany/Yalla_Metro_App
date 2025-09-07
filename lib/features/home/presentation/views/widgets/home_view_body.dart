import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:metro_app/core/constants/app_constants.dart';
import 'package:metro_app/core/helpers/assets.dart';
import 'package:metro_app/core/helpers/text_styles.dart';
import 'package:metro_app/core/widgets/custom_container.dart';
import 'package:metro_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:metro_app/features/home/presentation/views/widgets/drop_down_container_child.dart';
import 'package:metro_app/features/home/presentation/views/widgets/interactive_image.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeViewBody extends StatelessWidget {
  HomeViewBody({super.key});

  final TextEditingController placeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(),
      child: BlocListener<HomeCubit, HomeState>(
        listener: (context, state) {
          if (state is HomeError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Where Do You Want to Go For Today?',
                    style: Styles.textStyle30,
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: InteractiveImage(imageUrl: AssetsData.cairoMetroMap),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Find Nearest Station to Any Place',
                    style: Styles.textStyle18.copyWith(color: magentaColor),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: placeController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Enter any place in Cairo',
                      suffixIcon: BlocBuilder<HomeCubit, HomeState>(
                        builder: (context, state) {
                          return IconButton(
                            onPressed: () {
                              if (placeController.text.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Please enter a place name'),
                                  ),
                                );
                                return;
                              }
                              context
                                  .read<HomeCubit>()
                                  .findNearestStationFromPlace(
                                    placeController.text,
                                  );
                            },
                            icon: Icon(Icons.search, color: magentaColor),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: wightColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const DropDownContainerChild(),
                  ),
                  const SizedBox(height: 40),
                  Text(
                    'The Nearest Station to Your Current Location',
                    style: Styles.textStyle18.copyWith(color: magentaColor),
                  ),
                  const SizedBox(height: 15),
                  BlocBuilder<HomeCubit, HomeState>(
                    builder: (context, state) {
                      return Row(
                        children: [
                          Expanded(
                            child: CustomContainer(
                              color: wightColor,
                              borderRadius: 30,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Text(
                                        state is HomeLoaded
                                            ? state.nearestStation
                                            : 'Nearest Station',
                                      ),
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      IconButton(
                                        onPressed: () {
                                          context
                                              .read<HomeCubit>()
                                              .getNearestStation();
                                        },
                                        icon: Icon(
                                          Icons.arrow_forward,
                                          color: darkRed,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                             backgroundColor: darkRed,
                            ),
                            onPressed: state is HomeLoaded
                                ? () async {
                                    final uri = Uri.parse(
                                      'https://www.google.com/maps/dir/?api=1&destination='
                                      '${state.lat},${state.lng}&travelmode=walking',
                                    );
                                    final ok = await launchUrl(
                                      uri,
                                      mode: LaunchMode.externalApplication,
                                    );
                                    if (!ok) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text('Could not open Maps'),
                                        ),
                                      );
                                    }
                                  }
                                : null,
                            child: Row(
                              children: [
                                Text('Map' , style: TextStyle(color: wightColor),),
                                SizedBox(width: 7),
                                Icon(Icons.map, color: neonColor),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                  // const SizedBox(height: 10),
                  // BlocBuilder<HomeCubit, HomeState>(
                  //   builder: (context, state) {
                  //     return CustomButtom(
                  //       text: 'Submit',
                  //       onPressed: () {
                  //         if (placeController.text.isEmpty) {
                  //           ScaffoldMessenger.of(context).showSnackBar(
                  //             const SnackBar(
                  //               content: Text('Please enter a place name'),
                  //             ),
                  //           );
                  //           return;
                  //         }
                  //         context.read<HomeCubit>().findNearestStationFromPlace(
                  //           placeController.text,
                  //         );
                  //       },
                  //     );
                  //   },
                  // ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
