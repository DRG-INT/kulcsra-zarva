#set page(width: 361.5mm, height: 246mm, margin: 0mm, fill: rgb("#15202a"))
#set document(title: "Kulcsra zárva, borító", author: "Lizicska Péter Pál")
#set text(font: "Recursive Sans", lang: "hu", fill: rgb("#fbf9f3"), hyphenate: false)
#set par(justify: false)
#place(top + left, image("/03_KEPEK_RENDEREK/kesz/hatkep.jpg", width: 176mm))
#place(top + left, dx: 185.5mm, image("/03_KEPEK_RENDEREK/kesz/boritokep.jpg", width: 176mm))
#place(top + left, dx: 173mm, rect(width: 15.5mm, height: 247mm, fill: rgb("#98321a")))
#place(top + left, dx: 204.5mm, dy: 16mm, text(size: 14pt, weight: 500)[Lizicska Péter Pál])
#place(top + left, dx: 203.5mm, dy: 27mm, text(top-edge: "cap-height", bottom-edge: "baseline", size: 58pt, weight: 800)[Kulcsra zárva])
#place(top + left, dx: 204.5mm, dy: 47mm, text(size: 14pt, weight: 500)[Könyv a Lean nyelvről és a gépi bizonyításról])
#place(top + left, dx: 21mm, dy: 19mm, block(width: 134.0mm)[
  #text(size: 19pt, weight: 800, fill: rgb("#f6c65b"))[Kinek hiszel el egy bizonyítást?]
  #v(2mm)
  #set text(font: "Konyv Serif", size: 11.8pt)
  #set par(leading: 0.68em, spacing: 1.05em)
  A Lean programnyelv és bizonyításellenőrző egyszerre. Az állítás a zár, a bizonyítás a kulcs, és egy kicsi, buta, megvesztegethetetlen szerkezet mondja meg, hogy fordul-e.

Harminckilenc fejezet az első bezárt ajtótól a gépek írta bizonyításokig. Minden példa lefutott, és a gép válasza ott áll alatta. A fejezetek végén tételjegyzék mondja meg, mi biztos, mi valószínű, és mi nyitott.

A függelékben puskalap, hibaüzenetek, átállás Pythonról, Haskellről és Rocqról, meg huszonnégy feladat megoldással.

  #v(2mm) #text(font: "Recursive Sans", size: 10.6pt, weight: 500)[Minősítés: doktrína]
])
#place(top + left, dx: 173mm, dy: 0mm, box(width: 15.5mm, height: 246mm, align(center + horizon, rotate(90deg, reflow: true, box(width: 206mm)[#set align(horizon)
#text(size: 17.0pt, weight: 800)[Kulcsra zárva] #h(1fr) #text(size: 12.0pt)[Lizicska Péter Pál]]))))
