import 'package:flutter/material.dart';

void main() {
  runApp(const MoneyHappyApp());
}

class MoneyHappyApp extends StatelessWidget {
  const MoneyHappyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '나영이의 만 원의 행복',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xffF7F7F7),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xffF3B93C)),
        useMaterial3: false, 
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

// [AI 활용] 데이터 관리를 위한 객체 구조화 모델 정의
class ExpenseItem {
  final String description;
  final int amount;

  ExpenseItem({required this.description, required this.amount});
}

class _HomeScreenState extends State<HomeScreen> {
  int remainingBalance = 10000;
  int totalSavings = 0;

  List<ExpenseItem> expenseList = [];

  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  // [AI 활용] 남은 잔액 부족 시 사용자에게 알림을 주는 예외 처리 경고창 함수
  void showWarning() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('경고'),
          content: const Text('남은 금액보다 많이 사용할 수 없어요!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('확인'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        backgroundColor: const Color.fromARGB(255, 255, 222, 33),
        elevation: 0,
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '나영이의 만 원의 행복',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            SizedBox(width: 5),
            Text('🐷', style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 251, 246),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                children: [
                  const Text('오늘 남은 금액', style: TextStyle(fontSize: 14, color: Colors.black54, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 12),
                  Text('$remainingBalance원', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color.fromARGB(255, 5, 1, 0))),
                  const SizedBox(height: 20),
                  const Divider(color: Colors.black12, thickness: 1),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('저축 통장 총액:', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
                      Text('$totalSavings원', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: TextField(
                    controller: descriptionController,
                    decoration: InputDecoration(
                      hintText: '품목 (예: 커피)',
                      hintStyle: TextStyle(fontSize: 13, color: Colors.grey[400]),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
                      enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.black38)),
                      focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xffF3B93C), width: 2)),
                    ),
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 3,
                  child: TextField(
                    controller: amountController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: '가격 (예: 4500)',
                      hintStyle: TextStyle(fontSize: 13, color: Colors.grey[400]),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
                      enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.black38)),
                      focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xffF3B93C), width: 2)),
                    ),
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () {
                    // [AI 활용] 텍스트 입력값 유효성 검사 및 데이터 정수 변환 안전장치 로직
                    if (descriptionController.text.isNotEmpty && amountController.text.isNotEmpty) {
                      int? amount = int.tryParse(amountController.text);
                      
                      if (amount != null) {
                        if (amount > remainingBalance) {
                          showWarning();
                          return;
                        }
                        setState(() {
                          remainingBalance -= amount;

                          expenseList.add(ExpenseItem(
                            description: descriptionController.text,
                            amount: amount,
                          ));
                        });
                        
                        print("소비 추가 성공: ${descriptionController.text} - ${amount}원");
                        
                        descriptionController.clear();
                        amountController.clear();
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 252, 199, 26),
                    foregroundColor: Colors.black,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                  child: const Text('소비', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 32),
            
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('오늘의 소비 내역', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87)),
            ),
            const SizedBox(height: 10),
            
            Expanded(
              child: expenseList.isEmpty
                  ? Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('아직 돈을 쓰지 않았어요! 대단해', style: TextStyle(fontSize: 13, color: Colors.grey[600])),
                          const SizedBox(width: 4),
                          const Text('👏', style: TextStyle(fontSize: 14)),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: expenseList.length,
                      itemBuilder: (context, index) {
                        final item = expenseList[index];
                        return Card(
                          color: Colors.white,
                          elevation: 0,
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: const BorderSide(color: Colors.black12, width: 0.5),
                          ),
                          child: ListTile(
                            title: Text(item.description, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                            trailing: Text('-${item.amount}원', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xffCB5C4A))),
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 16),
            
            ElevatedButton(
              onPressed: () {
                setState(() {
                  totalSavings += remainingBalance;
                  remainingBalance = 10000;
                  expenseList.clear();
                });
                
                print("하루 마감 완료! 현재 저축 통장 총액: $totalSavings원");
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 255, 187, 0),
                foregroundColor: Colors.black,
                elevation: 0,
                minimumSize: const Size(double.infinity, 52),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('오늘 하루 마감하고 남은 돈 저축하기', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  SizedBox(width: 6),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}