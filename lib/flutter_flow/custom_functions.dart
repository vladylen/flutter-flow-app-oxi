import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/auth/custom_auth/auth_util.dart';

String listToString(List<dynamic>? data) {
  // 1. Перевірка на null
  if (data == null) {
    return "[]";
  }

  // 2. Спроба кодування
  try {
    return jsonEncode(data);
  } catch (e) {
    // 3. АВАРІЙНИЙ ВИХІД: Якщо jsonEncode впаде, ми все одно маємо щось повернути!
    return "[]";
  }
}

String? validateSensorData(String? rawValue) {
  if (rawValue == null || rawValue.isEmpty) {
    return "--";
  }

  // 2. Спробуємо перетворити рядок у число
  double? value = double.tryParse(rawValue);

  if (value == null) {
    return "--"; // Якщо прийшло не число
  }

  // 3. ГОЛОВНА ПЕРЕВІРКА: Якщо більше 1000
  if (value > 1000) {
    // Тут можна повернути текст помилки або просто риски
    return "!!";
    // Або поверніть '!', якщо хочете економити місце
  }

  // 4. Якщо все ок, повертаємо значення.
  // Можна заодно округлити до 1 знаку після коми, щоб було красиво.
  return value.toStringAsFixed(0); // Наприклад "45.0"
}

String generateDashboardState(
  String deviceId,
  String deviceName,
) {
// 1. Створюємо структуру, точно таку ж, як у вашому посиланні
  // Ми підставляємо сюди змінні deviceId та deviceName
  List<Map<String, dynamic>> stateObject = [
    {
      "id": "customer_page",
      "params": {
        "targetEntityParamName": "selected_device",
        "selected_device": {
          "entityId": {"id": deviceId, "entityType": "DEVICE"},
          "entityName": deviceName
        },
        "stateId": "device_charts" // <-- ЗМІНА ТУТ (було 'current_data')
      }
    },
    {
      "id": "device_page",
      "params": {
        "targetEntityParamName": "selected_device",
        "selected_device": {
          "entityId": {"id": deviceId, "entityType": "DEVICE"},
          "entityName": deviceName
        },
        "stateId": "device_charts" // <-- І ТУТ
      }
    }
  ];

  String jsonString = jsonEncode(stateObject);
  // Кодуємо в Base64 для URL
  return base64Encode(utf8.encode(jsonString));
}

int stringToInt(String? value) {
  if (value == null || value.isEmpty) {
    return 0;
  }

  // Спробуємо перетворити прямий int (наприклад "75")
  // Якщо не вийде (наприклад прийде "75.5" або "error"), повернемо 0
  // Якщо вам треба округлювати дробові числа (75.5 -> 76), використовуйте цей варіант:
  // return double.tryParse(value)?.round() ?? 0;

  return int.tryParse(value) ?? 0;
}

String intToString(int? value) {
// Якщо число пусте (null), повертаємо "0" або пустий рядок ""
  if (value == null) {
    return "0";
  }

  return value.toString();
}

