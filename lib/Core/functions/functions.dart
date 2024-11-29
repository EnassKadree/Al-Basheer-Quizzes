
import 'package:albasheer/Core/Extensions/context_extension.dart';
import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';

import '../../Features/app/data source/user_data_source.dart';
import '../../Features/app/model/subject.dart';
import '../../Features/app/model/user.dart';
import '../../Features/app/user/user_cubit.dart';
import '../../Features/auth/view/auth_home_page.dart';
import '../../Features/home/view/home_layout.dart';
import '../../Features/popup/controller/popup/pop_up_stepper_cubit.dart';
import '../../Features/popup/view/components/popup stepper/first_step_pop_up.dart';
import '../../Features/popup/view/components/popup stepper/sec_step_pop_up.dart';
import '../../Features/popup/view/components/popup stepper/third_step_pop_up.dart';
import '../../Features/popup/view/custom_stepper_screen.dart';
import '../constants/app_colors.dart';
import '../constants/styles_constants.dart';
import '../di/di.dart';


part 'formatter.dart';
part 'input_validator.dart';
part 'show_alert_dialog.dart';
part 'show_modal_sheet.dart';
part 'show_snack_bar.dart';
part 'show_choose_quiz_dialog.dart';
part 'load_image.dart';
part 'change_system_ui.dart';
part 'check_local_user.dart';
part 'build_home_screen.dart';
class Functions 
{
}