import 'package:expensetracker/features/budget/budget_screen.dart';
import 'package:expensetracker/features/dashboard/dashboard_screen.dart';
import 'package:expensetracker/features/expense/expense_list_screen.dart';
import 'package:flutter/material.dart';
import 'theme.dart';

class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense Tracker',
      theme:AppTheme.light() ,
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: const HomeShell()
    );
  }
  
} 

class HomeShell extends StatefulWidget{
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() =>_HomeShellState();

}

class _HomeShellState extends State<HomeShell>{
  int _index = 0;

  static const _pages=[
        DashboardScreen(),
        ExpenseListScreen(),
        BudgetScreen()
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body:IndexedStack(index: _index, children: _pages) ,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected:  (i) => setState(() => _index = i),
        destinations: const[
          NavigationDestination(icon: Icon(Icons.dashboard),
           selectedIcon: Icon(Icons.dashboard),
           label: 'Dashboard'),

           NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: 'Expenses',
          ),
          NavigationDestination(
            icon: Icon(Icons.savings_outlined),
            selectedIcon: Icon(Icons.savings),
            label: 'Budgets',
          ),


        ]
      ),
    );
  }
}
