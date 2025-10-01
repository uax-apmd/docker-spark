#!/usr/bin/env bash
set -e

export SPARK_MASTER_PORT=7077
export SPARK_MASTER_WEBUI_PORT=8080
export SPARK_WORKER_CORES=2
export SPARK_WORKER_MEMORY=2g

# Arranca master
start-master.sh

# Espera a que el master esté arriba
sleep 3

# Conéctate al master por URL completa
MASTER_URL="spark://127.0.0.1:${SPARK_MASTER_PORT}"

# Arranca dos workers
start-worker.sh "${MASTER_URL}"
start-worker.sh "${MASTER_URL}"

echo "Master:  ${MASTER_URL}"
echo "Spark UI: http://127.0.0.1:${SPARK_MASTER_WEBUI_PORT}"

# Opcional: Jupyter para pruebas rápidas
if ! pgrep -f "jupyter-lab" >/dev/null; then
  nohup jupyter-lab --ip=0.0.0.0 --port=8888 --no-browser --NotebookApp.token='' >/tmp/jupyter.log 2>&1 &
  echo "Jupyter: http://127.0.0.1:8888"
fi
