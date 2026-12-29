"""Forrásjegyzék. Kulcs → leírás. Csak az marad benne, amire a szöveg hivatkozik (a linter ellenőrzi)."""

TAO = "https://terrytao.wordpress.com"
XENA = "https://xenaproject.wordpress.com"

F = {
    # a nyelv és a rendszer
    "demoura2021": "de Moura, L. – Ullrich, S.: The Lean 4 Theorem Prover and Programming Language. *Automated Deduction, CADE 28*, 2021, 625-635. doi 10.1007/978-3-030-79876-5_37",
    "demoura2026": "de Moura, L.: *The State of Lean.* Előadás, Lean Together, 2026. január. https://leodemoura.github.io/files/LeanTogether2026.pdf",
    "froroad": "Lean FRO: *The Lean FRO Year 4, Part 1 Roadmap.* 2026. szeptember – 2027. február. https://lean-lang.org/fro/roadmap/y4-1/",
    "carneiro2019": "Carneiro, M.: *The Type Theory of Lean.* Szakdolgozat, Carnegie Mellon University, 2019. https://github.com/digama0/lean-type-theory/releases/download/v1.0/main.pdf",
    "arena": "Lean Kernel Arena. Magok összehasonlítása közös próbafájlokon. https://arena.lean-lang.org/",
    "halmosgap": "A Mathlib szerzői: *Mathlib/MeasureTheory/Group/Prod.lean.* A `measure_lintegral_div_measure` tétel leírása. A bírált hely: Halmos, P. R.: *Measure Theory.* Van Nostrand, 1950, 60. szakasz, A tétel. https://github.com/leanprover-community/mathlib4/blob/v4.37.1/Mathlib/MeasureTheory/Group/Prod.lean",
    # a hibák nyara, megbízhatóság
    "postmortem": "de Moura, L.: *Postmortem for Kernel Soundness Bug #14576.* 2026. augusztus 1. https://leodemoura.github.io/blog/2026-8-1-postmortem-for-kernel-soundness-bug-14576/",
    "hales2026": f"Hales, T.: *What Mathematicians Should Know about the Lean Theorem Prover. Questions of Reliability and AI.* Vendégírás Terence Tao blogján, 2026. október 9. {TAO}/2026/10/09/what-mathematicians-should-know-about-the-lean-theorem-proverquestions-of-reliability-and-ai/",
    "thompson1984": "Thompson, K.: Reflections on Trusting Trust. *Communications of the ACM*, 27 (1984) 8, 761-763. doi 10.1145/358198.358210",
    # elmélet, történet
    "howard1980": "Howard, W. A.: The Formulae-as-Types Notion of Construction. In: Seldin, J. P. – Hindley, J. R. (szerk.): *To H. B. Curry. Essays on Combinatory Logic, Lambda Calculus and Formalism.* Academic Press, 1980, 479-490. A kézirat 1969-ből való.",
    "hoare1969": "Hoare, C. A. R.: An Axiomatic Basis for Computer Programming. *Communications of the ACM*, 12 (1969) 10, 576-580. doi 10.1145/363235.363259",
    "geuvers2009": "Geuvers, H.: Proof Assistants. History, Ideas and Future. *Sadhana*, 34 (2009) 1, 3-25. doi 10.1007/s12046-009-0001-5",
    "wiedijk": "Wiedijk, F.: *Formalizing 100 Theorems.* Élő jegyzék, 2026. decemberi állapot. https://www.cs.ru.nl/~freek/100/",
    # nagy vállalkozások
    "flyspeck": "Hales, T. és mtsai: A Formal Proof of the Kepler Conjecture. *Forum of Mathematics, Pi*, 5 (2017), e2. doi 10.1017/fmp.2017.1",
    "scholze2020": f"Scholze, P.: *Liquid Tensor Experiment.* Xena, 2020. december 5. {XENA}/2020/12/05/liquid-tensor-experiment/",
    "lte": "Mathlib community: *Completion of the Liquid Tensor Experiment.* 2022. július 15. https://leanprover-community.github.io/blog/posts/lte-final/",
    "pfrquanta": "Sloman, L.: ‘A-Team’ of Math Proves a Critical Link Between Addition and Sets. *Quanta Magazine*, 2023. december 6. https://www.quantamagazine.org/a-team-of-math-proves-a-critical-link-between-addition-and-sets-20231206/",
    "dillies2022": "Dillies, Y. – Mehta, B.: Formalising Szemerédi’s Regularity Lemma in Lean. *Interactive Theorem Proving, ITP 2022*, LIPIcs 237, 9:1-9:19. https://drops.dagstuhl.de/storage/00lipics/lipics-vol237-itp2022/LIPIcs.ITP.2022.9/LIPIcs.ITP.2022.9.pdf",
    "equational": "Bolan, M. és mtsai: *The Equational Theories Project. Advancing Collaborative Mathematical Research at Scale.* 2025. https://arxiv.org/abs/2512.07087",
    # 2024–2026: géppel írt bizonyítások
    "alphaproof": "AlphaProof and AlphaGeometry teams: *AI Achieves Silver-Medal Standard Solving International Mathematical Olympiad Problems.* Google DeepMind, 2024. július 25. https://deepmind.google/blog/ai-solves-imo-problems-at-silver-medal-level/",
    "xenaerdos": f"*Formalization of Erdős Problems.* Xena, 2025. december 5. {XENA}/2025/12/05/formalization-of-erdos-problems/",
    "buzzardflt": f"Buzzard, K.: *FLT: Anthropic Has Beaten Me to It.* Xena, 2026. szeptember 4. {XENA}/2026/09/04/flt-anthropic-has-beaten-me-to-it/",
    "buzzardnov": f"Buzzard, K.: *“…and the Proof Is Checked in Lean”.* Xena, 2026. november 12. {XENA}/2026/11/12/and-the-proof-is-checked-in-lean/",
    "reorg": f"*A Modern Reorganization of Mathematics.* Xena, 2026. november 11. {XENA}/2026/11/11/a-modern-reorganization-of-mathematics/",
    "lost": "Bastounis, A. – Circelli, F. – Hansen, A. C.: *Navier–Stokes Lost in Translation. Why Lean Verification of AI Autoformalisation Does Not Guarantee Correct Natural Language Proofs.* 2026. https://arxiv.org/abs/2610.08144",
    "tao2026": f"Tao, T.: *Unforced Euler Singularity, Unforced Navier-Stokes Singularity, and the Generalized Riemann Hypothesis.* 2026. november 20. {TAO}/2026/11/20/unforced-euler-singularity-unforced-navier-stokes-singularity-and-the-generalized-riemann-hypothesis/",
    # szoftver
    "fdiv": "Wikipedia: *Pentium FDIV Bug.* https://en.wikipedia.org/wiki/Pentium_FDIV_bug",
    "sel4szam": "Trustworthy Systems: *L4.verified. Numbers.* https://trustworthy.systems/projects/OLD/l4.verified/numbers",
    "comparator": "Lean FRO: *Comparator Live.* https://comparator.live.lean-lang.org/ (a próba napja: 2026. december 29.)",
    "calculemus": "Alonso, J. A.: *Calculemus. Retos semanales de demostración en Lean 4.* https://jaalonso.github.io/calculemus/",
    "elte": "ELTE Informatikai Kar: *Típuselmélet kutatócsoport.* https://www.inf.elte.hu/content/tipuselmelet-kutatocsoport.t.5875, és a *Típuselmélet* tárgy leírása",
    "sel4": "Klein, G. és mtsai: seL4. Formal Verification of an OS Kernel. *22nd ACM Symposium on Operating Systems Principles*, 2009, 207-220. doi 10.1145/1629575.1629596",
    "cedar": "Lean FRO: *Lean Powers Secure Software at AWS. Cedar’s Journey with Verified Development.* https://lean-lang.org/use-cases/cedar/",
    "cedarbizonyitas": "Hicks, M.: *How We Built Cedar with Automated Reasoning and Differential Testing.* Amazon Science, 2023. https://www.amazon.science/blog/how-we-built-cedar-with-automated-reasoning-and-differential-testing",
    "symcrypt": "Microsoft Research: *Rewriting SymCrypt in Rust to Modernize Microsoft’s Cryptographic Library.* 2025. https://www.microsoft.com/en-us/research/blog/rewriting-symcrypt-in-rust-to-modernize-microsofts-cryptographic-library/",
    # a számlaszám
    "bankszamla": "Money.hu tudástár: *Elrontottad a bankszámlaszámot? Így ellenőrizd!* https://tudastar.money.hu/ismerteto/mi-tortenik-ha-elrontom-a-bankszamlaszamot-igy-ellenorizd-a-bankszamlaszam-helyesseget/",
    "mnbiban": "Forgács M.: *IBAN-képző, -ellenőrző.* Magyar Nemzeti Bank, 2002. május 16. https://www.mnb.hu/letoltes/iban-ellenorzoszam-hu.pdf",
}

