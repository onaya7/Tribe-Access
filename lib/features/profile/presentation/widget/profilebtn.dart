import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_ripple.dart';
import 'package:tribe/core/constants/app_color.dart';

class ProfileBtn extends StatelessWidget {
  const ProfileBtn({
    required this.title,
    required this.onTap,
    super.key,
  });
  final String title;

  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return CustomRipple(
      onTap: onTap,
      borderRadius: 100,
      color: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            width: 1,
            color: Theme.of(context).brightness == Brightness.light ? AppColor.black : AppColor.grey100,
          ),
        ),
        child: Text(
          title,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:tribe/core/components/custom_ripple.dart';
// import 'package:tribe/core/constants/app_color.dart';

// class ProfileBtn extends StatelessWidget {
//   const ProfileBtn({
//     required this.title,
//     required this.onTap,
//     this.width = 97,
//     this.height = 37,
//     super.key,
//   });
//   final String title;
//   final double width;
//   final double height;
//   final void Function()? onTap;

//   @override
//   Widget build(BuildContext context) {
//     return CustomRipple(
//       onTap: onTap,
//       borderRadius: 100,
//       color: Colors.transparent,
//       child: Container(
//         height: height,
//         width: width,
//         alignment: Alignment.center,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(
//             width: 1,
//             color: Theme.of(context).brightness == Brightness.light
//                 ? AppColor.black
//                 : AppColor.grey100,
//           ),
//         ),
//         child: Text(
//           title,
//           style: Theme.of(context)
//               .textTheme
//               .titleSmall
//               ?.copyWith(fontWeight: FontWeight.w500),
//         ),
//       ),
//     );
//   }
// }
