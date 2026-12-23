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

PhD candidate in Computer Science at UC San Diego, advised by Aaron Schulman. I study how Bluetooth Low Energy is used in the wild, from what devices do to their security, privacy, and supply chains, through large-scale longitudinal measurement and the infrastructure, including AI agents, that makes it possible. My work found an estimated 2.9 million vehicles exposed to BLE remote-control attacks (USENIX Security 2026); my goal is to turn such evidence into better Bluetooth security standards.

== Publications
#chiline()

#link("https://bleauto.sysnet.ucsd.edu/")[*BLE Theft Auto: Evaluating the Security of Aftermarket BLE-based Automotive Remote Control Systems*] \
Jerry Yu\*, Yibo Wei\*, Sumanth Rao, Mohak Vaswani, Jefferson Chien, Christian Dameff, Nishant Bhaskar, and Aaron Schulman. *35th USENIX Security Symposium*, 2026. #h(1fr) \*Equal contribution
- All three USENIX artifact badges (Available, Functional, Reproduced); #link("https://www.cve.org/CVERecord?id=CVE-2026-18411")[CVE-2026-18411]
- Presented at DEF CON 34; covered by #link("https://www.wired.com/story/a-device-hidden-in-cars-across-the-us-leaves-them-vulnerable-to-hacking-and-paralysis-patch-it-now/")[WIRED] and BBC News

== Research Experience
#chiline()

*BLE Theft Auto: Aftermarket Vehicle-Control Security* #h(1fr) 2024 to 2026 \
UC San Diego
- Built an unsupervised device-discovery pipeline: DBSCAN clustering over a layered distance on advertisement structure (fields, order, lengths, contents, name prefixes) grouped 4,314 candidate devices into 267 clusters, which seeded the paper's per-cluster case studies
- Built on-road BLE measurement infrastructure with OpenStreetMap spatial queries, and a statistical estimator that infers a BLE product's deployment scale from MAC address patterns in crowdsourced wardriving data (WiGLE), validated against Rivian's publicly announced sales figures; estimated 2.9 million vehicles exposed to the vulnerabilities we found
- Reverse engineered the proprietary application-layer security protocols of all 6 evaluated aftermarket systems (KARR jointly with a co-author), decompiling Android and .NET companion apps with jadx, ILSpy, and Ghidra, and built working attacks demonstrating unauthorized vehicle control end to end
- Designed a deterministic source-to-paper build system (versioned inputs, one-command reproduction of paper and artifacts) so every result in the paper could be independently reproduced
- Coordinated responsible disclosure with affected vendors, prompting security improvements to a widely deployed system

*Bluetooth Security Observatory (Wireless Wiki)* #h(1fr) Feb. 2024 to Present \
UC San Diego; paper in preparation
- Leading a longitudinal study of why BLE products keep shipping broken authentication: standard pairing assumes one owner and one phone, leaving shared devices (dealer-lot vehicles, building controllers, clinic equipment) to invent their own. Built an Android scanner app, a PostGIS pipeline with OpenStreetMap context (17 months of raw advertisements), and a verifiable knowledge graph (1,100+ products, 3× prior product-level coverage) anchored verbatim to primary sources
- Built a self-hosted fleet of sandboxed agents to scale device attribution and security analysis: workers gather evidence through a least-privilege MCP gateway (read-only scan DB, app/firmware decompilation, and document tools), mechanical checks verify quotes and test vectors, and a lightweight auditor re-scores the full knowledge base in minutes
- Audited 184 public BLE product CVEs: 73% bypass link-layer pairing altogether. Shared and personal devices do so at the same rate, but in opposite ways: shared devices ship hand-rolled authentication (59% vs. 22%), while personal devices ship none (57% vs. 18%; both _p_ < 10#super[-5])
- Tracked the fix for CVE-2026-18411 over the air: five months after release, 85% of observed vehicles still broadcast the unpatched format while dealer lots were 98% patched. The observatory also surfaced two hardware-verified disclosures, in commercial refrigeration controllers and a clinical diagnostics hub

*SciTra: Infrastructure for Benchmarking AI Research Agents* #h(1fr) Aug. 2026 to Present
- Designed the infrastructure of SciTra, a benchmark and evaluation framework that measures whether AI agents make sound, cost-aware scientific decisions on open-ended research tasks scored by a standardized verifier: a Rust runtime (`scitra`) runs Claude Code, Codex, and Antigravity agents in sandboxed, reproducible Docker workspaces, scores their deliverables against a private rubric, and keeps an immutable archive of every run
- Designed the task model that turns a refined scientific idea into plain files (public instructions, Docker environments, private evaluation), with qualification checks before a task is admitted
- Built offline trajectory processing (agent skills and a local review workbench) for diagnosing agent behavior, and a dashboard for reviewing collected runs

#block(breakable: false)[
*BLE-VM: Virtual BLE Lab* #h(1fr) Dec. 2026 to Present \
UC San Diego
- Built a virtual BLE environment for lab experiments: device roles written in Rust or TypeScript run in an embedded QuickJS engine, one process per role, in multi-process BLE network simulations whose radio traffic is recorded in the Wireless Wiki trace format
- Connected simulations to real phones (validated on a Pixel 9a), so the same experiment runs against virtual peers and live hardware
]

*VAAS (Victim as a Service): LLM Scam Honeypot* #h(1fr) Mar. 2026 to Present
- Designed an LLM-driven honeypot platform that poses as a scam victim and converses with scammers at scale, capturing every conversation with its full interaction context so scam strategies and escalation can be analyzed across campaigns
- Built the platform end to end (Rust service backend, operator frontend, messaging-channel integration) as reusable research infrastructure for social-engineering measurement

== Industry Experience
#chiline()

*Zoox: Software Engineer Intern, Firmware Tools* #h(1fr) June 2026 to Sept. 2026
- Designed data pipelines that transform raw vehicle firmware validation outputs into structured, queryable tables, giving engineers a single data foundation for failure investigation instead of per-run log files
- Modeled validation data around failure classification and root-cause triage, cutting the manual work needed to localize build failures and enabling future automated triage
- Identified a security vulnerability during firmware-tools development and coordinated responsible disclosure with the Product Security team through investigation and remediation

== Education
#chiline()

*Ph.D. in Computer Science and Engineering*, UC San Diego (expected 2028) #h(1fr) Sept. 2023 to Present \
*B.S. in Computer Science and Engineering*, UC San Diego #h(1fr) Sept. 2019 to June 2023

#v(4pt)
*Skills:* large-scale measurement systems, BLE protocol and app reverse engineering (jadx, Ghidra, ILSpy), security and privacy measurement, geospatial analysis (PostGIS, OpenStreetMap), LLM agent systems (MCP); Rust, Python, C, Kotlin

*Course awards:* 1st place, CSE 123 Computer Networks final project (IP router in C with ARP, ICMP, and bitwise-optimized longest-prefix-match forwarding, Spring 2022); 1st place, CSE 190 embedded systems project (lowest-power BLE lost-item tracker on STM32 in C, Fall 2023)

*Teaching:* TA for CSE 124/224 Networked Services (Spring 2025); built the distributed-sorting assignment, autograder, and containerized grading for 500+ students
