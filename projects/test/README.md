# Datuum pipeline container

This Docker container is example that runs a pipeline processing application that transforms data from source to destination using
configurable parameters. As input, it uses Azure Blob storage with fixed file/files, as output - parquet file in Azure Blob storage.

## Parameter Resolution

Parameters are resolved in the following priority order:

1. Command-line arguments (highest priority)
2. Environment variables
3. Configuration file (lowest priority, values for configuration file are taken from Datuum AI)

### Parameter Naming Conventions

- **Command-line:** Use `-` as separators for nested properties
    - Example: `--target-db-username myuser` sets `target.db.username`

- **Environment variables:** Use `_` as separators for nested properties
    - Example: `TARGET_DB_PASSWORD=pass` sets `target.db.password`

## Docker Run Examples

### Minimal Example

```bash
docker run datuum-pipeline
```

This will run with default settings and use the configuration file for all parameters.

### Override Schemas via Command-Line

```bash
docker run \
  -e SOURCES_CONNECTION-STRING="BlobEndpoint=https://default-endpoint.blob.core.windows.net/;SharedAccessSignature=sv=2022-11-02&ss=bfqt&..." \
  -e DESTINATION_CONNECTION-STRING="BlobEndpoint=https://default-endpoint.blob.core.windows.net/;SharedAccessSignature=sv=2022-11-02&ss=bfqt&..." \
  -e TARGET_DB_USERNAME=myuser \
  -e TARGET_DB_PASSWORD=mypassword \
  datuum-pipeline \
  --target-source-schema schema_input \
  --target-destination-schema schema_output
```

