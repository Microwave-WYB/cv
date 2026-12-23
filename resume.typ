#show heading: set text(font: ("Linux Biolinum", "DejaVu Sans", "Liberation Sans"))
#show link: underline

#set page(
  margin: (x: 0.9cm, y: 0.95cm),
)

#set par(justify: true, leading: 0.55em)
#set list(spacing: 0.42em)

#let chiline() = {v(-3pt); line(length: 100%); v(-5pt)}

= Yibo Wei

y2wei\@ucsd.edu |
#link("https://github.com/Microwave-WYB")[github.com/Microwave-WYB] |
#link("https://linkedin.com/in/yibo-wei-05616322a")[LinkedIn] |
#link("https://yibo-wei.com")[yibo-wei.com]

PhD candidate in Computer Science at UC San Diego (advised by Aaron Schulman). I build wireless measurement systems, reverse engineer proprietary protocols and firmware, and design scalable, verifiable agent pipelines.

== Publications
#chiline()

#link("https://bleauto.sysnet.ucsd.edu/")[*BLE Theft Auto: Evaluating the Security of Aftermarket BLE-based Automotive Remote Control Systems*] \
Jerry Yu\*, Yibo Wei\*, Sumanth Rao, Mohak Vaswani, Jefferson Chien, Christian Dameff, Nishant Bhaskar, and Aaron Schulman. *35th USENIX Security Symposium*, 2026. #h(1fr) \*Equal contribution
- All three USENIX artifact badges (Available, Functional, Reproduced); #link("https://www.cve.org/CVERecord?id=CVE-2026-18411")[CVE-2026-18411]
- Presented at DEF CON 34; covered by #link("https://www.wired.com/story/a-device-hidden-in-cars-across-the-us-leaves-them-vulnerable-to-hacking-and-paralysis-patch-it-now/")[WIRED] and BBC News

== Research Experience (UC San Diego)
#chiline()

*Wireless Wiki: Large-Scale Wireless Security Observatory* (paper in preparation) #h(1fr) Feb. 2024 to Present
- Built a longitudinal wireless measurement platform capturing 17 months of raw field broadcasts
- Designed a low-cost, scalable sandboxed agent fleet for automated device attribution and security triage
- Created a knowledge base of 1,100+ wireless products (3× prior coverage) with automated evidence evaluation that grades primary-source support for every claim and re-scores the full corpus in minutes when criteria change
- Found and responsibly disclosed hardware-verified flaws in commercial refrigeration and clinical devices

*BLE Theft Auto: Aftermarket Vehicle-Control Security* #h(1fr) 2024 to 2026
- Developed an unsupervised clustering pipeline over raw wireless captures to isolate unknown controllers
- Built a geospatial statistical estimator validated against manufacturer sales (2.9M vehicles)
- Reverse engineered proprietary authentication protocols across 6 vehicle-control systems from apps and firmware
- Automated a deterministic source-to-paper build pipeline reproducing every figure and artifact in one command

*SciTra: Benchmarking Scientific Decision-Making in AI Agents* #h(1fr) Aug. 2026 to Present
- Engineered a sandboxed evaluation runtime that runs AI agents in isolated workspaces and logs full trajectories
- Designed a declarative task format and automated rubric verification for open-ended research benchmarks

*BLE-VM: Virtual Wireless Protocol Lab* #h(1fr) Dec. 2026 to Present
- Built a multi-process virtual radio simulator emitting structured traces compatible with field captures
- Bridged virtual protocol simulations to physical phones for repeatable dynamic protocol testing

*VAAS (Victim as a Service): Automated Scam Honeypot* #h(1fr) Mar. 2026 to Present
- Built a scalable conversational honeypot capturing full interaction traces for social-engineering measurement

== Industry Experience
#chiline()

*Zoox: Software Engineer Intern, Firmware Tools* #h(1fr) June 2026 to Sept. 2026
- Built structured validation data pipelines replacing manual log inspection for firmware failure triage
- Identified and responsibly disclosed a security vulnerability with the Product Security team through remediation

== Education & Skills
#chiline()

*Ph.D. in Computer Science and Engineering*, UC San Diego (expected 2028) #h(1fr) Sept. 2023 to Present \
*B.S. in Computer Science and Engineering*, UC San Diego #h(1fr) Sept. 2019 to June 2023

#v(4pt)
*Methods & Tools:* wireless measurement, statistical deployment estimation, protocol and binary reverse engineering (jadx, Ghidra, ILSpy), geospatial analysis (PostGIS, OpenStreetMap), sandboxed agent pipelines (MCP, Docker); Rust, Python, C, Kotlin

*Course awards:* 1st place, CSE 123 Computer Networks (IP router in C, Spring 2022); 1st place, CSE 190 Embedded Systems (lowest-power BLE tracker on STM32 in C, Fall 2023)

*Teaching:* TA for CSE 124/224 Networked Services (Spring 2025); built distributed-sorting assignment and containerized autograder for 500+ students
