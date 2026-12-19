.class public Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;
.super Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final STACK_STEP:I = 0xa


# instance fields
.field private blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

.field private buf:[B

.field private headerBuffer:[B

.field private pos:I

.field private stackTop:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method constructor <init>(Ljava/io/OutputStream;II)V
    .locals 3

    const/4 v2, 0x0

    invoke-direct {p0, p1, p3}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;-><init>(Ljava/io/OutputStream;I)V

    const/4 v0, -0x1

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    const/16 v0, 0xc

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->headerBuffer:[B

    new-array v0, p2, [B

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iput v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    new-array v0, v2, [Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->expandStack()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    aget-object v0, v0, v1

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->type:Lcom/flurry/org/apache/avro/Schema$Type;

    sget-object v1, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;->ROOT:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    iput-object v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->state:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    iput v2, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->lastFullItem:I

    iput v2, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->start:I

    const/4 v1, 0x1

    iput v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->items:I

    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->check()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_0
    return-void
.end method

.method private check()Z
    .locals 4

    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_0
    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    if-gez v0, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_1
    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_2

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    array-length v1, v1

    if-le v0, v1, :cond_2

    new-instance v0, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    array-length v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    :cond_2
    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    if-nez v0, :cond_3

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_3
    const/4 v1, 0x0

    const/4 v0, 0x0

    :goto_0
    iget v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    if-gt v0, v2, :cond_4

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    aget-object v2, v2, v0

    iget v3, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    invoke-virtual {v2, v1, v3}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->check(Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;I)Z

    add-int/lit8 v0, v0, 0x1

    move-object v1, v2

    goto :goto_0

    :cond_4
    const/4 v0, 0x1

    return v0
.end method

.method private compact()V
    .locals 9

    const/4 v3, 0x0

    const/4 v8, 0x0

    const/4 v1, 0x1

    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->check()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_0
    move v0, v1

    move-object v2, v3

    :goto_0
    iget v4, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    if-gt v0, v4, :cond_1

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    aget-object v2, v2, v0

    iget-object v4, v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->state:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    sget-object v5, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;->REGULAR:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    if-ne v4, v5, :cond_2

    :cond_1
    sget-boolean v4, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v4, :cond_3

    if-nez v2, :cond_3

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iget v5, v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->start:I

    invoke-super {p0, v4, v8, v5}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->writeFixed([BII)V

    iget v4, v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->items:I

    if-ge v1, v4, :cond_4

    iget v4, v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->items:I

    add-int/lit8 v4, v4, -0x1

    neg-int v4, v4

    invoke-super {p0, v4}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->writeInt(I)V

    iget v4, v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->lastFullItem:I

    iget v5, v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->start:I

    sub-int/2addr v4, v5

    invoke-super {p0, v4}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->writeInt(I)V

    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iget v5, v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->start:I

    iget v6, v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->lastFullItem:I

    iget v7, v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->start:I

    sub-int/2addr v6, v7

    invoke-super {p0, v4, v5, v6}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->writeFixed([BII)V

    iget v4, v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->lastFullItem:I

    iput v4, v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->start:I

    iput v1, v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->items:I

    :cond_4
    invoke-super {p0, v1}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->writeInt(I)V

    add-int/lit8 v4, v0, 0x1

    iget v5, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    if-gt v4, v5, :cond_5

    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    add-int/lit8 v4, v0, 0x1

    aget-object v3, v3, v4

    :cond_5
    if-nez v3, :cond_6

    iget v3, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    :goto_1
    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iget v5, v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->lastFullItem:I

    iget v6, v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->lastFullItem:I

    sub-int v6, v3, v6

    invoke-super {p0, v4, v5, v6}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->writeFixed([BII)V

    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iget-object v5, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iget v6, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    sub-int/2addr v6, v3

    invoke-static {v4, v3, v5, v8, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v0, v0, 0x1

    :goto_2
    iget v4, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    if-gt v0, v4, :cond_7

    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    aget-object v4, v4, v0

    iget v5, v4, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->start:I

    sub-int/2addr v5, v3

    iput v5, v4, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->start:I

    iget v5, v4, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->lastFullItem:I

    sub-int/2addr v5, v3

    iput v5, v4, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->lastFullItem:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_6
    iget v3, v3, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->start:I

    goto :goto_1

    :cond_7
    iget v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    sub-int/2addr v0, v3

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_8

    iget v0, v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->items:I

    if-eq v0, v1, :cond_8

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_8
    iput v8, v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->lastFullItem:I

    iput v8, v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->start:I

    sget-object v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;->OVERFLOW:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    iput-object v0, v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->state:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_9

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->check()Z

    move-result v0

    if-nez v0, :cond_9

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_9
    return-void
.end method

.method private doWriteBytes([BII)V
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    array-length v0, v0

    if-ge p3, v0, :cond_0

    invoke-direct {p0, p3}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->ensureBounds(I)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    add-int/2addr v0, p3

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    array-length v0, v0

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->ensureBounds(I)V

    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    aget-object v0, v0, v1

    iget-object v0, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->state:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    sget-object v1, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;->ROOT:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    aget-object v0, v0, v1

    iget-object v0, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->state:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    sget-object v1, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;->OVERFLOW:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    if-eq v0, v1, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->write([BII)V

    goto :goto_0
.end method

.method private endBlockedValue()V
    .locals 7

    const/4 v6, 0x0

    :goto_0
    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->check()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    aget-object v0, v0, v1

    sget-boolean v1, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v1, :cond_1

    iget-object v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->state:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    sget-object v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;->ROOT:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    if-ne v1, v2, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_1
    iget-object v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->state:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    sget-object v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;->OVERFLOW:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    if-ne v1, v2, :cond_2

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->finishOverflow()V

    :cond_2
    sget-boolean v1, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v1, :cond_3

    iget-object v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->state:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    sget-object v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;->REGULAR:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    if-eq v1, v2, :cond_3

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_3
    iget v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->items:I

    if-lez v1, :cond_4

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    iget v2, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->start:I

    sub-int/2addr v1, v2

    iget v2, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->start:I

    if-nez v2, :cond_5

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iget v3, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    add-int/lit8 v3, v3, -0x1

    aget-object v2, v2, v3

    iget-object v2, v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->state:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    sget-object v3, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;->REGULAR:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    if-eq v2, v3, :cond_5

    iget v0, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->items:I

    neg-int v0, v0

    invoke-super {p0, v0}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->writeInt(I)V

    invoke-super {p0, v1}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->writeInt(I)V

    :cond_4
    :goto_1
    iget v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->ensureBounds(I)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    aput-byte v6, v0, v1

    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_7

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->check()Z

    move-result v0

    if-nez v0, :cond_7

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_5
    iget v2, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->items:I

    neg-int v2, v2

    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->headerBuffer:[B

    invoke-static {v2, v3, v6}, Lcom/flurry/org/apache/avro/io/BinaryData;->encodeInt(I[BI)I

    move-result v2

    add-int/2addr v2, v6

    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->headerBuffer:[B

    invoke-static {v1, v3, v2}, Lcom/flurry/org/apache/avro/io/BinaryData;->encodeInt(I[BI)I

    move-result v3

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    array-length v3, v3

    iget v4, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    add-int/2addr v4, v2

    if-lt v3, v4, :cond_6

    iget v3, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    iget v0, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->start:I

    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    add-int v5, v0, v2

    invoke-static {v3, v0, v4, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->headerBuffer:[B

    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    invoke-static {v1, v6, v3, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_1

    :cond_6
    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->compact()V

    goto/16 :goto_0

    :cond_7
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    aget-object v0, v0, v1

    iget-object v0, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->state:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    sget-object v1, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;->ROOT:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    if-ne v0, v1, :cond_8

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->flush()V

    :cond_8
    return-void
.end method

.method private ensureBounds(I)V
    .locals 3

    const/4 v2, 0x0

    :goto_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    array-length v0, v0

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    add-int/2addr v1, p1

    if-ge v0, v1, :cond_1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    aget-object v0, v0, v1

    iget-object v0, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->state:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    sget-object v1, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;->REGULAR:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->compact()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    invoke-super {p0, v0, v2, v1}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->writeFixed([BII)V

    iput v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    goto :goto_0

    :cond_1
    return-void
.end method

.method private expandStack()V
    .locals 3

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    array-length v1, v0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    array-length v2, v2

    add-int/lit8 v2, v2, 0xa

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    move v0, v1

    :goto_0
    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    new-instance v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    invoke-direct {v2}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;-><init>()V

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private finishOverflow()V
    .locals 4

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    aget-object v0, v0, v1

    iget-object v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->state:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    sget-object v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;->OVERFLOW:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    if-eq v1, v2, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Not an overflow block"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    sget-boolean v1, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v1, :cond_1

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->check()Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_1
    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    invoke-super {p0, v1, v3, v2}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->writeFixed([BII)V

    iput v3, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    sget-object v1, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;->REGULAR:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    iput-object v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->state:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    iput v3, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->lastFullItem:I

    iput v3, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->start:I

    iput v3, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->items:I

    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->check()Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_2
    return-void
.end method

.method private write([BII)V
    .locals 3

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    aget-object v1, v1, v2

    iget-object v1, v1, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->state:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    sget-object v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;->ROOT:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    if-ne v1, v2, :cond_0

    invoke-super {p0, p1, p2, p3}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->writeFixed([BII)V

    :goto_0
    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_4

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->check()Z

    move-result v0

    if-nez v0, :cond_4

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_0
    sget-boolean v1, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v1, :cond_1

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->check()Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_1
    :goto_1
    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    array-length v1, v1

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    add-int/2addr v2, p3

    if-ge v1, v2, :cond_3

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    aget-object v1, v1, v2

    iget-object v1, v1, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->state:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    sget-object v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;->REGULAR:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    if-ne v1, v2, :cond_2

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->compact()V

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    invoke-super {p0, v1, v0, v2}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->writeFixed([BII)V

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    array-length v1, v1

    if-gt v1, p3, :cond_1

    invoke-super {p0, p1, p2, p3}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->writeFixed([BII)V

    move p3, v0

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    add-int/2addr v0, p3

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    goto :goto_0

    :cond_4
    return-void
.end method


# virtual methods
.method public bytesBuffered()I
    .locals 2

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    invoke-super {p0}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->bytesBuffered()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method configure(Ljava/io/OutputStream;II)Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;
    .locals 1

    const/4 v0, 0x0

    invoke-super {p0, p1, p3}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->configure(Ljava/io/OutputStream;I)Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    array-length v0, v0

    if-eq v0, p2, :cond_1

    :cond_0
    new-array v0, p2, [B

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    :cond_1
    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->check()Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_2
    return-object p0
.end method

.method public flush()V
    .locals 4

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    aget-object v0, v0, v1

    iget-object v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->state:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    sget-object v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;->ROOT:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    if-ne v1, v2, :cond_1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    invoke-super {p0, v0, v3, v1}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->writeFixed([BII)V

    iput v3, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    :cond_0
    invoke-super {p0}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;->flush()V

    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->check()Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_1
    :goto_0
    iget-object v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->state:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    sget-object v2, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;->OVERFLOW:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    if-eq v1, v2, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->compact()V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public setItemCount(J)V
    .locals 5

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    aget-object v0, v0, v1

    sget-boolean v1, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->type:Lcom/flurry/org/apache/avro/Schema$Type;

    sget-object v2, Lcom/flurry/org/apache/avro/Schema$Type;->ARRAY:Lcom/flurry/org/apache/avro/Schema$Type;

    if-eq v1, v2, :cond_0

    iget-object v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->type:Lcom/flurry/org/apache/avro/Schema$Type;

    sget-object v2, Lcom/flurry/org/apache/avro/Schema$Type;->MAP:Lcom/flurry/org/apache/avro/Schema$Type;

    if-eq v1, v2, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_0
    sget-boolean v1, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v1, :cond_1

    iget-wide v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->itemsLeftToWrite:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_1
    iput-wide p1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->itemsLeftToWrite:J

    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->check()Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_2
    return-void
.end method

.method public startItem()V
    .locals 5

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    aget-object v0, v0, v1

    iget-object v0, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->state:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    sget-object v1, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;->OVERFLOW:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->finishOverflow()V

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    aget-object v0, v0, v1

    iget v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->items:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->items:I

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    iput v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->lastFullItem:I

    iget-wide v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->itemsLeftToWrite:J

    const-wide/16 v3, 0x1

    sub-long/2addr v1, v3

    iput-wide v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->itemsLeftToWrite:J

    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->check()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_1
    return-void
.end method

.method public writeArrayEnd()V
    .locals 4

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    aget-object v0, v0, v1

    iget-object v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->type:Lcom/flurry/org/apache/avro/Schema$Type;

    sget-object v2, Lcom/flurry/org/apache/avro/Schema$Type;->ARRAY:Lcom/flurry/org/apache/avro/Schema$Type;

    if-eq v1, v2, :cond_0

    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    const-string v1, "Called writeArrayEnd outside of an array."

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iget-wide v0, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->itemsLeftToWrite:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    const-string v1, "Failed to write expected number of array elements."

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->endBlockedValue()V

    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->check()Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_2
    return-void
.end method

.method public writeArrayStart()V
    .locals 2

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    array-length v1, v1

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->expandStack()V

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    aget-object v0, v0, v1

    sget-object v1, Lcom/flurry/org/apache/avro/Schema$Type;->ARRAY:Lcom/flurry/org/apache/avro/Schema$Type;

    iput-object v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->type:Lcom/flurry/org/apache/avro/Schema$Type;

    sget-object v1, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;->REGULAR:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    iput-object v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->state:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    iput v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->lastFullItem:I

    iput v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->start:I

    const/4 v1, 0x0

    iput v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->items:I

    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->check()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_1
    return-void
.end method

.method public writeBoolean(Z)V
    .locals 3

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->ensureBounds(I)V

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    invoke-static {p1, v1, v2}, Lcom/flurry/org/apache/avro/io/BinaryData;->encodeBoolean(Z[BI)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    return-void
.end method

.method public writeDouble(D)V
    .locals 3

    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->ensureBounds(I)V

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    invoke-static {p1, p2, v1, v2}, Lcom/flurry/org/apache/avro/io/BinaryData;->encodeDouble(D[BI)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    return-void
.end method

.method public writeFixed([BII)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->doWriteBytes([BII)V

    return-void
.end method

.method public writeFloat(F)V
    .locals 3

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->ensureBounds(I)V

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    invoke-static {p1, v1, v2}, Lcom/flurry/org/apache/avro/io/BinaryData;->encodeFloat(F[BI)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    return-void
.end method

.method public writeIndex(I)V
    .locals 3

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->ensureBounds(I)V

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    invoke-static {p1, v1, v2}, Lcom/flurry/org/apache/avro/io/BinaryData;->encodeInt(I[BI)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    return-void
.end method

.method public writeInt(I)V
    .locals 3

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->ensureBounds(I)V

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    invoke-static {p1, v1, v2}, Lcom/flurry/org/apache/avro/io/BinaryData;->encodeInt(I[BI)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    return-void
.end method

.method public writeLong(J)V
    .locals 3

    const/16 v0, 0xa

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->ensureBounds(I)V

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    invoke-static {p1, p2, v1, v2}, Lcom/flurry/org/apache/avro/io/BinaryData;->encodeLong(J[BI)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    return-void
.end method

.method public writeMapEnd()V
    .locals 4

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    aget-object v0, v0, v1

    iget-object v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->type:Lcom/flurry/org/apache/avro/Schema$Type;

    sget-object v2, Lcom/flurry/org/apache/avro/Schema$Type;->MAP:Lcom/flurry/org/apache/avro/Schema$Type;

    if-eq v1, v2, :cond_0

    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    const-string v1, "Called writeMapEnd outside of a map."

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iget-wide v0, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->itemsLeftToWrite:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    const-string v1, "Failed to read write expected number of array elements."

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->endBlockedValue()V

    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->check()Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_2
    return-void
.end method

.method public writeMapStart()V
    .locals 2

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    array-length v1, v1

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->expandStack()V

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->blockStack:[Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->stackTop:I

    aget-object v0, v0, v1

    sget-object v1, Lcom/flurry/org/apache/avro/Schema$Type;->MAP:Lcom/flurry/org/apache/avro/Schema$Type;

    iput-object v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->type:Lcom/flurry/org/apache/avro/Schema$Type;

    sget-object v1, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;->REGULAR:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    iput-object v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->state:Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue$State;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    iput v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->lastFullItem:I

    iput v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->start:I

    const/4 v1, 0x0

    iput v1, v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder$BlockedValue;->items:I

    sget-boolean v0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->check()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_1
    return-void
.end method

.method protected writeZero()V
    .locals 3

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->ensureBounds(I)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->buf:[B

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/flurry/org/apache/avro/io/BlockingBinaryEncoder;->pos:I

    const/4 v2, 0x0

    aput-byte v2, v0, v1

    return-void
.end method
