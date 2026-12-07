## This module provides scripts values:
## sptCommon, sptLatin, etc

import std/unicode
when defined(nimPreviewSlimSystem):
  import std/assertions

import ./scripts_data

export
  UnicodeScript,
  sptCommon,
  sptLatin,
  sptBopomofo,
  sptInherited,
  sptGreek,
  sptCoptic,
  sptCyrillic,
  sptArmenian,
  sptHebrew,
  sptArabic,
  sptSyriac,
  sptThaana,
  sptNko,
  sptSamaritan,
  sptMandaic,
  sptDevanagari,
  sptBengali,
  sptGurmukhi,
  sptGujarati,
  sptOriya,
  sptTamil,
  sptTelugu,
  sptKannada,
  sptMalayalam,
  sptSinhala,
  sptThai,
  sptLao,
  sptTibetan,
  sptMyanmar,
  sptGeorgian,
  sptHangul,
  sptEthiopic,
  sptCherokee,
  sptCanadianAboriginal,
  sptOgham,
  sptRunic,
  sptTagalog,
  sptHanunoo,
  sptBuhid,
  sptTagbanwa,
  sptKhmer,
  sptMongolian,
  sptLimbu,
  sptTaiLe,
  sptNewTaiLue,
  sptBuginese,
  sptTaiTham,
  sptBalinese,
  sptSundanese,
  sptBatak,
  sptLepcha,
  sptOlChiki,
  sptBraille,
  sptGlagolitic,
  sptTifinagh,
  sptHan,
  sptHiragana,
  sptKatakana,
  sptYi,
  sptLisu,
  sptVai,
  sptBamum,
  sptSylotiNagri,
  sptPhagsPa,
  sptSaurashtra,
  sptKayahLi,
  sptRejang,
  sptJavanese,
  sptCham,
  sptTaiViet,
  sptMeeteiMayek,
  sptLinearB,
  sptLycian,
  sptCarian,
  sptOldItalic,
  sptGothic,
  sptOldPermic,
  sptUgaritic,
  sptOldPersian,
  sptDeseret,
  sptShavian,
  sptOsmanya,
  sptOsage,
  sptElbasan,
  sptCaucasianAlbanian,
  sptLinearA,
  sptCypriot,
  sptImperialAramaic,
  sptPalmyrene,
  sptNabataean,
  sptHatran,
  sptPhoenician,
  sptLydian,
  sptMeroiticHieroglyphs,
  sptMeroiticCursive,
  sptKharoshthi,
  sptOldSouthArabian,
  sptOldNorthArabian,
  sptManichaean,
  sptAvestan,
  sptInscriptionalParthian,
  sptInscriptionalPahlavi,
  sptPsalterPahlavi,
  sptOldTurkic,
  sptOldHungarian,
  sptHanifiRohingya,
  sptOldSogdian,
  sptSogdian,
  sptBrahmi,
  sptKaithi,
  sptSoraSompeng,
  sptChakma,
  sptMahajani,
  sptSharada,
  sptKhojki,
  sptMultani,
  sptKhudawadi,
  sptGrantha,
  sptNewa,
  sptTirhuta,
  sptSiddham,
  sptModi,
  sptTakri,
  sptAhom,
  sptDogra,
  sptWarangCiti,
  sptZanabazarSquare,
  sptSoyombo,
  sptPauCinHau,
  sptBhaiksuki,
  sptMarchen,
  sptMasaramGondi,
  sptGunjalaGondi,
  sptMakasar,
  sptCuneiform,
  sptEgyptianHieroglyphs,
  sptAnatolianHieroglyphs,
  sptMro,
  sptBassaVah,
  sptPahawhHmong,
  sptMedefaidrin,
  sptMiao,
  sptTangut,
  sptNushu,
  sptDuployan,
  sptSignWriting,
  sptMendeKikakui,
  sptAdlam,
  sptElymaic,
  sptNandinagari,
  sptNyiakengPuachueHmong,
  sptWancho,
  sptYezidi,
  sptChorasmian,
  sptDivesAkuru,
  sptKhitanSmallScript,
  sptVithkuqi,
  sptOldUyghur,
  sptCyproMinoan,
  sptTangsa,
  sptToto,
  sptKawi,
  sptNagMundari,
  sptTodhri,
  sptGaray,
  sptTuluTigalari,
  sptSunuwar,
  sptGurungKhema,
  sptKiratRai,
  sptOlOnal,
  sptSidetic,
  sptTolongSiki,
  sptBeriaErfe,
  sptTaiYo

proc unicodeScript*(cp: Rune): UnicodeScript =
  ## Return script for a given code point
  doAssert cp.int <= 0x10FFFF
  let blockOffset = (typesIndices[cp.int div blockSize]).int * blockSize
  result = typesData[blockOffset + cp.int mod blockSize].UnicodeScript

proc `==`*(a, b: UnicodeScript): bool {.inline.} =
  a.int == b.int

