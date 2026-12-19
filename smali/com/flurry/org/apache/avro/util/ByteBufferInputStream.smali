.class public Lcom/flurry/org/apache/avro/util/ByteBufferInputStream;
.super Ljava/io/InputStream;


# instance fields
.field private buffers:Ljava/util/List;

.field private current:I


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    iput-object p1, p0, Lcom/flurry/org/apache/avro/util/ByteBufferInputStream;->buffers:Ljava/util/List;

    return-void
.end method

.method private getBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    :goto_0
    iget v0, p0, Lcom/flurry/org/apache/avro/util/ByteBufferInputStream;->current:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/util/ByteBufferInputStream;->buffers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/util/ByteBufferInputStream;->buffers:Ljava/util/List;

    iget v1, p0, Lcom/flurry/org/apache/avro/util/ByteBufferInputStream;->current:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    iget v0, p0, Lcom/flurry/org/apache/avro/util/ByteBufferInputStream;->current:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/flurry/org/apache/avro/util/ByteBufferInputStream;->current:I

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method


# virtual methods
.method public read()I
    .locals 1

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/util/ByteBufferInputStream;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public read([BII)I
    .locals 2

    if-nez p3, :cond_0

    const/4 p3, 0x0

    :goto_0
    return p3

    :cond_0
    invoke-direct {p0}, Lcom/flurry/org/apache/avro/util/ByteBufferInputStream;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    if-le p3, v0, :cond_1

    invoke-virtual {v1, p1, p2, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    move p3, v0

    goto :goto_0

    :cond_1
    invoke-virtual {v1, p1, p2, p3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    goto :goto_0
.end method

.method public readBuffer(I)Ljava/nio/ByteBuffer;
    .locals 4

    const/4 v1, 0x0

    if-nez p1, :cond_1

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    invoke-direct {p0}, Lcom/flurry/org/apache/avro/util/ByteBufferInputStream;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    if-ne v2, p1, :cond_2

    iget v1, p0, Lcom/flurry/org/apache/avro/util/ByteBufferInputStream;->current:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/flurry/org/apache/avro/util/ByteBufferInputStream;->current:I

    goto :goto_0

    :cond_2
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    :goto_1
    if-ge v1, p1, :cond_0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    sub-int v3, p1, v1

    invoke-virtual {p0, v2, v1, v3}, Lcom/flurry/org/apache/avro/util/ByteBufferInputStream;->read([BII)I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_1
.end method
