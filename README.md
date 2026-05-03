# DataEngineering_RealTimeData_CDC_From_PostGreSQL

![Pipeline](CDC1Diagram.png)



# 🚀 Real-Time Data Engineering Pipeline (CDC with PostgreSQL, Debezium, Kafka)

## 📌 Overview

This project demonstrates a **real-time data engineering pipeline** using Change Data Capture (CDC) from PostgreSQL.

The system captures database changes (INSERT, UPDATE, DELETE) and streams them through Kafka using Debezium, enabling event-driven data processing.

👉 This architecture is widely used in modern data platforms for:

* Real-time analytics
* Data replication
* Microservices communication
* Data warehouse ingestion

---

## 🧠 Architecture

```
PostgreSQL (Source DB)
        │
        ▼
Debezium (CDC Connector)
        │
        ▼
Kafka (Event Streaming)
        │
        ▼
Consumer (Python / Application)
        │
        ▼
Target System (DB / Analytics / Storage)
```

---

## ⚙️ Tech Stack

* **PostgreSQL** — Source database
* **Debezium** — CDC engine (logical replication)
* **Apache Kafka** — Event streaming platform
* **Zookeeper** — Kafka coordination
* **Docker & Docker Compose** — Infrastructure setup
* **Python** — Consumer / data processing

---

## 🔄 How It Works

1. PostgreSQL generates changes using WAL (Write-Ahead Log)
2. Debezium captures changes via logical replication
3. Events are pushed to Kafka topics
4. Consumer reads events in real-time
5. Data is processed and written to the target system

---

## ▶️ Getting Started

### 1. Clone repository

```bash
git clone https://github.com/GiorgiMegeneishvili/DataEngineering_RealTimeData_CDC_From_PostGreSQL.git
cd DataEngineering_RealTimeData_CDC_From_PostGreSQL
```

### 2. Start services

```bash
docker compose up -d
```

### 3. Create Debezium Connector

```bash
curl -X POST http://localhost:8083/connectors \
-H "Content-Type: application/json" \
--data-binary "@debezium.json"
```

### 4. Insert data into PostgreSQL

```sql
INSERT INTO person (...) VALUES (...);
```

### 5. Check Kafka events

Kafka topic will receive real-time change events.

---

## 📊 Key Features

* ✅ Real-time data streaming
* ✅ Event-driven architecture
* ✅ Scalable pipeline using Kafka
* ✅ CDC using PostgreSQL WAL
* ✅ Fully containerized environment

---

## 📈 Use Cases

* Real-time analytics dashboards
* Data warehouse ingestion (Snowflake, BigQuery)
* Microservices event streaming
* Audit logging systems
* Data lake ingestion pipelines

---

## ⚡ Performance Considerations

* Low latency (near real-time processing)
* Scales horizontally with Kafka partitions
* Handles high-throughput transactional systems

---

## 🚧 Future Improvements

* 🔹 Add Apache Airflow for orchestration
* 🔹 Integrate Data Lake (S3 / Azure Data Lake)
* 🔹 Implement dbt transformations (Silver/Gold layers)
* 🔹 Add monitoring (Prometheus + Grafana)
* 🔹 Schema evolution handling
* 🔹 Exactly-once processing guarantees

---

## 📸 Demo / Screenshots

(Add screenshots here: Kafka topics, logs, pipeline flow)

---

## 👨‍💻 Author

**Giorgi Megeneishvili**
Data Engineer | Data Analyst

---

## ⭐ Why This Project Matters

Change Data Capture (CDC) is a fundamental pattern in modern data engineering, enabling systems to react to database changes in real-time.

This project demonstrates how to build a production-style streaming pipeline using industry-standard tools.

---
