.class public Lcom/flurry/android/AdUnit$Builder;
.super Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase;

# interfaces
.implements Lcom/flurry/org/apache/avro/data/RecordBuilder;


# instance fields
.field private bE:Ljava/lang/CharSequence;

.field private bF:J

.field private bG:Ljava/util/List;

.field private bH:I

.field private bI:Ljava/lang/CharSequence;

.field private bJ:Ljava/lang/CharSequence;

.field private bK:J

.field private bL:I

.field private bM:I

.field private bN:I

.field private bO:J

.field private bP:J

.field private bQ:Ljava/lang/CharSequence;


# direct methods
.method private constructor <init>()V
    .locals 1

    sget-object v0, Lcom/flurry/android/AdUnit;->SCHEMA$:Lcom/flurry/org/apache/avro/Schema;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase;-><init>(Lcom/flurry/org/apache/avro/Schema;)V

    return-void
.end method


# virtual methods
.method public build()Lcom/flurry/android/AdUnit;
    .locals 3

    :try_start_0
    new-instance v2, Lcom/flurry/android/AdUnit;

    invoke-direct {v2}, Lcom/flurry/android/AdUnit;-><init>()V

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/AdUnit$Builder;->bE:Ljava/lang/CharSequence;

    :goto_0
    iput-object v0, v2, Lcom/flurry/android/AdUnit;->bE:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_1

    iget-wide v0, p0, Lcom/flurry/android/AdUnit$Builder;->bF:J

    :goto_1
    iput-wide v0, v2, Lcom/flurry/android/AdUnit;->bF:J

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x2

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/flurry/android/AdUnit$Builder;->bG:Ljava/util/List;

    :goto_2
    iput-object v0, v2, Lcom/flurry/android/AdUnit;->bG:Ljava/util/List;

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x3

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/flurry/android/AdUnit$Builder;->bH:I

    :goto_3
    iput v0, v2, Lcom/flurry/android/AdUnit;->bH:I

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x4

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/flurry/android/AdUnit$Builder;->bI:Ljava/lang/CharSequence;

    :goto_4
    iput-object v0, v2, Lcom/flurry/android/AdUnit;->bI:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x5

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/flurry/android/AdUnit$Builder;->bJ:Ljava/lang/CharSequence;

    :goto_5
    iput-object v0, v2, Lcom/flurry/android/AdUnit;->bJ:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x6

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_6

    iget-wide v0, p0, Lcom/flurry/android/AdUnit$Builder;->bK:J

    :goto_6
    iput-wide v0, v2, Lcom/flurry/android/AdUnit;->bK:J

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x7

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_7

    iget v0, p0, Lcom/flurry/android/AdUnit$Builder;->bL:I

    :goto_7
    iput v0, v2, Lcom/flurry/android/AdUnit;->bL:I

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0x8

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_8

    iget v0, p0, Lcom/flurry/android/AdUnit$Builder;->bM:I

    :goto_8
    iput v0, v2, Lcom/flurry/android/AdUnit;->bM:I

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0x9

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_9

    iget v0, p0, Lcom/flurry/android/AdUnit$Builder;->bN:I

    :goto_9
    iput v0, v2, Lcom/flurry/android/AdUnit;->bN:I

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xa

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_a

    iget-wide v0, p0, Lcom/flurry/android/AdUnit$Builder;->bO:J

    :goto_a
    iput-wide v0, v2, Lcom/flurry/android/AdUnit;->bO:J

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xb

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_b

    iget-wide v0, p0, Lcom/flurry/android/AdUnit$Builder;->bP:J

    :goto_b
    iput-wide v0, v2, Lcom/flurry/android/AdUnit;->bP:J

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xc

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/flurry/android/AdUnit$Builder;->bQ:Ljava/lang/CharSequence;

    :goto_c
    iput-object v0, v2, Lcom/flurry/android/AdUnit;->bQ:Ljava/lang/CharSequence;

    return-object v2

    :cond_0
    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdUnit$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    goto/16 :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdUnit$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    goto/16 :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdUnit$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    goto/16 :goto_2

    :cond_3
    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x3

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdUnit$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto/16 :goto_3

    :cond_4
    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x4

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdUnit$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    goto/16 :goto_4

    :cond_5
    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x5

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdUnit$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    goto/16 :goto_5

    :cond_6
    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x6

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdUnit$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    goto/16 :goto_6

    :cond_7
    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x7

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdUnit$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto/16 :goto_7

    :cond_8
    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/16 v1, 0x8

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdUnit$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto/16 :goto_8

    :cond_9
    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/16 v1, 0x9

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdUnit$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto/16 :goto_9

    :cond_a
    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/16 v1, 0xa

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdUnit$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    goto/16 :goto_a

    :cond_b
    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/16 v1, 0xb

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdUnit$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    goto/16 :goto_b

    :cond_c
    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/16 v1, 0xc

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdUnit$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_c

    :catch_0
    move-exception v0

    new-instance v1, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    invoke-direct {v1, v0}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public bridge synthetic build()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->build()Lcom/flurry/android/AdUnit;

    move-result-object v0

    return-object v0
