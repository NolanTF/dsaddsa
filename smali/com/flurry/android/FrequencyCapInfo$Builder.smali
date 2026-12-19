.class public Lcom/flurry/android/FrequencyCapInfo$Builder;
.super Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase;

# interfaces
.implements Lcom/flurry/org/apache/avro/data/RecordBuilder;


# instance fields
.field private bJ:Ljava/lang/CharSequence;

.field private bK:J

.field private bL:I

.field private bM:I

.field private bN:I

.field private bO:J

.field private cI:I


# direct methods
.method synthetic constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/flurry/android/FrequencyCapInfo$Builder;-><init>(B)V

    return-void
.end method

.method private constructor <init>(B)V
    .locals 1

    sget-object v0, Lcom/flurry/android/FrequencyCapInfo;->SCHEMA$:Lcom/flurry/org/apache/avro/Schema;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase;-><init>(Lcom/flurry/org/apache/avro/Schema;)V

    return-void
.end method


# virtual methods
.method public build()Lcom/flurry/android/FrequencyCapInfo;
    .locals 3

    :try_start_0
    new-instance v2, Lcom/flurry/android/FrequencyCapInfo;

    invoke-direct {v2}, Lcom/flurry/android/FrequencyCapInfo;-><init>()V

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->bJ:Ljava/lang/CharSequence;

    :goto_0
    iput-object v0, v2, Lcom/flurry/android/FrequencyCapInfo;->bJ:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_1

    iget-wide v0, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->bK:J

    :goto_1
    iput-wide v0, v2, Lcom/flurry/android/FrequencyCapInfo;->bK:J

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x2

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_2

    iget-wide v0, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->bO:J

    :goto_2
    iput-wide v0, v2, Lcom/flurry/android/FrequencyCapInfo;->bO:J

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x3

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->cI:I

    :goto_3
    iput v0, v2, Lcom/flurry/android/FrequencyCapInfo;->cI:I

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x4

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_4

    iget v0, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->bL:I

    :goto_4
    iput v0, v2, Lcom/flurry/android/FrequencyCapInfo;->bL:I

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x5

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_5

    iget v0, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->bM:I

    :goto_5
    iput v0, v2, Lcom/flurry/android/FrequencyCapInfo;->bM:I

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x6

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_6

    iget v0, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->bN:I

    :goto_6
    iput v0, v2, Lcom/flurry/android/FrequencyCapInfo;->bN:I

    return-object v2

    :cond_0
    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    goto :goto_2

    :cond_3
    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x3

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_3

    :cond_4
    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x4

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_4

    :cond_5
    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x5

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_5

    :cond_6
    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x6

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    goto :goto_6

    :catch_0
    move-exception v0

    new-instance v1, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    invoke-direct {v1, v0}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public bridge synthetic build()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->build()Lcom/flurry/android/FrequencyCapInfo;

    move-result-object v0

    return-object v0
.end method

.method public clearExpirationTime()Lcom/flurry/android/FrequencyCapInfo$Builder;
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearIdHash()Lcom/flurry/android/FrequencyCapInfo$Builder;
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->bJ:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    aput-boolean v1, v0, v1

    return-object p0
.end method

.method public clearNewCap()Lcom/flurry/android/FrequencyCapInfo$Builder;
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearPreviousCap()Lcom/flurry/android/FrequencyCapInfo$Builder;
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x5

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearPreviousCapType()Lcom/flurry/android/FrequencyCapInfo$Builder;
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x6

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearServeTime()Lcom/flurry/android/FrequencyCapInfo$Builder;
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearViews()Lcom/flurry/android/FrequencyCapInfo$Builder;
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x3

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public getExpirationTime()Ljava/lang/Long;
    .locals 2

    iget-wide v0, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->bO:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public getIdHash()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->bJ:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getNewCap()Ljava/lang/Integer;
    .locals 1

    iget v0, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->bL:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getPreviousCap()Ljava/lang/Integer;
    .locals 1

    iget v0, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->bM:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getPreviousCapType()Ljava/lang/Integer;
    .locals 1

    iget v0, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->bN:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getServeTime()Ljava/lang/Long;
    .locals 2

    iget-wide v0, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->bK:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public getViews()Ljava/lang/Integer;
    .locals 1

    iget v0, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->cI:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public hasExpirationTime()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x2

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasIdHash()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasNewCap()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x4

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasPreviousCap()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x5

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasPreviousCapType()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x6

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasServeTime()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasViews()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x3

    aget-boolean v0, v0, v1

    return v0
.end method

.method public setExpirationTime(J)Lcom/flurry/android/FrequencyCapInfo$Builder;
    .locals 3

    const/4 v2, 0x2

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/FrequencyCapInfo$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-wide p1, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->bO:J

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setIdHash(Ljava/lang/CharSequence;)Lcom/flurry/android/FrequencyCapInfo$Builder;
    .locals 3

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/FrequencyCapInfo$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->bJ:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setNewCap(I)Lcom/flurry/android/FrequencyCapInfo$Builder;
    .locals 3

    const/4 v2, 0x4

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/FrequencyCapInfo$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput p1, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->bL:I

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setPreviousCap(I)Lcom/flurry/android/FrequencyCapInfo$Builder;
    .locals 3

    const/4 v2, 0x5

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/FrequencyCapInfo$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput p1, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->bM:I

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setPreviousCapType(I)Lcom/flurry/android/FrequencyCapInfo$Builder;
    .locals 3

    const/4 v2, 0x6

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/FrequencyCapInfo$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput p1, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->bN:I

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setServeTime(J)Lcom/flurry/android/FrequencyCapInfo$Builder;
    .locals 3

    const/4 v2, 0x1

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/FrequencyCapInfo$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-wide p1, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->bK:J

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    aput-boolean v2, v0, v2

    return-object p0
.end method

.method public setViews(I)Lcom/flurry/android/FrequencyCapInfo$Builder;
    .locals 3

    const/4 v2, 0x3

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/FrequencyCapInfo$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput p1, p0, Lcom/flurry/android/FrequencyCapInfo$Builder;->cI:I

    invoke-virtual {p0}, Lcom/flurry/android/FrequencyCapInfo$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method
