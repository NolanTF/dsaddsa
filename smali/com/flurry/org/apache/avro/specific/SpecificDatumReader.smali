.class public Lcom/flurry/org/apache/avro/specific/SpecificDatumReader;
.super Lcom/flurry/org/apache/avro/generic/GenericDatumReader;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    invoke-static {}, Lcom/flurry/org/apache/avro/specific/SpecificData;->get()Lcom/flurry/org/apache/avro/specific/SpecificData;

    move-result-object v0

    invoke-direct {p0, v1, v1, v0}, Lcom/flurry/org/apache/avro/specific/SpecificDatumReader;-><init>(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/specific/SpecificData;)V

    return-void
.end method

.method public constructor <init>(Lcom/flurry/org/apache/avro/Schema;)V
    .locals 1

    invoke-static {}, Lcom/flurry/org/apache/avro/specific/SpecificData;->get()Lcom/flurry/org/apache/avro/specific/SpecificData;

    move-result-object v0

    invoke-direct {p0, p1, p1, v0}, Lcom/flurry/org/apache/avro/specific/SpecificDatumReader;-><init>(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/specific/SpecificData;)V

    return-void
.end method

.method public constructor <init>(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;)V
    .locals 1

    invoke-static {}, Lcom/flurry/org/apache/avro/specific/SpecificData;->get()Lcom/flurry/org/apache/avro/specific/SpecificData;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/flurry/org/apache/avro/specific/SpecificDatumReader;-><init>(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/specific/SpecificData;)V

    return-void
.end method

.method public constructor <init>(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/specific/SpecificData;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/flurry/org/apache/avro/generic/GenericDatumReader;-><init>(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/generic/GenericData;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Class;)V
    .locals 1

    invoke-static {}, Lcom/flurry/org/apache/avro/specific/SpecificData;->get()Lcom/flurry/org/apache/avro/specific/SpecificData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/flurry/org/apache/avro/specific/SpecificData;->getSchema(Ljava/lang/reflect/Type;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/specific/SpecificDatumReader;-><init>(Lcom/flurry/org/apache/avro/Schema;)V

    return-void
.end method


# virtual methods
.method protected createEnum(Ljava/lang/String;Lcom/flurry/org/apache/avro/Schema;)Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/specific/SpecificDatumReader;->getSpecificData()Lcom/flurry/org/apache/avro/specific/SpecificData;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/flurry/org/apache/avro/specific/SpecificData;->getClass(Lcom/flurry/org/apache/avro/Schema;)Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-super {p0, p1, p2}, Lcom/flurry/org/apache/avro/generic/GenericDatumReader;->createEnum(Ljava/lang/String;Lcom/flurry/org/apache/avro/Schema;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {v0, p1}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    goto :goto_0
.end method

.method public getSpecificData()Lcom/flurry/org/apache/avro/specific/SpecificData;
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/specific/SpecificDatumReader;->getData()Lcom/flurry/org/apache/avro/generic/GenericData;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/specific/SpecificData;

    return-object v0
.end method

.method public setSchema(Lcom/flurry/org/apache/avro/Schema;)V
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/specific/SpecificDatumReader;->getExpected()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getType()Lcom/flurry/org/apache/avro/Schema$Type;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/apache/avro/Schema$Type;->RECORD:Lcom/flurry/org/apache/avro/Schema$Type;

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/specific/SpecificDatumReader;->getSpecificData()Lcom/flurry/org/apache/avro/specific/SpecificData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/flurry/org/apache/avro/specific/SpecificData;->getClass(Lcom/flurry/org/apache/avro/Schema;)Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_0

    const-class v2, Lcom/flurry/org/apache/avro/specific/SpecificRecord;

    invoke-virtual {v2, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/specific/SpecificData;->getSchema(Ljava/lang/reflect/Type;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/specific/SpecificDatumReader;->setExpected(Lcom/flurry/org/apache/avro/Schema;)V

    :cond_0
    invoke-super {p0, p1}, Lcom/flurry/org/apache/avro/generic/GenericDatumReader;->setSchema(Lcom/flurry/org/apache/avro/Schema;)V

    return-void
.end method
