FROM google/cloud-sdk:alpine

# Install deps
# Update
RUN apk update

# Install pg_dump
RUN apk add --no-cache postgresql14-client

# Cleanup
RUN rm -rf /var/cache/apk/*

# Postgres Environment
ENV POSTGRES_DATABASE **None**
ENV POSTGRES_HOST **None**
ENV POSTGRES_PORT 5432
ENV POSTGRES_USER **None**
ENV POSTGRES_PASSWORD **None**
ENV POSTGRES_EXTRA_OPTS ''

# GCS Environment
ENV GCLOUD_KEYFILE_BASE64 **None**
ENV GCLOUD_PROJECT_ID **None**
ENV GCS_BACKUP_BUCKET **None**

# Backup options
ENV SCHEDULE **None**

ADD run.sh run.sh
ADD backup.sh backup.sh

CMD ["sh", "run.sh"]