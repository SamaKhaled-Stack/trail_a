import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trail_a/Providers/profail_provider.dart';
import 'package:trail_a/Widgets/custom_User_profail.dart';

class UserProfail extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Expanded(
        child: Consumer<ProfailProvider>(
          builder: (context, value, child) {
            final data = value.user;
            if (data == null) {
              value.GetUserData();
              return Center(child: CircularProgressIndicator());
            } else {
              return CustomUserProfail(user: data);
            }
          },
        ),
      ),
    );
  }
}