proc scriptMap*(s: string): UnicodeScript {.raises: [ValueError].} =
  ## Map a Unicode script name, as in ``Scripts.txt``
  ## (ex: ``"Han"``, ``"Canadian_Aboriginal"``), to ``UnicodeScript``.
  ## Raise ``ValueError`` if there's no match
  case s
  of "Common":
    result = sptCommon
  of "Latin":
    result = sptLatin
  of "Bopomofo":
    result = sptBopomofo
  of "Inherited":
    result = sptInherited
  of "Greek":
    result = sptGreek
  of "Coptic":
    result = sptCoptic
  of "Cyrillic":
    result = sptCyrillic
  of "Armenian":
    result = sptArmenian
  of "Hebrew":
    result = sptHebrew
  of "Arabic":
    result = sptArabic
  of "Syriac":
    result = sptSyriac
  of "Thaana":
    result = sptThaana
  of "Nko":
    result = sptNko
  of "Samaritan":
    result = sptSamaritan
  of "Mandaic":
    result = sptMandaic
  of "Devanagari":
    result = sptDevanagari
  of "Bengali":
    result = sptBengali
  of "Gurmukhi":
    result = sptGurmukhi
  of "Gujarati":
    result = sptGujarati
  of "Oriya":
    result = sptOriya
  of "Tamil":
    result = sptTamil
  of "Telugu":
    result = sptTelugu
  of "Kannada":
    result = sptKannada
  of "Malayalam":
    result = sptMalayalam
  of "Sinhala":
    result = sptSinhala
  of "Thai":
    result = sptThai
  of "Lao":
    result = sptLao
  of "Tibetan":
    result = sptTibetan
  of "Myanmar":
    result = sptMyanmar
  of "Georgian":
    result = sptGeorgian
  of "Hangul":
    result = sptHangul
  of "Ethiopic":
    result = sptEthiopic
  of "Cherokee":
    result = sptCherokee
  of "Canadian_Aboriginal":
    result = sptCanadianAboriginal
  of "Ogham":
    result = sptOgham
  of "Runic":
    result = sptRunic
  of "Tagalog":
    result = sptTagalog
  of "Hanunoo":
    result = sptHanunoo
  of "Buhid":
    result = sptBuhid
  of "Tagbanwa":
    result = sptTagbanwa
  of "Khmer":
    result = sptKhmer
  of "Mongolian":
    result = sptMongolian
  of "Limbu":
    result = sptLimbu
  of "Tai_Le":
    result = sptTaiLe
  of "New_Tai_Lue":
    result = sptNewTaiLue
  of "Buginese":
    result = sptBuginese
  of "Tai_Tham":
    result = sptTaiTham
  of "Balinese":
    result = sptBalinese
  of "Sundanese":
    result = sptSundanese
  of "Batak":
    result = sptBatak
  of "Lepcha":
    result = sptLepcha
  of "Ol_Chiki":
    result = sptOlChiki
  of "Braille":
    result = sptBraille
  of "Glagolitic":
    result = sptGlagolitic
  of "Tifinagh":
    result = sptTifinagh
  of "Han":
    result = sptHan
  of "Hiragana":
    result = sptHiragana
  of "Katakana":
    result = sptKatakana
  of "Yi":
    result = sptYi
  of "Lisu":
    result = sptLisu
  of "Vai":
    result = sptVai
  of "Bamum":
    result = sptBamum
  of "Syloti_Nagri":
    result = sptSylotiNagri
  of "Phags_Pa":
    result = sptPhagsPa
  of "Saurashtra":
    result = sptSaurashtra
  of "Kayah_Li":
    result = sptKayahLi
  of "Rejang":
    result = sptRejang
  of "Javanese":
    result = sptJavanese
  of "Cham":
    result = sptCham
  of "Tai_Viet":
    result = sptTaiViet
  of "Meetei_Mayek":
    result = sptMeeteiMayek
  of "Linear_B":
    result = sptLinearB
  of "Lycian":
    result = sptLycian
  of "Carian":
    result = sptCarian
  of "Old_Italic":
    result = sptOldItalic
  of "Gothic":
    result = sptGothic
  of "Old_Permic":
    result = sptOldPermic
  of "Ugaritic":
    result = sptUgaritic
  of "Old_Persian":
    result = sptOldPersian
  of "Deseret":
    result = sptDeseret
  of "Shavian":
    result = sptShavian
  of "Osmanya":
    result = sptOsmanya
  of "Osage":
    result = sptOsage
  of "Elbasan":
    result = sptElbasan
  of "Caucasian_Albanian":
    result = sptCaucasianAlbanian
  of "Linear_A":
    result = sptLinearA
  of "Cypriot":
    result = sptCypriot
  of "Imperial_Aramaic":
    result = sptImperialAramaic
  of "Palmyrene":
    result = sptPalmyrene
  of "Nabataean":
    result = sptNabataean
  of "Hatran":
    result = sptHatran
  of "Phoenician":
    result = sptPhoenician
  of "Lydian":
    result = sptLydian
  of "Meroitic_Hieroglyphs":
    result = sptMeroiticHieroglyphs
  of "Meroitic_Cursive":
    result = sptMeroiticCursive
  of "Kharoshthi":
    result = sptKharoshthi
  of "Old_South_Arabian":
    result = sptOldSouthArabian
  of "Old_North_Arabian":
    result = sptOldNorthArabian
  of "Manichaean":
    result = sptManichaean
  of "Avestan":
    result = sptAvestan
  of "Inscriptional_Parthian":
    result = sptInscriptionalParthian
  of "Inscriptional_Pahlavi":
    result = sptInscriptionalPahlavi
  of "Psalter_Pahlavi":
    result = sptPsalterPahlavi
  of "Old_Turkic":
    result = sptOldTurkic
  of "Old_Hungarian":
    result = sptOldHungarian
  of "Hanifi_Rohingya":
    result = sptHanifiRohingya
  of "Old_Sogdian":
    result = sptOldSogdian
  of "Sogdian":
    result = sptSogdian
  of "Brahmi":
    result = sptBrahmi
  of "Kaithi":
    result = sptKaithi
  of "Sora_Sompeng":
    result = sptSoraSompeng
  of "Chakma":
    result = sptChakma
  of "Mahajani":
    result = sptMahajani
  of "Sharada":
    result = sptSharada
  of "Khojki":
    result = sptKhojki
  of "Multani":
    result = sptMultani
  of "Khudawadi":
    result = sptKhudawadi
  of "Grantha":
    result = sptGrantha
  of "Newa":
    result = sptNewa
  of "Tirhuta":
    result = sptTirhuta
  of "Siddham":
    result = sptSiddham
  of "Modi":
    result = sptModi
  of "Takri":
    result = sptTakri
  of "Ahom":
    result = sptAhom
  of "Dogra":
    result = sptDogra
  of "Warang_Citi":
    result = sptWarangCiti
  of "Zanabazar_Square":
    result = sptZanabazarSquare
  of "Soyombo":
    result = sptSoyombo
  of "Pau_Cin_Hau":
    result = sptPauCinHau
  of "Bhaiksuki":
    result = sptBhaiksuki
  of "Marchen":
    result = sptMarchen
  of "Masaram_Gondi":
    result = sptMasaramGondi
  of "Gunjala_Gondi":
    result = sptGunjalaGondi
  of "Makasar":
    result = sptMakasar
  of "Cuneiform":
    result = sptCuneiform
  of "Egyptian_Hieroglyphs":
    result = sptEgyptianHieroglyphs
  of "Anatolian_Hieroglyphs":
    result = sptAnatolianHieroglyphs
  of "Mro":
    result = sptMro
  of "Bassa_Vah":
    result = sptBassaVah
  of "Pahawh_Hmong":
    result = sptPahawhHmong
  of "Medefaidrin":
    result = sptMedefaidrin
  of "Miao":
    result = sptMiao
  of "Tangut":
    result = sptTangut
  of "Nushu":
    result = sptNushu
  of "Duployan":
    result = sptDuployan
  of "SignWriting":
    result = sptSignWriting
  of "Mende_Kikakui":
    result = sptMendeKikakui
  of "Adlam":
    result = sptAdlam
  of "Elymaic":
    result = sptElymaic
  of "Nandinagari":
    result = sptNandinagari
  of "Nyiakeng_Puachue_Hmong":
    result = sptNyiakengPuachueHmong
  of "Wancho":
    result = sptWancho
  of "Yezidi":
    result = sptYezidi
  of "Chorasmian":
    result = sptChorasmian
  of "Dives_Akuru":
    result = sptDivesAkuru
  of "Khitan_Small_Script":
    result = sptKhitanSmallScript
  of "Vithkuqi":
    result = sptVithkuqi
  of "Old_Uyghur":
    result = sptOldUyghur
  of "Cypro_Minoan":
    result = sptCyproMinoan
  of "Tangsa":
    result = sptTangsa
  of "Toto":
    result = sptToto
  of "Kawi":
    result = sptKawi
  of "Nag_Mundari":
    result = sptNagMundari
  of "Todhri":
    result = sptTodhri
  of "Garay":
    result = sptGaray
  of "Tulu_Tigalari":
    result = sptTuluTigalari
  of "Sunuwar":
    result = sptSunuwar
  of "Gurung_Khema":
    result = sptGurungKhema
  of "Kirat_Rai":
    result = sptKiratRai
  of "Ol_Onal":
    result = sptOlOnal
  of "Sidetic":
    result = sptSidetic
  of "Tolong_Siki":
    result = sptTolongSiki
  of "Beria_Erfe":
    result = sptBeriaErfe
  of "Tai_Yo":
    result = sptTaiYo
  else:
    raise newException(ValueError, "Bad script")
