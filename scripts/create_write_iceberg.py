import sys
from pyspark.sql import SparkSession
from awsglue.context import GlueContext


# Simple arg parsing: support both job args and positional
args = { }
for a in sys.argv[1:]:
if '=' in a:
k,v = a.split('=',1)
args[k.strip().lstrip('--')] = v


# fallback positional
if not args:
if len(sys.argv) >= 5:
args['db_name'] = sys.argv[1]
args['s3_raw'] = sys.argv[2]
args['s3_table'] = sys.argv[3]
args['table_name'] = sys.argv[4]


# defaults
db_name = args.get('db_name','default')
s3_raw = args.get('s3_raw')
s3_table = args.get('s3_table')
table_name = args.get('table_name','my_iceberg_table')


if not s3_raw or not s3_table:
raise Exception('Provide s3_raw and s3_table')


spark = SparkSession.builder \
.appName('iceberg-demo') \
.config('spark.sql.extensions', 'org.apache.iceberg.spark.extensions.IcebergSparkSessionExtensions') \
.config('spark.sql.catalog.glue_catalog', 'org.apache.iceberg.spark.SparkCatalog') \
.config('spark.sql.catalog.glue_catalog.catalog-impl', 'org.apache.iceberg.aws.glue.GlueCatalog') \
.config('spark.sql.catalog.glue_catalog.warehouse', s3_table) \
.config('spark.sql.catalog.glue_catalog.io-impl', 'org.apache.iceberg.aws.s3.S3FileIO') \
.getOrCreate()


# If running in Glue, GlueContext is often used, but SparkSession works for Iceberg APIs
from pyspark.sql import DataFrame


df = spark.read.option('header','true').csv(s3_raw)


full_table_id = f'glue_catalog.{db_name}.{table_name}'


# create or replace
try:
df.writeTo(full_table_id).tableProperty('format-version','2').createOrReplace()
print('Created or replaced table:', full_table_id)
except Exception as e:
print('Create failed, attempting append. Error:', e)
df.writeTo(full_table_id).append()
print('Appended to table:', full_table_id)


spark.stop()