String getModeName(
  String? eMode,
  String langCode,
) {
  // 1. Захист від пустих даних (Loading...)
  if (eMode == null || eMode.isEmpty) {
    if (langCode == 'uk') return "Завантаження...";
    if (langCode == 'de') return "Laden...";
    if (langCode == 'ro') return "Se încarcă...";
    if (langCode == 'cs') return "Načítání...";
    if (langCode == 'pl') return "Ładowanie...";
    if (langCode == 'tr') return "Yükleniyor...";
    if (langCode == 'sr') return "Учитавање...";
    return "Loading...";
  }

  // 2. Логіка перекладу по мовах

  // --- 1. UKRAINE (UK) ---
  if (langCode == 'uk') {
    switch (eMode) {
      case '1':
        return "СТОП";
      case '2':
        return "Очікування";
      case '3':
        return "Розпал";
      case '4':
        return "Гасіння";
      case '5':
        return "Стабілізація";
      case '6':
        return "Макс. потужність";
      case '7':
        return "Модуляція";
      case '8':
        return "Мін. потужність";
      case '9':
        return "Продувка";
      case '10':
        return "Антизамерзання";
      case '11':
        return "Дезінфекція";
      case '12':
        return "Двері відчинено";
      default:
        return "Код: $eMode";
    }
  }

  // --- 2. POLISH (PL) ---
  if (langCode == 'pl') {
    switch (eMode) {
      case '1':
        return "Stop";
      case '2':
        return "Czuwanie";
      case '3':
        return "Rozpalanie";
      case '4':
        return "Wygaszanie";
      case '5':
        return "Stabilizacja";
      case '6':
        return "Moc max";
      case '7':
        return "Modulacja";
      case '8':
        return "Moc min";
      case '9':
        return "Przedmuch";
      case '10':
        return "Antyzamarzanie";
      case '11':
        return "Dezynfekcja";
      case '12':
        return "Drzwi otwarte";
      default:
        return "Kod: $eMode";
    }
  }

  // --- 3. GERMAN (DE) ---
  if (langCode == 'de') {
    switch (eMode) {
      case '1':
        return "Stopp";
      case '2':
        return "Bereitschaft";
      case '3':
        return "Zündung";
      case '4':
        return "Ausbrand";
      case '5':
        return "Stabilisierung";
      case '6':
        return "Max. Leistung";
      case '7':
        return "Modulation";
      case '8':
        return "Min. Leistung";
      case '9':
        return "Spülen";
      case '10':
        return "Frostschutz";
      case '11':
        return "Desinfektion";
      case '12':
        return "Tür offen";
      default:
        return "Code: $eMode";
    }
  }

  // --- 4. ROMANIAN (RO) ---
  if (langCode == 'ro') {
    switch (eMode) {
      case '1':
        return "Stop";
      case '2':
        return "Așteptare";
      case '3':
        return "Aprindere";
      case '4':
        return "Stingere";
      case '5':
        return "Stabilizare";
      case '6':
        return "Putere Max.";
      case '7':
        return "Modulare";
      case '8':
        return "Putere Min.";
      case '9':
        return "Purjare";
      case '10':
        return "Anti-îngheț";
      case '11':
        return "Dezinfectare";
      case '12':
        return "Ușă deschisă";
      default:
        return "Cod: $eMode";
    }
  }

  // --- 5. CZECH (CS) ---
  if (langCode == 'cs') {
    switch (eMode) {
      case '1':
        return "Stop";
      case '2':
        return "Čekání";
      case '3':
        return "Zapálení";
      case '4':
        return "Vyhasínání";
      case '5':
        return "Stabilizace";
      case '6':
        return "Max. výkon";
      case '7':
        return "Modulace";
      case '8':
        return "Min. výkon";
      case '9':
        return "Profuk";
      case '10':
        return "Ochrana mrazu";
      case '11':
        return "Dezinfekce";
      case '12':
        return "Dveře otevřeny";
      default:
        return "Kód: $eMode";
    }
  }

  // --- 6. HUNGARIAN (HU) ---
  if (langCode == 'hu') {
    switch (eMode) {
      case '1':
        return "Stop";
      case '2':
        return "Várakozás";
      case '3':
        return "Begyújtás";
      case '4':
        return "Kioltás";
      case '5':
        return "Stabilizálás";
      case '6':
        return "Max. telj.";
      case '7':
        return "Moduláció";
      case '8':
        return "Min. telj.";
      case '9':
        return "Átszellőztetés";
      case '10':
        return "Fagyvédelem";
      case '11':
        return "Fertőtlenítés";
      case '12':
        return "Ajtó nyitva";
      default:
        return "Kód: $eMode";
    }
  }

  // --- 7. DUTCH (NL) ---
  if (langCode == 'nl') {
    switch (eMode) {
      case '1':
        return "Stop";
      case '2':
        return "Wachten";
      case '3':
        return "Ontsteking";
      case '4':
        return "Uitdoven";
      case '5':
        return "Stabilisatie";
      case '6':
        return "Max. vermogen";
      case '7':
        return "Modulatie";
      case '8':
        return "Min. vermogen";
      case '9':
        return "Spoelen";
      case '10':
        return "Vorstbeveiliging";
      case '11':
        return "Desinfectie";
      case '12':
        return "Deur open";
      default:
        return "Code: $eMode";
    }
  }

  // --- 8. GREEK (EL) ---
  if (langCode == 'el') {
    switch (eMode) {
      case '1':
        return "Διακοπή";
      case '2':
        return "Αναμονή";
      case '3':
        return "Ανάφλεξη";
      case '4':
        return "Σβήσιμο";
      case '5':
        return "Σταθεροποίηση";
      case '6':
        return "Μέγ. ισχύς";
      case '7':
        return "Διαμόρφωση";
      case '8':
        return "Ελάχ. ισχύς";
      case '9':
        return "Εκκαθάριση";
      case '10':
        return "Αντιπαγωτική";
      case '11':
        return "Απολύμανση";
      case '12':
        return "Πόρτα ανοιχτή";
      default:
        return "Κωδικός: $eMode";
    }
  }

  // --- 9. LITHUANIAN (LT) ---
  if (langCode == 'lt') {
    switch (eMode) {
      case '1':
        return "Stop";
      case '2':
        return "Laukimas";
      case '3':
        return "Uždegimas";
      case '4':
        return "Gesinimas";
      case '5':
        return "Stabilizacija";
      case '6':
        return "Maks. galia";
      case '7':
        return "Moduliacija";
      case '8':
        return "Min. galia";
      case '9':
        return "Prapūtimas";
      case '10':
        return "Nuo užšalimo";
      case '11':
        return "Dezinfekcija";
      case '12':
        return "Durys atidarytos";
      default:
        return "Kodas: $eMode";
    }
  }

  // --- 10. LATVIAN (LV) ---
  if (langCode == 'lv') {
    switch (eMode) {
      case '1':
        return "Stop";
      case '2':
        return "Gaidīšana";
      case '3':
        return "Aizdedze";
      case '4':
        return "Dzēšana";
      case '5':
        return "Stabilizācija";
      case '6':
        return "Maks. jauda";
      case '7':
        return "Modulācija";
      case '8':
        return "Min. jauda";
      case '9':
        return "Izpūšana";
      case '10':
        return "Pretsasalšana";
      case '11':
        return "Dezinfekcija";
      case '12':
        return "Durvis atvērtas";
      default:
        return "Kods: $eMode";
    }
  }

  // --- 11. ESTONIAN (ET) ---
  if (langCode == 'et') {
    switch (eMode) {
      case '1':
        return "Stopp";
      case '2':
        return "Ootel";
      case '3':
        return "Süütamine";
      case '4':
        return "Kustutamine";
      case '5':
        return "Stabiliseerimine";
      case '6':
        return "Max võimsus";
      case '7':
        return "Modulatsioon";
      case '8':
        return "Min võimsus";
      case '9':
        return "Läbipuhumine";
      case '10':
        return "Külmumiskaitse";
      case '11':
        return "Desinfitseerimine";
      case '12':
        return "Uks avatud";
      default:
        return "Kood: $eMode";
    }
  }

  // --- 12. SPANISH (ES) ---
  if (langCode == 'es') {
    switch (eMode) {
      case '1':
        return "Parada";
      case '2':
        return "Espera";
      case '3':
        return "Encendido";
      case '4':
        return "Extinción";
      case '5':
        return "Estabilización";
      case '6':
        return "Pot. Máx";
      case '7':
        return "Modulación";
      case '8':
        return "Pot. Mín";
      case '9':
        return "Purga";
      case '10':
        return "Antihielo";
      case '11':
        return "Desinfección";
      case '12':
        return "Puerta abierta";
      default:
        return "Cód: $eMode";
    }
  }

  // --- 13. PORTUGUESE (PT) ---
  if (langCode == 'pt') {
    switch (eMode) {
      case '1':
        return "Parar";
      case '2':
        return "Espera";
      case '3':
        return "Ignição";
      case '4':
        return "Extinção";
      case '5':
        return "Estabilização";
      case '6':
        return "Pot. Máx";
      case '7':
        return "Modulação";
      case '8':
        return "Pot. Mín";
      case '9':
        return "Purga";
      case '10':
        return "Anticongelamento";
      case '11':
        return "Desinfecção";
      case '12':
        return "Porta aberta";
      default:
        return "Cód: $eMode";
    }
  }

  // --- 14. DANISH (DA) ---
  if (langCode == 'da') {
    switch (eMode) {
      case '1':
        return "Stop";
      case '2':
        return "Venter";
      case '3':
        return "Tænding";
      case '4':
        return "Udbrænding";
      case '5':
        return "Stabilisering";
      case '6':
        return "Maks. effekt";
      case '7':
        return "Modulation";
      case '8':
        return "Min. effekt";
      case '9':
        return "Udluftning";
      case '10':
        return "Frostsikring";
      case '11':
        return "Desinfektion";
      case '12':
        return "Dør åben";
      default:
        return "Kode: $eMode";
    }
  }

  // --- 15. FINNISH (FI) ---
  if (langCode == 'fi') {
    switch (eMode) {
      case '1':
        return "Seis";
      case '2':
        return "Odotus";
      case '3':
        return "Sytytys";
      case '4':
        return "Sammutus";
      case '5':
        return "Stabilointi";
      case '6':
        return "Maks. teho";
      case '7':
        return "Modulaatio";
      case '8':
        return "Min. teho";
      case '9':
        return "Puhallus";
      case '10':
        return "Jäätymissuoja";
      case '11':
        return "Desinfiointi";
      case '12':
        return "Luukku auki";
      default:
        return "Koodi: $eMode";
    }
  }

  // --- 16. SWEDISH (SV) ---
  if (langCode == 'sv') {
    switch (eMode) {
      case '1':
        return "Stopp";
      case '2':
        return "Väntar";
      case '3':
        return "Tändning";
      case '4':
        return "Utbränning";
      case '5':
        return "Stabilisering";
      case '6':
        return "Max effekt";
      case '7':
        return "Modulering";
      case '8':
        return "Min effekt";
      case '9':
        return "Renblåsning";
      case '10':
        return "Frostskydd";
      case '11':
        return "Desinfektion";
      case '12':
        return "Dörr öppen";
      default:
        return "Kod: $eMode";
    }
  }

  // --- 17. SLOVAK (SK) ---
  if (langCode == 'sk') {
    switch (eMode) {
      case '1':
        return "Stop";
      case '2':
        return "Čakanie";
      case '3':
        return "Zapaľovanie";
      case '4':
        return "Vyhasínanie";
      case '5':
        return "Stabilizácia";
      case '6':
        return "Max. výkon";
      case '7':
        return "Modulácia";
      case '8':
        return "Min. výkon";
      case '9':
        return "Prefúknutie";
      case '10':
        return "Proti mrazu";
      case '11':
        return "Dezinfekcia";
      case '12':
        return "Dvere otvorené";
      default:
        return "Kód: $eMode";
    }
  }

  // --- 18. ITALIAN (IT) ---
  if (langCode == 'it') {
    switch (eMode) {
      case '1':
        return "Stop";
      case '2':
        return "Attesa";
      case '3':
        return "Accensione";
      case '4':
        return "Spegnimento";
      case '5':
        return "Stabilizzazione";
      case '6':
        return "Pot. Max";
      case '7':
        return "Modulazione";
      case '8':
        return "Pot. Min";
      case '9':
        return "Pulizia";
      case '10':
        return "Antigelo";
      case '11':
        return "Disinfezione";
      case '12':
        return "Porta aperta";
      default:
        return "Codice: $eMode";
    }
  }

  // --- 19. FRENCH (FR) ---
  if (langCode == 'fr') {
    switch (eMode) {
      case '1':
        return "Arrêt";
      case '2':
        return "Attente";
      case '3':
        return "Allumage";
      case '4':
        return "Extinction";
      case '5':
        return "Stabilisation";
      case '6':
        return "Puiss. Max";
      case '7':
        return "Modulation";
      case '8':
        return "Puiss. Min";
      case '9':
        return "Purge";
      case '10':
        return "Hors-gel";
      case '11':
        return "Désinfection";
      case '12':
        return "Porte ouverte";
      default:
        return "Code: $eMode";
    }
  }

  // --- 20. BULGARIAN (BG) ---
  if (langCode == 'bg') {
    switch (eMode) {
      case '1':
        return "Стоп";
      case '2':
        return "Изчакване";
      case '3':
        return "Запалване";
      case '4':
        return "Гасене";
      case '5':
        return "Стабилизация";
      case '6':
        return "Макс. мощност";
      case '7':
        return "Модулация";
      case '8':
        return "Мин. мощност";
      case '9':
        return "Продухване";
      case '10':
        return "Антизамръзване";
      case '11':
        return "Дезинфекция";
      case '12':
        return "Отворена врата";
      default:
        return "Код: $eMode";
    }
  }

  // --- 21. SLOVENIAN (SL) ---
  if (langCode == 'sl') {
    switch (eMode) {
      case '1':
        return "Stop";
      case '2':
        return "Čakanje";
      case '3':
        return "Vžig";
      case '4':
        return "Ugašanje";
      case '5':
        return "Stabilizacija";
      case '6':
        return "Maks. moč";
      case '7':
        return "Modulacija";
      case '8':
        return "Min. moč";
      case '9':
        return "Prepihovanje";
      case '10':
        return "Proti zmrz.";
      case '11':
        return "Dezinfekcija";
      case '12':
        return "Vrata odprta";
      default:
        return "Koda: $eMode";
    }
  }

  // --- 22. CATALAN (CA) ---
  if (langCode == 'ca') {
    switch (eMode) {
      case '1':
        return "Aturat";
      case '2':
        return "Espera";
      case '3':
        return "Encesa";
      case '4':
        return "Extinció";
      case '5':
        return "Estabilització";
      case '6':
        return "Pot. Màx";
      case '7':
        return "Modulació";
      case '8':
        return "Pot. Mín";
      case '9':
        return "Purga";
      case '10':
        return "Antiglaçades";
      case '11':
        return "Desinfecció";
      case '12':
        return "Porta oberta";
      default:
        return "Codi: $eMode";
    }
  }

  // --- 23. ICELANDIC (IS) ---
  if (langCode == 'is') {
    switch (eMode) {
      case '1':
        return "Stopp";
      case '2':
        return "Bíður";
      case '3':
        return "Kveiking";
      case '4':
        return "Slökkvun";
      case '5':
        return "Jöfnun";
      case '6':
        return "Hámarksafl";
      case '7':
        return "Mótun";
      case '8':
        return "Lágmarksafl";
      case '9':
        return "Blástur";
      case '10':
        return "Frostvörn";
      case '11':
        return "Sótthreinsun";
      case '12':
        return "Hurð opin";
      default:
        return "Kóði: $eMode";
    }
  }

  // --- 24. NORWEGIAN (NO) ---
  if (langCode == 'no') {
    switch (eMode) {
      case '1':
        return "Stopp";
      case '2':
        return "Venter";
      case '3':
        return "Tenning";
      case '4':
        return "Utbrenning";
      case '5':
        return "Stabilisering";
      case '6':
        return "Maks. effekt";
      case '7':
        return "Modulering";
      case '8':
        return "Min. effekt";
      case '9':
        return "Renblåsing";
      case '10':
        return "Frostsikring";
      case '11':
        return "Desinfeksjon";
      case '12':
        return "Dør åben";
      default:
        return "Kode: $eMode";
    }
  }

  // --- 25. SERBIAN (SR - Cyrillic) ---
  if (langCode == 'sr') {
    switch (eMode) {
      case '1':
        return "Стоп";
      case '2':
        return "Чекање";
      case '3':
        return "Потпала";
      case '4':
        return "Гашење";
      case '5':
        return "Стабилизација";
      case '6':
        return "Макс. снага";
      case '7':
        return "Модулација";
      case '8':
        return "Мин. снага";
      case '9':
        return "Продувавање";
      case '10':
        return "Пр. смрзавања";
      case '11':
        return "Дезинфекција";
      case '12':
        return "Врата отворена";
      default:
        return "Код: $eMode";
    }
  }

  // --- 26. TURKISH (TR) ---
  if (langCode == 'tr') {
    switch (eMode) {
      case '1':
        return "Dur";
      case '2':
        return "Bekleme";
      case '3':
        return "Ateşleme";
      case '4':
        return "Söndürme";
      case '5':
        return "Stabilizasyon";
      case '6':
        return "Maks. Güç";
      case '7':
        return "Modülasyon";
      case '8':
        return "Min. Güç";
      case '9':
        return "Süpürme";
      case '10':
        return "Donma Koruma";
      case '11':
        return "Dezenfeksiyon";
      case '12':
        return "Kapı Açık";
      default:
        return "Kod: $eMode";
    }
  }

  // --- 27. ENGLISH (Default) ---
  switch (eMode) {
    case '1':
      return "Stop";
    case '2':
      return "Standby";
    case '3':
      return "Ignition";
    case '4':
      return "Extinguishing";
    case '5':
      return "Stabilization";
    case '6':
      return "Max Power";
    case '7':
      return "Modulation";
    case '8':
      return "Min Power";
    case '9':
      return "Purge";
    case '10':
      return "Freeze Protection";
    case '11':
      return "Disinfection";
    case '12':
      return "Door Open";
    default:
      return "Mode: $eMode";
  }
}

