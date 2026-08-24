# Architecture

This document gives the high-level shape of the platform. Deeper detail
lives under `docs/architecture/` (system context, component, deployment,
network, security, data, integration, event-driven, AI, scalability,
availability, disaster recovery) and `docs/architecture/architecture-decisions/`
(ADRs).

## Highest-level view

```text
                         ┌─────────────────────────┐
                         │      Learners            │
                         │ Web / Mobile / Tablet    │
                         └────────────┬────────────┘
                                      │
                         ┌────────────▼────────────┐
                         │ CDN / WAF / Edge        │
                         └────────────┬────────────┘
                                      │
                         ┌────────────▼────────────┐
                         │      API Gateway         │
                         └────────────┬────────────┘
                                      │
        ┌─────────────────────────────┼─────────────────────────────┐
        │                             │                             │
        ▼                             ▼                             ▼
   Learning Core               Assessment Core                Enterprise
        │                             │                         Platform
        │                             │                             │
   ┌────┴────┐                  ┌─────┴─────┐               ┌───────┴──────┐
   │ Courses  │                  │Assessment │               │ Organizations│
   │ Content  │                  │ Exams     │               │ Universities │
   │ Learning │                  │ Grading   │               │ Corporates   │
   └────┬─────┘                  └─────┬─────┘               └───────┬──────┘
        │                              │                             │
        └──────────────────────────────┼─────────────────────────────┘
                                       │
                              ┌────────▼────────┐
                              │ Event Platform  │
                              │ Kafka / Queues   │
                              └────────┬─────────┘
                                       │
             ┌─────────────────────────┼──────────────────────────┐
             ▼                         ▼                          ▼
       ┌───────────┐            ┌────────────┐             ┌────────────┐
       │ Data      │            │ AI / ML    │             │Analytics   │
       │ Platform  │            │ Platform   │             │ Platform   │
       └─────┬─────┘            └─────┬──────┘             └─────┬──────┘
             │                        │                          │
             ▼                        ▼                          ▼
        Data Lake                 AI Tutor                 Dashboards
        Warehouse                 RAG                       Reports
        Data Marts                LLMs                      KPIs
             │                    Models
             └──────────────────────┼───────────────────────────┘
                                    │
                              ┌─────▼─────┐
                              │ Operations│
                              │ DevSecOps  │
                              └───────────┘
```

Learning + content + assessment + examination + proctoring + certification
+ live learning + enterprise training + AI + data/ML + payments +
integrations + platform engineering — this is substantially more than an
LMS.

## Core Ed-Tech domain architecture

Learning itself is the central business domain:

```text
                         ┌─────────────────────┐
                         │      Learner        │
                         └──────────┬──────────┘
                                    │
              ┌─────────────────────┼─────────────────────┐
              ▼                     ▼                     ▼
       ┌────────────┐        ┌────────────┐        ┌────────────┐
       │   Course   │        │   Search   │        │Recommendation│
       └─────┬──────┘        └────────────┘        └────────────┘
             │
             ▼
       ┌────────────┐
       │ Enrollment │
       └─────┬──────┘
             │
             ▼
       ┌────────────┐
       │  Learning  │
       └─────┬──────┘
             │
      ┌──────┼───────────┐
      ▼      ▼           ▼
   Content  Video     Live Class
      │
      ▼
   Assessment
      │
      ├───────────────┐
      ▼               ▼
 Assignment       Examination
      │               │
      └───────┬───────┘
              ▼
          Evaluation
              │
              ▼
          Completion
              │
              ▼
        Certification
              │
              ▼
        Skill Profile
```

## AI learning layer

AI sits across the learning lifecycle rather than being a single chatbot:

```text
                         ┌─────────────────────┐
                         │    AI Gateway       │
                         └──────────┬──────────┘
                                    │
          ┌─────────────────────────┼────────────────────────┐
          ▼                         ▼                        ▼
     ┌───────────┐            ┌───────────┐            ┌───────────┐
     │ AI Tutor  │            │AI Content │            │AI Assess. │
     └─────┬─────┘            └─────┬─────┘            └─────┬─────┘
           │                        │                        │
           ▼                        ▼                        ▼
     Explanations              Summaries                Questions
     Hints                     Translation              Evaluation
     Examples                  Adaptation               Feedback
           │                        │                        │
           └────────────────────────┼────────────────────────┘
                                    ▼
                           ┌──────────────────┐
                           │ Learner Context  │
                           └────────┬─────────┘
                                    │
                    ┌───────────────┼────────────────┐
                    ▼               ▼                ▼
                Progress        Skill Model      Learning Path
                    │               │                │
                    └───────────────┼────────────────┘
                                    ▼
                            Personalization
```

## Learning event architecture

```text
Learner
   │
   ├── course.viewed
   ├── course.enrolled
   ├── lesson.started
   ├── lesson.completed
   ├── video.started
   ├── video.completed
   ├── assessment.started
   ├── assessment.completed
   ├── assignment.submitted
   ├── exam.started
   ├── exam.completed
   ├── certificate.issued
   └── skill.acquired
              │
              ▼
        ┌─────────────┐
        │    Kafka    │
        └──────┬──────┘
               │
       ┌───────┼──────────────┬───────────────┐
       ▼       ▼              ▼               ▼
    Analytics Recommendation AI Platform  Notifications
       │       │              │
       ▼       ▼              ▼
 Data Lake   Learner Model   AI Tutor
       │       │              │
       └───────┼──────────────┘
               ▼
         Personalization
```

Topic definitions live under `messaging/kafka/topics/`; event contracts
(payloads/schemas) live under `messaging/event-contracts/` and
`shared/contracts/events/`.

## Enterprise deployment lifecycle

```text
Developer
    │
    ▼
LOCAL
    │
    ▼
DEVELOPMENT
    │
    ▼
TESTING
    │
    ├── Unit
    ├── Integration
    ├── Contract
    ├── Security
    └── Performance
    │
    ▼
UAT
    │
    ├── Business Validation
    ├── Instructor Validation
    ├── Learner Validation
    └── Enterprise Client Validation
    │
    ▼
STAGING
    │
    ├── Production-like Infrastructure
    ├── Production-like Data Volume
    ├── Performance Testing
    └── Disaster Recovery Testing
    │
    ▼
PRODUCTION
    │
    ├── Region A
    ├── Region B
    ├── CDN
    ├── Kubernetes
    ├── Kafka
    ├── Databases
    ├── Media Platform
    └── AI Platform
```

See `environments/` for per-stage configuration and `ci-cd/github-actions/`
/ `.github/workflows/` for the pipelines that move a change through this
lifecycle.
