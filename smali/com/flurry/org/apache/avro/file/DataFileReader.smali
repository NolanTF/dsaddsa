.class public Lcom/flurry/org/apache/avro/file/DataFileReader;
.super Lcom/flurry/org/apache/avro/file/DataFileStream;

# interfaces
.implements Lcom/flurry/org/apache/avro/file/FileReader;


# instance fields
.field private blockStart:J

.field private sin:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;


# direct methods
.method public constructor <init>(Lcom/flurry/org/apache/avro/file/SeekableInput;Lcom/flurry/org/apache/avro/io/DatumReader;)V
    .locals 1

    invoke-direct {p0, p2}, Lcom/flurry/org/apache/avro/file/DataFileStream;-><init>(Lcom/flurry/org/apache/avro/io/DatumReader;)V

    new-instance v0, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-direct {v0, p1}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;-><init>(Lcom/flurry/org/apache/avro/file/SeekableInput;)V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->sin:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->sin:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/file/DataFileReader;->initialize(Ljava/io/InputStream;)V

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileReader;->blockFinished()V

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/apache/avro/file/SeekableInput;Lcom/flurry/org/apache/avro/io/DatumReader;Lcom/flurry/org/apache/avro/file/DataFileStream$Header;)V
    .locals 1

    invoke-direct {p0, p2}, Lcom/flurry/org/apache/avro/file/DataFileStream;-><init>(Lcom/flurry/org/apache/avro/io/DatumReader;)V

    new-instance v0, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-direct {v0, p1}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;-><init>(Lcom/flurry/org/apache/avro/file/SeekableInput;)V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->sin:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->sin:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {p0, v0, p3}, Lcom/flurry/org/apache/avro/file/DataFileReader;->initialize(Ljava/io/InputStream;Lcom/flurry/org/apache/avro/file/DataFileStream$Header;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lcom/flurry/org/apache/avro/io/DatumReader;)V
    .locals 1

    new-instance v0, Lcom/flurry/org/apache/avro/file/SeekableFileInput;

    invoke-direct {v0, p1}, Lcom/flurry/org/apache/avro/file/SeekableFileInput;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v0, p2}, Lcom/flurry/org/apache/avro/file/DataFileReader;-><init>(Lcom/flurry/org/apache/avro/file/SeekableInput;Lcom/flurry/org/apache/avro/io/DatumReader;)V

    return-void
.end method

.method public static openReader(Lcom/flurry/org/apache/avro/file/SeekableInput;Lcom/flurry/org/apache/avro/io/DatumReader;Lcom/flurry/org/apache/avro/file/DataFileStream$Header;Z)Lcom/flurry/org/apache/avro/file/DataFileReader;
    .locals 3

    new-instance v0, Lcom/flurry/org/apache/avro/file/DataFileReader;

    invoke-direct {v0, p0, p1, p2}, Lcom/flurry/org/apache/avro/file/DataFileReader;-><init>(Lcom/flurry/org/apache/avro/file/SeekableInput;Lcom/flurry/org/apache/avro/io/DatumReader;Lcom/flurry/org/apache/avro/file/DataFileStream$Header;)V

    if-eqz p3, :cond_0

    invoke-interface {p0}, Lcom/flurry/org/apache/avro/file/SeekableInput;->tell()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/flurry/org/apache/avro/file/DataFileReader;->sync(J)V

    :goto_0
    return-object v0

    :cond_0
    invoke-interface {p0}, Lcom/flurry/org/apache/avro/file/SeekableInput;->tell()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/flurry/org/apache/avro/file/DataFileReader;->seek(J)V

    goto :goto_0
.end method

