.class public Lcom/flurry/org/apache/avro/io/BinaryData;
.super Ljava/lang/Object;


# static fields
.field private static final DECODERS:Ljava/lang/ThreadLocal;

.field private static final HASH_DATA:Ljava/lang/ThreadLocal;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/flurry/org/apache/avro/io/BinaryData$1;

    invoke-direct {v0}, Lcom/flurry/org/apache/avro/io/BinaryData$1;-><init>()V

    sput-object v0, Lcom/flurry/org/apache/avro/io/BinaryData;->DECODERS:Ljava/lang/ThreadLocal;

    new-instance v0, Lcom/flurry/org/apache/avro/io/BinaryData$2;

    invoke-direct {v0}, Lcom/flurry/org/apache/avro/io/BinaryData$2;-><init>()V

    sput-object v0, Lcom/flurry/org/apache/avro/io/BinaryData;->HASH_DATA:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static compare(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;Lcom/flurry/org/apache/avro/Schema;)I
    .locals 25

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$000(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v13

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$100(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v14

    sget-object v1, Lcom/flurry/org/apache/avro/io/BinaryData$3;->$SwitchMap$org$apache$avro$Schema$Type:[I

    invoke-virtual/range {p1 .. p1}, Lcom/flurry/org/apache/avro/Schema;->getType()Lcom/flurry/org/apache/avro/Schema$Type;

    move-result-object v2

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/Schema$Type;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    new-instance v1, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    const-string v2, "Unexpected schema to compare!"

    invoke-direct {v1, v2}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_0
    invoke-virtual/range {p1 .. p1}, Lcom/flurry/org/apache/avro/Schema;->getFields()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/flurry/org/apache/avro/Schema$Field;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema$Field;->order()Lcom/flurry/org/apache/avro/Schema$Field$Order;

    move-result-object v2

    sget-object v4, Lcom/flurry/org/apache/avro/Schema$Field$Order;->IGNORE:Lcom/flurry/org/apache/avro/Schema$Field$Order;

    if-ne v2, v4, :cond_1

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v2

    invoke-static {v2, v13}, Lcom/flurry/org/apache/avro/generic/GenericDatumReader;->skip(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/io/Decoder;)V

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v1

    invoke-static {v1, v14}, Lcom/flurry/org/apache/avro/generic/GenericDatumReader;->skip(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/io/Decoder;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v2

    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lcom/flurry/org/apache/avro/io/BinaryData;->compare(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;Lcom/flurry/org/apache/avro/Schema;)I

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema$Field;->order()Lcom/flurry/org/apache/avro/Schema$Field$Order;

    move-result-object v1

    sget-object v3, Lcom/flurry/org/apache/avro/Schema$Field$Order;->DESCENDING:Lcom/flurry/org/apache/avro/Schema$Field$Order;

    if-eq v1, v3, :cond_3

    move v1, v2

    :cond_2
    :goto_1
    return v1

    :cond_3
    neg-int v1, v2

    goto :goto_1

    :cond_4
    const/4 v1, 0x0

    goto :goto_1

    :pswitch_1
    invoke-virtual {v13}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v1

    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v2

    if-ne v1, v2, :cond_5

    const/4 v1, 0x0

    goto :goto_1

    :cond_5
    if-le v1, v2, :cond_6

    const/4 v1, 0x1

    goto :goto_1

    :cond_6
    const/4 v1, -0x1

    goto :goto_1

    :pswitch_2
    invoke-virtual {v13}, Lcom/flurry/org/apache/avro/io/Decoder;->readLong()J

    move-result-wide v1

    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/io/Decoder;->readLong()J

    move-result-wide v3

    cmp-long v5, v1, v3

    if-nez v5, :cond_7

    const/4 v1, 0x0

    goto :goto_1

    :cond_7
    cmp-long v1, v1, v3

    if-lez v1, :cond_8

    const/4 v1, 0x1

    goto :goto_1

    :cond_8
    const/4 v1, -0x1

    goto :goto_1

    :pswitch_3
    const-wide/16 v5, 0x0

    const-wide/16 v1, 0x0

    const-wide/16 v9, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v7, 0x0

    :goto_2
    const-wide/16 v11, 0x0

    cmp-long v11, v1, v11

    if-nez v11, :cond_18

    invoke-virtual {v13}, Lcom/flurry/org/apache/avro/io/Decoder;->readLong()J

    move-result-wide v1

    const-wide/16 v11, 0x0

    cmp-long v11, v1, v11

    if-gez v11, :cond_9

    neg-long v1, v1

    invoke-virtual {v13}, Lcom/flurry/org/apache/avro/io/Decoder;->readLong()J

    :cond_9
    add-long/2addr v3, v1

    move-wide v11, v3

    move-wide v3, v1

    :goto_3
    const-wide/16 v1, 0x0

    cmp-long v1, v9, v1

    if-nez v1, :cond_17

    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/io/Decoder;->readLong()J

    move-result-wide v1

    const-wide/16 v9, 0x0

    cmp-long v9, v1, v9

    if-gez v9, :cond_a

    neg-long v1, v1

    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/io/Decoder;->readLong()J

    :cond_a
    add-long/2addr v7, v1

    move-wide v8, v7

    :goto_4
    const-wide/16 v15, 0x0

    cmp-long v7, v3, v15

    if-eqz v7, :cond_b

    const-wide/16 v15, 0x0

    cmp-long v7, v1, v15

    if-nez v7, :cond_e

    :cond_b
    cmp-long v1, v11, v8

    if-nez v1, :cond_c

    const/4 v1, 0x0

    goto :goto_1

    :cond_c
    cmp-long v1, v11, v8

    if-lez v1, :cond_d

    const/4 v1, 0x1

    goto :goto_1

    :cond_d
    const/4 v1, -0x1

    goto :goto_1

    :cond_e
    invoke-static {v11, v12, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v15

    move-wide/from16 v19, v1

    move-wide/from16 v21, v3

    move-wide/from16 v2, v19

    move-wide/from16 v23, v5

    move-wide/from16 v6, v23

    move-wide/from16 v4, v21

    :goto_5
    cmp-long v1, v6, v15

    if-gez v1, :cond_f

    invoke-virtual/range {p1 .. p1}, Lcom/flurry/org/apache/avro/Schema;->getElementType()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v1

    move-object/from16 v0, p0

    invoke-static {v0, v1}, Lcom/flurry/org/apache/avro/io/BinaryData;->compare(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;Lcom/flurry/org/apache/avro/Schema;)I

    move-result v1

    if-nez v1, :cond_2

    const-wide/16 v17, 0x1

    add-long v6, v6, v17

    const-wide/16 v17, 0x1

    sub-long v4, v4, v17

    const-wide/16 v17, 0x1

    sub-long v1, v2, v17

    move-wide v2, v1

    goto :goto_5

    :cond_f
    move-wide/from16 v19, v8

    move-wide v9, v2

    move-wide v1, v4

    move-wide v3, v11

    move-wide/from16 v21, v6

    move-wide/from16 v5, v21

    move-wide/from16 v7, v19

    goto :goto_2

    :pswitch_4
    new-instance v1, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    const-string v2, "Can\'t compare maps!"

    invoke-direct {v1, v2}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_5
    invoke-virtual {v13}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v1

    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v2

    if-ne v1, v2, :cond_10

    invoke-virtual/range {p1 .. p1}, Lcom/flurry/org/apache/avro/Schema;->getTypes()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/flurry/org/apache/avro/Schema;

    move-object/from16 v0, p0

    invoke-static {v0, v1}, Lcom/flurry/org/apache/avro/io/BinaryData;->compare(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;Lcom/flurry/org/apache/avro/Schema;)I

    move-result v1

    goto/16 :goto_1

    :cond_10
    sub-int/2addr v1, v2

    goto/16 :goto_1

    :pswitch_6
    invoke-virtual/range {p1 .. p1}, Lcom/flurry/org/apache/avro/Schema;->getFixedSize()I

    move-result v3

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$200(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    move-result-object v1

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getBuf()[B

    move-result-object v1

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$200(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    move-result-object v2

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getPos()I

    move-result v2

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$300(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    move-result-object v4

    invoke-virtual {v4}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getBuf()[B

    move-result-object v4

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$300(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    move-result-object v5

    invoke-virtual {v5}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getPos()I

    move-result v5

    move v6, v3

    invoke-static/range {v1 .. v6}, Lcom/flurry/org/apache/avro/io/BinaryData;->compareBytes([BII[BII)I

    move-result v1

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$000(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v2

    invoke-virtual {v2, v3}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->skipFixed(I)V

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$100(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v2

    invoke-virtual {v2, v3}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->skipFixed(I)V

    goto/16 :goto_1

    :pswitch_7
    invoke-virtual {v13}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v3

    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v6

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$200(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    move-result-object v1

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getBuf()[B

    move-result-object v1

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$200(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    move-result-object v2

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getPos()I

    move-result v2

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$300(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    move-result-object v4

    invoke-virtual {v4}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getBuf()[B

    move-result-object v4

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$300(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    move-result-object v5

    invoke-virtual {v5}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getPos()I

    move-result v5

    invoke-static/range {v1 .. v6}, Lcom/flurry/org/apache/avro/io/BinaryData;->compareBytes([BII[BII)I

    move-result v1

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$000(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v2

    invoke-virtual {v2, v3}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->skipFixed(I)V

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$100(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v2

    invoke-virtual {v2, v6}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->skipFixed(I)V

    goto/16 :goto_1

    :pswitch_8
    invoke-virtual {v13}, Lcom/flurry/org/apache/avro/io/Decoder;->readFloat()F

    move-result v1

    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/io/Decoder;->readFloat()F

    move-result v2

    cmpl-float v3, v1, v2

    if-nez v3, :cond_11

    const/4 v1, 0x0

    goto/16 :goto_1

    :cond_11
    cmpl-float v1, v1, v2

    if-lez v1, :cond_12

    const/4 v1, 0x1

    goto/16 :goto_1

    :cond_12
    const/4 v1, -0x1

    goto/16 :goto_1

    :pswitch_9
    invoke-virtual {v13}, Lcom/flurry/org/apache/avro/io/Decoder;->readDouble()D

    move-result-wide v1

    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/io/Decoder;->readDouble()D

    move-result-wide v3

    cmpl-double v5, v1, v3

    if-nez v5, :cond_13

    const/4 v1, 0x0

    goto/16 :goto_1

    :cond_13
    cmpl-double v1, v1, v3

    if-lez v1, :cond_14

    const/4 v1, 0x1

    goto/16 :goto_1

    :cond_14
    const/4 v1, -0x1

    goto/16 :goto_1

    :pswitch_a
    invoke-virtual {v13}, Lcom/flurry/org/apache/avro/io/Decoder;->readBoolean()Z

    move-result v1

    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/io/Decoder;->readBoolean()Z

    move-result v2

    if-ne v1, v2, :cond_15

    const/4 v1, 0x0

    goto/16 :goto_1

    :cond_15
    if-eqz v1, :cond_16

    const/4 v1, 0x1

    goto/16 :goto_1

    :cond_16
    const/4 v1, -0x1

    goto/16 :goto_1

    :pswitch_b
    const/4 v1, 0x0

    goto/16 :goto_1

    :cond_17
    move-wide v1, v9

    move-wide/from16 v19, v7

    move-wide/from16 v8, v19

    goto/16 :goto_4

    :cond_18
    move-wide v11, v3

    move-wide v3, v1

    goto/16 :goto_3

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
    .end packed-switch
.end method

.method public static compare([BII[BIILcom/flurry/org/apache/avro/Schema;)I
    .locals 7

    sget-object v0, Lcom/flurry/org/apache/avro/io/BinaryData;->DECODERS:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->set([BII[BII)V

    :try_start_0
    invoke-static {v0, p6}, Lcom/flurry/org/apache/avro/io/BinaryData;->compare(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;Lcom/flurry/org/apache/avro/Schema;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    return v0

    :catch_0
    move-exception v0

    new-instance v1, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    invoke-direct {v1, v0}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static compare([BI[BILcom/flurry/org/apache/avro/Schema;)I
    .locals 7

    array-length v0, p0

    sub-int v2, v0, p1

    array-length v0, p2

    sub-int v5, v0, p3

    move-object v0, p0

    move v1, p1

    move-object v3, p2

    move v4, p3

    move-object v6, p4

    invoke-static/range {v0 .. v6}, Lcom/flurry/org/apache/avro/io/BinaryData;->compare([BII[BIILcom/flurry/org/apache/avro/Schema;)I

    move-result v0

    return v0
.end method

.method public static compareBytes([BII[BII)I
    .locals 4

    add-int v0, p1, p2

    add-int v1, p4, p5

    :goto_0
    if-ge p1, v0, :cond_1

    if-ge p4, v1, :cond_1

    aget-byte v2, p0, p1

    and-int/lit16 v2, v2, 0xff

    aget-byte v3, p3, p4

    and-int/lit16 v3, v3, 0xff

    if-eq v2, v3, :cond_0

    sub-int v0, v2, v3

    :goto_1
    return v0

    :cond_0
    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_1
    sub-int v0, p2, p5

    goto :goto_1
.end method

.method public static encodeBoolean(Z[BI)I
    .locals 2

    const/4 v1, 0x1

    if-eqz p0, :cond_0

    move v0, v1

    :goto_0
    aput-byte v0, p1, p2

    return v1

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static encodeDouble(D[BI)I
    .locals 6

    const-wide/16 v4, -0x1

    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    and-long v2, v0, v4

    long-to-int v2, v2

    const/16 v3, 0x20

    ushr-long/2addr v0, v3

    and-long/2addr v0, v4

    long-to-int v0, v0

    and-int/lit16 v1, v2, 0xff

    int-to-byte v1, v1

    aput-byte v1, p2, p3

    add-int/lit8 v1, p3, 0x4

    and-int/lit16 v3, v0, 0xff

    int-to-byte v3, v3

    aput-byte v3, p2, v1

    add-int/lit8 v1, p3, 0x5

    ushr-int/lit8 v3, v0, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, p2, v1

    add-int/lit8 v1, p3, 0x1

    ushr-int/lit8 v3, v2, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, p2, v1

    add-int/lit8 v1, p3, 0x2

    ushr-int/lit8 v3, v2, 0x10

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, p2, v1

    add-int/lit8 v1, p3, 0x6

    ushr-int/lit8 v3, v0, 0x10

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, p2, v1

    add-int/lit8 v1, p3, 0x7

    ushr-int/lit8 v0, v0, 0x18

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    aput-byte v0, p2, v1

    add-int/lit8 v0, p3, 0x3

    ushr-int/lit8 v1, v2, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p2, v0

    const/16 v0, 0x8

    return v0
.end method

.method public static encodeFloat(F[BI)I
    .locals 3

    const/4 v0, 0x1

    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    and-int/lit16 v2, v1, 0xff

    int-to-byte v2, v2

    aput-byte v2, p1, p2

    add-int/2addr v0, p2

    ushr-int/lit8 v2, v1, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, p1, v0

    add-int/lit8 v0, p2, 0x2

    ushr-int/lit8 v2, v1, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, p1, v0

    add-int/lit8 v0, p2, 0x3

    ushr-int/lit8 v1, v1, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    const/4 v0, 0x4

    return v0
.end method

.method public static encodeInt(I[BI)I
    .locals 5

    const/16 v4, 0x7f

    shl-int/lit8 v0, p0, 0x1

    shr-int/lit8 v1, p0, 0x1f

    xor-int/2addr v0, v1

    and-int/lit8 v1, v0, -0x80

    if-eqz v1, :cond_2

    add-int/lit8 v1, p2, 0x1

    or-int/lit16 v2, v0, 0x80

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, p1, p2

    ushr-int/lit8 v2, v0, 0x7

    if-le v2, v4, :cond_0

    add-int/lit8 v0, v1, 0x1

    or-int/lit16 v3, v2, 0x80

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, p1, v1

    ushr-int/lit8 v2, v2, 0x7

    if-le v2, v4, :cond_1

    add-int/lit8 v1, v0, 0x1

    or-int/lit16 v3, v2, 0x80

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, p1, v0

    ushr-int/lit8 v2, v2, 0x7

    if-le v2, v4, :cond_0

    add-int/lit8 v0, v1, 0x1

    or-int/lit16 v3, v2, 0x80

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, p1, v1

    ushr-int/lit8 v1, v2, 0x7

    :goto_0
    add-int/lit8 v2, v0, 0x1

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    sub-int v0, v2, p2

    return v0

    :cond_0
    move v0, v1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v2

    goto :goto_0

    :cond_2
    move v1, v0

    move v0, p2

    goto :goto_0
.end method

.method public static encodeLong(J[BI)I
    .locals 10

    const/4 v0, 0x1

    shl-long v0, p0, v0

    const/16 v2, 0x3f

    shr-long v2, p0, v2

    xor-long v1, v0, v2

    const-wide/16 v3, -0x80

    and-long/2addr v3, v1

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-eqz v0, :cond_2

    add-int/lit8 v0, p3, 0x1

    const-wide/16 v3, 0x80

    or-long/2addr v3, v1

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    long-to-int v3, v3

    int-to-byte v3, v3

    aput-byte v3, p2, p3

    const/4 v3, 0x7

    ushr-long v2, v1, v3

    const-wide/16 v4, 0x7f

    cmp-long v1, v2, v4

    if-lez v1, :cond_1

    add-int/lit8 v1, v0, 0x1

    const-wide/16 v4, 0x80

    or-long/2addr v4, v2

    const-wide/16 v6, 0xff

    and-long/2addr v4, v6

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, p2, v0

    const/4 v0, 0x7

    ushr-long/2addr v2, v0

    const-wide/16 v4, 0x7f

    cmp-long v0, v2, v4

    if-lez v0, :cond_0

    add-int/lit8 v0, v1, 0x1

    const-wide/16 v4, 0x80

    or-long/2addr v4, v2

    const-wide/16 v6, 0xff

    and-long/2addr v4, v6

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, p2, v1

    const/4 v1, 0x7

    ushr-long/2addr v2, v1

    const-wide/16 v4, 0x7f

    cmp-long v1, v2, v4

    if-lez v1, :cond_1

    add-int/lit8 v1, v0, 0x1

    const-wide/16 v4, 0x80

    or-long/2addr v4, v2

    const-wide/16 v6, 0xff

    and-long/2addr v4, v6

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, p2, v0

    const/4 v0, 0x7

    ushr-long/2addr v2, v0

    const-wide/16 v4, 0x7f

    cmp-long v0, v2, v4

    if-lez v0, :cond_0

    add-int/lit8 v0, v1, 0x1

    const-wide/16 v4, 0x80

    or-long/2addr v4, v2

    const-wide/16 v6, 0xff

    and-long/2addr v4, v6

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, p2, v1

    const/4 v1, 0x7

    ushr-long/2addr v2, v1

    const-wide/16 v4, 0x7f

    cmp-long v1, v2, v4

    if-lez v1, :cond_1

    add-int/lit8 v1, v0, 0x1

    const-wide/16 v4, 0x80

    or-long/2addr v4, v2

    const-wide/16 v6, 0xff

    and-long/2addr v4, v6

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, p2, v0

    const/4 v0, 0x7

    ushr-long/2addr v2, v0

    const-wide/16 v4, 0x7f

    cmp-long v0, v2, v4

    if-lez v0, :cond_0

    add-int/lit8 v0, v1, 0x1

    const-wide/16 v4, 0x80

    or-long/2addr v4, v2

    const-wide/16 v6, 0xff

    and-long/2addr v4, v6

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, p2, v1

    const/4 v1, 0x7

    ushr-long/2addr v2, v1

    const-wide/16 v4, 0x7f

    cmp-long v1, v2, v4

    if-lez v1, :cond_1

    add-int/lit8 v1, v0, 0x1

    const-wide/16 v4, 0x80

    or-long/2addr v4, v2

    const-wide/16 v6, 0xff

    and-long/2addr v4, v6

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, p2, v0

    const/4 v0, 0x7

    ushr-long/2addr v2, v0

    const-wide/16 v4, 0x7f

    cmp-long v0, v2, v4

    if-lez v0, :cond_0

    add-int/lit8 v0, v1, 0x1

    const-wide/16 v4, 0x80

    or-long/2addr v4, v2

    const-wide/16 v6, 0xff

    and-long/2addr v4, v6

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, p2, v1

    const/4 v1, 0x7

    ushr-long v1, v2, v1

    :goto_0
    add-int/lit8 v3, v0, 0x1

    long-to-int v1, v1

    int-to-byte v1, v1

    aput-byte v1, p2, v0

    sub-int v0, v3, p3

    return v0

    :cond_0
    move v0, v1

    move-wide v8, v2

    move-wide v1, v8

    goto :goto_0

    :cond_1
    move-wide v1, v2

    goto :goto_0

    :cond_2
    move v0, p3

    goto :goto_0
.end method

.method private static hashBytes(ILcom/flurry/org/apache/avro/io/BinaryData$HashData;IZ)I
    .locals 5

    invoke-static {p1}, Lcom/flurry/org/apache/avro/io/BinaryData$HashData;->access$500(Lcom/flurry/org/apache/avro/io/BinaryData$HashData;)Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getBuf()[B

    move-result-object v3

    invoke-static {p1}, Lcom/flurry/org/apache/avro/io/BinaryData$HashData;->access$500(Lcom/flurry/org/apache/avro/io/BinaryData$HashData;)Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getPos()I

    move-result v1

    add-int v2, v1, p2

    if-eqz p3, :cond_0

    add-int/lit8 v0, v2, -0x1

    move v2, v0

    move v0, p0

    :goto_0
    if-lt v2, v1, :cond_1

    mul-int/lit8 v0, v0, 0x1f

    aget-byte v4, v3, v2

    add-int p0, v0, v4

    add-int/lit8 v0, v2, -0x1

    move v2, v0

    move v0, p0

    goto :goto_0

    :cond_0
    move v0, p0

    :goto_1
    if-ge v1, v2, :cond_1

    mul-int/lit8 v0, v0, 0x1f

    aget-byte v4, v3, v1

    add-int p0, v0, v4

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    move v0, p0

    goto :goto_1

    :cond_1
    invoke-static {p1}, Lcom/flurry/org/apache/avro/io/BinaryData$HashData;->access$400(Lcom/flurry/org/apache/avro/io/BinaryData$HashData;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v1

    invoke-virtual {v1, p2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->skipFixed(I)V

    return v0
.end method

.method private static hashCode(Lcom/flurry/org/apache/avro/io/BinaryData$HashData;Lcom/flurry/org/apache/avro/Schema;)I
    .locals 13

    const-wide/16 v2, 0x0

    const/16 v6, 0x20

    const/4 v1, 0x0

    const/4 v0, 0x1

    invoke-static {p0}, Lcom/flurry/org/apache/avro/io/BinaryData$HashData;->access$400(Lcom/flurry/org/apache/avro/io/BinaryData$HashData;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v7

    sget-object v4, Lcom/flurry/org/apache/avro/io/BinaryData$3;->$SwitchMap$org$apache$avro$Schema$Type:[I

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getType()Lcom/flurry/org/apache/avro/Schema$Type;

    move-result-object v5

    invoke-virtual {v5}, Lcom/flurry/org/apache/avro/Schema$Type;->ordinal()I

    move-result v5

    aget v4, v4, v5

    packed-switch v4, :pswitch_data_0

    new-instance v0, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    const-string v1, "Unexpected schema to hashCode!"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFields()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v1, v0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/Schema$Field;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->order()Lcom/flurry/org/apache/avro/Schema$Field$Order;

    move-result-object v3

    sget-object v4, Lcom/flurry/org/apache/avro/Schema$Field$Order;->IGNORE:Lcom/flurry/org/apache/avro/Schema$Field$Order;

    if-ne v3, v4, :cond_0

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    invoke-static {v0, v7}, Lcom/flurry/org/apache/avro/generic/GenericDatumReader;->skip(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/io/Decoder;)V

    goto :goto_0

    :cond_0
    mul-int/lit8 v1, v1, 0x1f

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/flurry/org/apache/avro/io/BinaryData;->hashCode(Lcom/flurry/org/apache/avro/io/BinaryData$HashData;Lcom/flurry/org/apache/avro/Schema;)I

    move-result v0

    add-int/2addr v0, v1

    move v1, v0

    goto :goto_0

    :pswitch_1
    invoke-virtual {v7}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v1

    :cond_1
    :goto_1
    :pswitch_2
    return v1

    :pswitch_3
    invoke-virtual {v7}, Lcom/flurry/org/apache/avro/io/Decoder;->readFloat()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    goto :goto_1

    :pswitch_4
    invoke-virtual {v7}, Lcom/flurry/org/apache/avro/io/Decoder;->readLong()J

    move-result-wide v0

    ushr-long v2, v0, v6

    xor-long/2addr v0, v2

    long-to-int v1, v0

    goto :goto_1

    :pswitch_5
    invoke-virtual {v7}, Lcom/flurry/org/apache/avro/io/Decoder;->readDouble()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    ushr-long v2, v0, v6

    xor-long/2addr v0, v2

    long-to-int v1, v0

    goto :goto_1

    :pswitch_6
    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getElementType()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v8

    invoke-virtual {v7}, Lcom/flurry/org/apache/avro/io/Decoder;->readArrayStart()J

    move-result-wide v4

    move v1, v0

    move-wide v11, v4

    move-wide v5, v11

    :goto_2
    cmp-long v0, v5, v2

    if-eqz v0, :cond_1

    move v4, v1

    move-wide v0, v2

    :goto_3
    cmp-long v9, v0, v5

    if-gez v9, :cond_2

    mul-int/lit8 v4, v4, 0x1f

    invoke-static {p0, v8}, Lcom/flurry/org/apache/avro/io/BinaryData;->hashCode(Lcom/flurry/org/apache/avro/io/BinaryData$HashData;Lcom/flurry/org/apache/avro/Schema;)I

    move-result v9

    add-int/2addr v4, v9

    const-wide/16 v9, 0x1

    add-long/2addr v0, v9

    goto :goto_3

    :cond_2
    invoke-virtual {v7}, Lcom/flurry/org/apache/avro/io/Decoder;->arrayNext()J

    move-result-wide v0

    move-wide v5, v0

    move v1, v4

    goto :goto_2

    :pswitch_7
    new-instance v0, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    const-string v1, "Can\'t hashCode maps!"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_8
    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getTypes()Ljava/util/List;

    move-result-object v0

    invoke-virtual {v7}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/Schema;

    invoke-static {p0, v0}, Lcom/flurry/org/apache/avro/io/BinaryData;->hashCode(Lcom/flurry/org/apache/avro/io/BinaryData$HashData;Lcom/flurry/org/apache/avro/Schema;)I

    move-result v1

    goto :goto_1

    :pswitch_9
    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFixedSize()I

    move-result v2

    invoke-static {v0, p0, v2, v1}, Lcom/flurry/org/apache/avro/io/BinaryData;->hashBytes(ILcom/flurry/org/apache/avro/io/BinaryData$HashData;IZ)I

    move-result v1

    goto :goto_1

    :pswitch_a
    invoke-virtual {v7}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v0

    invoke-static {v1, p0, v0, v1}, Lcom/flurry/org/apache/avro/io/BinaryData;->hashBytes(ILcom/flurry/org/apache/avro/io/BinaryData$HashData;IZ)I

    move-result v1

    goto :goto_1

    :pswitch_b
    invoke-virtual {v7}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v1

    invoke-static {v0, p0, v1, v0}, Lcom/flurry/org/apache/avro/io/BinaryData;->hashBytes(ILcom/flurry/org/apache/avro/io/BinaryData$HashData;IZ)I

    move-result v1

    goto :goto_1

    :pswitch_c
    invoke-virtual {v7}, Lcom/flurry/org/apache/avro/io/Decoder;->readBoolean()Z

    move-result v0

    if-eqz v0, :cond_3

    const/16 v0, 0x4cf

    :goto_4
    move v1, v0

    goto/16 :goto_1

    :cond_3
    const/16 v0, 0x4d5

    goto :goto_4

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_4
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_3
        :pswitch_5
        :pswitch_c
        :pswitch_2
    .end packed-switch
.end method

.method public static hashCode([BIILcom/flurry/org/apache/avro/Schema;)I
    .locals 2

    sget-object v0, Lcom/flurry/org/apache/avro/io/BinaryData;->HASH_DATA:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/BinaryData$HashData;

    invoke-virtual {v0, p0, p1, p2}, Lcom/flurry/org/apache/avro/io/BinaryData$HashData;->set([BII)V

    :try_start_0
    invoke-static {v0, p3}, Lcom/flurry/org/apache/avro/io/BinaryData;->hashCode(Lcom/flurry/org/apache/avro/io/BinaryData$HashData;Lcom/flurry/org/apache/avro/Schema;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    return v0

    :catch_0
    move-exception v0

    new-instance v1, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    invoke-direct {v1, v0}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static skipLong([BI)I
    .locals 3

    add-int/lit8 v1, p1, 0x1

    aget-byte v0, p0, p1

    :goto_0
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_0

    add-int/lit8 v2, v1, 0x1

    aget-byte v0, p0, v1

    move v1, v2

    goto :goto_0

    :cond_0
    return v1
.end method