String getAlarmName(
  String? eAlarm,
  String langCode,
) {
  // 0. Захист від null
  if (eAlarm == null || eAlarm.isEmpty || eAlarm == '0') {
    return "";
  }

  // 1. UKRAINIAN (uk)
  if (langCode == 'uk') {
    switch (eAlarm) {
      case '1':
        return "Немає палива";
      case '2':
        return "Перегрів котла";
      case '3':
        return "Перегрів живильника";
      case '4':
        return "Помилка датчика T1";
      case '5':
        return "Помилка ГВП";
      case '6':
        return "Збій контролера";
      case '7':
        return "Помилка електромережі";
      case '8':
        return "Помилка датчика T2";
      case '9':
        return "Помилка датчика T3";
      case '10':
        return "Помилка датчика живильника";
      case '14':
        return "Помилка димососа";
      case '15':
        return "Вимкнення (Shutdown)";
      case '16':
        return "Перегрів котла (STB)";
      case '17':
        return "Перегрів газів";
      default:
        return "Код помилки: $eAlarm";
    }
  }

  // 2. POLISH (pl)
  if (langCode == 'pl') {
    switch (eAlarm) {
      case '1':
        return "Brak paliwa";
      case '2':
        return "Przegrzanie kotła";
      case '3':
        return "Przegrzanie podajnika";
      case '4':
        return "Błąd czujnika T1";
      case '5':
        return "Błąd CWU";
      case '6':
        return "Awaria sterownika";
      case '7':
        return "Błąd zasilania";
      case '8':
        return "Błąd czujnika T2";
      case '9':
        return "Błąd czujnika T3";
      case '10':
        return "Błąd czujnika stokera";
      case '14':
        return "Błąd went. wyciągowego";
      case '15':
        return "Wyłączenie";
      case '16':
        return "Przegrzanie kotła (STB)";
      case '17':
        return "Przegrzanie spalin";
      default:
        return "Kod błędu: $eAlarm";
    }
  }

  // 3. GERMAN (de)
  if (langCode == 'de') {
    switch (eAlarm) {
      case '1':
        return "Kein Brennstoff";
      case '2':
        return "Kesselüberhitzung";
      case '3':
        return "Fördererüberhitzung";
      case '4':
        return "Fühlerfehler T1";
      case '5':
        return "Warmwasserfehler";
      case '6':
        return "Reglerstörung";
      case '7':
        return "Netzfehler";
      case '8':
        return "Fühlerfehler T2";
      case '9':
        return "Fühlerfehler T3";
      case '10':
        return "Stoker-Fühlerfehler";
      case '14':
        return "Gebläsefehler";
      case '15':
        return "Abschaltung";
      case '16':
        return "Kesselüberhitzung (STB)";
      case '17':
        return "Gasüberhitzung";
      default:
        return "Fehlercode: $eAlarm";
    }
  }

  // 4. ROMANIAN (ro)
  if (langCode == 'ro') {
    switch (eAlarm) {
      case '1':
        return "Lipsă combustibil";
      case '2':
        return "Supraîncălzire cazan";
      case '3':
        return "Supraîncălzire alimentator";
      case '4':
        return "Eroare senzor T1";
      case '5':
        return "Eroare ACM";
      case '6':
        return "Defecțiune controler";
      case '7':
        return "Eroare rețea electrică";
      case '8':
        return "Eroare senzor T2";
      case '9':
        return "Eroare senzor T3";
      case '10':
        return "Eroare senzor stoker";
      case '14':
        return "Eroare exhaustor";
      case '15':
        return "Oprire forțată";
      case '16':
        return "Supraîncălzire cazan (STB)";
      case '17':
        return "Supraîncălzire gaze";
      default:
        return "Cod eroare: $eAlarm";
    }
  }

  // 5. CZECH (cs)
  if (langCode == 'cs') {
    switch (eAlarm) {
      case '1':
        return "Žádné palivo";
      case '2':
        return "Přehřátí kotle";
      case '3':
        return "Přehřátí podavače";
      case '4':
        return "Chyba čidla T1";
      case '5':
        return "Chyba TUV";
      case '6':
        return "Porucha regulátoru";
      case '7':
        return "Chyba napájení";
      case '8':
        return "Chyba čidla T2";
      case '9':
        return "Chyba čidla T3";
      case '10':
        return "Chyba čidla stokeru";
      case '14':
        return "Chyba odtahu";
      case '15':
        return "Vypnutí";
      case '16':
        return "Přehřátí kotle (STB)";
      case '17':
        return "Přehřátí plynů";
      default:
        return "Kód chyby: $eAlarm";
    }
  }

  // 6. HUNGARIAN (hu)
  if (langCode == 'hu') {
    switch (eAlarm) {
      case '1':
        return "Nincs üzemanyag";
      case '2':
        return "Kazán túlmelegedés";
      case '3':
        return "Adagoló túlmelegedés";
      case '4':
        return "T1 érzékelő hiba";
      case '5':
        return "HMV hiba";
      case '6':
        return "Vezérlő hiba";
      case '7':
        return "Hálózati hiba";
      case '8':
        return "T2 érzékelő hiba";
      case '9':
        return "T3 érzékelő hiba";
      case '10':
        return "Stoker érzékelő hiba";
      case '14':
        return "Füstelszívó hiba";
      case '15':
        return "Leállás";
      case '16':
        return "Kazán túlmelegedés (STB)";
      case '17':
        return "Füstgáz túlmelegedés";
      default:
        return "Hibakód: $eAlarm";
    }
  }

  // 7. DUTCH (nl)
  if (langCode == 'nl') {
    switch (eAlarm) {
      case '1':
        return "Geen brandstof";
      case '2':
        return "Ketel oververhit";
      case '3':
        return "Toevoer oververhit";
      case '4':
        return "Sensorfout T1";
      case '5':
        return "Fout SWW";
      case '6':
        return "Storing regelaar";
      case '7':
        return "Netwerkfout";
      case '8':
        return "Sensorfout T2";
      case '9':
        return "Sensorfout T3";
      case '10':
        return "Sensorfout stoker";
      case '14':
        return "Fout rookgasvent.";
      case '15':
        return "Uitschakeling";
      case '16':
        return "Ketel oververhit (STB)";
      case '17':
        return "Rookgas oververhit";
      default:
        return "Foutcode: $eAlarm";
    }
  }

  // 8. GREEK (el)
  if (langCode == 'el') {
    switch (eAlarm) {
      case '1':
        return "Έλλειψη καυσίμου";
      case '2':
        return "Υπερθέρμανση λέβητα";
      case '3':
        return "Υπερθέρμανση τροφοδότη";
      case '4':
        return "Σφάλμα αισθητήρα T1";
      case '5':
        return "Σφάλμα ZNX";
      case '6':
        return "Βλάβη ελεγκτή";
      case '7':
        return "Σφάλμα δικτύου";
      case '8':
        return "Σφάλμα αισθητήρα T2";
      case '9':
        return "Σφάλμα αισθητήρα T3";
      case '10':
        return "Σφάλμα αισθητήρα stoker";
      case '14':
        return "Σφάλμα εξαεριστήρα";
      case '15':
        return "Τερματισμός";
      case '16':
        return "Υπερθέρμανση λέβητα (STB)";
      case '17':
        return "Υπερθέρμανση καυσαερίων";
      default:
        return "Κωδικός: $eAlarm";
    }
  }

  // 9. LITHUANIAN (lt)
  if (langCode == 'lt') {
    switch (eAlarm) {
      case '1':
        return "Nėra kuro";
      case '2':
        return "Katilo perkaitimas";
      case '3':
        return "Tiektuvo perkaitimas";
      case '4':
        return "Jutiklio T1 klaida";
      case '5':
        return "K.V. klaida";
      case '6':
        return "Valdiklio gedimas";
      case '7':
        return "Maitinimo klaida";
      case '8':
        return "Jutiklio T2 klaida";
      case '9':
        return "Jutiklio T3 klaida";
      case '10':
        return "Stokerio jutiklio klaida";
      case '14':
        return "Dūmsiurbės klaida";
      case '15':
        return "Išjungimas";
      case '16':
        return "Katilo perkaitimas (STB)";
      case '17':
        return "Dujų perkaitimas";
      default:
        return "Klaidos kodas: $eAlarm";
    }
  }

  // 10. LATVIAN (lv)
  if (langCode == 'lv') {
    switch (eAlarm) {
      case '1':
        return "Nav kurināmā";
      case '2':
        return "Katla pārkaršana";
      case '3':
        return "Padevēja pārkaršana";
      case '4':
        return "Sensora T1 kļūda";
      case '5':
        return "K.Ū. kļūda";
      case '6':
        return "Kontrollera kļūme";
      case '7':
        return "Tīkla kļūda";
      case '8':
        return "Sensora T2 kļūda";
      case '9':
        return "Sensora T3 kļūda";
      case '10':
        return "Stokera sensora kļūda";
      case '14':
        return "Dūmsūkņa kļūda";
      case '15':
        return "Izslēgšana";
      case '16':
        return "Katla pārkaršana (STB)";
      case '17':
        return "Gāzu pārkaršana";
      default:
        return "Kļūdas kods: $eAlarm";
    }
  }

  // 11. ESTONIAN (et)
  if (langCode == 'et') {
    switch (eAlarm) {
      case '1':
        return "Kütus puudub";
      case '2':
        return "Katla ülekuumenemine";
      case '3':
        return "Söötja ülekuumenemine";
      case '4':
        return "Anduri T1 viga";
      case '5':
        return "Tarbevee viga";
      case '6':
        return "Kontrolleri rike";
      case '7':
        return "Toite viga";
      case '8':
        return "Anduri T2 viga";
      case '9':
        return "Anduri T3 viga";
      case '10':
        return "Stokeri anduri viga";
      case '14':
        return "Suitsuvent. viga";
      case '15':
        return "Väljalülitus";
      case '16':
        return "Katla ülekuumenemine (STB)";
      case '17':
        return "Gaaside ülekuumenemine";
      default:
        return "Veakood: $eAlarm";
    }
  }

  // 12. SPANISH (es)
  if (langCode == 'es') {
    switch (eAlarm) {
      case '1':
        return "Sin combustible";
      case '2':
        return "Sobrecalent. caldera";
      case '3':
        return "Sobrecalent. alimentador";
      case '4':
        return "Error sensor T1";
      case '5':
        return "Error ACS";
      case '6':
        return "Fallo controlador";
      case '7':
        return "Error red eléctrica";
      case '8':
        return "Error sensor T2";
      case '9':
        return "Error sensor T3";
      case '10':
        return "Error sensor stoker";
      case '14':
        return "Error extractor";
      case '15':
        return "Apagado";
      case '16':
        return "Sobrecalent. caldera (STB)";
      case '17':
        return "Sobrecalent. gases";
      default:
        return "Cód. error: $eAlarm";
    }
  }

  // 13. PORTUGUESE (pt)
  if (langCode == 'pt') {
    switch (eAlarm) {
      case '1':
        return "Sem combustível";
      case '2':
        return "Sobreaquec. caldeira";
      case '3':
        return "Sobreaquec. alimentador";
      case '4':
        return "Erro sensor T1";
      case '5':
        return "Erro AQS";
      case '6':
        return "Falha controlador";
      case '7':
        return "Erro rede elétrica";
      case '8':
        return "Erro sensor T2";
      case '9':
        return "Erro sensor T3";
      case '10':
        return "Erro sensor stoker";
      case '14':
        return "Erro exaustor";
      case '15':
        return "Encerramento";
      case '16':
        return "Sobreaquec. caldeira (STB)";
      case '17':
        return "Sobreaquec. gases";
      default:
        return "Cód. erro: $eAlarm";
    }
  }

  // 14. DANISH (da)
  if (langCode == 'da') {
    switch (eAlarm) {
      case '1':
        return "Ingen brændsel";
      case '2':
        return "Kedel overophedet";
      case '3':
        return "Føder overophedet";
      case '4':
        return "Følerfejl T1";
      case '5':
        return "VV fejl";
      case '6':
        return "Styringsfejl";
      case '7':
        return "Strømfejl";
      case '8':
        return "Følerfejl T2";
      case '9':
        return "Følerfejl T3";
      case '10':
        return "Stoker følerfejl";
      case '14':
        return "Røgsuger fejl";
      case '15':
        return "Nedlukning";
      case '16':
        return "Kedel overophedet (STB)";
      case '17':
        return "Røggas overophedet";
      default:
        return "Fejlkode: $eAlarm";
    }
  }

  // 15. FINNISH (fi)
  if (langCode == 'fi') {
    switch (eAlarm) {
      case '1':
        return "Ei polttoainetta";
      case '2':
        return "Kattilan ylikuumenemine";
      case '3':
        return "Syöttöruuvin ylikuum.";
      case '4':
        return "Anturivika T1";
      case '5':
        return "LKV vika";
      case '6':
        return "Ohjainvika";
      case '7':
        return "Verkkovirhe";
      case '8':
        return "Anturivika T2";
      case '9':
        return "Anturivika T3";
      case '10':
        return "Stokerin anturivika";
      case '14':
        return "Savuimurin vika";
      case '15':
        return "Sammutus";
      case '16':
        return "Kattilan ylikuum. (STB)";
      case '17':
        return "Kaasujen ylikuumenemine";
      default:
        return "Virhekoodi: $eAlarm";
    }
  }

  // 16. SWEDISH (sv)
  if (langCode == 'sv') {
    switch (eAlarm) {
      case '1':
        return "Inget bränsle";
      case '2':
        return "Panna överhettad";
      case '3':
        return "Matare överhettad";
      case '4':
        return "Givarfel T1";
      case '5':
        return "VV fel";
      case '6':
        return "Styrenhetsfel";
      case '7':
        return "Nätfel";
      case '8':
        return "Givarfel T2";
      case '9':
        return "Givarfel T3";
      case '10':
        return "Stoker givarfel";
      case '14':
        return "Rökgasfläkt fel";
      case '15':
        return "Avstängning";
      case '16':
        return "Panna överhettad (STB)";
      case '17':
        return "Rökgas överhettad";
      default:
        return "Felkod: $eAlarm";
    }
  }

  // 17. SLOVAK (sk)
  if (langCode == 'sk') {
    switch (eAlarm) {
      case '1':
        return "Žiadne palivo";
      case '2':
        return "Prehriatie kotla";
      case '3':
        return "Prehriatie podávača";
      case '4':
        return "Chyba snímača T1";
      case '5':
        return "Chyba TÚV";
      case '6':
        return "Porucha regulátora";
      case '7':
        return "Chyba napájania";
      case '8':
        return "Chyba snímača T2";
      case '9':
        return "Chyba snímača T3";
      case '10':
        return "Chyba snímača stokera";
      case '14':
        return "Chyba odťahu";
      case '15':
        return "Vypnutie";
      case '16':
        return "Prehriatie kotla (STB)";
      case '17':
        return "Prehriatie spalín";
      default:
        return "Kód chyby: $eAlarm";
    }
  }

  // 18. ITALIAN (it)
  if (langCode == 'it') {
    switch (eAlarm) {
      case '1':
        return "Mancanza combustibile";
      case '2':
        return "Surriscald. caldaia";
      case '3':
        return "Surriscald. coclea";
      case '4':
        return "Errore sonda T1";
      case '5':
        return "Errore ACS";
      case '6':
        return "Guasto centralina";
      case '7':
        return "Errore rete";
      case '8':
        return "Errore sonda T2";
      case '9':
        return "Errore sonda T3";
      case '10':
        return "Errore sonda stoker";
      case '14':
        return "Errore estrattore";
      case '15':
        return "Spegnimento";
      case '16':
        return "Surriscald. caldaia (STB)";
      case '17':
        return "Surriscald. fumi";
      default:
        return "Cod. errore: $eAlarm";
    }
  }

  // 19. FRENCH (fr)
  if (langCode == 'fr') {
    switch (eAlarm) {
      case '1':
        return "Pas de combustible";
      case '2':
        return "Surchauffe chaudière";
      case '3':
        return "Surchauffe alimentation";
      case '4':
        return "Erreur sonde T1";
      case '5':
        return "Erreur ECS";
      case '6':
        return "Défaut régulateur";
      case '7':
        return "Erreur réseau";
      case '8':
        return "Erreur sonde T2";
      case '9':
        return "Erreur sonde T3";
      case '10':
        return "Erreur sonde stoker";
      case '14':
        return "Erreur extracteur";
      case '15':
        return "Arrêt";
      case '16':
        return "Surchauffe chaudière (STB)";
      case '17':
        return "Surchauffe fumées";
      default:
        return "Code erreur: $eAlarm";
    }
  }

  // 20. BULGARIAN (bg)
  if (langCode == 'bg') {
    switch (eAlarm) {
      case '1':
        return "Няма гориво";
      case '2':
        return "Прегряване котел";
      case '3':
        return "Прегряване шнек";
      case '4':
        return "Грешка датчик T1";
      case '5':
        return "Грешка БГВ";
      case '6':
        return "Авария контролер";
      case '7':
        return "Грешка захранване";
      case '8':
        return "Грешка датчик T2";
      case '9':
        return "Грешка датчик T3";
      case '10':
        return "Грешка датчик стокер";
      case '14':
        return "Грешка димосос";
      case '15':
        return "Изключване";
      case '16':
        return "Прегряване котел (STB)";
      case '17':
        return "Прегряване газове";
      default:
        return "Код грешка: $eAlarm";
    }
  }

  // 21. SLOVENIAN (sl)
  if (langCode == 'sl') {
    switch (eAlarm) {
      case '1':
        return "Ni goriva";
      case '2':
        return "Pregretje kotla";
      case '3':
        return "Pregretje polža";
      case '4':
        return "Napaka senzorja T1";
      case '5':
        return "Napaka STV";
      case '6':
        return "Napaka krmilnika";
      case '7':
        return "Napaka omrežja";
      case '8':
        return "Napaka senzorja T2";
      case '9':
        return "Napaka senzorja T3";
      case '10':
        return "Napaka senzorja stoker";
      case '14':
        return "Napaka ventilatorja";
      case '15':
        return "Izklop";
      case '16':
        return "Pregretje kotla (STB)";
      case '17':
        return "Pregretje plinov";
      default:
        return "Koda napake: $eAlarm";
    }
  }

  // 22. CATALAN (ca)
  if (langCode == 'ca') {
    switch (eAlarm) {
      case '1':
        return "Sense combustible";
      case '2':
        return "Sobreescalf. caldera";
      case '3':
        return "Sobreescalf. alimentador";
      case '4':
        return "Error sensor T1";
      case '5':
        return "Error ACS";
      case '6':
        return "Fallada controlador";
      case '7':
        return "Error xarxa elèctrica";
      case '8':
        return "Error sensor T2";
      case '9':
        return "Error sensor T3";
      case '10':
        return "Error sensor stoker";
      case '14':
        return "Error extractor";
      case '15':
        return "Apagat";
      case '16':
        return "Sobreescalf. caldera (STB)";
      case '17':
        return "Sobreescalf. gasos";
      default:
        return "Codi error: $eAlarm";
    }
  }

  // 23. ICELANDIC (is)
  if (langCode == 'is') {
    switch (eAlarm) {
      case '1':
        return "Ekkert eldsneyti";
      case '2':
        return "Ofhitnun ketils";
      case '3':
        return "Ofhitnun matara";
      case '4':
        return "Villa í skynjara T1";
      case '5':
        return "Heitt vatn villa";
      case '6':
        return "Bilun í stjórnbúnaði";
      case '7':
        return "Rafmagnsvilla";
      case '8':
        return "Villa í skynjara T2";
      case '9':
        return "Villa í skynjara T3";
      case '10':
        return "Villa í stoker skynjara";
      case '14':
        return "Villa í reyksugu";
      case '15':
        return "Slökknun";
      case '16':
        return "Ofhitnun ketils (STB)";
      case '17':
        return "Ofhitnun reykgass";
      default:
        return "Villukóði: $eAlarm";
    }
  }

  // 24. NORWEGIAN (no)
  if (langCode == 'no') {
    switch (eAlarm) {
      case '1':
        return "Tomt for brensel";
      case '2':
        return "Kjele overopphetet";
      case '3':
        return "Mater overopphetet";
      case '4':
        return "Sensorfeil T1";
      case '5':
        return "VV feil";
      case '6':
        return "Kontrollerfeil";
      case '7':
        return "Nettfeil";
      case '8':
        return "Sensorfeil T2";
      case '9':
        return "Sensorfeil T3";
      case '10':
        return "Sensorfeil stoker";
      case '14':
        return "Røyksugerfeil";
      case '15':
        return "Nedstengning";
      case '16':
        return "Kjele overopphetet (STB)";
      case '17':
        return "Røykgass overopphetet";
      default:
        return "Feilkode: $eAlarm";
    }
  }

  // 25. SERBIAN (sr - Cyrillic)
  if (langCode == 'sr') {
    switch (eAlarm) {
      case '1':
        return "Нема горива";
      case '2':
        return "Прегрев. котла";
      case '3':
        return "Прегрев. додавача";
      case '4':
        return "Грешка сензора T1";
      case '5':
        return "Грешка СТВ";
      case '6':
        return "Квар контролера";
      case '7':
        return "Грешка напајања";
      case '8':
        return "Грешка сензора T2";
      case '9':
        return "Грешка сензора T3";
      case '10':
        return "Грешка сензора стокера";
      case '14':
        return "Грешка димососа";
      case '15':
        return "Искључивање";
      case '16':
        return "Прегрев. котла (СТБ)";
      case '17':
        return "Прегрев. гасова";
      default:
        return "Код грешке: $eAlarm";
    }
  }

  // 26. TURKISH (tr)
  if (langCode == 'tr') {
    switch (eAlarm) {
      case '1':
        return "Yakıt Yok";
      case '2':
        return "Kazan Aşırı Isınma";
      case '3':
        return "Besleyici Aşırı Isınma";
      case '4':
        return "Sensör Hatası T1";
      case '5':
        return "Sıcak Su Hatası";
      case '6':
        return "Denetleyici Arızası";
      case '7':
        return "Güç Hatası";
      case '8':
        return "Sensör Hatası T2";
      case '9':
        return "Sensör Hatası T3";
      case '10':
        return "Stoker Sensör Hatası";
      case '14':
        return "Duman Fanı Hatası";
      case '15':
        return "Kapanma";
      case '16':
        return "Kazan Aşırı Isınma (STB)";
      case '17':
        return "Gaz Aşırı Isınma";
      default:
        return "Hata Kodu: $eAlarm";
    }
  }

  // 27. ENGLISH (Default)
  switch (eAlarm) {
    case '1':
      return "No Fuel";
    case '2':
      return "Boiler Overheat";
    case '3':
      return "Feeder Overheat";
    case '4':
      return "Sensor Error T1";
    case '5':
      return "DHW Error";
    case '6':
      return "Controller Malfunction";
    case '7':
      return "Power Network Error";
    case '8':
      return "Sensor Error T2";
    case '9':
      return "Sensor Error T3";
    case '10':
      return "Sensor Error Stoker";
    case '14':
      return "Exhauster Error";
    case '15':
      return "Shutdown";
    case '16':
      return "Boiler Overheat STB";
    case '17':
      return "Gas Overheat";
    default:
      return "Error Code: $eAlarm";
  }
}

