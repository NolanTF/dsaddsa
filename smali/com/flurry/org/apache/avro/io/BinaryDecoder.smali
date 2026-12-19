.class public Lcom/flurry/org/apache/avro/io/BinaryDecoder;
.super Lcom/flurry/org/apache/avro/io/Decoder;


# instance fields
.field private buf:[B

.field private limit:I

.field private minPos:I

.field private pos:I

.field private final scratchUtf8:Lcom/flurry/org/apache/avro/util/Utf8;

.field private source:Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;


# direct methods
.method protected constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/Decoder;-><init>()V

    iput-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->source:Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;

    iput-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->minPos:I

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->limit:I

    new-instance v0, Lcom/flurry/org/apache/avro/util/Utf8;

    invoke-direct {v0}, Lcom/flurry/org/apache/avro/util/Utf8;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->scratchUtf8:Lcom/flurry/org/apache/avro/util/Utf8;

    return-void
.end method

.method constructor <init>(Ljava/io/InputStream;I)V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/Decoder;-><init>()V

    iput-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->source:Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;

    iput-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->minPos:I

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->limit:I

    new-instance v0, Lcom/flurry/org/apache/avro/util/Utf8;

    invoke-direct {v0}, Lcom/flurry/org/apache/avro/util/Utf8;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->scratchUtf8:Lcom/flurry/org/apache/avro/util/Utf8;

    invoke-virtual {p0, p1, p2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->configure(Ljava/io/InputStream;I)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    return-void
.end method

.method constructor <init>([BII)V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/Decoder;-><init>()V

    iput-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->source:Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;

    iput-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->minPos:I

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->limit:I

    new-instance v0, Lcom/flurry/org/apache/avro/util/Utf8;

    invoke-direct {v0}, Lcom/flurry/org/apache/avro/util/Utf8;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->scratchUtf8:Lcom/flurry/org/apache/avro/util/Utf8;

    invoke-virtual {p0, p1, p2, p3}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->configure([BII)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    return-void
.end method

.method static synthetic access$300(Lcom/flurry/org/apache/avro/io/BinaryDecoder;)[B
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    return-object v0
.end method

.method static synthetic access$302(Lcom/flurry/org/apache/avro/io/BinaryDecoder;[B)[B
    .locals 0

    iput-object p1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    return-object p1
.end method

.method static synthetic access$400(Lcom/flurry/org/apache/avro/io/BinaryDecoder;)I
    .locals 1

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    return v0
.end method

.method static synthetic access$402(Lcom/flurry/org/apache/avro/io/BinaryDecoder;I)I
    .locals 0

    iput p1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    return p1
.end method

.method static synthetic access$500(Lcom/flurry/org/apache/avro/io/BinaryDecoder;)I
    .locals 1

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->limit:I

    return v0
.end method

.method static synthetic access$502(Lcom/flurry/org/apache/avro/io/BinaryDecoder;I)I
    .locals 0

    iput p1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->limit:I

    return p1
.end method

.method static synthetic access$602(Lcom/flurry/org/apache/avro/io/BinaryDecoder;I)I
    .locals 0

    iput p1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->minPos:I

    return p1
.end method

.method private configureSource(ILcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;)V
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->source:Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->source:Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->detach()V

    :cond_0
    invoke-virtual {p2, p1, p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->attach(ILcom/flurry/org/apache/avro/io/BinaryDecoder;)V

    iput-object p2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->source:Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;

    return-void
.end method

.method private doSkipItems()J
    .locals 4

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readInt()I

    move-result v0

    int-to-long v0, v0

    :goto_0
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readLong()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->doSkipBytes(J)V

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readInt()I

    move-result v0

    int-to-long v0, v0

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method private ensureBounds(I)V
    .locals 5

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->limit:I

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    sub-int/2addr v0, v1

    if-ge v0, p1, :cond_0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->source:Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    iget v4, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->minPos:I

    invoke-virtual {v1, v2, v3, v4, v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->compactAndFill([BIII)V

    :cond_0
    return-void
.end method

.method private innerLongDecode(J)J
    .locals 12

    const-wide/16 v8, 0x7f

    const/16 v7, 0x7f

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    int-to-long v2, v0

    and-long/2addr v2, v8

    const/16 v4, 0x1c

    shl-long/2addr v2, v4

    xor-long/2addr v2, p1

    if-le v0, v7, :cond_0

    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v5, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    const/4 v0, 0x2

    add-int/2addr v1, v5

    aget-byte v1, v4, v1

    and-int/lit16 v4, v1, 0xff

    int-to-long v5, v4

    and-long/2addr v5, v8

    const/16 v1, 0x23

    shl-long/2addr v5, v1

    xor-long v1, v2, v5

    if-le v4, v7, :cond_1

    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v4, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    const/4 v0, 0x3

    add-int/lit8 v4, v4, 0x2

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    int-to-long v4, v3

    and-long/2addr v4, v8

    const/16 v6, 0x2a

    shl-long/2addr v4, v6

    xor-long/2addr v1, v4

    if-le v3, v7, :cond_1

    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v4, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    const/4 v0, 0x4

    add-int/lit8 v4, v4, 0x3

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    int-to-long v4, v3

    and-long/2addr v4, v8

    const/16 v6, 0x31

    shl-long/2addr v4, v6

    xor-long/2addr v1, v4

    if-le v3, v7, :cond_1

    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v4, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    const/4 v0, 0x5

    add-int/lit8 v4, v4, 0x4

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    int-to-long v4, v3

    and-long/2addr v4, v8

    const/16 v6, 0x38

    shl-long/2addr v4, v6

    xor-long/2addr v1, v4

    if-le v3, v7, :cond_1

    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v4, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    const/4 v0, 0x6

    add-int/lit8 v4, v4, 0x5

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    int-to-long v4, v3

    and-long/2addr v4, v8

    const/16 v6, 0x3f

    shl-long/2addr v4, v6

    xor-long/2addr v1, v4

    if-le v3, v7, :cond_1

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid long encoding"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    move v0, v1

    move-wide v10, v2

    move-wide v1, v10

    :cond_1
    iget v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    return-wide v1
.end method


# virtual methods
.method public arrayNext()J
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->doReadItemCount()J

    move-result-wide v0

    return-wide v0
.end method

.method configure(Ljava/io/InputStream;I)Lcom/flurry/org/apache/avro/io/BinaryDecoder;
    .locals 2

    new-instance v0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$InputStreamByteSource;-><init>(Ljava/io/InputStream;Lcom/flurry/org/apache/avro/io/BinaryDecoder$1;)V

    invoke-direct {p0, p2, v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->configureSource(ILcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;)V

    return-object p0
.end method

.method configure([BII)Lcom/flurry/org/apache/avro/io/BinaryDecoder;
    .locals 3

    const/16 v0, 0x2000

    new-instance v1, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p2, p3, v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteArrayByteSource;-><init>([BIILcom/flurry/org/apache/avro/io/BinaryDecoder$1;)V

    invoke-direct {p0, v0, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->configureSource(ILcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;)V

    return-object p0
.end method

.method protected doReadBytes([BII)V
    .locals 3

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->limit:I

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    sub-int/2addr v0, v1

    if-gt p3, v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/2addr v0, p3

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    :goto_0
    return-void

    :cond_0
    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    invoke-static {v1, v2, p1, p2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int v1, p2, v0

    sub-int v0, p3, v0

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->limit:I

    iput v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->source:Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;

    invoke-virtual {v2, p1, v1, v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->readRaw([BII)V

    goto :goto_0
.end method

.method protected doReadItemCount()J
    .locals 4

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readLong()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readLong()J

    neg-long v0, v0

    :cond_0
    return-wide v0
.end method

.method protected doSkipBytes(J)V
    .locals 3

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->limit:I

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    sub-int/2addr v0, v1

    int-to-long v1, v0

    cmp-long v1, p1, v1

    if-gtz v1, :cond_0

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    int-to-long v0, v0

    add-long/2addr v0, p1

    long-to-int v0, v0

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    :goto_0
    return-void

    :cond_0
    const/4 v1, 0x0

    iput v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    iput v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->limit:I

    int-to-long v0, v0

    sub-long v0, p1, v0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->source:Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;

    invoke-virtual {v2, v0, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->skipSourceBytes(J)V

    goto :goto_0
.end method

.method getBufferAccessor()Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;
    .locals 2

    new-instance v0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;-><init>(Lcom/flurry/org/apache/avro/io/BinaryDecoder;Lcom/flurry/org/apache/avro/io/BinaryDecoder$1;)V

    return-object v0
.end method

.method public inputStream()Ljava/io/InputStream;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->source:Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;

    return-object v0
.end method

.method public isEnd()Z
    .locals 5

    const/4 v1, 0x1

    const/4 v0, 0x0

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->limit:I

    iget v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    sub-int/2addr v2, v3

    if-lez v2, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->source:Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->isEof()Z

    move-result v2

    if-eqz v2, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->source:Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;

    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    array-length v4, v4

    invoke-virtual {v2, v3, v0, v4}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->tryReadRaw([BII)I

    move-result v2

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    iput v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->limit:I

    if-nez v2, :cond_0

    move v0, v1

    goto :goto_0
.end method

.method public mapNext()J
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->doReadItemCount()J

    move-result-wide v0

    return-wide v0
.end method

.method public readArrayStart()J
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->doReadItemCount()J

    move-result-wide v0

    return-wide v0
.end method

.method public readBoolean()Z
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->limit:I

    iget v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    if-ne v2, v3, :cond_0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->source:Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;

    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    array-length v4, v4

    invoke-virtual {v2, v3, v1, v4}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$ByteSource;->tryReadRaw([BII)I

    move-result v2

    iput v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->limit:I

    iput v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->limit:I

    if-nez v2, :cond_0

    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :cond_0
    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    aget-byte v2, v2, v3

    and-int/lit16 v2, v2, 0xff

    if-ne v2, v0, :cond_1

    :goto_0
    return v0

    :cond_1
    move v0, v1

    goto :goto_0
.end method

.method public readBytes(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readInt()I

    move-result v0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v1

    if-gt v0, v1, :cond_0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    invoke-virtual {p0, v1, v2, v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->doReadBytes([BII)V

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    return-object p1

    :cond_0
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    goto :goto_0
.end method

.method public readDouble()D
    .locals 6

    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->ensureBounds(I)V

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/2addr v0, v3

    aget-byte v0, v2, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/lit8 v2, v2, 0x2

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/lit8 v2, v2, 0x3

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v0, v1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/lit8 v2, v2, 0x4

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/lit8 v3, v3, 0x5

    aget-byte v2, v2, v3

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/lit8 v3, v3, 0x6

    aget-byte v2, v2, v3

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v1, v2

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/lit8 v3, v3, 0x7

    aget-byte v2, v2, v3

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x18

    or-int/2addr v1, v2

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/lit8 v2, v2, 0x8

    iget v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->limit:I

    if-le v2, v3, :cond_0

    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :cond_0
    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/lit8 v2, v2, 0x8

    iput v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    int-to-long v2, v0

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    int-to-long v0, v1

    const/16 v4, 0x20

    shl-long/2addr v0, v4

    or-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public readEnum()I
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readInt()I

    move-result v0

    return v0
.end method

.method public readFixed([BII)V
    .locals 0

    invoke-virtual {p0, p1, p2, p3}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->doReadBytes([BII)V

    return-void
.end method

.method public readFloat()F
    .locals 4

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->ensureBounds(I)V

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/2addr v0, v3

    aget-byte v0, v2, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/lit8 v2, v2, 0x2

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/lit8 v2, v2, 0x3

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v0, v1

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/lit8 v1, v1, 0x4

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->limit:I

    if-le v1, v2, :cond_0

    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :cond_0
    iget v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/lit8 v1, v1, 0x4

    iput v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    return v0
.end method

.method public readIndex()I
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readInt()I

    move-result v0

    return v0
.end method

.method public readInt()I
    .locals 7

    const/4 v1, 0x5

    const/16 v6, 0x7f

    invoke-direct {p0, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->ensureBounds(I)V

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    aget-byte v0, v0, v2

    and-int/lit16 v2, v0, 0xff

    and-int/lit8 v0, v2, 0x7f

    if-le v2, v6, :cond_3

    iget-object v4, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v5, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    const/4 v2, 0x2

    add-int/2addr v3, v5

    aget-byte v3, v4, v3

    and-int/lit16 v3, v3, 0xff

    and-int/lit8 v4, v3, 0x7f

    shl-int/lit8 v4, v4, 0x7

    xor-int/2addr v0, v4

    if-le v3, v6, :cond_0

    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v4, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    const/4 v2, 0x3

    add-int/lit8 v4, v4, 0x2

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    and-int/lit8 v4, v3, 0x7f

    shl-int/lit8 v4, v4, 0xe

    xor-int/2addr v0, v4

    if-le v3, v6, :cond_0

    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v4, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    const/4 v2, 0x4

    add-int/lit8 v4, v4, 0x3

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    and-int/lit8 v4, v3, 0x7f

    shl-int/lit8 v4, v4, 0x15

    xor-int/2addr v0, v4

    if-le v3, v6, :cond_0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/lit8 v3, v3, 0x4

    aget-byte v2, v2, v3

    and-int/lit16 v2, v2, 0xff

    and-int/lit8 v3, v2, 0x7f

    shl-int/lit8 v3, v3, 0x1c

    xor-int/2addr v0, v3

    if-le v2, v6, :cond_1

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid int encoding"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    move v1, v2

    :cond_1
    :goto_0
    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->limit:I

    if-le v1, v2, :cond_2

    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :cond_2
    ushr-int/lit8 v1, v0, 0x1

    and-int/lit8 v0, v0, 0x1

    neg-int v0, v0

    xor-int/2addr v0, v1

    return v0

    :cond_3
    move v1, v3

    goto :goto_0
.end method

.method public readLong()J
    .locals 6

    const/16 v4, 0x7f

    const/16 v0, 0xa

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->ensureBounds(I)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    and-int/lit8 v1, v0, 0x7f

    if-le v0, v4, :cond_3

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    and-int/lit8 v2, v0, 0x7f

    shl-int/lit8 v2, v2, 0x7

    xor-int/2addr v1, v2

    if-le v0, v4, :cond_2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    and-int/lit8 v2, v0, 0x7f

    shl-int/lit8 v2, v2, 0xe

    xor-int/2addr v1, v2

    if-le v0, v4, :cond_1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->buf:[B

    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    and-int/lit8 v2, v0, 0x7f

    shl-int/lit8 v2, v2, 0x15

    xor-int/2addr v1, v2

    if-le v0, v4, :cond_0

    int-to-long v0, v1

    invoke-direct {p0, v0, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->innerLongDecode(J)J

    move-result-wide v0

    :goto_0
    iget v2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->pos:I

    iget v3, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->limit:I

    if-le v2, v3, :cond_4

    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :cond_0
    int-to-long v0, v1

    goto :goto_0

    :cond_1
    int-to-long v0, v1

    goto :goto_0

    :cond_2
    int-to-long v0, v1

    goto :goto_0

    :cond_3
    int-to-long v0, v1

    goto :goto_0

    :cond_4
    const/4 v2, 0x1

    ushr-long v2, v0, v2

    const-wide/16 v4, 0x1

    and-long/2addr v0, v4

    neg-long v0, v0

    xor-long/2addr v0, v2

    return-wide v0
.end method

.method public readMapStart()J
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->doReadItemCount()J

    move-result-wide v0

    return-wide v0
.end method

.method public readNull()V
    .locals 0

    return-void
.end method

.method public readString(Lcom/flurry/org/apache/avro/util/Utf8;)Lcom/flurry/org/apache/avro/util/Utf8;
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readInt()I

    move-result v0

    if-eqz p1, :cond_1

    :goto_0
    invoke-virtual {p1, v0}, Lcom/flurry/org/apache/avro/util/Utf8;->setByteLength(I)Lcom/flurry/org/apache/avro/util/Utf8;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/util/Utf8;->getBytes()[B

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->doReadBytes([BII)V

    :cond_0
    return-object p1

    :cond_1
    new-instance p1, Lcom/flurry/org/apache/avro/util/Utf8;

    invoke-direct {p1}, Lcom/flurry/org/apache/avro/util/Utf8;-><init>()V

    goto :goto_0
.end method

.method public readString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->scratchUtf8:Lcom/flurry/org/apache/avro/util/Utf8;

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readString(Lcom/flurry/org/apache/avro/util/Utf8;)Lcom/flurry/org/apache/avro/util/Utf8;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/util/Utf8;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public skipArray()J
    .locals 2

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->doSkipItems()J

    move-result-wide v0

    return-wide v0
.end method

.method public skipBytes()V
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readInt()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->doSkipBytes(J)V

    return-void
.end method

.method public skipFixed(I)V
    .locals 2

    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->doSkipBytes(J)V

    return-void
.end method

.method public skipMap()J
    .locals 2

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->doSkipItems()J

    move-result-wide v0

    return-wide v0
.end method

.method public skipString()V
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readInt()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->doSkipBytes(J)V

    return-void
.end method
