// SPDX-License-Identifier: MIT
// Контрольные суммы исходных файлов из ai-sage/GigaEdge-Models и WeSpeaker.
// Включены уведомление об авторах и лицензии словарей и моделей.

const edgeRevision =
    'ai-sage/GigaEdge-Models/resolve/d73a095e41605a0c943b3058d37b63e62c77fb5f/tts/model';
const speakerRevision =
    'Wespeaker/wespeaker-voxceleb-resnet34-LM/resolve/f0c48c298fd835726c27956a5d617bad7115627e';

const speakerFiles = {
  'voxceleb_resnet34_LM.onnx': (
    26530309,
    '7bb2f06e9df17cdf1ef14ee8a15ab08ed28e8d0ef5054ee135741560df2ec068',
  ),
};

const edgeFiles = {
  'NOTICE': (3762, 'ce26f710784acbdb6a736ce1dd93ade8bf0c0e8857db6e75bc202287a973d378'),
  'config.yaml': (1677, '5c74d9d21102c541eb1dc945e90c39b8f81b052d6be22beeac76c51f7bc762e8'),
  'licenses/Apache-2.0.txt': (
    11358,
    'cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30',
  ),
  'licenses/CC-BY-SA-3.0.txt': (
    22240,
    '3f941b3b89cf7b8370ceb83cc76d2120d471b58735d8ca60238a751a48d7f72f',
  ),
  'licenses/CC-BY-SA-4.0.txt': (
    20138,
    '28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5',
  ),
  'licenses/CC0-1.0.txt': (
    7048,
    'a2010f343487d3f7618affe54f789f5487602331c0a8d03f49e9a7c547cf0499',
  ),
  'licenses/CMUdict-BSD.txt': (
    1754,
    'bd4ce8e44170a5f9f481310ca85c51de3c4f851a65e679b40e603b143bd3542a',
  ),
  'licenses/Hunspell-ru_RU-Lebedev.txt': (
    1886,
    '262af2f6ad70a61e5ee1332ff44fa8ee50edca819cf33207d8ad6ba6a0c9be52',
  ),
  'licenses/RUAccent-MIT.txt': (
    1060,
    '5ccb796d1fa25aeec0cc7d3ada4915963cec3b7cacfa2cb39ce00c65761e7ad6',
  ),
  'licenses/Silero-Stress-MIT.txt': (
    1075,
    '2e63e9a38b6e8fc0c7bc37ce174caca1862870856c6daf5697cfb785e925520b',
  ),
  'models/bert.onnx': (7165, '68627e573b85382b287f2763e6c8fc80b57196242edf6e4edbb378e6071155a0'),
  'models/bert.onnx.data': (
    126876672,
    'bc20ebee4ee82f74f5cb987b483e903cbcf91eb38cb0c3cfacb8e8e48d515a15',
  ),
  'models/bert_vocab.txt': (
    460274,
    '3cf7f243ae58831a68c28d641eadfcc108d50b87effb867c4f8cec2be765555b',
  ),
  'models/decoder.onnx': (
    437012,
    '7392cebf18c7e5b9dfcc64b82607cb0dbe7a9bac3468c9174996e534cbb4564c',
  ),
  'models/decoder.onnx.data': (
    4224000,
    '867f5f770ec0f08c313cc85f2ecb3213a95313b7aff7835e8bd0acef8f7c19c2',
  ),
  'models/flow.onnx': (178479, '20f256426d3d81797bc7c91651739ee9d2814ad97beb33dca6f4ed96d293b113'),
  'models/flow.onnx.data': (
    34672640,
    '3acdc492c007ea58fe37018717288adb0aad5691e8834aa8af73bd6600a96c4c',
  ),
  'models/full_text.onnx': (
    540984,
    'e0648303d63940f207394556aac255f5129313441bb22b27029c6c343f00746d',
  ),
  'models/full_text.onnx.data': (
    8767424,
    '8c93a52c20cdf3ba2a4efb50dcd74f9316167b7544d5a71832d10e397281df11',
  ),
  'models/length_regulator.onnx': (
    6343,
    '02f3b08e9da0e6a604b665f10897a3b43636d1c926a24740a1a6f90339bdc579',
  ),
  'models/pause_predictor.onnx': (
    10745,
    'bac5d34356427f381745a3db2553f814eb3f60473714595afbbd8d5b581d54ee',
  ),
  'models/pause_predictor.onnx.data': (
    2631680,
    '5d05351e0c5b1d892433669db84876a77be9b6a1c2d94d0cc153ce10229cb79c',
  ),
  'models/question_rules.json': (
    1839,
    '8eee7ad64aea54a89a79e7d50c2280541297b6eddd4a96444c79bd56a7c2f9dc',
  ),
  'models/text_qf0.onnx': (
    416387,
    '3bc36da22691d21606792c245f665df05b5873e4adc207d7c4f94d1cdcdc6d06',
  ),
  'models/text_qf0.onnx.data': (
    21260544,
    '526ea59fe704a1a78e38ff2fc8a61631ac4752018b8a2ab0c872c56ea9ee0db3',
  ),
  'models/voice.json': (1158, '8d346e01f2b2d633a777d823eb6515b33a3cb18fb056236d9e5de3dc5c20cee2'),
  'text/ru/abbreviations.tsv': (
    2978,
    'ba7db902b727a29d599d8c836f669e69959966128fc9d665a6ebcccb105821df',
  ),
  'text/ru/e_to_eh.tsv': (
    11279,
    'dc51ac76b5a5ac186098bd4ddf5ae3eb7b667fa04395c2b5c219a1b3ec582afa',
  ),
  'text/ru/english.dict': (
    5377302,
    'dd8042bd9009fc6016767485094f45d5ef77c4c1094210e9fe6b0b1f733dfc90',
  ),
  'text/ru/government.tsv': (
    140577,
    'ebe7e6ce2cf826c7b149acf185c2627421b77cac44db48a716b5f811638be563',
  ),
  'text/ru/homographs.data': (
    38595856,
    'c016b0fbb19bed8af91aa29845ef38f6f9ebc76fbf9e0236c973f382c6184088',
  ),
  'text/ru/homographs.dict': (
    133647,
    'b674083e5090c7eb438c3fc652e05758dae8014c82d2d116aa2a9633b394796a',
  ),
  'text/ru/homographs.onnx': (
    53564,
    '2630bca188ce89f68ed8f00f5311d47012678f86425b667da10ca1bab2385480',
  ),
  'text/ru/homographs.tsv': (
    49827,
    '65f60340bb5abdb49f974289b861a0751e4b132b8bc4b265b139af738bf6fb64',
  ),
  'text/ru/homographs2.onnx': (
    10527951,
    '9d70a7d09ad2ba178ac0f79b890dc89d166bde52aa99f3c312c7ccdbb3337edd',
  ),
  'text/ru/homographs2_vocab.txt': (
    381806,
    '95ef80aed7bbe5059f06ac16bde783414895953ef8fe275df28ac380efa79cb3',
  ),
  'text/ru/homographs_priors.tsv': (
    77126,
    'e631c1888b24c5fdd9a1ea157e24a66fce379cfd757dd044e726736bd7123a31',
  ),
  'text/ru/homographs_variants.tsv': (
    100008,
    'c885c9e76319d2e0f8586090d0a655ccbcf01d4c17a56eff095e37bb5f4f8ae3',
  ),
  'text/ru/homographs_vocab.txt': (
    1080699,
    'a1b10cb48af9707651b105351defadb289dbc3b9aa0015d2d92a14a532c01208',
  ),
  'text/ru/hyphen.tsv': (1399, 'b4fc6f3950f3eb9d447993db8c641cf29e6bc0f2f6f67c25b12829f4121e369d'),
  'text/ru/morph.dict': (
    3473259,
    '20aa9dcf1d0d7fe0c6df78287933f0bdc577e50e01a021e43823e1bd79a04380',
  ),
  'text/ru/no_pause_words.txt': (
    1072,
    'cc3ecb61b44e7f7888eaec2d8ac211544c00309b1434d694b60f1eb334ad343f',
  ),
  'text/ru/nouns.tsv': (47494, 'a54833381b15c16ddd799283044e7c7e0f2d822411d8082f0d38100b0a4bd613'),
  'text/ru/readings.tsv': (
    40704,
    '96fff4baaea24821363c1c2200bc3e5763df988e4ba48b115e0d06df69445489',
  ),
  'text/ru/stress.dict': (
    17403349,
    '1d14b20dd8edcc0042021a2337c0a1ba4fdc09a9bac048f0251b01146cd889ee',
  ),
  'text/ru/stress.onnx': (
    803402,
    '4e393144e45626f6f1062a0784ef06f921b97321a8e7b87ac2a09a892286500a',
  ),
  'text/ru/stress_overrides.tsv': (
    1096,
    '966a4f66f4161c9c766eb66d41471d514e2e3c14315c7ab9c85541cf77618f25',
  ),
  'text/ru/stress_vocab.txt': (
    155,
    '960dc0de656774d4201c694a2af57441d088b577d6d0b47a7e3ebd3b4e169137',
  ),
  'text/ru/units.tsv': (4292, '94e6a5d6d18ea309c6991db86d8cba6a0464f0366c2dfc7421657eef0c87c721'),
  'text/ru/words.tsv': (11057, '6b9b86aa523b2cf3fdd1cf4f6f28327f24a7de5a2d84b387487e04935b4190d3'),
  'text/ru/yo.dict': (732419, '2d7af547e7d30393cb85fee248e75b350638d384bba34a4afdd4880bf430c52e'),
  'text/ru/yo_extra.tsv': (
    1322,
    'bd19ab9afeff770a79f33c53e4653705628d111f6a09d4a67ed2698f16aacccc',
  ),
};
