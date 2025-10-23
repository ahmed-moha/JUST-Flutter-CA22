import 'package:flutter/material.dart';

import 'abwaan_detail.dart';
import 'abwan_class.dart';

class IndexScreen extends StatelessWidget {
  IndexScreen({super.key});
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
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Index Screen')),
      body: Column(
        children: [
          abwaanno.isNotEmpty
              ? Expanded(
                  child: ListView.separated(
                    separatorBuilder: (context, index) => Divider(),
                    itemCount: abwaanno.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  AbwaanDetail(abwaan: abwaanno[index]),
                            ),
                          );
                        },
                        leading: CircleAvatar(
                          backgroundColor: Colors.brown,
                          child: Text(
                            abwaanno[index].name[0],
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        title: Text(
                          abwaanno[index].name,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(abwaanno[index].desc ?? ""),
                      );
                    },
                  ),
                )
              : Text("EMPTY LIST"),
        ],
      ),
    );
  }
}
