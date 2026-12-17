<h1 align="center">Devansh Kumar Gupta</h1>

<p align="center">
  <b>Software Development Engineer at Bajaj Finserv · full-stack across Go, Java/Spring Boot, React and Kubernetes.</b><br/>
  Solo-built <a href="https://operonstudio.tech"><b>OperonStudio</b></a>, a live multi-tenant SaaS. Contributor to <b>RustDesk</b>.
</p>

<p align="center">
  <a href="https://operonstudio.tech"><img alt="OperonStudio" src="https://img.shields.io/badge/OperonStudio-live-111?style=for-the-badge"></a>
  <a href="https://www.linkedin.com/in/devansh-kumar-gupta"><img alt="LinkedIn" src="https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white"></a>
  <a href="https://portfolio-self-eight-7638b4wr97.vercel.app/"><img alt="Portfolio" src="https://img.shields.io/badge/Portfolio-000?style=for-the-badge&logo=vercel&logoColor=white"></a>
  <a href="https://leetcode.com/CodeReb00t"><img alt="LeetCode" src="https://img.shields.io/badge/LeetCode-Knight_1897-FFA116?style=for-the-badge&logo=leetcode&logoColor=black"></a>
</p>

---

## 💼 Experience

**Software Development Engineer, Bajaj Finserv Limited** · Pune · Sep 2026 – Present<br/>
**Software Development Engineer, Bajaj Finserv Health Limited** · Pune · Jul 2026 – Sep 2026<br/>
**Full Stack Engineering Intern, Bajaj Finserv Health Limited** · Pune · Jan 2026 – Jun 2026

- Sole owner of a partner training portal now used by **1,000+ partner agents** across Mumbai, Pune and Delhi: micro-frontends routed per module through Nginx, Next.js and Spring Boot services, plus the WAF and infrastructure.
- Built **AutoFlowRx**, a no-code file-processing platform that onboards a partner without a release, adopted by **10+ internal teams** and **12+ external organisations**.
- Cut a core journey's response time from **16 s to under 2 s** and payloads from **100 KB to 4 KB** with field-level projection, slicing and pagination.
- Built an internal API observability platform (HyperDX, ClickStack) and reusable packages adopted across product teams, **recognised by leadership**.
- Owned CI/CD on Azure DevOps: Dockerised services promoted into Kubernetes with ArgoCD GitOps.

---

## 🧭 OperonStudio: ship product changes without a frontend release

