.class Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;
.super Lcom/flurry/org/apache/avro/io/BinaryDecoder;


# instance fields
.field private final buf:[B

.field private byteReader:Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder$ByteReader;

.field private in:Ljava/io/InputStream;


# direct methods
.method constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;-><init>()V

    const/16 v0, 0x8

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->buf:[B

    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->configure(Ljava/io/InputStream;)Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;

    return-void
.end method


# virtual methods
.method configure(Ljava/io/InputStream;)Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;
    .locals 2

    iput-object p1, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->in:Ljava/io/InputStream;

    instance-of v0, p1, Lcom/flurry/org/apache/avro/util/ByteBufferInputStream;

    if-eqz v0, :cond_0

    new-instance v0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder$ReuseByteReader;

    check-cast p1, Lcom/flurry/org/apache/avro/util/ByteBufferInputStream;

    invoke-direct {v0, p0, p1}, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder$ReuseByteReader;-><init>(Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;Lcom/flurry/org/apache/avro/util/ByteBufferInputStream;)V

    :goto_0
    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->byteReader:Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder$ByteReader;

    return-object p0

    :cond_0
    new-instance v0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder$ByteReader;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder$ByteReader;-><init>(Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder$1;)V

    goto :goto_0
.end method

.method protected doReadBytes([BII)V
    .locals 1

    :goto_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-eq v0, p3, :cond_0

    if-nez p3, :cond_1

    :cond_0
    return-void

    :cond_1
    if-gez v0, :cond_2

    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :cond_2
    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    goto :goto_0
.end method

.method protected doSkipBytes(J)V
    .locals 5

    const-wide/16 v3, 0x0

    :goto_0
    cmp-long v0, p1, v3

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v0

    cmp-long v2, v0, v3

    if-gtz v2, :cond_0

    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :cond_0
    sub-long/2addr p1, v0

    goto :goto_0

    :cond_1
    return-void
.end method

.method public inputStream()Ljava/io/InputStream;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->in:Ljava/io/InputStream;

    return-object v0
.end method

.method public isEnd()Z
    .locals 1

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public readBoolean()Z
    .locals 2

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->in:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v1

    if-gez v1, :cond_0

    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :cond_0
    if-ne v1, v0, :cond_1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public readBytes(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->readInt()I

    move-result v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->byteReader:Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder$ByteReader;

    invoke-virtual {v1, p1, v0}, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder$ByteReader;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public readDouble()D
    .locals 7

    const/16 v4, 0x8

    const/4 v1, 0x0

    const-wide/16 v5, 0xff

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->buf:[B

    invoke-virtual {p0, v0, v1, v4}, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->doReadBytes([BII)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->buf:[B

    aget-byte v0, v0, v1

    int-to-long v0, v0

    and-long/2addr v0, v5

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->buf:[B

    const/4 v3, 0x1

    aget-byte v2, v2, v3

    int-to-long v2, v2

    and-long/2addr v2, v5

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->buf:[B

    const/4 v3, 0x2

    aget-byte v2, v2, v3

    int-to-long v2, v2

    and-long/2addr v2, v5

    const/16 v4, 0x10

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->buf:[B

    const/4 v3, 0x3

    aget-byte v2, v2, v3

    int-to-long v2, v2

    and-long/2addr v2, v5

    const/16 v4, 0x18

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->buf:[B

    const/4 v3, 0x4

    aget-byte v2, v2, v3

    int-to-long v2, v2

    and-long/2addr v2, v5

    const/16 v4, 0x20

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->buf:[B

    const/4 v3, 0x5

    aget-byte v2, v2, v3

    int-to-long v2, v2

    and-long/2addr v2, v5

    const/16 v4, 0x28

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->buf:[B

    const/4 v3, 0x6

    aget-byte v2, v2, v3

    int-to-long v2, v2

    and-long/2addr v2, v5

    const/16 v4, 0x30

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->buf:[B

    const/4 v3, 0x7

    aget-byte v2, v2, v3

    int-to-long v2, v2

    and-long/2addr v2, v5

    const/16 v4, 0x38

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public readFloat()F
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->buf:[B

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v2, v1}, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->doReadBytes([BII)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->buf:[B

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->buf:[B

    const/4 v2, 0x1

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->buf:[B

    const/4 v2, 0x2

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->buf:[B

    const/4 v2, 0x3

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    return v0
.end method

.method public readInt()I
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :cond_0
    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->in:Ljava/io/InputStream;

    invoke-virtual {v2}, Ljava/io/InputStream;->read()I

    move-result v2

    if-ltz v2, :cond_1

    and-int/lit8 v3, v2, 0x7f

    shl-int/2addr v3, v0

    or-int/2addr v1, v3

    and-int/lit16 v2, v2, 0x80

    if-nez v2, :cond_2

    ushr-int/lit8 v0, v1, 0x1

    and-int/lit8 v1, v1, 0x1

    neg-int v1, v1

    xor-int/2addr v0, v1

    return v0

    :cond_1
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :cond_2
    add-int/lit8 v0, v0, 0x7

    const/16 v2, 0x20

    if-lt v0, v2, :cond_0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid int encoding"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public readLong()J
    .locals 8

    const-wide/16 v1, 0x0

    const/4 v0, 0x0

    :cond_0
    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->in:Ljava/io/InputStream;

    invoke-virtual {v3}, Ljava/io/InputStream;->read()I

    move-result v3

    if-ltz v3, :cond_1

    int-to-long v4, v3

    const-wide/16 v6, 0x7f

    and-long/2addr v4, v6

    shl-long/2addr v4, v0

    or-long/2addr v1, v4

    and-int/lit16 v3, v3, 0x80

    if-nez v3, :cond_2

    const/4 v0, 0x1

    ushr-long v3, v1, v0

    const-wide/16 v5, 0x1

    and-long v0, v1, v5

    neg-long v0, v0

    xor-long/2addr v0, v3

    return-wide v0

    :cond_1
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :cond_2
    add-int/lit8 v0, v0, 0x7

    const/16 v3, 0x40

    if-lt v0, v3, :cond_0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid long encoding"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
