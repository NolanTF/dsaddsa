.class Lcom/flurry/org/apache/avro/file/LengthLimitedInputStream;
.super Ljava/io/FilterInputStream;


# instance fields
.field private remaining:J


# direct methods
.method protected constructor <init>(Ljava/io/InputStream;J)V
    .locals 0

    invoke-direct {p0, p1}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    iput-wide p2, p0, Lcom/flurry/org/apache/avro/file/LengthLimitedInputStream;->remaining:J

    return-void
.end method

.method private remainingInt()I
    .locals 4

    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/LengthLimitedInputStream;->remaining:J

    const-wide/32 v2, 0x7fffffff

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method


# virtual methods
.method public available()I
    .locals 2

    invoke-super {p0}, Ljava/io/FilterInputStream;->available()I

    move-result v0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/LengthLimitedInputStream;->remainingInt()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method public read()I
    .locals 6

    const/4 v1, -0x1

    iget-wide v2, p0, Lcom/flurry/org/apache/avro/file/LengthLimitedInputStream;->remaining:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_1

    invoke-super {p0}, Ljava/io/FilterInputStream;->read()I

    move-result v0

    if-eq v0, v1, :cond_0

    iget-wide v1, p0, Lcom/flurry/org/apache/avro/file/LengthLimitedInputStream;->remaining:J

    const-wide/16 v3, 0x1

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lcom/flurry/org/apache/avro/file/LengthLimitedInputStream;->remaining:J

    :cond_0
    :goto_0
    return v0

    :cond_1
    move v0, v1

    goto :goto_0
.end method

.method public read([B)I
    .locals 2

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/flurry/org/apache/avro/file/LengthLimitedInputStream;->read([BII)I

    move-result v0

    return v0
.end method

.method public read([BII)I
    .locals 6

    const/4 v0, -0x1

    iget-wide v1, p0, Lcom/flurry/org/apache/avro/file/LengthLimitedInputStream;->remaining:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    :goto_0
    return v0

    :cond_0
    int-to-long v1, p3

    iget-wide v3, p0, Lcom/flurry/org/apache/avro/file/LengthLimitedInputStream;->remaining:J

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/LengthLimitedInputStream;->remainingInt()I

    move-result p3

    :cond_1
    invoke-super {p0, p1, p2, p3}, Ljava/io/FilterInputStream;->read([BII)I

    move-result v1

    if-eq v1, v0, :cond_2

    iget-wide v2, p0, Lcom/flurry/org/apache/avro/file/LengthLimitedInputStream;->remaining:J

    int-to-long v4, v1

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lcom/flurry/org/apache/avro/file/LengthLimitedInputStream;->remaining:J

    :cond_2
    move v0, v1

    goto :goto_0
.end method

.method public skip(J)J
    .locals 4

    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/LengthLimitedInputStream;->remaining:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-super {p0, v0, v1}, Ljava/io/FilterInputStream;->skip(J)J

    move-result-wide v0

    iget-wide v2, p0, Lcom/flurry/org/apache/avro/file/LengthLimitedInputStream;->remaining:J

    sub-long/2addr v2, v0

    iput-wide v2, p0, Lcom/flurry/org/apache/avro/file/LengthLimitedInputStream;->remaining:J

    return-wide v0
.end method
