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

PhD candidate in Computer Science at UC San Diego, advised by Aaron Schulman. I study the security and privacy of wireless systems in the physical world. My work combines large-scale field measurement, protocol and binary reverse engineering, and automated, verifiable agent pipelines to uncover systemic flaws in deployed wireless devices and track whether fixes reach the field. My research exposed remote-control vulnerabilities affecting an estimated 2.9 million vehicles (USENIX Security 2026).

== Publications
#chiline()

#link("https://bleauto.sysnet.ucsd.edu/")[*BLE Theft Auto: Evaluating the Security of Aftermarket BLE-based Automotive Remote Control Systems*] \
Jerry Yu\*, Yibo Wei\*, Sumanth Rao, Mohak Vaswani, Jefferson Chien, Christian Dameff, Nishant Bhaskar, and Aaron Schulman. *35th USENIX Security Symposium*, 2026. #h(1fr) \*Equal contribution
- All three USENIX artifact badges (Available, Functional, Reproduced); #link("https://www.cve.org/CVERecord?id=CVE-2026-18411")[CVE-2026-18411]
- Presented at DEF CON 34; covered by #link("https://www.wired.com/story/a-device-hidden-in-cars-across-the-us-leaves-them-vulnerable-to-hacking-and-paralysis-patch-it-now/")[WIRED] and BBC News

== Research Experience
#chiline()

*Wireless Wiki: Large-Scale Wireless Security Observatory* #h(1fr) Feb. 2024 to Present \
UC San Diego; paper in preparation
- Leading a longitudinal measurement study of why deployed wireless devices repeatedly ship broken authentication. Link-layer pairing assumes one owner and one phone, leaving shared infrastructure (dealer-lot vehicles, building controllers, clinic equipment) to invent custom protocols. Auditing 184 public BLE product CVEs shows 73% bypass link-layer security altogether: shared devices ship broken hand-rolled authentication (59% vs. 22%), while personal devices ship none (57% vs. 18%; both _p_ < 10#super[-5])
- Built a 17-month raw-payload wireless observatory to measure real-world deployment and post-disclosure remediation over the air. Five months after the vendor fix for CVE-2026-18411, 85% of observed on-road vehicles still broadcast the unpatched format, while dealer lots were 98% patched. The observatory also surfaced two hardware-verified disclosures in commercial refrigeration controllers and a clinical diagnostics hub
- Designed a scalable, verifiable agent pipeline that turns raw wireless captures, companion software, and technical documents into an auditable device knowledge base (1,100+ products, 3× prior product-level coverage). Separating sandboxed evidence collection from mechanical quote and test-vector verification, paired with a lightweight auditor that re-scores the full graph in minutes when standards change, keeps per-device cost low so attribution scales horizontally

*BLE Theft Auto: Aftermarket Vehicle-Control Security* #h(1fr) 2024 to 2026 \
UC San Diego
- Designed an unsupervised clustering method over raw wireless advertisement structure (4,314 candidate devices grouped into 267 clusters) to surface unknown aftermarket automotive systems without prior device lists
- Built a geospatial measurement pipeline and a statistical deployment estimator over crowdsourced wardriving data, validated against Rivian's public sales figures, estimating 2.9 million vehicles exposed to the flaws we found
- Reverse engineered the proprietary application-layer security protocols of all 6 evaluated aftermarket systems (KARR jointly with a co-author) from mobile apps and firmware, built end-to-end unauthorized control attacks, and coordinated responsible disclosure that prompted deployed fixes
- Built a deterministic source-to-paper pipeline so every figure, table, and artifact reproduces with one command

*SciTra: Benchmarking Scientific Decision-Making in AI Agents* #h(1fr) Aug. 2026 to Present
- Designed an evaluation framework for measuring whether AI agents make sound, cost-aware scientific decisions on open-ended research tasks: a sandboxed runtime executes agents in reproducible workspaces, scores deliverables against private rubrics, and archives immutable trajectories for offline diagnosis
- Defined a declarative task model (public instructions, isolated environments, private verification) with admission checks before tasks enter the benchmark

#block(breakable: false)[
*BLE-VM: Virtual Wireless Protocol Lab* #h(1fr) Dec. 2026 to Present \
UC San Diego
- Built a virtual wireless protocol testbed where isolated device roles run in multi-process radio simulations and emit structured traces compatible with our field observatory
- Bridged simulations to physical phones so the same protocol experiment and dynamic verification run against both virtual peers and real hardware
]

*VAAS (Victim as a Service): Automated Scam Honeypot* #h(1fr) Mar. 2026 to Present
- Built a conversational honeypot platform that poses as a scam target at scale and records full interaction context so social-engineering strategies and escalation can be measured systematically across campaigns

== Industry Experience
#chiline()

*Zoox: Software Engineer Intern, Firmware Tools* #h(1fr) June 2026 to Sept. 2026
- Designed structured validation data pipelines that replaced per-run firmware log inspection with a queryable foundation for failure classification and root-cause triage
- Identified a security vulnerability during firmware-tools development and coordinated responsible disclosure with the Product Security team through remediation

== Education
#chiline()

*Ph.D. in Computer Science and Engineering*, UC San Diego (expected 2028) #h(1fr) Sept. 2023 to Present \
*B.S. in Computer Science and Engineering*, UC San Diego #h(1fr) Sept. 2019 to June 2023

#v(4pt)
*Methods & Tools:* large-scale wireless measurement, statistical deployment estimation, protocol and binary reverse engineering (jadx, Ghidra, ILSpy), geospatial analysis (PostGIS, OpenStreetMap), sandboxed agent pipelines (MCP, Docker); Rust, Python, C, Kotlin

*Course awards:* 1st place, CSE 123 Computer Networks final project (IP router in C with ARP, ICMP, and bitwise-optimized longest-prefix-match forwarding, Spring 2022); 1st place, CSE 190 embedded systems project (lowest-power BLE lost-item tracker on STM32 in C, Fall 2023)

*Teaching:* TA for CSE 124/224 Networked Services (Spring 2025); built the distributed-sorting assignment, autograder, and containerized grading for 500+ students