AJANLOTT = [
    "Avigad, J. – de Moura, L. – Kong, S. – Ullrich, S.: *Theorem Proving in Lean 4.* https://lean-lang.org/theorem_proving_in_lean4/ A rendszer alapkönyve, az elejétől építkezik.",
    "Christiansen, D. T.: *Functional Programming in Lean.* https://lean-lang.org/functional_programming_in_lean/ Programozónak, bizonyításról csak a végén.",
    "Avigad, J. – Massot, P.: *Mathematics in Lean.* https://leanprover-community.github.io/mathematics_in_lean/ Feladatokon át tanít, a Mathlibre támaszkodva.",
    "Macbeth, H.: *The Mechanics of Proof.* https://hrmacbeth.github.io/math2001/ Első éves bizonyítástan, ahol minden feladatot a gép javít.",
    "Paulino, A. és mtsai: *Metaprogramming in Lean 4.* https://leanprover-community.github.io/lean4-metaprogramming-book/ Saját nyelvtan, saját taktika.",
    "*The Lean Language Reference.* https://lean-lang.org/doc/reference/latest/ Ha a pontos szabály kell.",
    "Buzzard, K. – Pedramfar, M.: *Natural Number Game.* https://adam.math.hhu.de/ Játék a böngészőben, a legjobb első óra.",
    "The mathlib Community: The Lean Mathematical Library. *Certified Programs and Proofs*, 2020, 367-381. doi 10.1145/3372885.3373824. Hogyan épül föl egy könyvtár, amelyet ezren írnak.",
    "Aigner, M. – Ziegler, G. M.: *Bizonyítások a Könyvből.* Typotex, 2009. Erdős Pál elképzelt könyvének földi változata.",
]

# az ábrákhoz használt adatok: melyik ábra, mi, honnan
ADATOK = [
    ["sebesség (21. fejezet), szálak (22. fejezet)", "a könyv mérései", "saját mérés, Apple M2, 2026. december"],
    ["idővonal (19. fejezet)", "a hiba és a javítások napjai", "de Moura beszámolója és Hales írása"],
    ["mappák (30. fejezet)", "a könyvtár mappáinak mérete", "Mathlib 4.37.1, saját mérés a forráson"],
    ["nevek (33. fejezet)", "hány fájlban szerepel a név", "Mathlib 4.37.1, saját számlálás a forráson"],
    ["vállalkozások (34. fejezet)", "a befejezés éve", "a fejezetben idézett közlemények"],
    ["százas lista (34. fejezet)", "ellenőrzött tételek száma", "Wiedijk jegyzéke, 2026. december"],
    ["családfa (38. fejezet)", "indulási évek, hatások", "Geuvers áttekintése, a rendszerek saját lapjai"],
    ["első előzék", "8785 fájl, és mi mire épül", "Mathlib 4.37.1, saját számítás a forráson"],
    ["hátsó előzék", "a záró tétel a mag szemével", "a Lean 4.37.1 kiírása"],
]
