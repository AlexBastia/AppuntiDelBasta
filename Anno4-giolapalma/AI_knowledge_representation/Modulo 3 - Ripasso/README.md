# FAIKR · Modulo 3

Fundamentals of Artificial Intelligence and Knowledge Representation, corso 91248, UniBo 2026/27. Modulo di Roberta Calegari.

## Verifica su Virtuale · 17 dicembre 2026

Ho confrontato le sezioni [Uncertainty and Probabilistic Reasoning](https://virtuale.unibo.it/course/section.php?id=869295) e [Exercises & Exams](https://virtuale.unibo.it/course/section.php?id=869296) con la cartella locale `module 3`. Tutti i **12 PDF** visibili hanno un riscontro locale per titolo, contenuto identificativo e dimensione arrotondata mostrata da Virtuale. La numerazione delle slide di Lecture 2 e la copertina confermano che la copia con `2025` nel nome è per Fall 2026. La verifica riguarda l'indice pubblicato e le copie locali, senza confronto degli hash con il server. Le registrazioni Panopto e i link esterni restano consultabili da Virtuale.

| Argomento | Copertura di appunti e ripasso |
|---|---|
| Lezioni 0–1 · incertezza, probabilità, inferenza dalla congiunta, indipendenza e Bayes | Appunti locali, capitoli 1–2. Mazzo su ragionamento probabilistico. |
| Lezioni 2–3 · DAG, CPT, fattorizzazione, d-separazione, Markov blanket, costruzione, causalità, noisy-OR, reti ibride e dinamiche, reti di Markov | Appunti locali, capitolo 3. Mazzo su ragionamento probabilistico. |
| Lezioni 4–5 · enumerazione, eliminazione di variabili, prior e rejection sampling, likelihood weighting, Gibbs | Appunti locali, capitoli 4–5. Mazzo su inferenza. |
| Esercizi prima e seconda parte, simulazione Smart greenhouse | Le consegne sono nei PDF. Il mazzo aggiuntivo riprende passaggi selezionati degli esercizi e tutte le sei domande del mock. |
| HMM e incertezza nei Foundation Models | Sono citati nel [programma pubblico](https://www.unibo.it/en/study/course-units-transferable-skills-moocs/course-unit-catalogue/course-unit/2026/530654). Su Virtuale la lezione 3 tratta le reti dinamiche e l'assunzione di Markov. Nell'indice delle due sezioni non compare un file dedicato agli HMM o alla stima di incertezza nei Foundation Models. Le tre carte su questi argomenti sono etichettate come approfondimenti del syllabus. |

## Flashcard Anki · 169 carte

- [anki-m3-casi-e-simulazione.txt](Anki/anki-m3-casi-e-simulazione.txt) · 26 carte
- [anki-m3-inferenza.txt](Anki/anki-m3-inferenza.txt) · 57 carte
- [anki-m3-ragionamento-probabilistico.txt](Anki/anki-m3-ragionamento-probabilistico.txt) · 86 carte

Importa i file da **File → Importa**. Sono file di testo UTF-8 con tabulazioni, tipo Basic, HTML attivo e mazzo in terza colonna. Se hai già importato i due mazzi originali, ti basta il file aggiuntivo `anki-m3-casi-e-simulazione.txt`.

## ChatGPT e Gemini

Ho configurato le istruzioni di ripasso e caricato i tre PDF, questo indice e i tre mazzi Anki nei due spazi di studio.

- [Progetto ChatGPT · FAIKR · Modulo 3](https://chatgpt.com/g/g-p-6b23e75682b081919e7127519653bdc0/project?tab=sources) · memoria limitata al progetto.
- [Notebook Gemini · FAIKR · Modulo 3](https://gemini.google.com/notebook/0e1ada35-d720-4295-9aa2-f9c8113eda93) · modalità «Studia e impara». [Pannello delle fonti e Studio](https://notebooklm.google.com/notebook/0e1ada35-d720-4295-9aa2-f9c8113eda93)

Per iniziare prova «Interrogami su d-separazione, una domanda per volta» oppure «Fammi svolgere Smart greenhouse in modalità esame». Le [istruzioni del tutor](Istruzioni-tutor.txt) sono disponibili anche come file di testo.

## Indice delle fonti

Le pagine qui sotto sono quelle del PDF raccolto. Le slide originali conservano la numerazione a piè di pagina e possono presentare più pagine per la stessa slide.

### [01-Lucidi.pdf](Fonti/01-Lucidi.pdf)

| Risorsa su Virtuale | File locale di origine | Pagine nel PDF |
|---|---|---:|
| [Introduzione al modulo](https://virtuale.unibo.it/mod/resource/view.php?id=2492934) | `13-Lecture0-FAIKR_M3_course_slides_2026.pdf` | 1–9 |
| [Incertezza e ragionamento probabilistico](https://virtuale.unibo.it/mod/resource/view.php?id=2432619) | `14-Lecture1-FAIKR_M3_course_slides_2026.pdf` | 10–80 |
| [Rappresentazione delle reti bayesiane](https://virtuale.unibo.it/mod/resource/view.php?id=2432613) | `15-Lecture2-FAIKR_M3_course_slides_2025.pdf` | 81–152 |
| [Costruzione delle reti bayesiane](https://virtuale.unibo.it/mod/resource/view.php?id=2432614) | `12-FAIKR_M3_course_slides_2026-lecture3.pdf` | 153–251 |
| [Inferenza esatta](https://virtuale.unibo.it/mod/resource/view.php?id=2432615) | `FAIKR_M3_course_slides_2026-no-sol.pdf` | 252–299 |
| [Inferenza approssimata](https://virtuale.unibo.it/mod/resource/view.php?id=2432616) | `FAIKR_M3_course_slides_2026-lect5.pdf` | 300–349 |

### [02-Esercizi-e-mock.pdf](Fonti/02-Esercizi-e-mock.pdf)

| Risorsa su Virtuale | File locale di origine | Pagine nel PDF |
|---|---|---:|
| [Esercizi, prima parte](https://virtuale.unibo.it/mod/resource/view.php?id=2548599) | `30-ExerciseFirstPart.pdf` | 1–14 |
| [Esercizi, seconda parte](https://virtuale.unibo.it/mod/resource/view.php?id=2432617) | `FAIKR_M3_course_slides_2026-exercise2.pdf` | 15–36 |
| [Mock exam, Smart greenhouse](https://virtuale.unibo.it/mod/resource/view.php?id=2579438) | `FAIKR_M3_Mock_Exam.pdf` | 37–38 |

### [03-Soluzioni.pdf](Fonti/03-Soluzioni.pdf)

| Risorsa su Virtuale | File locale di origine | Pagine nel PDF |
|---|---|---:|
| [Inferenza esatta, versione con soluzione](https://virtuale.unibo.it/mod/resource/view.php?id=2555720) | `FAIKR_M3_course_slides_2026-solution.pdf` | 1–63 |
| [Esercizi, prima parte con soluzioni](https://virtuale.unibo.it/mod/resource/view.php?id=2548544) | `31-ExerciseFirstPart-Solutions.pdf` | 64–109 |
| [Mock exam, soluzioni](https://virtuale.unibo.it/mod/resource/view.php?id=2579461) | `FAIKR_M3_Mock_Exam_Solutions.pdf` | 110–112 |

## Altre risorse del modulo

- [AIMA · esercizi sulle reti bayesiane](https://virtuale.unibo.it/mod/url/view.php?id=2432624)
- [AIMA · esercizi sulla quantificazione dell'incertezza](https://virtuale.unibo.it/mod/url/view.php?id=2432625)
- [AIMA · risorsa Pearson](https://virtuale.unibo.it/mod/url/view.php?id=2432627)
- [Registrazioni Panopto del corso](https://virtuale.unibo.it/mod/url/view.php?id=2432537)