**[operonstudio.tech](https://operonstudio.tech)** · solo-built · live in public beta with 10+ active users · Jul 2026 – Present

Operon is a multi-tenant, API-first headless orchestrator that sits between a company's frontend and its backend. Product managers change copy, business rules and analytics tracking from a console; backend engineers compose flows out of small, isolated services. Three products share one workspace, environment and API key model:

- **Compose**: a headless CMS with a rule engine (`if user.locale == "ES"` → Spanish variant). Versioned content is promoted across environments and served over a public delivery API.
- **Analytics**: the SDK injects an inspector into the customer's live site, so a non-engineer binds tracking events by clicking elements. No code change, no release.
- **Codeblocks**: single-purpose scripts registered as blocks and wired on a visual canvas (source → pipe → sink) into one callable endpoint.

```mermaid
flowchart LR
  subgraph Consoles["Consoles · TanStack Start + React 19 · Vercel"]
    HF[Homepage]
    CF[Compose]
    AF[Analytics]
    BF[Codeblocks]
  end
  subgraph Services["Go services · Render"]
    HB["homepage-backend<br/>auth · workspaces · keys"]
    CB["compose-backend<br/>content · rules · delivery API"]
    AB["analytics-backend<br/>trackers · event ingest"]
    BB["codeblocks-backend<br/>block registry · flow engine"]
  end
  SDK["@operonstudio/sdk<br/>customer's site"] --> AB
  HF --> HB
  HF -- page copy --> CB
  CF --> CB
  AF --> AB
  BF --> BB
  CF & AF & BF -- sessions · workspaces --> HB
  HB & CB & AB & BB --> DB[(MongoDB Atlas)]
```

| Layer | Stack |
| --- | --- |
| 4 Go microservices | Go 1.26 over a shared typed MongoDB layer and a custom HTTP router (two shared Go modules); one platform-of-record service owns auth, workspaces, projects and JWT-verified publishable delivery keys; Docker |
| 4 consoles | TanStack Start, React 19, TanStack Router + Query, React Flow (flow builder), Vite, Biome, Vitest |
| 5 npm packages | A 36-component design system, icons, auth guard, HTTP client + Compose delivery SDK, and the customer-facing browser SDK |
| Platform | 16 repositories · GitHub Actions CI · Vercel · Render · MongoDB Atlas · Resend |

Public consoles: [compose](https://github.com/OperonStudio/operon-compose-frontend) · [analytics](https://github.com/OperonStudio/operon-analytics-frontend) · [codeblocks](https://github.com/OperonStudio/operon-codeblocks-frontend) · [homepage](https://github.com/OperonStudio/operon-homepage-frontend)

---

## 🎮 DevArena ![Open-sourcing soon](https://img.shields.io/badge/open--sourcing-soon-8A2BE2?style=flat-square)

**A social, gamified mobile app: play short levels, earn XP and streaks, climb weekly leagues, take on quests with friends.**

Players finish game levels in the app and the server awards XP, keeps streaks across time zones and ranks weekly leagues. Around that sits a social layer: follows with private accounts and blocks, a feed with likes and threaded comments, habit-style quests, and real-time DMs and group chat over WebSockets.

- **App:** React Native (Expo), shipped as an Android APK
- **Backend:** Java 21, Spring Boot 4 (Web MVC, WebSocket, Security + OAuth2 resource server, Data JPA), PostgreSQL, Flyway
- **Auth:** Google sign-in behind a swappable identity-provider interface, rotating refresh tokens

**What makes it production-grade**
- **Correctness under concurrency:** idempotency keys on every write; row locks, unique keys and advisory locks to close races; every invariant enforced in the service *and* as database `CHECK` / `UNIQUE` / FK constraints.
- **Never trust the client:** the server computes XP and validates results in three layers (DTO, service, DB), with per-user rate limits.
- **Tests:** 47 tests, integration tests against real Postgres with Testcontainers, including stress tests that check denormalised counters against `COUNT(*)` after hundreds of parallel requests.
- **Ops:** Dockerised, deployed on Render with Neon Postgres, migrations on boot, Spring Actuator health checks.
- **Documented:** system-design write-ups for every module, plus a Bruno collection that exercises the whole API.

---

## 🌍 Open source

Merged pull requests to projects I don't own. Updated daily by a GitHub Action.

<!-- OSS:START -->
<!-- Auto-generated by scripts/update-oss.sh. Do not edit by hand. -->
| Repository | Pull request | Status |
| --- | --- | --- |
| [rustdesk/rustdesk](https://github.com/rustdesk/rustdesk) | [#17681](https://github.com/rustdesk/rustdesk/pull/17681) fix(linux): replay the release of every modifier held on the raw key path | ✅ merged |
| [AineshSridhar/AWS_Educational_Video_Generator](https://github.com/AineshSridhar/AWS_Educational_Video_Generator) | [#2](https://github.com/AineshSridhar/AWS_Educational_Video_Generator/pull/2) Feature image | ✅ merged |
| [AineshSridhar/AWS_Educational_Video_Generator](https://github.com/AineshSridhar/AWS_Educational_Video_Generator) | [#1](https://github.com/AineshSridhar/AWS_Educational_Video_Generator/pull/1) Chat feature | ✅ merged |
<!-- OSS:END -->

---

## 🛠️ More projects

| Project | What it is | Built with |
| --- | --- | --- |
| [**dbackend**](https://github.com/CodeReb00t/dbackend) · [npm](https://www.npmjs.com/package/dbackend) · [docs](https://dbackend-docs.vercel.app) | Modular Node.js backend framework for MVPs: JWT auth, MongoDB, logging. 390+ weekly npm downloads | Node.js, Express, MongoDB, JWT |
| [**AgileFlow**](https://github.com/CodeReb00t/AgileFlow) | Cloud-native agile project management with Gantt charts and client-project tracking, used by 10+ active users | Next.js, Redux Toolkit, Prisma, PostgreSQL, AWS (EC2, RDS, S3, Amplify, API Gateway) |
| [**CampusOS**](https://github.com/CodeReb00t/CampusOS) | Micro-app React Native app for campus life (mess menu, announcements, services), used daily by 5+ students | React Native, Expo Router, Redux Toolkit, NativeWind |

---

## 🎓 Education

**Vellore Institute of Technology, Bhopal**: B.Tech, Computer Science · CGPA 9.33/10 · Oct 2022 – Oct 2026

## 🏆 Achievements

- ☁️ **AWS Certified Cloud Practitioner:** 783/1000.
- 🧠 **LeetCode Knight:** peak contest rating 1897.
- 🛰️ **ISRO Robotics Challenge (URSC):** autonomous Mars rover, top 10 of 50+ teams.

## 🧰 Tech stack

<p>
  <img alt="Go" src="https://img.shields.io/badge/Go-00ADD8?style=flat-square&logo=go&logoColor=white">
  <img alt="TypeScript" src="https://img.shields.io/badge/TypeScript-3178C6?style=flat-square&logo=typescript&logoColor=white">
  <img alt="Java" src="https://img.shields.io/badge/Java-ED8B00?style=flat-square&logo=openjdk&logoColor=white">
  <img alt="Python" src="https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white">
  <img alt="C++" src="https://img.shields.io/badge/C++-00599C?style=flat-square&logo=cplusplus&logoColor=white">
  <img alt="Spring Boot" src="https://img.shields.io/badge/Spring_Boot-6DB33F?style=flat-square&logo=springboot&logoColor=white">
  <img alt="Node.js" src="https://img.shields.io/badge/Node.js-339933?style=flat-square&logo=nodedotjs&logoColor=white">
  <img alt="React" src="https://img.shields.io/badge/React-20232A?style=flat-square&logo=react&logoColor=61DAFB">
  <img alt="Next.js" src="https://img.shields.io/badge/Next.js-000?style=flat-square&logo=nextdotjs&logoColor=white">
  <img alt="React Native" src="https://img.shields.io/badge/React_Native-20232A?style=flat-square&logo=react&logoColor=61DAFB">
  <img alt="PostgreSQL" src="https://img.shields.io/badge/PostgreSQL-4169E1?style=flat-square&logo=postgresql&logoColor=white">
  <img alt="MongoDB" src="https://img.shields.io/badge/MongoDB-47A248?style=flat-square&logo=mongodb&logoColor=white">
  <img alt="Docker" src="https://img.shields.io/badge/Docker-2496ED?style=flat-square&logo=docker&logoColor=white">
  <img alt="Kubernetes" src="https://img.shields.io/badge/Kubernetes-326CE5?style=flat-square&logo=kubernetes&logoColor=white">
  <img alt="Argo CD" src="https://img.shields.io/badge/Argo_CD-EF7B4D?style=flat-square&logo=argo&logoColor=white">
  <img alt="Nginx" src="https://img.shields.io/badge/Nginx-009639?style=flat-square&logo=nginx&logoColor=white">
  <img alt="AWS" src="https://img.shields.io/badge/AWS-232F3E?style=flat-square&logo=amazonwebservices&logoColor=white">
  <img alt="Azure DevOps" src="https://img.shields.io/badge/Azure_DevOps-0078D7?style=flat-square&logo=azuredevops&logoColor=white">
</p>

## 📈 Activity

<p align="center"><img alt="GitHub metrics" src="metrics.svg"></p>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/CodeReb00t/CodeReb00t/output/github-contribution-grid-snake-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/CodeReb00t/CodeReb00t/output/github-contribution-grid-snake.svg">
  <img alt="Contribution snake" src="https://raw.githubusercontent.com/CodeReb00t/CodeReb00t/output/github-contribution-grid-snake.svg">
</picture>
