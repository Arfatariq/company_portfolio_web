import 'package:flutter/material.dart';
import 'package:project_nosei/custom_widgets.dart/about.dart';
import 'package:project_nosei/custom_widgets.dart/service_.dart';
import 'package:project_nosei/custom_widgets.dart/team_menbers.dart';
import 'package:project_nosei/custom_widgets.dart/company_experience.dart';
import 'package:project_nosei/custom_widgets.dart/header2.dart';
import 'package:project_nosei/custom_widgets.dart/offers.dart';
import 'custom_widgets.dart/footer.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Header2Widget(title: "Nosei Home 3"),
            AboutSection(size: size), 
             const ServicesWidget(),
             const CompanyExperiencePage(
              imageUrl:
                  "https://cdn.prod.website-files.com/60b550ccbb1a59f65dc28805/679d08d9ed93cb9c981b53c3_661e5dca8eb67f5abfed52b3_CB3mo20ayudarte20imagen20a20mA1s.jpeg",
            ),
            const TeamMembersPage(),
            
            const ServicesSection(),
            const FooterWidget(),
          ],
        ),
      ),
    );
  }
}
