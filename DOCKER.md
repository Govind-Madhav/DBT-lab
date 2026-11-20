# DBT Lab - Docker Setup

This project uses Docker to quickly set up a MySQL environment for running lab experiments.

## Prerequisites
- Docker and Docker Compose installed.

## Getting Started

1. **Start the Database**
   ```bash
   docker-compose up -d
   ```
   This will start the containers with these port mappings to avoid conflicts:
   - **MySQL:** `3307` (Internal `3306`)
   - **MongoDB:** `27018` (Internal `27017`)
   - **Cassandra:** `9043` (Internal `9042`)

   - **Root Password:** `password`
   - **Default Database:** `lab_db`
   - **Initial Scripts:** The scripts in `lab_experiments/` are automatically mounted.

2. **Run Scripts Manually**
   If you want to run a specific experiment script inside the container:
   ```bash
   docker exec -i dbt_lab_mysql mysql -u root -ppassword lab_db < lab_experiments/exp_1_ddl_dml_dcl_tcl.sql
   ```

3. **Access MySQL Shell**
   ```bash
   docker exec -it dbt_lab_mysql mysql -u root -ppassword lab_db
   ```

## NoSQL Exercises (Exp 11 & 12)

### MongoDB (Exp 11a)
Access the MongoDB shell:
```bash
docker exec -it dbt_lab_mongo mongosh
```

### Cassandra (Exp 11b)
Access the Cassandra shell (CQLSH):
```bash
docker exec -it dbt_lab_cassandra cqlsh
```

### Hive & OrientDB (Exp 12)
*Note: Hive and OrientDB require more complex multi-container setups (Hadoop ecosystem for Hive). For lab purposes, it is recommended to use dedicated smaller images if needed, but MongoDB and Cassandra are now ready.*

4. **Stopping the Environment**
   ```bash
   docker-compose down
   ```

## Volume Persistence
The database data is persisted in a Docker volume named `mysql_data`.