String? getPwrLvlPriorityFuelValue(
  List<dynamic> attributesList,
  String targetKey,
) {
// 1. Перевірка на пустоту
  if (attributesList == null || attributesList.isEmpty) {
    return null;
  }

  // 2. Проходимо по списку і шукаємо збіг по ключу
  for (var item in attributesList) {
    if (item['key'] == targetKey) {
      // Повертаємо значення як рядок (навіть якщо там число 7)
      return item['value']?.toString();
    }
  }

  // 3. Якщо не знайшли
  return null;
}

List<DeviceDetailStruct>? filterPersonalDevices(
  List<DeviceDetailStruct>? allDevices,
  String? searchText,
) {
// 1. Захист від пустих даних
  if (allDevices == null) {
    return [];
  }

  // 2. Якщо пошук пустий — повертаємо оригінальний список
  if (searchText == null || searchText.trim().isEmpty) {
    return allDevices;
  }

  // 3. Нормалізуємо запит (маленькі літери)
  final query = searchText.toLowerCase().trim();

  // 4. Фільтруємо
  return allDevices.where((device) {
    // Звертаємось через крапку.
    // .name - зазвичай обов'язкове поле (String)
    // .label - може бути null (String?)

    final name = device.name.toLowerCase(); // Якщо name не Nullable
    // Якщо name може бути null, пиши: device.name?.toLowerCase() ?? ''

    final label = device.label?.toLowerCase() ?? '';

    // Перевіряємо збіг
    return name.contains(query) || label.contains(query);
  }).toList();
}

