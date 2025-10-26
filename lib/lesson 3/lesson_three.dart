import 'package:ca_222/lesson%203/abwaan_class.dart';
import 'package:ca_222/lesson%203/abwan_detail.dart';
import 'package:flutter/material.dart';

class lessonthree extends StatelessWidget {
  const lessonthree({super.key});

  @override
  Widget build(BuildContext context) {
    List<AbwaanClass> abwaanno = [
      AbwaanClass(
        name: "Hadraawi",
        desc:
            "Widely regarded as one of Somalia’s greatest poets and philosophers, celebrated for his works on love, freedom, and social justice.",
      ),
      AbwaanClass(
        name: "Abshir Bacadle",
        desc:
            "A renowned Somali poet and performer known for his powerful spoken-word pieces and political satire.",
      ),
      AbwaanClass(
        name: "Gaariye",
        desc:
            "A prominent Somali poet and linguist, famous for his literary innovations and influence on modern Somali poetry.",
      ),
      AbwaanClass(
        name: "Elmi Boodhari",
        desc:
            "Often called the 'Somali Romeo', his love poems are legendary in Somali oral tradition and continue to inspire generations.",
      ),
      AbwaanClass(
        name: "Warsan Shire",
        desc:
            "A Somali-British poet whose vivid and emotional works explore identity, displacement, and womanhood.",
      ),
      AbwaanClass(
        name: "Khadra Dahir",
        desc:
            "A beloved Somali singer and poet whose lyrical works blend love, loss, and resilience in the Somali experience.",
      ),
      AbwaanClass(
        name: "Mohamed Ibrahim Warsame",
        desc:
            "An influential literary figure and social thinker, known for blending poetry with political activism.",
      ),

      AbwaanClass(
        name: "Elmi Boodhari",
        desc:
            "Often called the 'Somali Romeo', his love poems are legendary in Somali oral tradition and continue to inspire generations.",
      ),
      AbwaanClass(
        name: "Warsan Shire",
        desc:
            "A Somali-British poet whose vivid and emotional works explore identity, displacement, and womanhood.",
      ),
      AbwaanClass(
        name: "Khadra Dahir",
        desc:
            "A beloved Somali singer and poet whose lyrical works blend love, loss, and resilience in the Somali experience.",
      ),
      AbwaanClass(
        name: "Mohamed Ibrahim Warsame",
        desc:
            "An influential literary figure and social thinker, known for blending poetry with political activism.",
      ),
    ];
    return Scaffold(
      appBar: AppBar(title: Text("Lesson three")),
      body: SingleChildScrollView(
        child: Column(
          children: abwaanno
              .map(
                (v) => ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AbwanDetail(abwan: v),
                      ),
                    );
                  },
                  title: Text(v.name),
                  subtitle: Text(v.desc ?? ""),

                  leading: CircleAvatar(
                    backgroundColor: Colors.brown,

                    child: Text(
                      v.name[0],
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
