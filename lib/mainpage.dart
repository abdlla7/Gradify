import 'package:flutter/material.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
              child: Image.asset('assets/images/welcomeBackgroundEffect.png',
                  fit: BoxFit.cover)),
          Image.asset('assets/images/welcomeCharacter.png', fit: BoxFit.cover),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 170, right: 12),
                child: MaterialButton(
                  onPressed: () {
                    Navigator.pushNamed(context, 'SignIn');
                  },
                  color: const Color(0xFF4461F2),
                  textColor: Colors.black,
                  padding: const EdgeInsets.all(10),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  child: const Text('Sign In',
                      style: TextStyle(color: Colors.white, fontSize: 20)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 170, left: 12),
                child: MaterialButton(
                  onPressed: () {
                    Navigator.pushNamed(context, 'Register');
                  },
                  color: Colors.white,
                  textColor: Colors.black,
                  padding: const EdgeInsets.all(10),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  child: const Text('Register',
                      style: TextStyle(color: Color(0xFF4461F2), fontSize: 20)),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}