List<DeviceDetailStruct>? getDevicesByCustomerId(
  List<DeviceDetailStruct>? allDevices,
  String customerId,
  String? searchText,
) {
// 1. Перевірка даних
  if (allDevices == null || allDevices.isEmpty || customerId == null) {
    return [];
  }

  // 2. Спочатку відбираємо тільки девайси ЦЬОГО власника (по ID)
  // Використовуємо ownerId.id - це найнадійніший зв'язок
  var myDevices = allDevices.where((device) {
    return device.ownerId?.id == customerId;
  });

  // 3. Якщо пошук пустий — віддаємо всі девайси цього власника
  if (searchText == null || searchText.trim().isEmpty) {
    return myDevices.toList();
  }

  final query = searchText.toLowerCase().trim();

  // 4. Фільтруємо по Назві, Лейблу АБО Імені Власника
  return myDevices.where((device) {
    final name = device.name.toLowerCase();
    final label = device.label?.toLowerCase() ?? '';
    final owner =
        device.ownerName?.toLowerCase() ?? ''; // Додали пошук по власнику

    return name.contains(query) ||
        label.contains(query) ||
        owner.contains(query);
  }).toList();
}

List<dynamic>? filterPartnersList(
  List<DeviceDetailStruct>? allDevices,
  String? searchText,
  List<dynamic>? partnersList,
) {
// 1. Якщо список пустий — вертаємо пустий
  if (partnersList == null) return [];

  // 2. Якщо пошук пустий — вертаємо список без змін
  if (searchText == null || searchText.trim().isEmpty) {
    return partnersList;
  }

  final query = searchText.toLowerCase().trim();

  // 3. Фільтрація
  return partnersList.where((partner) {
    if (partner == null) return false;

    // А. Перевірка імені партнера
    // (Шукаємо в title або name)
    String pName =
        (partner['title'] ?? partner['name'] ?? '').toString().toLowerCase();

    // Якщо ім'я партнера містить запит — ми його залишаємо
    if (pName.contains(query)) {
      return true;
    }

    // Б. Перевірка його девайсів
    // Якщо ім'я партнера не підійшло, перевіримо, чи є у нього девайси, що підходять
    if (allDevices != null) {
      // Отримуємо ID партнера
      String partnerId = '';
      if (partner['id'] is Map) {
        partnerId = partner['id']['id'].toString();
      } else {
        partnerId = partner['id'].toString();
      }

      // Шукаємо хоча б один девайс
      bool hasMatchingDevice = allDevices.any((device) {
        // Девайс має належати цьому партнеру
        if (device.ownerId?.id != partnerId) return false;

        // Перевіряємо поля девайса
        String dName = device.name.toLowerCase();
        String dLabel = device.label?.toLowerCase() ?? '';
        // Тут ownerName перевіряти не треба, бо ми вже перевірили ім'я партнера вище

        return dName.contains(query) || dLabel.contains(query);
      });

      if (hasMatchingDevice) {
        return true; // Знайшли девайс -> показуємо папку партнера
      }
    }

    return false; // Нічого не знайшли -> ховаємо папку
  }).toList();
}

