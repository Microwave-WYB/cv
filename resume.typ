#show heading: set text(font: ("Linux Biolinum", "DejaVu Sans", "Liberation Sans"))
#show link: underline

#set page(
  margin: (x: 0.9cm, y: 1.2cm),
)

#set par(justify: true, leading: 0.56em)
#set list(spacing: 0.5em)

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
- Built an end-to-end wireless measurement stack: Kotlin Android scanner with a Rust core doing offline device recognition, feeding 17 months of raw field broadcasts into a Python, Postgres/PostGIS, and S3 ingestion pipeline
- Engineered a low-cost, high-concurrency agent fleet: ephemeral JIT Docker runners behind a stateless Node/TypeScript MCP gateway with Postgres lease queues, idempotent replay, and credential/rate-limit isolation
- Created a knowledge base of 1,100+ wireless products (3× prior coverage) with automated evidence evaluation that grades primary-source support for every claim and re-scores the full corpus in minutes when criteria change
- Found and responsibly disclosed hardware-verified flaws in commercial refrigeration and clinical devices

*BLE Theft Auto: Aftermarket Vehicle-Control Security* #h(1fr) 2024 to 2026
- Built an unsupervised clustering pipeline over raw wireless captures to isolate unknown automotive controllers
- Built an on-road geospatial statistical estimator over crowdsourced wardriving data, validated against Rivian's public sales figures (2.9M exposed vehicles)
- Reverse engineered proprietary authentication protocols across 6 vehicle-control systems from mobile apps and firmware, demonstrating end-to-end unauthorized control and coordinating vendor fixes
- Automated a deterministic source-to-paper build pipeline reproducing every figure and artifact in one command

*SciTra: Benchmarking Scientific Decision-Making in AI Agents* #h(1fr) Aug. 2026 to Present
- Built a Rust evaluation runtime (`scitra`) that runs multiple AI agent harnesses in isolated Docker workspaces, scores deliverables against private rubrics, and archives immutable trajectories
- Designed a declarative task format with admission checks, plus an offline trajectory workbench and run dashboard

#block(breakable: false)[
*BLE-VM: Virtual Wireless Protocol Lab* #h(1fr) Dec. 2026 to Present
- Built a multi-process virtual radio simulator in Rust with an embedded QuickJS engine so programmable device roles run in Rust or TypeScript and emit traces compatible with field captures
- Bridged virtual protocol simulations to physical Android phones (Pixel 9a) so the same protocol tests run against virtual peers and live hardware
]

#block(breakable: false)[
*VAAS (Victim as a Service): Automated Scam Honeypot* #h(1fr) Mar. 2026 to Present
- Built an end-to-end LLM scam honeypot platform (Rust service backend, operator web frontend, messaging-channel integrations) that converses with scammers at scale and records full interaction traces
]

#block(breakable: false)[
== Industry Experience
#chiline()

*Zoox: Software Engineer Intern, Firmware Tools* #h(1fr) June 2026 to Sept. 2026
- Built structured validation data pipelines replacing manual per-run log inspection for vehicle firmware failure triage
- Modeled validation outputs around failure classification and root-cause localization to accelerate build triage
- Identified and responsibly disclosed a security vulnerability with the Product Security team through remediation
]

#block(breakable: false)[
== Education & Skills
#chiline()

*Ph.D. in Computer Science and Engineering*, UC San Diego (expected 2028) #h(1fr) Sept. 2023 to Present \
*B.S. in Computer Science and Engineering*, UC San Diego #h(1fr) Sept. 2019 to June 2023

#v(4pt)
*Methods & Tools:* wireless measurement, statistical deployment estimation, protocol and binary reverse engineering (jadx, Ghidra, ILSpy), geospatial analysis (PostGIS, OpenStreetMap), sandboxed agent pipelines (MCP, Docker); Rust, Python, TypeScript, Kotlin, C

*Course awards:* 1st place, CSE 123 Computer Networks (IP router in C, Spring 2022); 1st place, CSE 190 Embedded Systems (lowest-power BLE tracker on STM32 in C, Fall 2023)

*Teaching:* TA for CSE 124/224 Networked Services (Spring 2025); built distributed-sorting assignment and containerized autograder for 500+ students
]
