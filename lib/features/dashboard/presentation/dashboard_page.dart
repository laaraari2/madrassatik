import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {

    final isDesktop =
        MediaQuery.of(context).size.width > 900;

    return Scaffold(

      backgroundColor: const Color(0xfff5f7fb),

      body: Row(

        children: [

          // SIDEBAR
          if (isDesktop)
            Container(

              width: 260,
              color: Colors.white,

              child: Column(

                children: [

                  const SizedBox(height: 50),

                  const Text(
                    "Nawat",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 50),

                  sidebarItem(
                    Icons.dashboard,
                    "Dashboard",
                  ),

                  sidebarItem(
                    Icons.school,
                    "Students",
                  ),

                  sidebarItem(
                    Icons.payment,
                    "Payments",
                  ),

                  sidebarItem(
                    Icons.notifications,
                    "Notifications",
                  ),

                  sidebarItem(
                    Icons.settings,
                    "Settings",
                  ),

                ],
              ),
            ),

          // MAIN CONTENT
          Expanded(

            child: Padding(

              padding: const EdgeInsets.all(30),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  const Text(
                    "Dashboard",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 30),

                  Expanded(

                    child: GridView.count(

                      crossAxisCount:
                          isDesktop ? 4 : 2,

                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,

                      children: [

                        dashboardCard(
                          title: "Students",
                          icon: Icons.school,
                          color: Colors.blue,
                        ),

                        dashboardCard(
                          title: "Payments",
                          icon: Icons.payment,
                          color: Colors.green,
                        ),

                        dashboardCard(
                          title: "Notifications",
                          icon: Icons.notifications,
                          color: Colors.orange,
                        ),

                        dashboardCard(
                          title: "Settings",
                          icon: Icons.settings,
                          color: Colors.purple,
                        ),

                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget sidebarItem(
    IconData icon,
    String title,
  ) {

    return ListTile(

      leading: Icon(icon),

      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
        ),
      ),

      onTap: () {},
    );
  }

  Widget dashboardCard({

    required String title,
    required IconData icon,
    required Color color,

  }) {

    return Container(

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius: BorderRadius.circular(25),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),

      child: Padding(

        padding: const EdgeInsets.all(25),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            CircleAvatar(
              backgroundColor: color.withOpacity(0.15),
              radius: 30,

              child: Icon(
                icon,
                color: color,
                size: 30,
              ),
            ),

            const Spacer(),

            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "Manage $title",
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),

          ],
        ),
      ),
    );
  }
}