String determineChildType(String currentAuthority) {
  String auth = currentAuthority.toUpperCase();

  if (auth == 'TENANT_ADMIN' || auth == 'TENANT') {
    // Тенант створює Дистриб'ютора
    return 'DISTRIBUTOR';
  } else if (auth == 'DISTRIBUTOR') {
    // Дистриб'ютор створює Реселера
    return 'RESELLER';
  } else {
    // Реселер (або будь-хто інший) створює звичайного Клієнта
    return 'CUSTOMER';
  }
}

List<dynamic> getAppLanguages() {
// 1. Створюємо список мов
  List<Map<String, String>> languages = [
    {"name": "English", "code": "en"},
    {"name": "Українська", "code": "uk"},
    {"name": "Română", "code": "ro"},
    {"name": "Deutsch", "code": "de"},
    {"name": "Čeština", "code": "cs"},
    {"name": "Magyar", "code": "hu"},
    {"name": "Nederlands", "code": "nl"},
    {"name": "Ελληνικά", "code": "el"},
    {"name": "Lietuvių", "code": "lt"},
    {"name": "Latviešu", "code": "lv"},
    {"name": "Eesti", "code": "et"},
    {"name": "Español", "code": "es"},
    {"name": "Português", "code": "pt"},
    {"name": "Dansk", "code": "da"},
    {"name": "Suomi", "code": "fi"},
    {"name": "Svenska", "code": "sv"},
    {"name": "Slovenčina", "code": "sk"},
    {"name": "Italiano", "code": "it"},
    {"name": "Français", "code": "fr"},
    {"name": "Български", "code": "bg"},
    {"name": "Slovenščina", "code": "sl"},
    {"name": "Català", "code": "ca"},
    {"name": "Íslenska", "code": "is"},
    {"name": "Norsk", "code": "no"},
    {"name": "Polski", "code": "pl"},
    {"name": "Српски", "code": "sr"},
    {"name": "Türkçe", "code": "tr"}
  ];

  // 2. Сортуємо список за алфавітом (по полю 'name')
  languages.sort((a, b) => a['name']!.compareTo(b['name']!));

  return languages;
}

String getDownloadMessage(String langCode) {
  switch (langCode) {
    // 1. UKRAINE
    case 'uk':
      return "Щоб завантажити файл конфігурації, натисніть і утримуйте цю кнопку.";

    // 2. POLISH
    case 'pl':
      return "Aby pobrać plik konfiguracyjny, naciśnij i przytrzymaj ten przycisk.";

    // 3. GERMAN
    case 'de':
      return "Um die Konfigurationsdatei herunterzuladen, halten Sie diese Taste gedrückt.";

    // 4. ROMANIAN
    case 'ro':
      return "Pentru a descărca fișierul de configurare, apăsați lung pe acest buton.";

    // 5. CZECH
    case 'cs':
      return "Pro stažení konfiguračního souboru dlouze stiskněte toto tlačítko.";

    // 6. HUNGARIAN
    case 'hu':
      return "A konfigurációs fájl letöltéséhez nyomja meg hosszan ezt a gombot.";

    // 7. DUTCH
    case 'nl':
      return "Houd deze knop ingedrukt om het configuratiebestand te downloaden.";

    // 8. GREEK
    case 'el':
      return "Για να κατεβάσετε το αρχείο ρυθμίσεων, πατήστε παρατεταμένα αυτό το κουμπί.";

    // 9. LITHUANIAN
    case 'lt':
      return "Norėdami atsisiųsti konfigūracijos failą, ilgai paspauskite šį mygtuką.";

    // 10. LATVIAN
    case 'lv':
      return "Lai lejupielādētu konfigurācijas failu, turiet nospiestu šo pogu.";

    // 11. ESTONIAN
    case 'et':
      return "Konfiguratsioonifaili allalaadimiseks vajutage pikalt seda nuppu.";

    // 12. SPANISH
    case 'es':
      return "Para descargar el archivo de configuración, mantenga presionado este botón.";

    // 13. PORTUGUESE
    case 'pt':
      return "Para descarregar o ficheiro de configuração, prima longamente este botão.";

    // 14. DANISH
    case 'da':
      return "For at downloade konfigurationsfilen skal du trykke længe på denne knap.";

    // 15. FINNISH
    case 'fi':
      return "Lataa konfiguraatiotiedosto painamalla tätä painiketta pitkään.";

    // 16. SWEDISH
    case 'sv':
      return "För att ladda ner konfigurationsfilen, tryck och håll ner denna knapp.";

    // 17. SLOVAK
    case 'sk':
      return "Pre stiahnutie konfiguračného súboru dlho stlačte toto tlačidlo.";

    // 18. ITALIAN
    case 'it':
      return "Per scaricare il file di configurazione, tieni premuto questo pulsante.";

    // 19. FRENCH
    case 'fr':
      return "Pour télécharger le fichier de configuration, appuyez longuement sur ce bouton.";

    // 20. BULGARIAN
    case 'bg':
      return "За да изтеглите конфигурационния файл, натиснете и задръжте този бутон.";

    // 21. SLOVENIAN
    case 'sl':
      return "Za prenos konfiguracijske datoteke dolgo pritisnite ta gumb.";

    // 22. CATALAN
    case 'ca':
      return "Per descarregar el fitxer de configuració, mantingueu premut aquest botó.";

    // 23. ICELANDIC
    case 'is':
      return "Til að hlaða niður stillingarskránni, ýttu lengi á þennan hnapp.";

    // 24. NORWEGIAN
    case 'no':
      return "For å laste ned konfigurasjonsfilen, trykk lenge på denne knappen.";

    // 25. SERBIAN (Cyrillic)
    case 'sr':
      return "За преузимање конфигурационе датотеке, дуго притисните ово дугме.";

    // 26. TURKISH
    case 'tr':
      return "Yapılandırma dosyasını indirmek için bu düğmeye uzun basın.";

    // 27. ENGLISH (Default)
    default:
      return "To download the configuration file, use a long press on this button.";
  }
}

