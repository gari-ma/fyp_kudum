import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riders_app/api/config/exceptions.dart';
import 'package:riders_app/common/notifications.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/models/user_model.dart';
import 'package:riders_app/providers/base_providers.dart';
import 'package:riders_app/providers/user_data_provider.dart';
import 'package:riders_app/screens/login/login_ui_screen.dart';
import 'package:riders_app/screens/myaccount/my_account_state.dart';
import 'package:riders_app/utils/extensions.dart';
import 'package:riders_app/utils/services.dart';
import 'package:riders_app/widgets/buttons.dart';
import 'package:riders_app/widgets/inputs.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyAccountScreen extends ConsumerStatefulWidget {
  static const route = "/myAccount";

  const MyAccountScreen({super.key});

  @override
  ConsumerState<MyAccountScreen> createState() => _MyAccountScreenState();
}

class _MyAccountScreenState extends ConsumerState<MyAccountScreen> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  bool fullnameActive = false;
  bool addressActive = false;
  bool emailActive = false;
  bool phoneActive = false;

  Future<void> _updateData() async {
    startLoading(context);
    final userApi = ref.read(userApiProvider);
    final updateErrorNotifier = ref.read(updateErrorProvider.notifier);
    updateErrorNotifier.clearAllErrors();

    try {
      await userApi
          .updateUser(
            UserModel(
              fullName: _fullNameController.text,
              address: _addressController.text,
              email: _emailController.text,
              phone: _phoneNumberController.text,
            ),
          )
          .then(_updateCallback);
    } on ValidationException catch (e) {
      updateErrorNotifier.clearAllErrors();
      for (var message in e.messages) {
        if (message.toLowerCase().contains("fullname")) {
          updateErrorNotifier.addError("full_name", message);
        } else if (message.toLowerCase().contains("email")) {
          updateErrorNotifier.addError("email", message);
        } else if (message.toLowerCase().contains("phone")) {
          updateErrorNotifier.addError("phone", message);
        } else if (message.toLowerCase().contains("address")) {
          updateErrorNotifier.addError("address", message);
        }
      }
      _updateCallback(false);
    } catch (e) {
      _updateCallback(false);
    }
  }

  void _updateCallback(bool success) {
    endLoading(context);
    if (success) {
      if (mounted) {
        fullnameActive = false;
        addressActive = false;
        emailActive = false;
        phoneActive = false;
        setState(() {});
        context.showSnackBar("Updated successfully");
        ref.refresh(fetchUserDataProvider.future);
      }
    } else {
      if (mounted) {
        context.showSnackBar("Error updating data");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final errorMessages = ref.watch(updateErrorProvider);
    final userAsyncValue = ref.watch(fetchUserDataProvider);

    return userAsyncValue.when(
      data: (user) {
        _fullNameController.text = user.fullName ?? '';
        _phoneNumberController.text = user.phone ?? '';
        _emailController.text = user.email ?? '';
        _addressController.text = user.address ?? '';

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            title: Text("Account & Settings", style: kSubtitle.copyWith(color: Colors.black)),
            backgroundColor: Colors.white,
            elevation: 0,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListView(
              children: [
                Center(
                  child: CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage("https://api.dicebear.com/9.x/pixel-art/png?seed=${user.email ?? "normal"}"),
                  ),
                ),
                const SizedBox(height: 20),
                _buildEditableField(
                  controller: _fullNameController,
                  label: user.fullName ?? "Full Name",
                  isActive: fullnameActive,
                  errorMessage: errorMessages["full_name"]?.first,
                  icon: Icons.person,
                  onEdit: () => setState(() => fullnameActive = !fullnameActive),
                ),
                _buildEditableField(
                  controller: _addressController,
                  label: user.address ?? "Address",
                  isActive: addressActive,
                  errorMessage: errorMessages["address"]?.first,
                  icon: Icons.location_on,
                  onEdit: () => setState(() => addressActive = !addressActive),
                ),
                _buildEditableField(
                  controller: _phoneNumberController,
                  label: user.phone ?? "Phone",
                  isActive: phoneActive,
                  errorMessage: errorMessages["phone"]?.first,
                  icon: Icons.phone,
                  onEdit: () => setState(() => phoneActive = !phoneActive),
                ),
                _buildEditableField(
                  controller: _emailController,
                  label: user.email ?? "Email",
                  isActive: emailActive,
                  errorMessage: errorMessages["email"]?.first,
                  icon: Icons.email,
                  onEdit: () => setState(() => emailActive = !emailActive),
                ),
                const SizedBox(height: 20),
                KudumButton(
                  text: "Update",
                  type: ButtonType.secondary,
                  onPressed: _updateData,
                  needsPadding: false,
                ),
                const SizedBox(height: 20),
                KudumButton(
                  text: "Log out",
                  type: ButtonType.primary,
                  onPressed: () async {
                    // also delete all user infos
                    final SharedPreferences prefs = await SharedPreferences.getInstance();
                    await prefs.remove("access_token");
                    await prefs.remove("refresh_token");
                    await prefs.remove("uid");

                    if(context.mounted) {
                      while(context.canPop()) {
                        context.pop();
                      }
                      context.pushReplacement(LoginUiScreen.route);
                    }
                  },
                  needsPadding: false,
                ),
              ],
            ),
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(child: Text('Error: $err')),
    );
  }

  Widget _buildEditableField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required bool isActive,
    required VoidCallback onEdit,
    String? errorMessage,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: TextField(
                  controller: controller,
                  enabled: isActive,
                  decoration: InputDecoration(
                    hintText: label,
                    errorText: errorMessage,
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            IconButton(
              icon: Icon(isActive ? Icons.check : Icons.edit, color: isActive ? Colors.green : kPrimaryColor),
              onPressed: onEdit,
            ),
          ],
        ),
      ),
    );
  }
}
