FROM registry.gitlab.com/datuum.ai-core/helm/data-pipeline:0.0.78

COPY . /app

ENTRYPOINT ["/opt/pipeline/start.sh", "--pipeline", "/app"]
