#import "@preview/modern-g7-32:0.2.0": abstract, appendixes, gost

#show: gost.with(
  ministry: [
    МИНИСТЕРСТВО НАУКИ И ВЫСШЕГО ОБРАЗОВАНИЯ\
    РОССИЙСКОЙ ФЕДЕРАЦИИ
  ],
  organization: (
    full: [
      Федеральное государственное автономное \
      образовательное учреждение высшего образования \
      "МОСКОВСКИЙ ПОЛИТЕХНИЧЕСКИЙ УНИВЕРСИТЕТ"
    ],
    short: "Московский политех",
  ),
  udk: none,
  research-number: none,
  report-number: none,
  approved-by: (
    name: none,
    position: "Должность, сокращ. наимен. орг",
  ),
  agreed-by: (
    name: none,
    position: "Должность, сокращ. наимен. орг",
  ),
  about: [о практическом задании #{sym.numero}2],
  bare-subject: true,
  subject: ["Реализация структуры Data Vault"],
  manager: (
    name: "В.С. Ноздрин",
    title: "Преподаватель,",
    position: "доцент кафедры",
  ),
  city: "Москва",
  performers: (
    (name: "Г.М. Липкин", title: "Студент,", position: "магистрант"),
  ),
)
#set raw(block: true)

#show raw.where(block: true): it => {
  set align(left)
  set par(first-line-indent: 0pt)
  set text(size: 0.7em)
  it
}

#show figure.where(kind: raw): it => {
  set figure.caption(position: top)
  it
}

#outline()

= Введение

В данной работе целью является реализация и изучение структуры Data Vault.
Задачей является создание системы Data Vault.
Система должна описывать процесс работы торгового отдела.

#let chapter_number = context {
  let chapter_num = query(heading.where(numbering: "1.1", level: 1)).len()
  let rem = calc.rem-euclid(chapter_num, 10)

  [#chapter_num]
}

#let chapters_word = context {
  let chapter_num = query(heading.where(numbering: "1.1", level: 1)).len()
  let rem = calc.rem-euclid(chapter_num, 10)

  if rem == 1 { "часть" } else if rem == 0 or rem > 4 { "частей" } else {
    "части"
  }
}

Работа содержит #chapter_number #chapters_word.

= Ход работы

Вначале была создана даталогическая модель, как показано на рисунке @img-datalog-model.

#figure(image("diagram.png"), caption: [Даталогическая модель]) <img-datalog-model>

Далее структура базы данных была реализована в PostgreSQL, как показано на листинге @lst-postgres.

#figure(raw(read("./standard.sql"), lang: "sql"), caption: [Создание базы данных Postgres]) <lst-postgres>

Далее структура базы данных была запланирована в виде даталогической модели, как показывает рисунок @img-vault, и реализована согласно подходу Data Vault, как показано на листинге @lst-vault.

#figure(image("vault.png"), caption: [Даталогическая модель]) <img-vault>

#figure(raw(read("./vault.sql"), lang: "sql"), caption: [Создание базы данных согласно подходу Data Vault]) <lst-vault>

