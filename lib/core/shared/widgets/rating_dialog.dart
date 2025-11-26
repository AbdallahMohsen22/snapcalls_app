// import 'package:animated_rating_stars/animated_rating_stars.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:toastification/toastification.dart';
//
// import '../../../../core/core.dart';
// import '../../../../generated/l10n.dart';
//
// class RatingDialog extends StatelessWidget {
//   final num reviewableId;
//
//   const RatingDialog({
//     required this.reviewableId,
//     super.key,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<ReviewsCubit, ReviewsStates>(
//       listener: (context, state) {
//         state.maybeWhen(
//           success: (state) {
//             if (state.success == true) {
//               context
//                 ..defaultSnackBar(
//                   title: S.of(context).success,
//                   description: state.message ?? "",
//                   type: ToastificationType.success,
//                 )
//                 ..pop(null)
//                 ..pushReplacementNamed(
//                   unitDetailsPageRoute,
//                   arguments: UnitDetailsArgs(
//                     unitDetails: UnitDetailsEntity(id: reviewableId),
//                   ),
//                 );
//             } else {
//               context.defaultSnackBar(
//                 title: S.of(context).error,
//                 description: state.message ?? "",
//                 type: ToastificationType.error,
//               );
//             }
//           },
//           error: (failure) {
//             context.defaultSnackBar(
//               title: S.of(context).GeneralMessages_stateError(failure.code),
//               description: failure.message,
//               type: ToastificationType.error,
//             );
//           },
//           orElse: () {},
//         );
//       },
//       builder: (context, state) {
//         final reviewsCubit = ReviewsCubit.get(context);
//         return AlertDialog(
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               AnimatedRatingStars(
//                 initialRating: 1,
//                 minRating: 1.0,
//                 onChanged: (double rating) {
//                   reviewsCubit.rating = rating;
//                   logI('Rating: $rating');
//                 },
//                 interactiveTooltips: true,
//                 customFilledIcon: Icons.star,
//                 customHalfFilledIcon: Icons.star_half,
//                 customEmptyIcon: Icons.star_border,
//               ),
//               hGap10,
//               CustomFormField(
//                 stream: reviewsCubit.reviewStream,
//                 onChanged: (review) {
//                   reviewsCubit.reviewChanged(review);
//                 },
//                 label: S.of(context).addYourReview,
//                 keyboardType: TextInputType.text,
//                 nextAction: TextInputAction.done,
//               ),
//               hGap10,
//               CustomBtn(
//                 stream: reviewsCubit.validBtnStream,
//                 condition: state is! Loading,
//                 label: S.of(context).submitReview,
//                 onPressed: () {
//                   reviewsCubit.addReview(
//                     ReviewsModel(
//                       rating: reviewsCubit.rating,
//                       review: reviewsCubit.reviewCtrl.valueOrNull,
//                       type: "Product",
//                       reviewableId: reviewableId,
//                     ),
//                   );
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
