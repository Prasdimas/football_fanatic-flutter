import 'package:flutter/material.dart';
import 'package:football_fanatic/widgets/custom_dropdown_button.dart';


class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late double _deviceHeight, _deviceWidth;

  // Menyimpan pilihan dan gambar sesuai kategori
  String selectedPlayer = 'Cristiano Ronaldo';
  String selectedTeam = 'Real Madrid';
  String selectedPosition = 'Forward';

Map<String, Map<String, String>> correctData = {
  'Cristiano Ronaldo': {
    'team': 'Real Madrid',
    'position': 'Forward',
  },
  'Lionel Messi': {
    'team': 'Barcelona',
    'position': 'Forward',
  },
  'Mohamed Salah': {
    'team': 'Liverpool',
    'position': 'Forward',
  },
};


  // Map untuk menyimpan gambar sesuai dengan pemain yang dipilih
  Map<String, String> playerImages = {
    'Cristiano Ronaldo': 'assets/images/cristiano_ronaldo.png',
    'Lionel Messi': 'assets/images/lionel_messi.png',
    'Mohamed Salah': 'assets/images/mohamed_salah.png',
  };

  // Map untuk menyimpan gambar klub sesuai dengan pilihan klub
  Map<String, String> teamImages = {
    'Real Madrid': 'assets/images/real_madrid.png',
    'Barcelona': 'assets/images/barcelona.png',
    'Liverpool': 'assets/images/liverpool.png',
  };

  @override
  Widget build(BuildContext context) {
    _deviceHeight = MediaQuery.of(context).size.height;
    _deviceWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Container(
          height: _deviceHeight,
          width: _deviceWidth,
          padding: EdgeInsets.symmetric(horizontal: _deviceWidth * 0.05),
          child: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _pageTitle(),
                  _bookFootballWidget(),
                ],
              ),
              Align(
                alignment: Alignment.centerRight,
                child: _footballImageWidget(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Judul Halaman
  Widget _pageTitle() {
    return const Text(
      "Football Fanatic",
      style: TextStyle(
        color: Colors.white,
        fontSize: 70,
        fontWeight: FontWeight.w800,
      ),
    );
  }

  // Gambar pemain yang dipilih
  Widget _footballImageWidget() {
    String imagePath = playerImages[selectedPlayer] ?? 'assets/images/astro_moon.png';
    
    return Container(
      height: _deviceHeight * 0.50,
      width: _deviceWidth * 0.65,
      decoration: BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.fill,
          image: AssetImage(imagePath),
        ),
      ),
    );
  }

  // Widget pemilihan pemain dan klub
  Widget _bookFootballWidget() {
    return Container(
      height: _deviceHeight * 0.25,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _playerDropDownWidget(),
          _teamInformationWidget(),
          _selectButton(),
        ],
      ),
    );
  }

  // Dropdown untuk memilih pemain sepak bola
  Widget _playerDropDownWidget() {
    return CustomDropDownButtonClass(
      values: const [
        'Cristiano Ronaldo',
        'Lionel Messi',
        'Mohamed Salah',
      ],
      value: selectedPlayer,
      width: _deviceWidth,
      onChanged: (String? newPlayer) {
        setState(() {
          selectedPlayer = newPlayer ?? 'Cristiano Ronaldo';
        });
      },
    );
  }

  // Dropdown untuk memilih klub sepak bola dan posisi pemain
  Widget _teamInformationWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CustomDropDownButtonClass(
          values: const [
            'Real Madrid',
            'Barcelona',
            'Liverpool',
          ],
          value: selectedTeam,
          width: _deviceWidth * 0.45,
          onChanged: (String? newTeam) {
            setState(() {
              selectedTeam = newTeam ?? 'Real Madrid';
            });
          },
        ),
        CustomDropDownButtonClass(
          values: const [
            'Forward',
            'Midfielder',
            'Defender',
            'Goalkeeper',
          ],
value: selectedPosition,
          width: _deviceWidth * 0.40,
          onChanged: (String? newTeam) {
            setState(() {
              selectedPosition = newTeam ?? 'Forward';
            });
          },
        ),
      ],
    );
  }

  // Tombol untuk memilih pemain
  Widget _selectButton() {
  return GestureDetector(
    onTap: () {
      final correctTeam = correctData[selectedPlayer]?['team'];
      final correctPosition = correctData[selectedPlayer]?['position'];

      bool isCorrect = selectedTeam == correctTeam && selectedPosition == correctPosition;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isCorrect ? "✅ Jawaban Benar!" : "❌ Jawaban Salah!",
            style: const TextStyle(fontSize: 16),
          ),
          backgroundColor: isCorrect ? Colors.green : Colors.red,
          duration: const Duration(seconds: 2),
        ),
      );
    },
    child: Container(
      width: _deviceWidth,
      padding: EdgeInsets.symmetric(vertical: 16),
      margin: EdgeInsets.only(bottom: _deviceHeight * 0.01),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: LinearGradient(
          colors: [Colors.blueAccent, Colors.lightBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.blueAccent.withOpacity(0.4),
            offset: Offset(0, 4),
            blurRadius: 10,
          ),
        ],
      ),
      child: const Center(
        child: Text(
          "⚽ Select Player!",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
      ),
    ),
  );
}

}