Uses default database credentials
but overrides the schema names through command-line arguments
if you want to use different schemas for source and destination.
(If you don't provide schema names, it will use default schema names from configuration file, generated via pipeline builder)
Mostly source schema is temp for extraction and processing mapping, destination schema is final schema for data storage, after writing to
destination - it writes to destination target, for us, it is Azure Blob storage parquet file.

### Override database settings

```bash
docker run \
  -e SOURCES_CONNECTION-STRING="BlobEndpoint=https://default-endpoint.blob.core.windows.net/;SharedAccessSignature=sv=2022-11-02&ss=bfqt&..." \
  -e DESTINATION_CONNECTION-STRING="BlobEndpoint=https://default-endpoint.blob.core.windows.net/;SharedAccessSignature=sv=2022-11-02&ss=bfqt&..." \
  -e TARGET_DB_URL="jdbc:postgresql://localhost:5432/mydb" \
  -e TARGET_DB_DATABASE=mydatabase \
  -e TARGET_DB_USERNAME=myuser \
  -e TARGET_DB_PASSWORD=mypassword \
  datuum-pipeline \
  --target-source-schema schema_input \
  --target-destination-schema schema_output
```

It is possible to override all database settings 
if you want to use different database url, database name, username and password.
Engine cannot be changed, it is always 
as in a configuration file.

### Schema Cleanup

```bash
docker run \
  -e SOURCES_CONNECTION-STRING="BlobEndpoint=https://default-endpoint.blob.core.windows.net/;SharedAccessSignature=sv=2022-11-02&ss=bfqt&..." \
  -e DESTINATION_CONNECTION-STRING="BlobEndpoint=https://default-endpoint.blob.core.windows.net/;SharedAccessSignature=sv=2022-11-02&ss=bfqt&..." \
  -e TARGET_DB_USERNAME=myuser \
  -e TARGET_DB_PASSWORD=mypassword \
  datuum-pipeline \
  --drop-schemas old_schema temp_schema
```
or
```bash
docker run \
  -e SOURCES_CONNECTION-STRING="BlobEndpoint=https://default-endpoint.blob.core.windows.net/;SharedAccessSignature=sv=2022-11-02&ss=bfqt&..." \
  -e DESTINATION_CONNECTION-STRING="BlobEndpoint=https://default-endpoint.blob.core.windows.net/;SharedAccessSignature=sv=2022-11-02&ss=bfqt&..." \
  -e DROP_SCHEMAS=old_schema,temp_schema \
  -e TARGET_DB_USERNAME=myuser \
  -e TARGET_DB_PASSWORD=mypassword \
  datuum-pipeline
```

Drops specified schemas after pipeline processing completes. Useful for cleanup of schemas used during processing.

### Override Individual Source Settings

```bash
docker run \
  -e SOURCES_CONNECTION-STRING="BlobEndpoint=https://default-endpoint.blob.core.windows.net/;SharedAccessSignature=sv=2022-11-02&ss=bfqt&..." \
  -e DESTINATION_CONNECTION-STRING="BlobEndpoint=https://default-endpoint.blob.core.windows.net/;SharedAccessSignature=sv=2022-11-02&ss=bfqt&..." \
  -e TARGET_DB_USERNAME=myuser \
  -e TARGET_DB_PASSWORD=mypassword \
  datuum-pipeline \
  --sources-root abfs://cartographer/optum/test1_3_14_2025
```
or
```bash
docker run \
  -e SOURCES_CONNECTION-STRING="BlobEndpoint=https://default-endpoint.blob.core.windows.net/;SharedAccessSignature=sv=2022-11-02&ss=bfqt&..." \
  -e DESTINATION_CONNECTION-STRING="BlobEndpoint=https://default-endpoint.blob.core.windows.net/;SharedAccessSignature=sv=2022-11-02&ss=bfqt&..." \
  -e TARGET_DB_USERNAME=myuser \
  -e TARGET_DB_PASSWORD=mypassword \
  datuum-pipeline \
  --sources-root abfs://cartographer/optum/test1_3_14_2025/fixed_file
```

Modifies root path for source data to process files from a different location, if you want - you can provide 
location of one file

### Override Individual Source Settings

```bash
docker run \
  -e SOURCES_CONNECTION-STRING="BlobEndpoint=https://default-endpoint.blob.core.windows.net/;SharedAccessSignature=sv=2022-11-02&ss=bfqt&..." \
  -e DESTINATION_CONNECTION-STRING="BlobEndpoint=https://default-endpoint.blob.core.windows.net/;SharedAccessSignature=sv=2022-11-02&ss=bfqt&..." \
  -e TARGET_DB_USERNAME=myuser \
  -e TARGET_DB_PASSWORD=mypassword \
  datuum-pipeline \
  --sources[0]-root abfs://cartographer/optum/test1_3_14_2025
  --sources[0]-recursive true
```

Modifies root path only for the first source, if you have multiple sources, you can provide different settings for each 
of them. Also, you can provide recursive flag to process all files in the folder with subfolders.

### Complete Production Example

```bash
docker run \
  -e SOURCES_CONNECTION-STRING="BlobEndpoint=https://default-endpoint.blob.core.windows.net/;SharedAccessSignature=sv=2022-11-02&ss=bfqt&..." \
  -e DESTINATION_CONNECTION-STRING="BlobEndpoint=https://default-endpoint.blob.core.windows.net/;SharedAccessSignature=sv=2022-11-02&ss=bfqt&..." \
  -e TARGET_DB_URL="jdbc:postgresql://localhost:5432" \
  -e TARGET_DB_DATABASE=mydatabase \
  -e TARGET_DB_USERNAME=myuser \
  -e TARGET_DB_PASSWORD=mypassword \
  datuum-pipeline \
  --target-source-schema prj_prod_source \
  --target-destination-schema prj_prod_dest \
  --sources-root abfs://cartographer/optum/test1_3_14_2025 \
  --destination-root abfs://cartographer/optum/result \
  --drop-schemas old_prod_schema temp_staging
```

Complete example showing how to configure all aspects of the pipeline for a production environment.
As destination, it writes to Azure Blob storage parquet file in provided folder (creates if not exists)

## Notes

- Always provide sensitive information (passwords, connection strings) via environment variables
- Use command-line arguments for operational parameters that change frequently
- The configuration file should contain non-sensitive default settings
- Container will fail to run if required database credentials are not provided