String getUploadMessage(String langCode) {
  switch (langCode) {
    // 1. UKRAINE
    // Використовуємо "вивантажити" або "надіслати", щоб відрізнити від Download
    case 'uk':
      return "Щоб вивантажити файл конфігурації, натисніть і утримуйте цю кнопку.";

    // 2. POLISH
    case 'pl':
      return "Aby wgrać plik konfiguracyjny, naciśnij i przytrzymaj ten przycisk.";

    // 3. GERMAN
    case 'de':
      return "Um die Konfigurationsdatei hochzuladen, halten Sie diese Taste gedrückt.";

    // 4. ROMANIAN
    case 'ro':
      return "Pentru a încărca fișierul de configurare, apăsați lung pe acest buton.";

    // 5. CZECH
    case 'cs':
      return "Pro nahrání konfiguračního souboru dlouze stiskněte toto tlačítko.";

    // 6. HUNGARIAN
    case 'hu':
      return "A konfigurációs fájl feltöltéséhez nyomja meg hosszan ezt a gombot.";

    // 7. DUTCH
    case 'nl':
      return "Houd deze knop ingedrukt om het configuratiebestand te uploaden.";

    // 8. GREEK
    case 'el':
      return "Για να μεταφορτώσετε το αρχείο ρυθμίσεων, πατήστε παρατεταμένα αυτό το κουμπί.";

    // 9. LITHUANIAN
    case 'lt':
      return "Norėdami įkelti konfigūracijos failą, ilgai paspauskite šį mygtuką.";

    // 10. LATVIAN
    case 'lv':
      return "Lai augšupielādētu konfigurācijas failu, turiet nospiestu šo pogu.";

    // 11. ESTONIAN
    case 'et':
      return "Konfiguratsioonifaili üleslaadimiseks vajutage pikalt seda nuppu.";

    // 12. SPANISH
    case 'es':
      return "Para subir el archivo de configuración, mantenga presionado este botón.";

    // 13. PORTUGUESE
    case 'pt':
      return "Para carregar o ficheiro de configuração, prima longamente este botão.";

    // 14. DANISH
    case 'da':
      return "For at uploade konfigurationsfilen skal du trykke længe på denne knap.";

    // 15. FINNISH
    case 'fi':
      return "Lataa konfiguraatiotiedosto palvelimelle painamalla tätä painiketta pitkään.";

    // 16. SWEDISH
    case 'sv':
      return "För att ladda upp konfigurationsfilen, tryck och håll ner denna knapp.";

    // 17. SLOVAK
    case 'sk':
      return "Pre nahratie konfiguračného súboru dlho stlačte toto tlačidlo.";

    // 18. ITALIAN
    case 'it':
      return "Per caricare il file di configurazione, tieni premuto questo pulsante.";

    // 19. FRENCH
    case 'fr':
      return "Pour téléverser le fichier de configuration, appuyez longuement sur ce bouton.";

    // 20. BULGARIAN
    case 'bg':
      return "За да качите конфигурационния файл, натиснете и задръжте този бутон.";

    // 21. SLOVENIAN
    case 'sl':
      return "Za nalaganje konfiguracijske datoteke dolgo pritisnite ta gumb.";

    // 22. CATALAN
    case 'ca':
      return "Per carregar el fitxer de configuració, mantingueu premut aquest botó.";

    // 23. ICELANDIC
    case 'is':
      return "Til að hlaða upp stillingarskránni, ýttu lengi á þennan hnapp.";

    // 24. NORWEGIAN
    case 'no':
      return "For å laste opp konfigurasjonsfilen, trykk lenge på denne knappen.";

    // 25. SERBIAN (Cyrillic)
    case 'sr':
      return "За отпремање конфигурационе датотеке, дуго притисните ово дугме.";

    // 26. TURKISH
    case 'tr':
      return "Yapılandırma dosyasını yüklemek için bu düğmeye uzun basın.";

    // 27. ENGLISH (Default)
    default:
      return "To upload the configuration file, use a long press on this button.";
  }
}

String getUidApplyMessage(String? langCode) {
  switch (langCode) {
    // 1. UKRAINE
    case 'uk':
      return "Додати UID пристрою також до його назви?";

    // 2. POLISH
    case 'pl':
      return "Dodać UID urządzenia również do jego nazwy?";

    // 3. GERMAN
    case 'de':
      return "Die Geräte-UID auch zum Namen hinzufügen?";

    // 4. ROMANIAN
    case 'ro':
      return "Aplicați UID-ul dispozitivului și la numele acestuia?";

    // 5. CZECH
    case 'cs':
      return "Použít UID zařízení také v jeho názvu?";

    // 6. HUNGARIAN
    case 'hu':
      return "Hozzáadja a készülék UID-jét a nevéhez is?";

    // 7. DUTCH
    case 'nl':
      return "De apparaat-UID ook op de naam toepassen?";

    // 8. GREEK
    case 'el':
      return "Να εφαρμοστεί το UID της συσκευής και στο όνομά της;";

    // 9. LITHUANIAN
    case 'lt':
      return "Pridėti įrenginio UID ir prie jo pavadinimo?";

    // 10. LATVIAN
    case 'lv':
      return "Pievienot ierīces UID arī tās nosaukumam?";

    // 11. ESTONIAN
    case 'et':
      return "Kas lisada seadme UID ka selle nimele?";

    // 12. SPANISH
    case 'es':
      return "¿Aplicar el UID del dispositivo también a su nombre?";

    // 13. PORTUGUESE
    case 'pt':
      return "Aplicar o UID do dispositivo também ao seu nome?";

    // 14. DANISH
    case 'da':
      return "Skal enhedens UID også føjes til navnet?";

    // 15. FINNISH
    case 'fi':
      return "Lisätäänkö laitteen UID myös sen nimeen?";

    // 16. SWEDISH
    case 'sv':
      return "Lägga till enhetens UID även till dess namn?";

    // 17. SLOVAK
    case 'sk':
      return "Použiť UID zariadenia aj v jeho názve?";

    // 18. ITALIAN
    case 'it':
      return "Applicare l'UID del dispositivo anche al suo nome?";

    // 19. FRENCH
    case 'fr':
      return "Appliquer également l'UID de l'appareil à son nom ?";

    // 20. BULGARIAN
    case 'bg':
      return "Да се добави ли UID на устройството и към името му?";

    // 21. SLOVENIAN
    case 'sl':
      return "Ali naj se UID naprave doda tudi njenemu imenu?";

    // 22. CATALAN
    case 'ca':
      return "Voleu aplicar l'UID del dispositiu també al seu nom?";

    // 23. ICELANDIC
    case 'is':
      return "Bæta UID tækisins við nafn þess líka?";

    // 24. NORWEGIAN
    case 'no':
      return "Legge til enhetens UID i navnet også?";

    // 25. SERBIAN (Cyrillic)
    case 'sr':
      return "Применити UID уређаја и на његово име?";

    // 26. TURKISH
    case 'tr':
      return "Cihaz UID'si ismine de eklensin mi?";

    // 27. ENGLISH (Default)
    default:
      return "Apply the device UID to its name as well?";
  }
}