.method public static openReader(Lcom/flurry/org/apache/avro/file/SeekableInput;Lcom/flurry/org/apache/avro/io/DatumReader;)Lcom/flurry/org/apache/avro/file/FileReader;
    .locals 6

    const-wide/16 v4, 0x0

    invoke-interface {p0}, Lcom/flurry/org/apache/avro/file/SeekableInput;->length()J

    move-result-wide v0

    sget-object v2, Lcom/flurry/org/apache/avro/file/DataFileConstants;->MAGIC:[B

    array-length v2, v2

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Not an Avro data file"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    sget-object v0, Lcom/flurry/org/apache/avro/file/DataFileConstants;->MAGIC:[B

    array-length v0, v0

    new-array v1, v0, [B

    invoke-interface {p0, v4, v5}, Lcom/flurry/org/apache/avro/file/SeekableInput;->seek(J)V

    const/4 v0, 0x0

    :goto_0
    array-length v2, v1

    if-ge v0, v2, :cond_1

    array-length v2, v1

    sub-int/2addr v2, v0

    invoke-interface {p0, v1, v0, v2}, Lcom/flurry/org/apache/avro/file/SeekableInput;->read([BII)I

    move-result v0

    goto :goto_0

    :cond_1
    invoke-interface {p0, v4, v5}, Lcom/flurry/org/apache/avro/file/SeekableInput;->seek(J)V

    sget-object v0, Lcom/flurry/org/apache/avro/file/DataFileConstants;->MAGIC:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Lcom/flurry/org/apache/avro/file/DataFileReader;

    invoke-direct {v0, p0, p1}, Lcom/flurry/org/apache/avro/file/DataFileReader;-><init>(Lcom/flurry/org/apache/avro/file/SeekableInput;Lcom/flurry/org/apache/avro/io/DatumReader;)V

    :goto_1
    return-object v0

    :cond_2
    sget-object v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->MAGIC:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;

    invoke-direct {v0, p0, p1}, Lcom/flurry/org/apache/avro/file/DataFileReader12;-><init>(Lcom/flurry/org/apache/avro/file/SeekableInput;Lcom/flurry/org/apache/avro/io/DatumReader;)V

    goto :goto_1

    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Not an Avro data file"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static openReader(Ljava/io/File;Lcom/flurry/org/apache/avro/io/DatumReader;)Lcom/flurry/org/apache/avro/file/FileReader;
    .locals 1

    new-instance v0, Lcom/flurry/org/apache/avro/file/SeekableFileInput;

    invoke-direct {v0, p0}, Lcom/flurry/org/apache/avro/file/SeekableFileInput;-><init>(Ljava/io/File;)V

    invoke-static {v0, p1}, Lcom/flurry/org/apache/avro/file/DataFileReader;->openReader(Lcom/flurry/org/apache/avro/file/SeekableInput;Lcom/flurry/org/apache/avro/io/DatumReader;)Lcom/flurry/org/apache/avro/file/FileReader;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method protected blockFinished()V
    .locals 4

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->sin:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->tell()J

    move-result-wide v0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->inputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/InputStream;->available()I

    move-result v2

    int-to-long v2, v2

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->blockStart:J

    return-void
.end method

.method public pastSync(J)Z
    .locals 4

    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->blockStart:J

    const-wide/16 v2, 0x10

    add-long/2addr v2, p1

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->blockStart:J

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->sin:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->length()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public previousSync()J
    .locals 2

    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->blockStart:J

    return-wide v0
.end method

.method public seek(J)V
    .locals 3

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->sin:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0, p1, p2}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->seek(J)V

    invoke-static {}, Lcom/flurry/org/apache/avro/io/DecoderFactory;->get()Lcom/flurry/org/apache/avro/io/DecoderFactory;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->sin:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v0, v1, v2}, Lcom/flurry/org/apache/avro/io/DecoderFactory;->binaryDecoder(Ljava/io/InputStream;Lcom/flurry/org/apache/avro/io/BinaryDecoder;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->datumIn:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->blockRemaining:J

    iput-wide p1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->blockStart:J

    return-void
.end method

.method public sync(J)V
    .locals 8

    const/16 v7, 0x10

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/flurry/org/apache/avro/file/DataFileReader;->seek(J)V

    const-wide/16 v2, 0x0

    cmp-long v0, p1, v2

    if-nez v0, :cond_0

    const-string v0, "avro.sync"

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/file/DataFileReader;->getMeta(Ljava/lang/String;)[B

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->sin:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/file/DataFileReader;->initialize(Ljava/io/InputStream;)V

    :goto_0
    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->inputStream()Ljava/io/InputStream;

    move-result-object v3

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->syncBuffer:[B

    invoke-virtual {v0, v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readFixed([B)V

    move v0, v1

    :goto_1
    move v2, v1

    :goto_2
    if-ge v2, v7, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileReader;->getHeader()Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    move-result-object v4

    iget-object v4, v4, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->sync:[B

    aget-byte v4, v4, v2

    iget-object v5, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->syncBuffer:[B

    add-int v6, v0, v2

    rem-int/lit8 v6, v6, 0x10

    aget-byte v5, v5, v6

    if-eq v4, v5, :cond_3

    :cond_1
    if-ne v2, v7, :cond_4

    int-to-long v0, v0

    add-long/2addr v0, p1

    const-wide/16 v2, 0x10

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->blockStart:J
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_2
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->sin:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->tell()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->blockStart:J

    goto :goto_0

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_4
    :try_start_1
    invoke-virtual {v3}, Ljava/io/InputStream;->read()I

    move-result v4

    iget-object v5, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->syncBuffer:[B

    add-int/lit8 v2, v0, 0x1

    rem-int/lit8 v0, v0, 0x10

    int-to-byte v6, v4

    aput-byte v6, v5, v0
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v0, -0x1

    if-eq v4, v0, :cond_2

    move v0, v2

    goto :goto_1
.end method

.method public tell()J
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader;->sin:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->tell()J

    move-result-wide v0

    return-wide v0
.end method
