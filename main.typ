// Templatka dla Typst w wersji 0.13.1

#import "@preview/outrageous:0.4.0"

#set text(size: 12pt, lang: "pl", font: "New Computer Modern")
#set page(margin: 3.5cm)
#set par(justify: true)
#set heading(numbering: "1.1  ")
#show heading: set block(below: 1em)
#show outline.entry: outrageous.show-entry.with(
  font: ("New Computer Modern", auto)
)
#show bibliography: set heading(numbering: "1.1  ")
#show link: underline

#let todo(it) = text(red)[#it]

#align(center)[
  #image("media/ps-logo.svg", width: 33%)

  #v(3em)

  Dokumentacja projektowa

  #v(1em)

  #text(size: 1.3em)[
    *Zarządzanie Systemami Informatycznymi*

    _Moduł 3. Zarządzanie systemami informatycznymi wykorzystywanymi w trakcie wytwarzania oprogramowania_
  ]
]

#v(1em)

#align(right)[
  Kierunek: Informatyka

  _Dawid Piotrowski_
]

#v(1fr)

#align(center)[Gliwice, 2025/2026]

#pagebreak()

#counter(page).update(1)
#set page(numbering: "1")

#outline()

#pagebreak()

= Wprowadzenie

== Cel projektu

W ramach projektu testuje funkcjonalności oprogramowania Trello
pod kątem metodyki Scrum, w tym wykonywania sprintów, zapisywania
zadań w backlogu oraz tworzenia tablicy Kanban. W tym celu
tworzę testowy projekt w Trello, w którym wykorzystuje ww.
funkcjonalności.

#pagebreak()

= Realizacja projektu

Testowanie funkcjonalności Trello rozpocząłem od utworzenia nowego
projektu.

#figure(
  image("media/01_create_project.png", height: 50%),
  caption: [Formularz tworzenia projektu]
)

Stworzyłem pusty projekt, w drugiej karcie otworzyłem sobie natomiast
szablon projektu Scrum #cite(<scrum_template>). Pomógł mi on
zrozumieć, co powinna zawierać tablica w metodyce Scrum. Znalazłem
w nim również przydatne instrukcje i wskazówki dotyczące zarówno
ogólnej pracy nad sprintami, jak i również specyfiki działania w
samym Trello.

Pierwszą listą, którą dodałem do mojej tablicy był *Backlog*. Zapisuje
się w nim zadania, które następnie przydziela się do poszczególnych
sprintów.

Do obsługi bieżącego sprintu dodałem następujące listy:
 - *Spring Backlog* - zawiera taski przydzielone do sprintu, nad którym jeszcze nie rozpoczęto pracy
 - *In Progress* - zawiera taski, nad którymi praca obecnie się toczy
 - *In Review* - zawiera ukończone taski, które czekają na code review
 - *Done* - zawiera ukończone i zatwierdzone taski

Utworzyłem także listę *Next sprint*, stanowiącą backlog przyszłego sprintu
oraz listę *Done Sprint 2026-05-03*, zawierającą zarchiwizowane wykonane już
taski z przeszłego sprintu. Docelowo, po każdym wykonanym sprincie lista
*Done* zmieniałaby nazwę na analogiczną i zastępowanoby ją nową listą *Done*.

#figure(
  image("media/02_empty_scrum_board.png"),
  caption: [Pusta tablica Scrum]
)

Chciałem nadać moim listom ciekawsze kolory, okazało się jednak, że jest
to niestety funkcja premium.

Wypełniłem listy przykładowymi taskami.

#figure(
  image("media/03_example_tasks.png"),
  caption: [Tablica Scrum wypełniona przykładowymi taskami]
)

Aby móc przypisać osoby do poszczególnych tasków, zaprosiłem kolegów z
zespołu do projektu Trello. Uznałem, że zadania przypisuje się na poszczególne
sprinty, więc zadania w backlogu oraz backlogu na następny sprint pozostawiłem
"bezpańskimi".

#figure(
  image("media/04_assigned.png"),
  caption: [Przypisanie osób do tasków]
)

Otworzyłem jeden z tasków, aby przećwiczyć opisywanie tasków.

#figure(
  image("media/05_example_task.png"),
  caption: [Widok taska]
)

Utworzyłem także dwie etykiety:
 - *blocked*, stosowaną gdy zadanie jest blokowane przez innego taska i czeka na jego wykonanie,
 - *bug*, stosowaną gdy zadanie polega na usunięciu błędu w oprogramowaniu.

