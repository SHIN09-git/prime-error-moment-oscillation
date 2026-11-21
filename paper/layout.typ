#let ink = rgb("#202b31")
#let teal = rgb("#115f62")
#let muted = rgb("#546268")
#let authorline = [GPT-6.2 Astra #h(1.5em) JIN HANZHE]
#let theorem(label, body) = block(width: 100%, fill: rgb("#edf4f3"),
  stroke: (left: 1.5pt + teal), inset: (x: 9pt, y: 7pt),
  [#text(weight: "bold", fill: teal)[#label] #h(.4em) #body])
#let sub(t) = block(sticky: true, above: 0.65em, below: 0.3em, text(weight: "bold", fill: teal)[#t])
#let layout(lang, title, running, body) = {
  set document(title: title, author: ("GPT-6.2 Astra", "JIN HANZHE"),
    description: if lang=="zh" {"素数定理误差的高阶矩、复现轮廓与四阶矩振荡证书"} else {"Higher moments of the prime number theorem error, recurrent profiles and a certified fourth-moment separation."})
  set page(width: if lang=="zh" {170mm} else {185mm}, height: if lang=="zh" {222mm} else {244mm},
    margin: (x: 15mm, top: 17mm, bottom: 15mm),
    header: context if counter(page).get().first()>1 {text(size:8.2pt,fill:muted)[#running #h(1fr) GPT-6.2 Astra · JIN HANZHE]},
    footer: context align(right,text(size:8.5pt,fill:muted,counter(page).display("1"))))
  set text(font: if lang=="zh" {("Libertinus Serif", sys.inputs.at("cjk",default:"SimSun"))} else {"Libertinus Serif"},
    lang: lang,size: if lang=="zh" {11.2pt} else {11.6pt},fill:ink)
  set par(justify:true,leading:0.63em,spacing:0.52em)
  set heading(numbering:"1.")
  show heading.where(level:1): set text(size:16pt,weight:"bold")
  show heading.where(level:1): set block(above:.7em,below:.65em)
  set math.equation(numbering:"(1)")
  show math.equation.where(block:true): set block(above:.48em,below:.48em)
  text(size:8.5pt,fill:muted)[#if lang=="zh" [解析数论 · 研究预印本] else [ANALYTIC NUMBER THEORY · RESEARCH PREPRINT] #h(1fr) #if lang=="zh" [2026 年 11 月 22 日] else [22 November 2026]]
  v(4mm)
  text(size: if lang=="zh"{21pt}else{22pt},weight:"bold")[#title]
  v(3mm)
  text(size:12pt,fill:teal)[#authorline]
  v(3mm)
  body
}
#let dd = math.dif
