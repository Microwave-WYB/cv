#show heading: set text(font: ("Linux Biolinum", "DejaVu Sans", "Liberation Sans"))
#show link: underline

#set page(
  margin: (x: 0.9cm, y: 1.2cm),
)

#set par(justify: true, leading: 0.55em)
#set list(spacing: 0.55em)

#let chiline() = {v(-3pt); line(length: 100%); v(-5pt)}

= Yibo Wei

y2wei\@ucsd.edu |
#link("https://github.com/Microwave-WYB")[github.com/Microwave-WYB] |
#link("https://linkedin.com/in/yibo-wei-05616322a")[LinkedIn] |
#link("https://yibo-wei.com")[yibo-wei.com]

PhD candidate in Computer Science at UC San Diego, advised by Aaron Schulman. I study the security of Bluetooth Low Energy ecosystems and design the measurement systems needed to evaluate them at population scale: data collection pipelines, analysis platforms, and reproducible research infrastructure that turn real-world observations into verifiable security findings.

== Publications
#chiline()

#link("https://bleauto.sysnet.ucsd.edu/")[*BLE Theft Auto: Evaluating the Security of Aftermarket BLE-based Automotive Remote Control Systems*] \
Jerry Yu\*, Yibo Wei\*, Sumanth Rao, Mohak Vaswani, Jefferson Chien, Christian Dameff, Nishant Bhaskar, and Aaron Schulman. *35th USENIX Security Symposium*, 2026. #h(1fr) \*Equal contribution
- All three USENIX artifact badges (Available, Functional, Reproduced); #link("https://www.cve.org/CVERecord?id=CVE-2026-18411")[CVE-2026-18411]
- Presented at DEF CON 34; covered by WIRED and BBC News

== Talks
#chiline()

*Toward a Continuous, Ecosystem-Scale Bluetooth Security Observatory* #h(1fr) Oct. 2026 \
CNS Research Review, UC San Diego

== Research Experience
#chiline()

*BLE Theft Auto: Aftermarket Vehicle-Control Security* #h(1fr) 2024 to 2026 \
Co-lead, UC San Diego
- Designed the study methodology for evaluating pairing, authentication, and encryption across 6 aftermarket BLE vehicle-control systems, identifying critical vulnerabilities in 3 that expose an estimated 2.9 million vehicles
- Developed a population-estimation method that combines crowdsourced BLE wardriving data with vehicle-registration statistics to measure vulnerability exposure at fleet scale, rather than reporting per-device findings alone
- Reverse engineered proprietary application-layer security protocols and built working attacks demonstrating unauthorized vehicle control, validating that the protocol flaws were exploitable end to end
- Designed a deterministic source-to-paper build system (versioned inputs, one-command reproduction of paper and artifacts) so every result in the paper could be independently reproduced
- Coordinated responsible disclosure with affected vendors, prompting security improvements to a widely deployed system

*Bluetooth Security Observatory* #h(1fr) Feb. 2024 to Present \
UC San Diego
- Architected an end-to-end platform for collecting and analyzing BLE advertisements at ecosystem scale (10M+ advertisements), structured as a pipeline of collection, ingest, storage, and geospatial analysis stages with version-controlled schema migrations
- Designed the storage and query layer around PostGIS and OpenStreetMap data so device populations could be estimated along road networks and by region, supporting exposure measurement rather than raw packet inspection
- Built the Android collection app as a programmable BLE platform: a scripting interface defines custom central and peripheral behavior, turning commodity phones into configurable scanners and test devices
- Presented the observatory design (observe, investigate, validate, monitor) at the CNS Research Review as a path from one-off manual investigations to continuous ecosystem monitoring

*BLE-VM: Programmable Virtual BLE Environment* #h(1fr) 2025 to Present
- Designed a virtual BLE environment in which a spoofed device's advertising, GATT services, and authentication flow are defined in scripts, decoupling protocol experiments from physical hardware
- Structured the system as a platform-independent core with thin Android and Linux execution layers, so the same device script runs in the lab and in the field

== Industry Experience
#chiline()

*Zoox: Software Engineer Intern, Firmware Tools* #h(1fr) June 2026 to Sept. 2026
- Designed data pipelines that transform raw vehicle firmware validation outputs into structured, queryable tables, giving engineers a single data foundation for failure investigation instead of per-run log files
- Modeled validation data around failure classification and root-cause triage, cutting the manual work needed to localize build failures and enabling future automated triage
- Identified a security vulnerability during firmware-tools development and coordinated responsible disclosure with the Product Security team through investigation and remediation

== Projects
#chiline()

*VAAS (Victim as a Service): LLM Scam Honeypot* #h(1fr) Mar. 2026 to Present
- Designed an LLM-driven honeypot platform that poses as a scam victim and conducts automated conversations with scammers at scale, turning ephemeral chat interactions into a structured dataset for studying scam operations
- Structured the system so every conversation is captured with its full interaction context, enabling repeatable analysis of scam strategies, scripts, and escalation patterns across campaigns rather than one-off anecdotes
- Built the platform end to end (Rust service backend, operator frontend, messaging-channel integration) as reusable research infrastructure for social-engineering measurement

*Teaching Assistant, CSE 124/224 Networked Services* #h(1fr) Spring 2025
- Built the distributed-sorting assignment, autograder, and containerized grading infrastructure for 500+ students

== Education
#chiline()

*University of California, San Diego* #h(1fr) Sept. 2023 to Present \
Ph.D. in Computer Science and Engineering (expected 2028), advisor Aaron Schulman #h(1fr) La Jolla, CA

*University of California, San Diego* #h(1fr) Sept. 2019 to June 2023 \
B.S. in Computer Science and Engineering #h(1fr) La Jolla, CA