.end method

.method public clearAdFrames()Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdUnit$Builder;->bG:Ljava/util/List;

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearAdSpace()Lcom/flurry/android/AdUnit$Builder;
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdUnit$Builder;->bE:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    aput-boolean v1, v0, v1

    return-object p0
.end method

.method public clearAdomain()Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdUnit$Builder;->bQ:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xc

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearCombinable()Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x3

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearExpiration()Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearExpirationTime()Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xa

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearGroupId()Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdUnit$Builder;->bI:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearIdHash()Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdUnit$Builder;->bJ:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x5

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearNewCap()Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x7

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearPreviousCap()Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearPreviousCapType()Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0x9

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearPrice()Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xb

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearServeTime()Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x6

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public getAdFrames()Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdUnit$Builder;->bG:Ljava/util/List;

    return-object v0
.end method

.method public getAdSpace()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdUnit$Builder;->bE:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getAdomain()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdUnit$Builder;->bQ:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getCombinable()Ljava/lang/Integer;
    .locals 1

    iget v0, p0, Lcom/flurry/android/AdUnit$Builder;->bH:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getExpiration()Ljava/lang/Long;
    .locals 2

    iget-wide v0, p0, Lcom/flurry/android/AdUnit$Builder;->bF:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public getExpirationTime()Ljava/lang/Long;
    .locals 2

    iget-wide v0, p0, Lcom/flurry/android/AdUnit$Builder;->bO:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public getGroupId()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdUnit$Builder;->bI:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getIdHash()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdUnit$Builder;->bJ:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getNewCap()Ljava/lang/Integer;
    .locals 1

    iget v0, p0, Lcom/flurry/android/AdUnit$Builder;->bL:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getPreviousCap()Ljava/lang/Integer;
    .locals 1

    iget v0, p0, Lcom/flurry/android/AdUnit$Builder;->bM:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getPreviousCapType()Ljava/lang/Integer;
    .locals 1

    iget v0, p0, Lcom/flurry/android/AdUnit$Builder;->bN:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getPrice()Ljava/lang/Long;
    .locals 2

    iget-wide v0, p0, Lcom/flurry/android/AdUnit$Builder;->bP:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public getServeTime()Ljava/lang/Long;
    .locals 2

    iget-wide v0, p0, Lcom/flurry/android/AdUnit$Builder;->bK:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public hasAdFrames()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x2

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasAdSpace()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasAdomain()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xc

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasCombinable()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x3

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasExpiration()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasExpirationTime()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xa

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasGroupId()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x4

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasIdHash()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x5

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasNewCap()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x7

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasPreviousCap()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0x8

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasPreviousCapType()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0x9

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasPrice()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xb

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasServeTime()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x6

    aget-boolean v0, v0, v1

    return v0
.end method

.method public setAdFrames(Ljava/util/List;)Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    const/4 v2, 0x2

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdUnit$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdUnit$Builder;->bG:Ljava/util/List;

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setAdSpace(Ljava/lang/CharSequence;)Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdUnit$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdUnit$Builder;->bE:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setAdomain(Ljava/lang/CharSequence;)Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    const/16 v2, 0xc

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdUnit$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdUnit$Builder;->bQ:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setCombinable(I)Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    const/4 v2, 0x3

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/AdUnit$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput p1, p0, Lcom/flurry/android/AdUnit$Builder;->bH:I

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setExpiration(J)Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    const/4 v2, 0x1

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/AdUnit$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-wide p1, p0, Lcom/flurry/android/AdUnit$Builder;->bF:J

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    aput-boolean v2, v0, v2

    return-object p0
.end method

.method public setExpirationTime(J)Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    const/16 v2, 0xa

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/AdUnit$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-wide p1, p0, Lcom/flurry/android/AdUnit$Builder;->bO:J

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setGroupId(Ljava/lang/CharSequence;)Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    const/4 v2, 0x4

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdUnit$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdUnit$Builder;->bI:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setIdHash(Ljava/lang/CharSequence;)Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    const/4 v2, 0x5

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdUnit$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdUnit$Builder;->bJ:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setNewCap(I)Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    const/4 v2, 0x7

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/AdUnit$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput p1, p0, Lcom/flurry/android/AdUnit$Builder;->bL:I

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setPreviousCap(I)Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    const/16 v2, 0x8

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/AdUnit$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput p1, p0, Lcom/flurry/android/AdUnit$Builder;->bM:I

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setPreviousCapType(I)Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    const/16 v2, 0x9

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/AdUnit$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput p1, p0, Lcom/flurry/android/AdUnit$Builder;->bN:I

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setPrice(J)Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    const/16 v2, 0xb

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/AdUnit$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-wide p1, p0, Lcom/flurry/android/AdUnit$Builder;->bP:J

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setServeTime(J)Lcom/flurry/android/AdUnit$Builder;
    .locals 3

    const/4 v2, 0x6

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/AdUnit$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-wide p1, p0, Lcom/flurry/android/AdUnit$Builder;->bK:J

    invoke-virtual {p0}, Lcom/flurry/android/AdUnit$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method
