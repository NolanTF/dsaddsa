.class public Lcom/flurry/org/apache/avro/io/ResolvingDecoder;
.super Lcom/flurry/org/apache/avro/io/ValidatingDecoder;


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private backup:Lcom/flurry/org/apache/avro/io/Decoder;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method constructor <init>(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/io/Decoder;)V
    .locals 1

    invoke-static {p1, p2}, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->resolve(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;)Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, v0, p3}, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;-><init>(Ljava/lang/Object;Lcom/flurry/org/apache/avro/io/Decoder;)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/Object;Lcom/flurry/org/apache/avro/io/Decoder;)V
    .locals 0

    check-cast p1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, p1, p2}, Lcom/flurry/org/apache/avro/io/ValidatingDecoder;-><init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/Decoder;)V

    return-void
.end method

.method public static resolve(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;)Ljava/lang/Object;
    .locals 2

    if-nez p0, :cond_0

    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "writer cannot be null!"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    if-nez p1, :cond_1

    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "reader cannot be null!"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;

    invoke-direct {v0}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;-><init>()V

    invoke-virtual {v0, p0, p1}, Lcom/flurry/org/apache/avro/io/parsing/ResolvingGrammarGenerator;->generate(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public doAction(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 4

    const/4 v1, 0x0

    instance-of v0, p2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$FieldOrderAction;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FIELD_ACTION:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-ne p1, v0, :cond_0

    :goto_0
    return-object p2

    :cond_0
    move-object p2, v1

    goto :goto_0

    :cond_1
    instance-of v0, p2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ResolvingAction;

    if-eqz v0, :cond_3

    check-cast p2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ResolvingAction;

    iget-object v0, p2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ResolvingAction;->reader:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-eq v0, p1, :cond_2

    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Found "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ResolvingAction;->reader:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " while looking for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object p2, p2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ResolvingAction;->writer:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    goto :goto_0

    :cond_3
    instance-of v0, p2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$SkipAction;

    if-eqz v0, :cond_4

    check-cast p2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$SkipAction;

    iget-object v0, p2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$SkipAction;->symToSkip:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v2, v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->skipSymbol(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    :goto_1
    move-object p2, v1

    goto :goto_0

    :cond_4
    instance-of v0, p2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$WriterUnionAction;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->popSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Alternative;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v3}, Lcom/flurry/org/apache/avro/io/Decoder;->readIndex()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Alternative;->getSymbol(I)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->pushSymbol(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    goto :goto_1

    :cond_5
    instance-of v0, p2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ErrorAction;

    if-eqz v0, :cond_6

    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    check-cast p2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ErrorAction;

    iget-object v1, p2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ErrorAction;->msg:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    instance-of v0, p2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$DefaultStartAction;

    if-eqz v0, :cond_7

    check-cast p2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$DefaultStartAction;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->backup:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-static {}, Lcom/flurry/org/apache/avro/io/DecoderFactory;->get()Lcom/flurry/org/apache/avro/io/DecoderFactory;

    move-result-object v0

    iget-object v2, p2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$DefaultStartAction;->contents:[B

    invoke-virtual {v0, v2, v1}, Lcom/flurry/org/apache/avro/io/DecoderFactory;->binaryDecoder([BLcom/flurry/org/apache/avro/io/BinaryDecoder;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    goto :goto_1

    :cond_7
    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->DEFAULT_END_ACTION:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-ne p2, v0, :cond_8

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->backup:Lcom/flurry/org/apache/avro/io/Decoder;

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    goto :goto_1

    :cond_8
    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown action: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final drain()V
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->processImplicitActions()V

    return-void
.end method

.method public readDouble()D
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->DOUBLE:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->INT:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v0

    int-to-double v0, v0

    :goto_0
    return-wide v0

    :cond_0
    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->LONG:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readLong()J

    move-result-wide v0

    long-to-double v0, v0

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FLOAT:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readFloat()F

    move-result v0

    float-to-double v0, v0

    goto :goto_0

    :cond_2
    sget-boolean v1, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->$assertionsDisabled:Z

    if-nez v1, :cond_3

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->DOUBLE:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-eq v0, v1, :cond_3

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_3
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readDouble()D

    move-result-wide v0

    goto :goto_0
.end method

.method public readEnum()I
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ENUM:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->popSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$EnumAdjustAction;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/io/Decoder;->readEnum()I

    move-result v1

    iget-object v0, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$EnumAdjustAction;->adjustments:[Ljava/lang/Object;

    aget-object v0, v0, v1

    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_0
    new-instance v1, Lcom/flurry/org/apache/avro/AvroTypeException;

    check-cast v0, Ljava/lang/String;

    invoke-direct {v1, v0}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final readFieldOrder()[Lcom/flurry/org/apache/avro/Schema$Field;
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FIELD_ACTION:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$FieldOrderAction;

    iget-object v0, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$FieldOrderAction;->fields:[Lcom/flurry/org/apache/avro/Schema$Field;

    return-object v0
.end method

.method public readFloat()F
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FLOAT:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->INT:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v0

    int-to-float v0, v0

    :goto_0
    return v0

    :cond_0
    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->LONG:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readLong()J

    move-result-wide v0

    long-to-float v0, v0

    goto :goto_0

    :cond_1
    sget-boolean v1, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->$assertionsDisabled:Z

    if-nez v1, :cond_2

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FLOAT:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-eq v0, v1, :cond_2

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_2
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readFloat()F

    move-result v0

    goto :goto_0
.end method

.method public readIndex()I
    .locals 3

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->UNION:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->popSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$UnionAdjustAction;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    iget-object v2, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$UnionAdjustAction;->symToParse:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v1, v2}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->pushSymbol(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    iget v0, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$UnionAdjustAction;->rindex:I

    return v0
.end method

.method public readLong()J
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->LONG:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->INT:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v0

    int-to-long v0, v0

    :goto_0
    return-wide v0

    :cond_0
    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->DOUBLE:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readDouble()D

    move-result-wide v0

    double-to-long v0, v0

    goto :goto_0

    :cond_1
    sget-boolean v1, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->$assertionsDisabled:Z

    if-nez v1, :cond_2

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->LONG:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-eq v0, v1, :cond_2

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_2
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readLong()J

    move-result-wide v0

    goto :goto_0
.end method

.method public skipAction()V
    .locals 3

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->popSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    instance-of v1, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ResolvingAction;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ResolvingAction;

    iget-object v0, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ResolvingAction;->writer:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v1, v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->pushSymbol(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    instance-of v1, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$SkipAction;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$SkipAction;

    iget-object v0, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$SkipAction;->symToSkip:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v1, v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->pushSymbol(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    goto :goto_0

    :cond_2
    instance-of v1, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$WriterUnionAction;

    if-eqz v1, :cond_3

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->popSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Alternative;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/Decoder;->readIndex()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Alternative;->getSymbol(I)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->pushSymbol(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    goto :goto_0

    :cond_3
    instance-of v1, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ErrorAction;

    if-eqz v1, :cond_4

    new-instance v1, Lcom/flurry/org/apache/avro/AvroTypeException;

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ErrorAction;

    iget-object v0, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ErrorAction;->msg:Ljava/lang/String;

    invoke-direct {v1, v0}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4
    instance-of v1, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$DefaultStartAction;

    if-eqz v1, :cond_5

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$DefaultStartAction;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    iput-object v1, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->backup:Lcom/flurry/org/apache/avro/io/Decoder;

    invoke-static {}, Lcom/flurry/org/apache/avro/io/DecoderFactory;->get()Lcom/flurry/org/apache/avro/io/DecoderFactory;

    move-result-object v1

    iget-object v0, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$DefaultStartAction;->contents:[B

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/flurry/org/apache/avro/io/DecoderFactory;->binaryDecoder([BLcom/flurry/org/apache/avro/io/BinaryDecoder;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    goto :goto_0

    :cond_5
    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->DEFAULT_END_ACTION:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->backup:Lcom/flurry/org/apache/avro/io/Decoder;

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->in:Lcom/flurry/org/apache/avro/io/Decoder;

    goto :goto_0
.end method
