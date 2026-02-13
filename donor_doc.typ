#let mission_heading = "Securing the future of crypto"
#let mission_paragraph = "SEAL is the industry's foremost security organization, trusted by major institutions and protocols alike. Our team of elite researchers and incident responders operates at the frontlines, generating actionable threat intelligence on threat actors, attack vectors, and emerging risks across the digital asset ecosystem."
#let initiatives = (
  (
    name: "SEAL Intel",
    description: "The hub for crypto threat intelligence. Our analysts identify, track, and disseminate intelligence on threat actors, attack campaigns, and emerging risks across the digital asset ecosystem.",
    image: "logos/intel.svg",
  ),
  (
    name: "SEAL 911",
    description: "The leading crypto incident response team. Real-world engagements with active threats generate first-hand intelligence that feeds directly into our threat data.",
    image: "logos/seal911.svg",
  ),
  (
    name: "Frameworks",
    description: "Open-source security frameworks built from hard-won operational experience, providing structured threat models and best practices for digital asset security.",
    image: "logos/framework.svg",
  ),
  (
    name: "Certifications",
    description: "A certification program for crypto security professionals, ensuring the practitioners generating our intelligence meet a rigorous baseline of expertise.",
    image: "logos/certifications.svg",
  ),
)
#let all-tiers-get = (
  "Full access to SEAL's OpenCTI threat intelligence platform.",
  "Quarterly threat briefings tailored to your organization's risk profile.",
  "Access to SEAL training sessions and threat landscape workshops.",
  "Direct line to SEAL's analyst team for intelligence inquiries.",
)
#let tier-data = (
  (
    name: "Paladin",
    recommendation: "for organizations leading the industry",
    image: "logos/paladin.png",
    perks: (
      "8x Membership to SEAL (Paladin Badge)",
      "8x SEAL Assembly Invitation with exclusive training tracks",
      "Custom threat reports tailored to your organization's exposure",
      "Dedicated analyst hours for bespoke intelligence requests",
      "Tabletop exercises with SEAL's incident response team",
      "Executive-ready threat landscape briefings",
    ),
    cost: "$1,000,000 per year",
  ),
  (
    name: "Vanguard",
    recommendation: "for large protocols and institutions",
    image: "logos/vanguard.png",
    perks: (
      "4x Membership to SEAL (Vanguard Badge)",
      "4x SEAL Assembly Invitation with hands-on training sessions",
      "Monthly threat briefings beyond the quarterly baseline",
      "Tabletop exercises with SEAL's incident response team",
    ),
    cost: "$400,000 per year",
  ),
  (
    name: "Sentinel",
    recommendation: "for teams entering the digital asset space",
    image: "logos/sentinel.png",
    perks: (
      "1x Membership to SEAL (Sentinel Badge)",
      "1x SEAL Assembly Invitation",
      "Access to SEAL Resources and Support",
    ),
    cost: "$100,000 per year",
  ),
)
#let nospace = v(0pt, weak: true)
#let seal-color = rgb("#4339db")
#let seal-white = rgb("#fefefe")
#set page(
  fill: seal-color,
  margin: (
    y: 0cm,
    x: 0cm,
  ),
)

#set text(font: ("TT hoves pro", "Roboto"), size: 24pt)


#set align(center + bottom)
#stack(
  image("logos/seal.svg", height: 10%),
  rect(
    inset: 40pt,
    fill: rgb(seal-color),
    width: 100%,
    height: 25%,
    align(horizon, stack(
      spacing: 20pt,
      text(
        mission_heading,
        size: 18pt,
        fill: seal-white,
        tracking: 0.5pt,
        weight: "medium",
      ),
      text(
        mission_paragraph,
        size: 14pt,
        fill: seal-white,
        tracking: 0.5pt,
        weight: "regular",
      ),
    )),
  ),

  align(horizon, rect(
    height: 60%,
    width: 125%,
    inset: 0pt,
    fill: rgb(seal-white),
    grid(
      columns: (40%, 40%),
      column-gutter: 0pt,
      row-gutter: 0pt,
      align: center,
      ..initiatives.map(initiative => rect(
        width: 100%,
        height: 50%,
        inset: 20pt,
        stroke: rgb("#4339db"),
        stack(
          spacing: 20pt,
          image(initiative.image, fit: "contain", height: 70pt),
          text(
            initiative.name,
            fill: seal-color,
            weight: "medium",
            kerning: true,
            tracking: 0.5pt,
          ),
          text(
            initiative.description,
            fill: seal-color,
            size: 12pt,
            weight: "light",
          ),
        ),
      ))
    ),
  )),
)

#pagebreak()



#set page(margin: (x: 0cm, y: 0cm))
#set align(center + top)
#rect(
  inset: 0pt,
  height: 140pt,
  outset: 0pt,
  image("hero-blue-bg-2.png", fit: "cover", width: 100%, height: 140pt),
  stroke: gradient.linear(rgb(seal-white), rgb(seal-color)),
)
#v(0pt, weak: true)
#rect(
  width: 100%,
  outset: 0pt,
  inset: (x: 40pt, y: 20pt),
  fill: rgb(seal-white),
  stroke: rgb(seal-white),
  stack(
    spacing: 20pt,
    align(left + top, text(
      "All members receive",
      fill: rgb(seal-color),
      size: 20pt,
      weight: "medium",
      tracking: 0.5pt,
    )),
    align(left + top, grid(
      columns: (50%, 50%),
      row-gutter: 16pt,
      column-gutter: 20pt,
      ..all-tiers-get.map(perk => stack(
        dir: ltr,
        spacing: 8pt,
        text("*", fill: rgb(seal-color), size: 16pt, weight: "bold"),
        text(
          perk,
          fill: rgb(seal-color),
          size: 13pt,
          weight: "light",
        ),
      ))
    )),
  ),
)
#for tier in tier-data {
  rect(
    outset: 0pt,
    height: 18%,
    width: 90%,
    radius: 5%,
    inset: 10pt,
    stroke: gradient.linear(rgb(seal-white), rgb(seal-color)),
    fill: rgb(seal-white),
    align(left + horizon, stack(
      dir: ltr,
      spacing: 10pt,
      circle(
        align(center + horizon, image(
          tier.image,
          width: 180%,
          height: 180%,
          fit: "contain",
        )),
        fill: gradient.linear(rgb("#eeeeee"), rgb(seal-white)),
        stroke: gradient.linear(rgb(seal-white), rgb("#deeeee")),
      ),
      stack(
        dir: ttb,
        spacing: 8pt,
        stack(
          dir: ltr,
          spacing: 10pt,

          text(
            tier.name,
            tracking: 1pt,
            weight: "regular",
            size: 20pt,
            fill: rgb(seal-color),
          ),
          text(
            tier.recommendation,
            tracking: 0pt,
            weight: "regular",
            size: 12pt,
            fill: rgb(seal-color),
          ),
        ),

        text(
          tier.cost,
          tracking: 0pt,
          weight: "light",
          size: 12pt,
          fill: rgb(seal-color),
        ),
        line(length: 69%, stroke: gradient.linear(
          rgb(seal-color),
          rgb("#eeeeee"),
        )),
        grid(
          row-gutter: 8pt,
          //columns: (33%,33%,),
          ..tier.perks.map(perk => text(
            perk,
            fill: rgb(seal-color),
            weight: 300,
            size: 11pt,
            baseline: 1pt,
          ))
        ),
      ),
    )),
  )
}