String getSetManuallyMessage(String langCode) {
  switch (langCode) {
    // 1. UKRAINE
    case 'uk':
      return "Встановити вручну";

    // 2. POLISH
    case 'pl':
      return "Ustaw ręcznie";

    // 3. GERMAN
    case 'de':
      return "Manuell einstellen";

    // 4. ROMANIAN
    case 'ro':
      return "Setați manual";

    // 5. CZECH
    case 'cs':
      return "Nastavit ručně";

    // 6. HUNGARIAN
    case 'hu':
      return "Kézi beállítás";

    // 7. DUTCH
    case 'nl':
      return "Handmatig instellen";

    // 8. GREEK
    case 'el':
      return "Χειροκίνητη ρύθμιση";

    // 9. LITHUANIAN
    case 'lt':
      return "Nustatyti rankiniu būdu";

    // 10. LATVIAN
    case 'lv':
      return "Iestatīt manuāli";

    // 11. ESTONIAN
    case 'et':
      return "Seadista käsitsi";

    // 12. SPANISH
    case 'es':
      return "Ajustar manualmente";

    // 13. PORTUGUESE
    case 'pt':
      return "Definir manualmente";

    // 14. DANISH
    case 'da':
      return "Indstil manuelt";

    // 15. FINNISH
    case 'fi':
      return "Aseta manuaalisesti";

    // 16. SWEDISH
    case 'sv':
      return "Ställ in manuellt";

    // 17. SLOVAK
    case 'sk':
      return "Nastaviť ručne";

    // 18. ITALIAN
    case 'it':
      return "Imposta manualmente";

    // 19. FRENCH
    case 'fr':
      return "Régler manuellement";

    // 20. BULGARIAN
    case 'bg':
      return "Задайте ръчно";

    // 21. SLOVENIAN
    case 'sl':
      return "Nastavi ročno";

    // 22. CATALAN
    case 'ca':
      return "Establir manualment";

    // 23. ICELANDIC
    case 'is':
      return "Stilla handvirkt";

    // 24. NORWEGIAN
    case 'no':
      return "Angi manuelt";

    // 25. SERBIAN (Cyrillic)
    case 'sr':
      return "Подеси ручно";

    // 26. TURKISH
    case 'tr':
      return "Manuel ayarla";

    // 27. ENGLISH (Default)
    default:
      return "Set manually";
  }
}

String getApplyText(String langCode) {
  switch (langCode) {
// 1. UKRAINE
    case 'uk':
      return "Застосувати";

    // 2. POLISH
    case 'pl':
      return "Zastosuj";

    // 3. GERMAN
    case 'de':
      return "Anwenden"; // Або "Übernehmen"

    // 4. ROMANIAN
    case 'ro':
      return "Aplică";

    // 5. CZECH
    case 'cs':
      return "Použít";

    // 6. HUNGARIAN
    case 'hu':
      return "Alkalmaz";

    // 7. DUTCH
    case 'nl':
      return "Toepassen";

    // 8. GREEK
    case 'el':
      return "Εφαρμογή";

    // 9. LITHUANIAN
    case 'lt':
      return "Taikyti";

    // 10. LATVIAN
    case 'lv':
      return "Pielietot";

    // 11. ESTONIAN
    case 'et':
      return "Rakenda";

    // 12. SPANISH
    case 'es':
      return "Aplicar";

    // 13. PORTUGUESE
    case 'pt':
      return "Aplicar";

    // 14. DANISH
    case 'da':
      return "Anvend";

    // 15. FINNISH
    case 'fi':
      return "Käytä";

    // 16. SWEDISH
    case 'sv':
      return "Verkställ"; // Або "Tillämpa"

    // 17. SLOVAK
    case 'sk':
      return "Použiť";

    // 18. ITALIAN
    case 'it':
      return "Applica";

    // 19. FRENCH
    case 'fr':
      return "Appliquer";

    // 20. BULGARIAN
    case 'bg':
      return "Приложи";

    // 21. SLOVENIAN
    case 'sl':
      return "Uporabi";

    // 22. CATALAN
    case 'ca':
      return "Aplica";

    // 23. ICELANDIC
    case 'is':
      return "Virkja"; // Або "Staðfesta" (Підтвердити)

    // 24. NORWEGIAN
    case 'no':
      return "Bruk";

    // 25. SERBIAN (Cyrillic)
    case 'sr':
      return "Примени";

    // 26. TURKISH
    case 'tr':
      return "Uygula";

    // 27. ENGLISH (Default)
    default:
      return "Apply";
  }
}

String getDeviceNotActiveMessage(String langCode) {
  switch (langCode) {
    // 1. UKRAINE
    case 'uk':
      return "Пристрій не активний!";

    // 2. POLISH
    case 'pl':
      return "Urządzenie nie jest aktywne!";

    // 3. GERMAN
    case 'de':
      return "Gerät ist nicht aktiv!";

    // 4. ROMANIAN
    case 'ro':
      return "Dispozitivul nu este activ!";

    // 5. CZECH
    case 'cs':
      return "Zařízení není aktivní!";

    // 6. HUNGARIAN
    case 'hu':
      return "Az eszköz nem aktív!";

    // 7. DUTCH
    case 'nl':
      return "Apparaat is niet actief!";

    // 8. GREEK
    case 'el':
      return "Η συσκευή δεν είναι ενεργή!";

    // 9. LITHUANIAN
    case 'lt':
      return "Įrenginys neaktyvus!";

    // 10. LATVIAN
    case 'lv':
      return "Ierīce nav aktīva!";

    // 11. ESTONIAN
    case 'et':
      return "Seade ei ole aktiivne!";

    // 12. SPANISH
    case 'es':
      return "¡El dispositivo no está activo!";

    // 13. PORTUGUESE
    case 'pt':
      return "O dispositivo não está ativo!";

    // 14. DANISH
    case 'da':
      return "Enheden er ikke aktiv!";

    // 15. FINNISH
    case 'fi':
      return "Laite ei ole aktiivinen!";

    // 16. SWEDISH
    case 'sv':
      return "Enheten är inte aktiv!";

    // 17. SLOVAK
    case 'sk':
      return "Zariadenie nie je aktívne!";

    // 18. ITALIAN
    case 'it':
      return "Il dispositivo non è attivo!";

    // 19. FRENCH
    case 'fr':
      return "L'appareil n'est pas actif !";

    // 20. BULGARIAN
    case 'bg':
      return "Устройството не е активно!";

    // 21. SLOVENIAN
    case 'sl':
      return "Naprava ni aktivna!";

    // 22. CATALAN
    case 'ca':
      return "El dispositiu no està actiu!";

    // 23. ICELANDIC
    case 'is':
      return "Tækið er ekki virkt!";

    // 24. NORWEGIAN
    case 'no':
      return "Enheten er ikke aktiv!";

    // 25. SERBIAN (Cyrillic)
    case 'sr':
      return "Уређај није активан!";

    // 26. TURKISH
    case 'tr':
      return "Cihaz aktif değil!";

    // 27. ENGLISH (Default)
    default:
      return "Device is not active!";
  }
}

String getSettingsSavedMessage(String langCode) {
  switch (langCode) {
    // 1. UKRAINE
    case 'uk':
      return "Налаштування успішно збережено!";

    // 2. POLISH
    case 'pl':
      return "Ustawienia zapisane pomyślnie!";

    // 3. GERMAN
    case 'de':
      return "Einstellungen erfolgreich gespeichert!";

    // 4. ROMANIAN
    case 'ro':
      return "Setările au fost salvate cu succes!";

    // 5. CZECH
    case 'cs':
      return "Nastavení úspěšně uloženo!";

    // 6. HUNGARIAN
    case 'hu':
      return "Beállítások sikeresen mentve!";

    // 7. DUTCH
    case 'nl':
      return "Instellingen succesvol opgeslagen!";

    // 8. GREEK
    case 'el':
      return "Οι ρυθμίσεις αποθηκεύτηκαν επιτυχώς!";

    // 9. LITHUANIAN
    case 'lt':
      return "Nustatymai sėkmingai išsaugoti!";

    // 10. LATVIAN
    case 'lv':
      return "Iestatījumi veiksmīgi saglabāti!";

    // 11. ESTONIAN
    case 'et':
      return "Seaded edukalt salvestatud!";

    // 12. SPANISH
    case 'es':
      return "¡Ajustes guardados correctamente!";

    // 13. PORTUGUESE
    case 'pt':
      return "Definições guardadas com sucesso!";

    // 14. DANISH
    case 'da':
      return "Indstillinger gemt med succes!";

    // 15. FINNISH
    case 'fi':
      return "Asetukset tallennettu onnistuneesti!";

    // 16. SWEDISH
    case 'sv':
      return "Inställningarna har sparats!";

    // 17. SLOVAK
    case 'sk':
      return "Nastavenia úspešne uložené!";

    // 18. ITALIAN
    case 'it':
      return "Impostazioni salvate con successo!";

    // 19. FRENCH
    case 'fr':
      return "Paramètres enregistrés avec succès !";

    // 20. BULGARIAN
    case 'bg':
      return "Настройките са записани успешно!";

    // 21. SLOVENIAN
    case 'sl':
      return "Nastavitve uspešno shranjene!";

    // 22. CATALAN
    case 'ca':
      return "Configuració desada correctament!";

    // 23. ICELANDIC
    case 'is':
      return "Stillingar vistaðar!";

    // 24. NORWEGIAN
    case 'no':
      return "Innstillingene ble lagret!";

    // 25. SERBIAN (Cyrillic)
    case 'sr':
      return "Подешавања су успешно сачувана!";

    // 26. TURKISH
    case 'tr':
      return "Ayarlar başarıyla kaydedildi!";

    // 27. ENGLISH (Default)
    default:
      return "Settings saved successfully!";
  }
}

String cleanVersion(String input) {
  return input.replaceAll(RegExp(r'[^\d.]'), '');
}
