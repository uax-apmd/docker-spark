FROM apache/spark-py:3.5.1

USER root
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y procps curl nano && rm -rf /var/lib/apt/lists/*

# Jupyter para notebooks opcional
RUN pip install --no-cache-dir jupyterlab==4.2.5

ENV SPARK_HOME=/opt/spark
ENV PATH="$SPARK_HOME/bin:$SPARK_HOME/sbin:${PATH}"
# No demonizar para ver logs en primer plano si lo deseas
ENV SPARK_NO_DAEMONIZE=true

WORKDIR /workspaces
