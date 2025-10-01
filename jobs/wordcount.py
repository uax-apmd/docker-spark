from pyspark.sql import SparkSession
from pyspark.sql.functions import explode, split, col, count

spark = SparkSession.builder.appName("wordcount").getOrCreate()

data = spark.createDataFrame([
    (1, "Spark makes big data simple and fast"),
    (2, "Spark runs in clusters with master and workers"),
    (3, "Spark supports SQL streaming machine learning and graph")
], ["id", "text"])

words = (data
         .select(explode(split(col("text").lower(), r"\W+")).alias("word"))
         .where(col("word") != ""))

wc = (words.groupBy("word").agg(count("*").alias("cnt"))
      .orderBy(col("cnt").desc(), col("word").asc()))

wc.show(20, truncate=False)
spark.stop()
