.class public Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;
.super Lcom/flurry/org/apache/avro/io/parsing/ValidatingGrammarGenerator;


# static fields
.field private static factory:Lcom/flurry/org/apache/avro/io/EncoderFactory;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/flurry/org/apache/avro/io/EncoderFactory;

    invoke-direct {v0}, Lcom/flurry/org/apache/avro/io/EncoderFactory;-><init>()V

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/EncoderFactory;->configureBufferSize(I)Lcom/flurry/org/apache/avro/io/EncoderFactory;

    move-result-object v0

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->factory:Lcom/flurry/org/apache/avro/io/EncoderFactory;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/parsing/ValidatingGrammarGenerator;-><init>()V

    return-void
.end method

.method private static bestBranch(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;)I
    .locals 7

    const/4 v2, 0x0

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getType()Lcom/flurry/org/apache/avro/Schema$Type;

    move-result-object v3

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/Schema;->getTypes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v1, v2

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/Schema;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema;->getType()Lcom/flurry/org/apache/avro/Schema$Type;

    move-result-object v5

    if-ne v3, v5, :cond_3

    sget-object v5, Lcom/flurry/org/apache/avro/Schema$Type;->RECORD:Lcom/flurry/org/apache/avro/Schema$Type;

    if-eq v3, v5, :cond_0

    sget-object v5, Lcom/flurry/org/apache/avro/Schema$Type;->ENUM:Lcom/flurry/org/apache/avro/Schema$Type;

    if-eq v3, v5, :cond_0

    sget-object v5, Lcom/flurry/org/apache/avro/Schema$Type;->FIXED:Lcom/flurry/org/apache/avro/Schema$Type;

    if-ne v3, v5, :cond_2

    :cond_0
    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFullName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema;->getFullName()Ljava/lang/String;

    move-result-object v0

    if-eqz v5, :cond_1

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    :cond_1
    if-ne v5, v0, :cond_3

    sget-object v0, Lcom/flurry/org/apache/avro/Schema$Type;->RECORD:Lcom/flurry/org/apache/avro/Schema$Type;

    if-ne v3, v0, :cond_3

    :cond_2
    :goto_1
    return v1

    :cond_3
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/Schema;->getTypes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/Schema;

    sget-object v4, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator$1;->$SwitchMap$org$apache$avro$Schema$Type:[I

    invoke-virtual {v3}, Lcom/flurry/org/apache/avro/Schema$Type;->ordinal()I

    move-result v5

    aget v4, v4, v5

    packed-switch v4, :pswitch_data_0

    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :pswitch_0
    sget-object v4, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator$1;->$SwitchMap$org$apache$avro$Schema$Type:[I

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema;->getType()Lcom/flurry/org/apache/avro/Schema$Type;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Type;->ordinal()I

    move-result v0

    aget v0, v4, v0

    packed-switch v0, :pswitch_data_1

    :pswitch_1
    goto :goto_3

    :pswitch_2
    move v1, v2

    goto :goto_1

    :pswitch_3
    sget-object v4, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator$1;->$SwitchMap$org$apache$avro$Schema$Type:[I

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema;->getType()Lcom/flurry/org/apache/avro/Schema$Type;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Type;->ordinal()I

    move-result v0

    aget v0, v4, v0

    packed-switch v0, :pswitch_data_2

    goto :goto_3

    :pswitch_4
    move v1, v2

    goto :goto_1

    :cond_5
    const/4 v1, -0x1

    goto :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
        :pswitch_3
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x4
        :pswitch_2
        :pswitch_1
        :pswitch_2
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x6
        :pswitch_4
    .end packed-switch
.end method

.method public static encode(Lcom/flurry/org/apache/avro/io/Encoder;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/codehaus/jackson/JsonNode;)V
    .locals 5

    const/4 v4, 0x0

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator$1;->$SwitchMap$org$apache$avro$Schema$Type:[I

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getType()Lcom/flurry/org/apache/avro/Schema$Type;

    move-result-object v1

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema$Type;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    :cond_0
    :goto_0
    return-void

    :pswitch_0
    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFields()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/Schema$Field;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Lcom/flurry/org/codehaus/jackson/JsonNode;->get(Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/JsonNode;

    move-result-object v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->defaultValue()Lcom/flurry/org/codehaus/jackson/JsonNode;

    move-result-object v1

    :cond_1
    if-nez v1, :cond_2

    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No default value for: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    invoke-static {p0, v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->encode(Lcom/flurry/org/apache/avro/io/Encoder;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/codehaus/jackson/JsonNode;)V

    goto :goto_1

    :pswitch_1
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->getTextValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/flurry/org/apache/avro/Schema;->getEnumOrdinal(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/io/Encoder;->writeEnum(I)V

    goto :goto_0

    :pswitch_2
    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/Encoder;->writeArrayStart()V

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->size()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/apache/avro/io/Encoder;->setItemCount(J)V

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getElementType()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v1

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/codehaus/jackson/JsonNode;

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/Encoder;->startItem()V

    invoke-static {p0, v1, v0}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->encode(Lcom/flurry/org/apache/avro/io/Encoder;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/codehaus/jackson/JsonNode;)V

    goto :goto_2

    :cond_3
    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/Encoder;->writeArrayEnd()V

    goto :goto_0

    :pswitch_3
    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/Encoder;->writeMapStart()V

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->size()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/apache/avro/io/Encoder;->setItemCount(J)V

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getValueType()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v1

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->getFieldNames()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/Encoder;->startItem()V

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/io/Encoder;->writeString(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/flurry/org/codehaus/jackson/JsonNode;->get(Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/JsonNode;

    move-result-object v0

    invoke-static {p0, v1, v0}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->encode(Lcom/flurry/org/apache/avro/io/Encoder;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/codehaus/jackson/JsonNode;)V

    goto :goto_3

    :cond_4
    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/Encoder;->writeMapEnd()V

    goto/16 :goto_0

    :pswitch_4
    invoke-virtual {p0, v4}, Lcom/flurry/org/apache/avro/io/Encoder;->writeIndex(I)V

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getTypes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/Schema;

    invoke-static {p0, v0, p2}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->encode(Lcom/flurry/org/apache/avro/io/Encoder;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/codehaus/jackson/JsonNode;)V

    goto/16 :goto_0

    :pswitch_5
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->isTextual()Z

    move-result v0

    if-nez v0, :cond_5

    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Non-string default value for fixed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->getTextValue()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ISO-8859-1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    array-length v0, v2

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFixedSize()I

    move-result v1

    if-eq v0, v1, :cond_f

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFixedSize()I

    move-result v0

    new-array v1, v0, [B

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFixedSize()I

    move-result v0

    array-length v3, v2

    if-le v0, v3, :cond_6

    array-length v0, v2

    :goto_4
    invoke-static {v2, v4, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v0, v1

    :goto_5
    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/io/Encoder;->writeFixed([B)V

    goto/16 :goto_0

    :cond_6
    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFixedSize()I

    move-result v0

    goto :goto_4

    :pswitch_6
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->isTextual()Z

    move-result v0

    if-nez v0, :cond_7

    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Non-string default value for string: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->getTextValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/io/Encoder;->writeString(Ljava/lang/String;)V

    goto/16 :goto_0

    :pswitch_7
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->isTextual()Z

    move-result v0

    if-nez v0, :cond_8

    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Non-string default value for bytes: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->getTextValue()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ISO-8859-1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/io/Encoder;->writeBytes([B)V

    goto/16 :goto_0

    :pswitch_8
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->isNumber()Z

    move-result v0

    if-nez v0, :cond_9

    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Non-numeric default value for int: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->getIntValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/io/Encoder;->writeInt(I)V

    goto/16 :goto_0

    :pswitch_9
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->isNumber()Z

    move-result v0

    if-nez v0, :cond_a

    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Non-numeric default value for long: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->getLongValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/apache/avro/io/Encoder;->writeLong(J)V

    goto/16 :goto_0

    :pswitch_a
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->isNumber()Z

    move-result v0

    if-nez v0, :cond_b

    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Non-numeric default value for float: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->getDoubleValue()D

    move-result-wide v0

    double-to-float v0, v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/io/Encoder;->writeFloat(F)V

    goto/16 :goto_0

    :pswitch_b
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->isNumber()Z

    move-result v0

    if-nez v0, :cond_c

    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Non-numeric default value for double: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->getDoubleValue()D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/apache/avro/io/Encoder;->writeDouble(D)V

    goto/16 :goto_0

    :pswitch_c
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->isBoolean()Z

    move-result v0

    if-nez v0, :cond_d

    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Non-boolean default for boolean: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_d
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->getBooleanValue()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/io/Encoder;->writeBoolean(Z)V

    goto/16 :goto_0

    :pswitch_d
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonNode;->isNull()Z

    move-result v0

    if-nez v0, :cond_e

    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Non-null default value for null type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/Encoder;->writeNull()V

    goto/16 :goto_0

    :cond_f
    move-object v0, v2

    goto/16 :goto_5

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_d
        :pswitch_c
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_6
        :pswitch_7
        :pswitch_5
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method

.method private static getBinary(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/codehaus/jackson/JsonNode;)[B
    .locals 3

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->factory:Lcom/flurry/org/apache/avro/io/EncoderFactory;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/flurry/org/apache/avro/io/EncoderFactory;->binaryEncoder(Ljava/io/OutputStream;Lcom/flurry/org/apache/avro/io/BinaryEncoder;)Lcom/flurry/org/apache/avro/io/BinaryEncoder;

    move-result-object v1

    invoke-static {v1, p0, p1}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->encode(Lcom/flurry/org/apache/avro/io/Encoder;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/codehaus/jackson/JsonNode;)V

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/io/Encoder;->flush()V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method private static mkEnumAdjust(Ljava/util/List;Ljava/util/List;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 4

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v0, v2

    if-ge v1, v0, :cond_1

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    const/4 v0, -0x1

    if-ne v3, v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "No match for "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    aput-object v0, v2, v1

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, v3}, Ljava/lang/Integer;-><init>(I)V

    goto :goto_1

    :cond_1
    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$EnumAdjustAction;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1, v2}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$EnumAdjustAction;-><init>(I[Ljava/lang/Object;)V

    return-object v0
.end method

.method private resolveRecords(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 11

    const/4 v9, 0x1

    new-instance v4, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator$LitS2;

    invoke-direct {v4, p1, p2}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator$LitS2;-><init>(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;)V

    invoke-interface {p3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFields()Ljava/util/List;

    move-result-object v5

    invoke-virtual {p2}, Lcom/flurry/org/apache/avro/Schema;->getFields()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    new-array v7, v0, [Lcom/flurry/org/apache/avro/Schema$Field;

    const/4 v0, 0x0

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v2, v1, 0x1

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v1, v0

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/Schema$Field;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/flurry/org/apache/avro/Schema;->getField(Ljava/lang/String;)Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v8

    if-eqz v8, :cond_9

    add-int/lit8 v0, v1, 0x1

    aput-object v8, v7, v1

    :goto_1
    move v1, v0

    goto :goto_0

    :cond_0
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v10, v2

    move v2, v1

    move v1, v10

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/Schema$Field;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/flurry/org/apache/avro/Schema;->getField(Ljava/lang/String;)Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v3

    if-nez v3, :cond_8

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->defaultValue()Lcom/flurry/org/codehaus/jackson/JsonNode;

    move-result-object v3

    if-nez v3, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Found "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1, v9}, Lcom/flurry/org/apache/avro/Schema;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", expecting "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2, v9}, Lcom/flurry/org/apache/avro/Schema;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    invoke-interface {p3, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_3
    return-object v0

    :cond_2
    add-int/lit8 v3, v2, 0x1

    aput-object v0, v7, v2

    add-int/lit8 v0, v1, 0x3

    move v1, v3

    :goto_4
    move v2, v1

    move v1, v0

    goto :goto_2

    :cond_3
    new-array v3, v1, [Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    add-int/lit8 v0, v1, -0x1

    new-instance v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol$FieldOrderAction;

    invoke-direct {v1, v7}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$FieldOrderAction;-><init>([Lcom/flurry/org/apache/avro/Schema$Field;)V

    aput-object v1, v3, v0

    invoke-static {v3}, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->seq([Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v2

    invoke-interface {p3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v1, v0

    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/Schema$Field;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->name()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Lcom/flurry/org/apache/avro/Schema;->getField(Ljava/lang/String;)Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v5

    if-nez v5, :cond_4

    add-int/lit8 v1, v1, -0x1

    new-instance v5, Lcom/flurry/org/apache/avro/io/parsing/Symbol$SkipAction;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v7

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    invoke-virtual {p0, v7, v0, p3}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->generate(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    invoke-direct {v5, v0}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$SkipAction;-><init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    aput-object v5, v3, v1

    move v0, v1

    :goto_6
    move v1, v0

    goto :goto_5

    :cond_4
    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    invoke-virtual {v5}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v5

    invoke-virtual {p0, v0, v5, p3}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->generate(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    aput-object v0, v3, v1

    move v0, v1

    goto :goto_6

    :cond_5
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_6
    :goto_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/Schema$Field;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->name()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Lcom/flurry/org/apache/avro/Schema;->getField(Ljava/lang/String;)Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v5

    if-nez v5, :cond_6

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v5

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->defaultValue()Lcom/flurry/org/codehaus/jackson/JsonNode;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->getBinary(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/codehaus/jackson/JsonNode;)[B

    move-result-object v5

    add-int/lit8 v1, v1, -0x1

    new-instance v6, Lcom/flurry/org/apache/avro/io/parsing/Symbol$DefaultStartAction;

    invoke-direct {v6, v5}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$DefaultStartAction;-><init>([B)V

    aput-object v6, v3, v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v5

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    invoke-virtual {p0, v5, v0, p3}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->generate(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    aput-object v0, v3, v1

    add-int/lit8 v1, v1, -0x1

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->DEFAULT_END_ACTION:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    aput-object v0, v3, v1

    goto :goto_7

    :cond_7
    move-object v0, v2

    goto/16 :goto_3

    :cond_8
    move v0, v1

    move v1, v2

    goto/16 :goto_4

    :cond_9
    move v0, v1

    goto/16 :goto_1
.end method

.method private resolveUnion(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 7

    const/4 v2, 0x0

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getTypes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v3, v1, [Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-array v4, v1, [Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v1, v2

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/Schema;

    invoke-virtual {p0, v0, p2, p3}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->generate(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v6

    aput-object v6, v3, v1

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema;->getFullName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v1

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-static {v3, v4}, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->alt([Lcom/flurry/org/apache/avro/io/parsing/Symbol;[Ljava/lang/String;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v1

    aput-object v1, v0, v2

    const/4 v1, 0x1

    new-instance v2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$WriterUnionAction;

    invoke-direct {v2}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$WriterUnionAction;-><init>()V

    aput-object v2, v0, v1

    invoke-static {v0}, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->seq([Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final generate(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    const/4 v1, 0x0

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p0, p1, p2, v2}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->generate(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {v0}, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->root([Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    return-object v0
.end method

.method public generate(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 7

    const/4 v4, 0x2

    const/4 v6, 0x0

    const/4 v5, 0x1

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getType()Lcom/flurry/org/apache/avro/Schema$Type;

    move-result-object v0

    invoke-virtual {p2}, Lcom/flurry/org/apache/avro/Schema;->getType()Lcom/flurry/org/apache/avro/Schema$Type;

    move-result-object v1

    if-ne v0, v1, :cond_1

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator$1;->$SwitchMap$org$apache$avro$Schema$Type:[I

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Type;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    new-instance v1, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unkown type for schema: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_0
    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->NULL:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    :goto_0
    return-object v0

    :pswitch_1
    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->BOOLEAN:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    goto :goto_0

    :pswitch_2
    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->INT:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    goto :goto_0

    :pswitch_3
    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->LONG:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    goto :goto_0

    :pswitch_4
    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FLOAT:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    goto :goto_0

    :pswitch_5
    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->DOUBLE:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    goto :goto_0

    :pswitch_6
    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->STRING:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    goto :goto_0

    :pswitch_7
    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->BYTES:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    goto :goto_0

    :pswitch_8
    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFullName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/flurry/org/apache/avro/Schema;->getFullName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFixedSize()I

    move-result v0

    invoke-virtual {p2}, Lcom/flurry/org/apache/avro/Schema;->getFixedSize()I

    move-result v1

    if-ne v0, v1, :cond_3

    new-array v0, v4, [Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFixedSize()I

    move-result v2

    invoke-direct {v1, v2}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;-><init>(I)V

    aput-object v1, v0, v6

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FIXED:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    aput-object v1, v0, v5

    invoke-static {v0}, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->seq([Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    goto :goto_0

    :pswitch_9
    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFullName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFullName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/flurry/org/apache/avro/Schema;->getFullName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_0
    new-array v0, v4, [Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getEnumSymbols()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p2}, Lcom/flurry/org/apache/avro/Schema;->getEnumSymbols()Ljava/util/List;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->mkEnumAdjust(Ljava/util/List;Ljava/util/List;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v1

    aput-object v1, v0, v6

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ENUM:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    aput-object v1, v0, v5

    invoke-static {v0}, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->seq([Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    goto :goto_0

    :pswitch_a
    new-array v0, v4, [Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ARRAY_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-array v2, v5, [Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getElementType()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v3

    invoke-virtual {p2}, Lcom/flurry/org/apache/avro/Schema;->getElementType()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v4

    invoke-virtual {p0, v3, v4, p3}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->generate(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-static {v1, v2}, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->repeat(Lcom/flurry/org/apache/avro/io/parsing/Symbol;[Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v1

    aput-object v1, v0, v6

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ARRAY_START:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    aput-object v1, v0, v5

    invoke-static {v0}, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->seq([Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    goto/16 :goto_0

    :pswitch_b
    new-array v0, v4, [Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->MAP_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-array v2, v4, [Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getValueType()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v3

    invoke-virtual {p2}, Lcom/flurry/org/apache/avro/Schema;->getValueType()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v4

    invoke-virtual {p0, v3, v4, p3}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->generate(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v3

    aput-object v3, v2, v6

    sget-object v3, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->STRING:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    aput-object v3, v2, v5

    invoke-static {v1, v2}, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->repeat(Lcom/flurry/org/apache/avro/io/parsing/Symbol;[Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v1

    aput-object v1, v0, v6

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->MAP_START:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    aput-object v1, v0, v5

    invoke-static {v0}, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->seq([Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    goto/16 :goto_0

    :pswitch_c
    invoke-direct {p0, p1, p2, p3}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->resolveRecords(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    goto/16 :goto_0

    :pswitch_d
    invoke-direct {p0, p1, p2, p3}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->resolveUnion(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    goto/16 :goto_0

    :cond_1
    sget-object v2, Lcom/flurry/org/apache/avro/Schema$Type;->UNION:Lcom/flurry/org/apache/avro/Schema$Type;

    if-ne v0, v2, :cond_2

    invoke-direct {p0, p1, p2, p3}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->resolveUnion(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    goto/16 :goto_0

    :cond_2
    sget-object v2, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator$1;->$SwitchMap$org$apache$avro$Schema$Type:[I

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema$Type;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_1

    :pswitch_e
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected schema type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_f
    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator$1;->$SwitchMap$org$apache$avro$Schema$Type:[I

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Type;->ordinal()I

    move-result v0

    aget v0, v1, v0

    packed-switch v0, :pswitch_data_2

    :cond_3
    :goto_1
    :pswitch_10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Found "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1, v5}, Lcom/flurry/org/apache/avro/Schema;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", expecting "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2, v5}, Lcom/flurry/org/apache/avro/Schema;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    goto/16 :goto_0

    :pswitch_11
    invoke-super {p0, p1, p3}, Lcom/flurry/org/apache/avro/io/parsing/ValidatingGrammarGenerator;->generate(Lcom/flurry/org/apache/avro/Schema;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->LONG:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-static {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->resolve(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    goto/16 :goto_0

    :pswitch_12
    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator$1;->$SwitchMap$org$apache$avro$Schema$Type:[I

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Type;->ordinal()I

    move-result v0

    aget v0, v1, v0

    packed-switch v0, :pswitch_data_3

    goto :goto_1

    :pswitch_13
    invoke-super {p0, p1, p3}, Lcom/flurry/org/apache/avro/io/parsing/ValidatingGrammarGenerator;->generate(Lcom/flurry/org/apache/avro/Schema;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FLOAT:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-static {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->resolve(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    goto/16 :goto_0

    :pswitch_14
    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator$1;->$SwitchMap$org$apache$avro$Schema$Type:[I

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Type;->ordinal()I

    move-result v0

    aget v0, v1, v0

    packed-switch v0, :pswitch_data_4

    goto :goto_1

    :pswitch_15
    invoke-super {p0, p1, p3}, Lcom/flurry/org/apache/avro/io/parsing/ValidatingGrammarGenerator;->generate(Lcom/flurry/org/apache/avro/Schema;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->DOUBLE:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-static {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->resolve(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    goto/16 :goto_0

    :pswitch_16
    invoke-static {p2, p1}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->bestBranch(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;)I

    move-result v1

    if-ltz v1, :cond_3

    invoke-virtual {p2}, Lcom/flurry/org/apache/avro/Schema;->getTypes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/Schema;

    invoke-virtual {p0, p1, v0, p3}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->generate(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    new-array v2, v4, [Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v3, Lcom/flurry/org/apache/avro/io/parsing/Symbol$UnionAdjustAction;

    invoke-direct {v3, v1, v0}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$UnionAdjustAction;-><init>(ILcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    aput-object v3, v2, v6

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->UNION:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    aput-object v0, v2, v5

    invoke-static {v2}, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->seq([Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_c
        :pswitch_d
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_f
        :pswitch_12
        :pswitch_14
        :pswitch_10
        :pswitch_10
        :pswitch_e
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_16
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x3
        :pswitch_11
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x3
        :pswitch_13
        :pswitch_13
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x3
        :pswitch_15
        :pswitch_15
        :pswitch_15
    .end packed-switch
.end method
