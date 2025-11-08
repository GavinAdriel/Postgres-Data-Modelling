# 📊 Data-Modeling-Bootcamp

This is a self-learning bootcamp from DataExpert.io about data modelling. The course talk about building cumulative table, SCD table, Graph table, and building Fact table. 

---

## 🧰 Set up environment

🟪 **PostgreSQL**  
_Reliable, powerful open-source database engine._

🐳 **Docker + Compose**  
_Spin up Postgres + PGAdmin instantly, no manual setup._

---

**Copy the env template:**

```bash
cp example.env .env
```

> The `.env` file stores credentials used by PostgreSQL and PGAdmin

**Start PostgreSQL & PGAdmin in containers:**

```bash
docker compose up -d
```

**Check containers are running:**

```bash
docker ps -a
```

**When you're done with work:**

```bash
docker compose stop
```

---
