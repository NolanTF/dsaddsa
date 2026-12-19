.class Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;
.super Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;


# instance fields
.field private in:Ljava/io/InputStream;

.field protected isEof:Z


# direct methods
.method private constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->isEof:Z

    iput-object p1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->in:Ljava/io/InputStream;

    return-void
.end method

.method synthetic constructor <init>(Ljava/io/InputStream;Lcom/flurry/org/apache/avro/io/BinaryDecoder$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;-><init>(Ljava/io/InputStream;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public isEof()Z
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->isEof:Z

    return v0
.end method

.method public read()I
    .locals 3

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getLim()I

    move-result v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getPos()I

    move-result v1

    sub-int/2addr v0, v1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getPos()I

    move-result v1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getBuf()[B

    move-result-object v0

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->ba:Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v2, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->setPos(I)V

    goto :goto_0
.end method

.method protected readRaw([BII)V
    .locals 1

    :goto_0
    if-lez p3, :cond_1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-gez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->isEof:Z

    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :cond_0
    sub-int/2addr p3, v0

    add-int/2addr p2, v0

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected skipSourceBytes(J)V
    .locals 7

    const-wide/16 v5, 0x0

    const/4 v1, 0x1

    const/4 v0, 0x0

    :goto_0
    cmp-long v2, p1, v5

    if-lez v2, :cond_3

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->in:Ljava/io/InputStream;

    invoke-virtual {v2, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v2

    cmp-long v4, v2, v5

    if-lez v4, :cond_0

    sub-long/2addr p1, v2

    goto :goto_0

    :cond_0
    cmp-long v2, v2, v5

    if-nez v2, :cond_2

    if-eqz v0, :cond_1

    iput-boolean v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->isEof:Z

    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :cond_1
    move v0, v1

    goto :goto_0

    :cond_2
    iput-boolean v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->isEof:Z

    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :cond_3
    return-void
.end method

.method protected tryReadRaw([BII)I
    .locals 3

    const/4 v2, 0x1

    move v0, p3

    :goto_0
    if-lez v0, :cond_0

    :try_start_0
    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->in:Ljava/io/InputStream;

    invoke-virtual {v1, p1, p2, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    if-gez v1, :cond_1

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->isEof:Z
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_1
    sub-int v0, p3, v0

    return v0

    :cond_1
    sub-int/2addr v0, v1

    add-int/2addr p2, v1

    goto :goto_0

    :catch_0
    move-exception v1

    iput-boolean v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->isEof:Z

    goto :goto_1
.end method

.method protected trySkipBytes(J)J
    .locals 9

    const-wide/16 v7, 0x0

    const/4 v1, 0x1

    const/4 v0, 0x0

    move-wide v2, p1

    :goto_0
    cmp-long v4, v2, v7

    if-lez v4, :cond_1

    :try_start_0
    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->in:Ljava/io/InputStream;

    invoke-virtual {v4, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v4

    cmp-long v6, v4, v7

    if-lez v6, :cond_0

    sub-long/2addr v2, v4

    goto :goto_0

    :cond_0
    cmp-long v4, v4, v7

    if-nez v4, :cond_3

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->isEof:Z

    :cond_1
    :goto_1
    sub-long v0, p1, v2

    return-wide v0

    :cond_2
    move v0, v1

    goto :goto_0

    :cond_3
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->isEof:Z
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    iput-boolean v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;->isEof:Z

    goto :goto_1
.end method
