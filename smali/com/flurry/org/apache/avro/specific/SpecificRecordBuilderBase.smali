.class public abstract Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase;
.super Lcom/flurry/org/apache/avro/data/RecordBuilderBase;


# direct methods
.method protected constructor <init>(Lcom/flurry/org/apache/avro/Schema;)V
    .locals 1

    invoke-static {}, Lcom/flurry/org/apache/avro/specific/SpecificData;->get()Lcom/flurry/org/apache/avro/specific/SpecificData;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/flurry/org/apache/avro/data/RecordBuilderBase;-><init>(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/generic/GenericData;)V

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/apache/avro/specific/SpecificRecord;)V
    .locals 2

    invoke-interface {p1}, Lcom/flurry/org/apache/avro/specific/SpecificRecord;->getSchema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    invoke-static {}, Lcom/flurry/org/apache/avro/specific/SpecificData;->get()Lcom/flurry/org/apache/avro/specific/SpecificData;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/flurry/org/apache/avro/data/RecordBuilderBase;-><init>(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/generic/GenericData;)V

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase;)V
    .locals 1

    invoke-static {}, Lcom/flurry/org/apache/avro/specific/SpecificData;->get()Lcom/flurry/org/apache/avro/specific/SpecificData;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/flurry/org/apache/avro/data/RecordBuilderBase;-><init>(Lcom/flurry/org/apache/avro/data/RecordBuilderBase;Lcom/flurry/org/apache/avro/generic/GenericData;)V

    return-void
.end method
