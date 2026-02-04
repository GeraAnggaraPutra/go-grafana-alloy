# Go Grafana Logs & Metrics (Alloy)

This project provides a comprehensive observability solution for **Go applications**. It implements a high-performance telemetry pipeline to manage logs and metrics using **Grafana Alloy**, **Loki**, **Prometheus**, and **Grafana**.

## 🌟 Key Features

* **Unified Telemetry Collection**: Uses **Grafana Alloy** as a single, lightweight agent to handle both logs and metrics distribution.
* **Automated Log Processing**: Features a specialized Alloy pipeline to parse JSON logs and filter out redundant entries like `/metrics` or `/health`.
* **Real-time Telemetry Routing**: Efficiently routes telemetry data from the application to their respective backends—Loki for logs and Prometheus for metrics.
* **Standardized Observability**: Provides a unified Grafana dashboard to correlate system performance with application events.

## 🛠 Tech Stack

* **Language**: Go (Golang)
* **Collector/Agent**: Grafana Alloy
* **Log Storage**: Grafana Loki
* **Metrics Database**: Prometheus
* **Visualization**: Grafana
* **Containerization**: Docker & Docker Compose

## How to run

1. Copy file `.env.example` to `.env`.
  ```sh
  cp .env.example .env
  ```

2. Run the Project.
  ```sh
  docker compose up -d --build
  ```

3. Access Dashboards:
  * Grafana: http://localhost:3000
  * Prometheus: http://localhost:9090

## ⚙️ How It Works
1. **Go Application**: Generates events and writes them in JSON format to the /app/logs directory.

2. **Grafana Alloy**: Acts as a central collector that scrapes metrics and captures log streams directly from the application environment.

3. **Log Processing**: Alloy parses JSON logs in real-time and automatically drops non-essential entries (e.g., health checks) to optimize storage.

4. **Data Distribution**: Alloy routes processed logs to **Loki** and time-series metrics to **Prometheus**.

5. **Grafana**: Aggregates data from both sources to provide actionable insights via unified graphs and tables.