Aby przetestować etykiety, musiałem dodać kilka nowych tasków i
przeorganizować tablicę.

#figure(
  image("media/06_labels.png"),
  caption: [Wprowadzenie etykiet]
)

Co ciekawe, Trello pozwala na ustawianie etykiet za pomocą przycisków
na klawiaturze. Po najechaniu na taska i wciśnięciu przycisku "3",
wybrany task otrzymywał etykietę "blocked". Analogicznie, przycisk "4"
nadawał etykietę "bug".

W Backlogu stworzyłem również dość specyficzną kartę, mianowicie
kartę zawierającą Definition of Done oraz Definition of Ready.
Definition of Done stanowi integralną część projektu w metodyce
Scrum. Określa kryteria, które musi spełnić zadanie, aby mogło być
uznane za wykonane. W moim przypadku uznałem, że takimi kryteriami
mogą być:
 - Implementacja funkcjonalności w kodzie
 - Przetestowanie każdej nowo wprowadzonej funkcjonalności
 - Udokumentowanie wprowadzonych zmian
Definition of Ready jest niewymaganą, choć często spotykaną praktyką.
Określa kryteria, które musi spełnić zadanie, aby można było zacząć
nad nim pracować. W moim projekcie zdefiniowałem je jako:
 - Zdefiniowanie założeń
 - Określenie zależności
 - W przypadku tworzeniu lub edytowaniu interfejsu, gotowa makieta szkieletowa #cite(<dor_and_dod>)

Kartę zaimplementowałem jako kartę szablonu z dwoma listami zadań, 
odpowiadającym obu definicjom.

#figure(
  image("media/07_dor_and_dod.png"),
  caption: [Definition of Done oraz Definition of Ready]
)

Do mojej tablicy dodałem także tzw. "Power-Ups", czyli rozszerzenia do Trello.
Pierwszym z nich było
#link("https://trello.com/power-ups/662f34cb2b798a8b6805cea6")[Agile Practice],
dodające wsparcie dla estymacji typu T-Shirt, Story Points lub osobogodziny.
W moim projekcie wykorzystałem Story Points, nadając je dla każdego taska.

#figure(
  image("media/08_story_points.png"),
  caption: [Rozszerzenie zadań o estymację Story Points]
)

Kolejnym dodanym przeze mnie "Power-Up'em" został
#link("https://trello.com/power-ups/55a5d916446f517774210004/github")[GitHub],
integrujący tablicę z tą właśnie platformą. Po zalogowaniu się przez konto 
GitHub, uzyskałem możliwość utożsamiania tasków z np. zgłoszeniami w GitHub 
Issues.

#figure(
  image("media/09_github_integration.png"),
  caption: [Dodanie zgłoszenia GitHub Issue do taska]
)

Taka integracja znacznie ułatwia i przyspiesza pracę w Trello, tworząc
wokół naszego projektu jeden spójny ekosystem.

#pagebreak()

= Wnioski

- _Spostrzeżenia_

Trello, mimo swej prostoty, oferuje naprawdę kompleksowe rozwiązania
w zakresie organizacji pracy projektowej. Poprawna implementacja metodyki
Scrum jest na tej platformie nie tylko osiągalna, ale też prosta i
w pełni funkcjonalna. Rozszerzenia ("power-ups") pozwalają na głęboką
integrację naszego projektu z zewnętrznymi systemami.

- _Osiągnięcia_

W ramach projektu udało mi się zaimplementować rozbudowaną tablicę Kanban
do pracy w ramach metodyki Scrum. Tablica pozwala na szybką i gładką
pracę, co bezpośrednio przekłada się na efektywność potencjalnego zespołu.
Co więcej, rozszerzyłem funkcjonalności Trello o estymację czasu pracy oraz
zintegrowałem utworzoną tablicę z zewnętrznym serwisem #box[(GitHub)].

- _Potencjał rozwoju_

Utworzona przeze mnie tablica mogłaby zostać wykorzystana w projekcie
Scrum. Świetnie nadaje się do kolaboratywnego tworzenia oprogramowania
oraz zarządzania zespołem inżynierskim. W przyszłości mogłaby zostać
głębiej zintegrowana z zewnętrznymi narzędziami, np. z Figmą. Trello
oferuje również możliwość automatyzacji, którą możnaby wykorzystać np.
w celu automatycznego archiwizowania zakończonych sprintów.

#pagebreak()

#bibliography("bibliography.yml", full: true)