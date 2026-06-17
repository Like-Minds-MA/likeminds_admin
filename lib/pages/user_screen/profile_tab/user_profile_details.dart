import 'package:flutter/material.dart';
import 'package:likeminds_admin/constant/colors.dart';
import 'package:likeminds_admin/models/users_model.dart';

class UserProfileDetails extends StatefulWidget {
  final UserData userData;
  const UserProfileDetails({super.key, required this.userData});

  @override
  State<UserProfileDetails> createState() => _UserProfileDetailsState();
}

class _UserProfileDetailsState extends State<UserProfileDetails> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TabBar(
            labelColor: Colors.deepPurple,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.deepPurple,
            tabs: [
              Row(
                children: [
                  Tab(icon: Icon(Icons.person)),
                  SizedBox(width: 5),
                  Text('Personal Information'),
                ],
              ),
              Row(
                children: [
                  Tab(icon: Icon(Icons.info)),
                  SizedBox(width: 5),
                  Text('More Info'),
                ],
              ),
              Row(
                children: [
                  Tab(icon: Icon(Icons.description)),
                  SizedBox(width: 5),
                  Text('Documents'),
                ],
              ),
              Row(
                children: [
                  Tab(icon: Icon(Icons.lock)),
                  SizedBox(width: 5),
                  Text('Account Access'),
                ],
              ),
            ],
          ),

          const SizedBox(height: 16),

          // NO Expanded here
          SizedBox(
            height: 400, // or MediaQuery height
            child: TabBarView(
              children: [
                _PersonalInfoTab(userData: widget.userData),
                _MoreInfoTab(userData: widget.userData),
                Center(child: Text('Documents')),
                _AccountAccessTab(userData: widget.userData),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// _PersonalInfoTab(),
class _PersonalInfoTab extends StatelessWidget {
  final UserData userData;
  const _PersonalInfoTab({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(left: 30, right: 100, bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Left Side of the table
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _labelValue('First Name'),
                  SizedBox(height: 2),
                  _dataValue(userData.firstname),
                  SizedBox(height: 6),
                  _divider(),

                  _labelValue('Mobile Number'),
                  SizedBox(height: 2),
                  _dataValue(userData.id),
                  SizedBox(height: 6),
                  _divider(),

                  _labelValue('Date of Birth'),
                  SizedBox(height: 2),
                  _dataValue(userData.firstname),
                  SizedBox(height: 6),
                  _divider(),

                  _labelValue('Gender'),
                  SizedBox(height: 2),
                  _dataValue(userData.id),
                  SizedBox(height: 6),
                  _divider(),

                  _labelValue('Location'),
                  SizedBox(height: 2),
                  _dataValue(userData.firstname),
                  SizedBox(height: 6),
                  _divider(),

                  _labelValue('NIN'),
                  SizedBox(height: 2),
                  _dataValue(userData.id),
                  SizedBox(height: 6),
                  _divider(),
                  SizedBox(height: 50),
                ],
              ),
              SizedBox(width: 20),
              // Right Side of the table
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _labelValue('Last Name'),
                  SizedBox(height: 2),
                  _dataValue(userData.firstname),
                  SizedBox(height: 6),
                  _divider(),

                  _labelValue('Email'),
                  SizedBox(height: 2),
                  _dataValue(userData.id),
                  SizedBox(height: 6),
                  _divider(),

                  _labelValue('Marital Status'),
                  SizedBox(height: 2),
                  _dataValue(userData.firstname),
                  SizedBox(height: 6),
                  _divider(),

                  _labelValue('Job Title'),
                  SizedBox(height: 2),
                  _dataValue(userData.id),
                  SizedBox(height: 6),
                  _divider(),

                  _labelValue('City'),
                  SizedBox(height: 2),
                  _dataValue(userData.firstname),
                  SizedBox(height: 6),
                  _divider(),

                  _labelValue('ID'),
                  SizedBox(height: 2),
                  _dataValue(userData.id),
                  SizedBox(height: 6),
                  _divider(),
                  SizedBox(height: 50),
                ],
              ),
            ],
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Verified by: '),

              SizedBox(width: 50),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.likemindPurple,
                  foregroundColor: AppColors.likemindWhite,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  elevation: 0,
                ),
                child: Text('Verify'),
              ),

              SizedBox(width: 20),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  side: BorderSide(width: 1, color: AppColors.likemindPurple),
                  backgroundColor: AppColors.likemindWhite,
                  foregroundColor: AppColors.likemindPurple,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  elevation: 0,
                ),
                child: Text('Decline'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return Column(
      children: [
        Container(height: 1, width: 374, color: Colors.grey.shade200),
        const SizedBox(height: 7),
      ],
    );
  }

  // Test
  Widget _labelValue(String lableValue) {
    return Text(lableValue, style: TextStyle(color: Colors.grey, fontSize: 13));
  }

  Widget _dataValue(String dataValue) {
    return Text(dataValue, style: TextStyle(fontSize: 12));
  }
}

