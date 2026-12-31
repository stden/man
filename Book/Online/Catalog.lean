import Book.Online.Featured

namespace Book

def directory : List (String × List Service) := [
  featured,
("Знакомства в Украине", [
    ⟨"Flirt.ua", "https://flirt.ua/",
     "Украинский сайт с анкетами и поиском знакомств по городам. Удобен для тех, кто хочет начать с сайта в браузере."⟩,
    ⟨"Tabor", "https://play.google.com/store/apps/details?hl=uk&id=ru.tabor.search",
     "В украинской версии есть лента, гости профиля и поиск людей поблизости."⟩,
    ⟨"MyFlirt", "https://play.google.com/store/apps/details?gl=ua&hl=uk&id=com.flortumapp.date",
     "Приложение для общения, дружбы и свиданий. Отправной точкой могут стать общие интересы."⟩,
    ⟨"Мята", "https://play.google.com/store/apps/details?gl=ua&hl=uk&id=mint.dating",
     "Можно просматривать анкеты, ставить лайки и общаться в чате с людьми из разных мест."⟩,
    ⟨"UkraineDate", "https://www.ukrainedate.com/",
     "Международная площадка для знакомства с людьми из Украины. Заранее обсуди, подходит ли вам обоим общение на расстоянии."⟩
  ]),
  ("Русскоязычные сервисы", [
    ⟨"Mamba", "https://www.mamba.ru/ru",
     "Сочетает показ анкет по одной с [поиском по параметрам](https://help.mamba.ru/ru/100), в том числе по цели знакомства."⟩,
    ⟨"Twinby", "https://twinby.ru/",
     "Предлагает психологические тесты и сравнение ответов. Разницу во взглядах можно обсудить в переписке."⟩,
    ⟨"VK Знакомства", "https://play.google.com/store/apps/details?hl=ru&id=com.vk.love",
     "Приложение с рекомендациями по интересам. Предусмотрены знакомства для дружбы и романтических встреч."⟩,
    ⟨"LovePlanet", "https://loveplanet.ru/",
     "Сайт с анкетами и поиском собеседников для переписки, флирта и отношений."⟩,
    ⟨"Teamo", "https://play.google.com/store/apps/details?gl=RU&hl=ru&id=ru.teamo.teamoapp",
     "При подборе учитывает интересы и ценности. Ориентирован на тех, кто ищет длительные отношения."⟩
  ]),
  ("Международные приложения и сайты", [
    ⟨"Bumble", "https://bumble.com/",
     "После взаимной симпатии можно начать беседу. Актуальный порядок первых сообщений описан в [справке Bumble](https://support.bumble.com/hc/en-us/articles/36679912947229-How-conversations-start-on-Bumble)."⟩,
    ⟨"Hinge", "https://hinge.co/",
     "Можно [оставить комментарий](https://help.hinge.co/hc/en-us/articles/36311632894995-Likes) к фотографии или ответу в анкете. Проверь [список стран](https://help.hinge.co/hc/en-us/articles/36312445849107-Availability) перед установкой."⟩,
    ⟨"OkCupid", "https://www.okcupid.com/",
     "Ответы на [вопросы о взглядах и привычках](https://okcupid-app.zendesk.com/hc/en-us/articles/22770910347803-Match-Questions) используются для расчёта совместимости. Полезно сравнить сами ответы."⟩,
    ⟨"happn", "https://www.happn.com/",
     "Знакомит людей, чьи маршруты пересекались. Учитывай использование геолокации, когда выбираешь приложение."⟩,
    ⟨"Boo", "https://boo.world/",
     "Знакомства и дружба через интересы, сообщества и типы личности."⟩,
    ⟨"Coffee Meets Bagel", "https://www.coffeemeetsbagel.com/",
     "[Ежедневная подборка](https://help.ww.coffeemeetsbagel.com/hc/en-us/articles/33782499976723-What-s-the-difference-between-Suggested-and-Discover) для тех, кому удобнее читать несколько анкет за раз."⟩,
    ⟨"Facebook Dating", "https://about.fb.com/news/2019/09/facebook-dating/",
     "Знакомства через отдельный профиль внутри Facebook. Ссылка ведёт на описание функции у Meta."⟩,
    ⟨"Plenty of Fish", "https://www.pof.com/",
     "Сайт и приложение с поиском анкет и перепиской. В основном рассчитаны на англоязычное общение."⟩,
    ⟨"Hily", "https://hily.com/",
     "Мобильное приложение для поиска пары и бесед по интересам."⟩,
    ⟨"Jaumo", "https://www.jaumo.com/",
     "Помимо личных знакомств предлагает сообщества, где можно начать с групповой беседы."⟩,
    ⟨"Zoosk", "https://www.zoosk.com/",
     "Сайт и приложение с подбором анкет для поиска партнёра."⟩,
    ⟨"Dating.com", "https://www.dating.com/",
     "Международное общение и знакомства на расстоянии. Перед началом переписки проверь стоимость сообщений."⟩
  ]),
  ("Длительные отношения и брак", [
    ⟨"Match", "https://www.match.com/",
     "Подробные анкеты и поиск партнёра с учётом предпочтений. Версия сайта зависит от страны."⟩,
    ⟨"eharmony", "https://www.eharmony.com/",
     "Перед подбором предлагает пройти опрос о совместимости. Подходит тем, кто готов выделить время на анкету."⟩,
    ⟨"Meetic", "https://www.meetic.fr/",
     "Европейский сервис. Во французской версии есть и мероприятия для одиночек."⟩,
    ⟨"Parship", "https://www.parship.de/",
     "Немецкоязычная площадка с анкетой для подбора партнёра на длительный срок."⟩,
    ⟨"EliteSingles", "https://www.elitesingles.com/",
     "Позиционирует себя как сервис для людей, которым важны образование, карьера и серьёзные отношения."⟩,
    ⟨"Pairs", "https://www.pairs.lv/",
     "Японское приложение для романтических знакомств и поиска партнёра для брака."⟩,
    ⟨"Shaadi.com", "https://www.shaadi.com/",
     "Брачные знакомства для индийской аудитории и диаспоры. Подходит, когда создание семьи уже определено как цель."⟩
  ]),
  ("Разные форматы отношений и сообщества", [
    ⟨"PURE", "https://pure.app/",
     "Знакомство начинается с [личного объявления](https://play.google.com/store/apps/details?hl=ru&id=com.getpure.pure) о том, какого общения или встречи хочется."⟩,
    ⟨"Feeld", "https://feeld.co/",
     "Пространство для обсуждения разных форматов отношений, в том числе согласованной немоногамии."⟩,
    ⟨"Taimi", "https://taimi.com/",
     "Знакомства и общение для представителей ЛГБТК+."⟩,
    ⟨"HER", "https://weareher.com/",
     "Приложение для квир-женщин и небинарных людей. Есть знакомства и сообщества."⟩,
    ⟨"Grindr", "https://www.grindr.com/",
     "Знакомства поблизости для представителей ЛГБТК+, прежде всего для мужчин, которые ищут мужчин."⟩,
    ⟨"OurTime", "https://www.ourtime.com/",
     "Сервис для знакомств после 50 лет. В некоторых странах проводит очные мероприятия."⟩,
    ⟨"SilverSingles", "https://www.silversingles.com/",
     "Знакомства для людей старше 50 лет с подбором анкет по предпочтениям."⟩,
    ⟨"Muzz", "https://muzz.com/",
     "Знакомства для мусульман, ориентированные на брак."⟩,
    ⟨"Jdate", "https://www.jdate.com/",
     "Знакомства для людей, которым важны еврейские традиции и культурная общность."⟩,
    ⟨"Christian Mingle", "https://www.christianmingle.com/",
     "Поиск партнёра, разделяющего христианскую веру."⟩
  ])
]

def services := directory.flatMap Prod.snd

theorem directory_complete :
    services.length = 42 ∧ (services.map Service.name).Nodup ∧
    (services.map Service.url).Nodup ∧
    services.all (fun s => s.url.startsWith "https://" && !s.name.isEmpty &&
      !s.description.isEmpty && !s.url.contains " ") = true := by
  native_decide

end Book