//_MoreInfoTab(),
class _MoreInfoTab extends StatelessWidget {
  final UserData userData;
  const _MoreInfoTab({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(left: 30, right: 100, bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Left Side of the table
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _moreInfoLable('Height'),
                  SizedBox(height: 2),
                  _moreInfoValue(userData.firstname),
                  SizedBox(height: 6),
                  _divider(),

                  _moreInfoLable('Spoken Language'),
                  SizedBox(height: 2),
                  _moreInfoValue(userData.id),
                  SizedBox(height: 6),
                  _divider(),

                  _moreInfoLable('Relationship Goal'),
                  SizedBox(height: 2),
                  _moreInfoValue(userData.firstname),
                  SizedBox(height: 6),
                  _divider(),

                  _moreInfoLable('Social Media'),
                  SizedBox(height: 2),
                  _moreInfoValue(userData.id),
                  SizedBox(height: 6),
                  _divider(),

                  _moreInfoLable('Hobbies'),
                  SizedBox(height: 2),
                  _moreInfoValue(userData.firstname),
                  SizedBox(height: 6),
                  _divider(),
                ],
              ),
              SizedBox(width: 20),
              // Right Side of the table
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _moreInfoLable('Weight'),
                  SizedBox(height: 2),
                  _moreInfoValue(userData.firstname),
                  SizedBox(height: 6),
                  _divider(),

                  _moreInfoLable('Education'),
                  SizedBox(height: 2),
                  _moreInfoValue(userData.id),
                  SizedBox(height: 6),
                  _divider(),

                  _moreInfoLable('Religion'),
                  SizedBox(height: 2),
                  _moreInfoValue(userData.firstname),
                  SizedBox(height: 6),
                  _divider(),

                  _moreInfoLable('Join Date'),
                  SizedBox(height: 2),
                  _moreInfoValue(userData.id),
                  SizedBox(height: 6),
                  _divider(),

                  _moreInfoLable(''),
                  SizedBox(height: 2),
                  _moreInfoValue(''),
                  SizedBox(height: 6),
                  const SizedBox(height: 20),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return Column(
      children: [
        Container(height: 1, width: 374, color: Colors.grey.shade200),
        const SizedBox(height: 7),
      ],
    );
  }

  // Test
  Widget _moreInfoLable(String lableValue) {
    return Text(
      lableValue,
      style: const TextStyle(color: Colors.grey, fontSize: 13),
    );
  }

  Widget _moreInfoValue(String dataValue) {
    return Text(dataValue, style: TextStyle(fontSize: 12));
  }
}

//_DocumentsTab(),
class _DocumentsTab extends StatelessWidget {
  const _DocumentsTab();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Documents',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 16),
          Text('ID Card: Not uploaded'),
          Text('Proof of Address: Pending'),
        ],
      ),
    );
  }
}

//_AccountAccessTab(),
class _AccountAccessTab extends StatelessWidget {
  final UserData userData;
  const _AccountAccessTab({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(left: 30, right: 100, bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Left Side of the table
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _moreInfoLable('Account Type'),
                  SizedBox(height: 2),
                  _moreInfoValue(userData.firstname),
                  SizedBox(height: 6),
                  _divider(),
                ],
              ),
              SizedBox(width: 20),
              // Right Side of the table
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _moreInfoLable('Stack ID'),
                  SizedBox(height: 2),
                  _moreInfoValue(userData.firstname),
                  SizedBox(height: 6),
                  _divider(),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return Column(
      children: [
        Container(height: 1, width: 374, color: Colors.grey.shade200),
        const SizedBox(height: 10),
      ],
    );
  }

  // Test
  Widget _moreInfoLable(String lableValue) {
    return Text(
      lableValue,
      style: const TextStyle(color: Colors.grey, fontSize: 13),
    );
  }

  Widget _moreInfoValue(String dataValue) {
    return Text(dataValue, style: TextStyle(fontSize: 12));
  }
}
