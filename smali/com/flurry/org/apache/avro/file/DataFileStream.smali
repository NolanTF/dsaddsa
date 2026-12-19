.class public Lcom/flurry/org/apache/avro/file/DataFileStream;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;
.implements Ljava/lang/Iterable;
.implements Ljava/util/Iterator;


# instance fields
.field private availableBlock:Z

.field private block:Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

.field blockBuffer:Ljava/nio/ByteBuffer;

.field blockCount:J

.field blockRemaining:J

.field private blockSize:J

.field private codec:Lcom/flurry/org/apache/avro/file/Codec;

.field datumIn:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

.field private header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

.field private reader:Lcom/flurry/org/apache/avro/io/DatumReader;

.field syncBuffer:[B

.field vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;


# direct methods
.method protected constructor <init>(Lcom/flurry/org/apache/avro/io/DatumReader;)V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->availableBlock:Z

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->datumIn:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    const/16 v0, 0x10

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->syncBuffer:[B

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->block:Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

    iput-object p1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->reader:Lcom/flurry/org/apache/avro/io/DatumReader;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Lcom/flurry/org/apache/avro/io/DatumReader;)V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->availableBlock:Z

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->datumIn:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    const/16 v0, 0x10

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->syncBuffer:[B

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->block:Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

    iput-object p2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->reader:Lcom/flurry/org/apache/avro/io/DatumReader;

    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/file/DataFileStream;->initialize(Ljava/io/InputStream;)V

    return-void
.end method


# virtual methods
.method protected blockFinished()V
    .locals 0

    return-void
.end method

.method public close()V
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->inputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public getBlockCount()J
    .locals 2

    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockCount:J

    return-wide v0
.end method

.method public getHeader()Lcom/flurry/org/apache/avro/file/DataFileStream$Header;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    return-object v0
.end method

.method public getMeta(Ljava/lang/String;)[B
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    iget-object v0, v0, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->meta:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public getMetaKeys()Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    invoke-static {v0}, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->access$100(Lcom/flurry/org/apache/avro/file/DataFileStream$Header;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getMetaLong(Ljava/lang/String;)J
    .locals 2

    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/file/DataFileStream;->getMetaString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getMetaString(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/file/DataFileStream;->getMeta(Ljava/lang/String;)[B

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getSchema()Lcom/flurry/org/apache/avro/Schema;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    iget-object v0, v0, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->schema:Lcom/flurry/org/apache/avro/Schema;

    return-object v0
.end method

.method public hasNext()Z
    .locals 8

    const-wide/16 v6, 0x0

    const/4 v0, 0x0

    :try_start_0
    iget-wide v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockRemaining:J

    cmp-long v1, v1, v6

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->datumIn:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->datumIn:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->isEnd()Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Ljava/io/IOException;

    const-string v2, "Block read partially, the data may be corrupt"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :catch_0
    move-exception v1

    :cond_0
    :goto_0
    return v0

    :cond_1
    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileStream;->hasNextBlock()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->block:Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

    invoke-virtual {p0, v1}, Lcom/flurry/org/apache/avro/file/DataFileStream;->nextRawBlock(Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;)Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->block:Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->block:Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->codec:Lcom/flurry/org/apache/avro/file/Codec;

    invoke-virtual {v1, v2}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->decompressUsing(Lcom/flurry/org/apache/avro/file/Codec;)V

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->block:Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->getAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockBuffer:Ljava/nio/ByteBuffer;

    invoke-static {}, Lcom/flurry/org/apache/avro/io/DecoderFactory;->get()Lcom/flurry/org/apache/avro/io/DecoderFactory;

    move-result-object v1

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v3

    iget-object v4, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    iget-object v5, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->datumIn:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/flurry/org/apache/avro/io/DecoderFactory;->binaryDecoder([BIILcom/flurry/org/apache/avro/io/BinaryDecoder;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->datumIn:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    :cond_2
    iget-wide v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockRemaining:J
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    cmp-long v1, v1, v6

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :catch_1
    move-exception v0

    new-instance v1, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    invoke-direct {v1, v0}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method hasNextBlock()Z
    .locals 6

    const/4 v1, 0x0

    const/4 v0, 0x1

    :try_start_0
    iget-boolean v2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->availableBlock:Z

    if-eqz v2, :cond_0

    :goto_0
    return v0

    :cond_0
    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->isEnd()Z

    move-result v2

    if-eqz v2, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readLong()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockRemaining:J

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readLong()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockSize:J

    iget-wide v2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockSize:J

    const-wide/32 v4, 0x7fffffff

    cmp-long v2, v2, v4

    if-gtz v2, :cond_2

    iget-wide v2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockSize:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-gez v2, :cond_3

    :cond_2
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Block size invalid or too large for this implementation: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockSize:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_0
    move-exception v0

    move v0, v1

    goto :goto_0

    :cond_3
    iget-wide v2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockRemaining:J

    iput-wide v2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockCount:J

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->availableBlock:Z
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    new-instance v1, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    invoke-direct {v1, v0}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method initialize(Ljava/io/InputStream;)V
    .locals 10

    const-wide/16 v4, 0x0

    const/4 v9, 0x0

    new-instance v0, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    invoke-direct {v0, v9}, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;-><init>(Lcom/flurry/org/apache/avro/file/DataFileStream$1;)V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    invoke-static {}, Lcom/flurry/org/apache/avro/io/DecoderFactory;->get()Lcom/flurry/org/apache/avro/io/DecoderFactory;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v0, p1, v1}, Lcom/flurry/org/apache/avro/io/DecoderFactory;->binaryDecoder(Ljava/io/InputStream;Lcom/flurry/org/apache/avro/io/BinaryDecoder;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    sget-object v0, Lcom/flurry/org/apache/avro/file/DataFileConstants;->MAGIC:[B

    array-length v0, v0

    new-array v0, v0, [B

    :try_start_0
    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v1, v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readFixed([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    sget-object v1, Lcom/flurry/org/apache/avro/file/DataFileConstants;->MAGIC:[B

    invoke-static {v1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Not a data file."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_0
    move-exception v0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Not a data file."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readMapStart()J

    move-result-wide v0

    cmp-long v2, v0, v4

    if-lez v2, :cond_3

    :cond_1
    move-wide v2, v4

    :goto_0
    cmp-long v6, v2, v0

    if-gez v6, :cond_2

    iget-object v6, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v6, v9}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readString(Lcom/flurry/org/apache/avro/util/Utf8;)Lcom/flurry/org/apache/avro/util/Utf8;

    move-result-object v6

    invoke-virtual {v6}, Lcom/flurry/org/apache/avro/util/Utf8;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v7, v9}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readBytes(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v8

    new-array v8, v8, [B

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    iget-object v7, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    iget-object v7, v7, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->meta:Ljava/util/Map;

    invoke-interface {v7, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v7, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    invoke-static {v7}, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->access$100(Lcom/flurry/org/apache/avro/file/DataFileStream$Header;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-wide/16 v6, 0x1

    add-long/2addr v2, v6

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->mapNext()J

    move-result-wide v0

    cmp-long v2, v0, v4

    if-nez v2, :cond_1

    :cond_3
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    iget-object v1, v1, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->sync:[B

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readFixed([B)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    invoke-static {v1}, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->access$100(Lcom/flurry/org/apache/avro/file/DataFileStream$Header;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->access$102(Lcom/flurry/org/apache/avro/file/DataFileStream$Header;Ljava/util/List;)Ljava/util/List;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    const-string v1, "avro.schema"

    invoke-virtual {p0, v1}, Lcom/flurry/org/apache/avro/file/DataFileStream;->getMetaString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/flurry/org/apache/avro/Schema;->parse(Ljava/lang/String;Z)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v1

    iput-object v1, v0, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->schema:Lcom/flurry/org/apache/avro/Schema;

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileStream;->resolveCodec()Lcom/flurry/org/apache/avro/file/Codec;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->codec:Lcom/flurry/org/apache/avro/file/Codec;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->reader:Lcom/flurry/org/apache/avro/io/DatumReader;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    iget-object v1, v1, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->schema:Lcom/flurry/org/apache/avro/Schema;

    invoke-interface {v0, v1}, Lcom/flurry/org/apache/avro/io/DatumReader;->setSchema(Lcom/flurry/org/apache/avro/Schema;)V

    return-void
.end method

.method initialize(Ljava/io/InputStream;Lcom/flurry/org/apache/avro/file/DataFileStream$Header;)V
    .locals 2

    iput-object p2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileStream;->resolveCodec()Lcom/flurry/org/apache/avro/file/Codec;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->codec:Lcom/flurry/org/apache/avro/file/Codec;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->reader:Lcom/flurry/org/apache/avro/io/DatumReader;

    iget-object v1, p2, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->schema:Lcom/flurry/org/apache/avro/Schema;

    invoke-interface {v0, v1}, Lcom/flurry/org/apache/avro/io/DatumReader;->setSchema(Lcom/flurry/org/apache/avro/Schema;)V

    return-void
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0

    return-object p0
.end method

.method public next()Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/file/DataFileStream;->next(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    return-object v0

    :catch_0
    move-exception v0

    new-instance v1, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    invoke-direct {v1, v0}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public next(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileStream;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->reader:Lcom/flurry/org/apache/avro/io/DatumReader;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->datumIn:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-interface {v0, p1, v1}, Lcom/flurry/org/apache/avro/io/DatumReader;->read(Ljava/lang/Object;Lcom/flurry/org/apache/avro/io/Decoder;)Ljava/lang/Object;

    move-result-object v0

    const-wide/16 v1, 0x0

    iget-wide v3, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockRemaining:J

    const-wide/16 v5, 0x1

    sub-long/2addr v3, v5

    iput-wide v3, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockRemaining:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockFinished()V

    :cond_1
    return-object v0
.end method

.method public nextBlock()Ljava/nio/ByteBuffer;
    .locals 4

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileStream;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_0
    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockRemaining:J

    iget-wide v2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockCount:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Not at block start."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockRemaining:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->datumIn:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockBuffer:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method nextRawBlock(Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;)Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;
    .locals 5

    const/4 v4, 0x0

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileStream;->hasNextBlock()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_0
    if-eqz p1, :cond_1

    invoke-static {p1}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->access$200(Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;)[B

    move-result-object v0

    array-length v0, v0

    iget-wide v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockSize:J

    long-to-int v1, v1

    if-ge v0, v1, :cond_2

    :cond_1
    new-instance p1, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;

    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockRemaining:J

    iget-wide v2, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockSize:J

    long-to-int v2, v2

    const/4 v3, 0x0

    invoke-direct {p1, v0, v1, v2, v3}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;-><init>(JILcom/flurry/org/apache/avro/file/DataFileStream$1;)V

    :goto_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-static {p1}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->access$200(Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;)[B

    move-result-object v1

    invoke-static {p1}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->access$500(Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;)I

    move-result v2

    invoke-virtual {v0, v1, v4, v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readFixed([BII)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->syncBuffer:[B

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readFixed([B)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->syncBuffer:[B

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->header:Lcom/flurry/org/apache/avro/file/DataFileStream$Header;

    iget-object v1, v1, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->sync:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_3

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid sync!"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockRemaining:J

    invoke-static {p1, v0, v1}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->access$402(Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;J)J

    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->blockSize:J

    long-to-int v0, v0

    invoke-static {p1, v0}, Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;->access$502(Lcom/flurry/org/apache/avro/file/DataFileStream$DataBlock;I)I

    goto :goto_0

    :cond_3
    iput-boolean v4, p0, Lcom/flurry/org/apache/avro/file/DataFileStream;->availableBlock:Z

    return-object p1
.end method

.method public remove()V
    .locals 1

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method resolveCodec()Lcom/flurry/org/apache/avro/file/Codec;
    .locals 1

    const-string v0, "avro.codec"

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/file/DataFileStream;->getMetaString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/flurry/org/apache/avro/file/CodecFactory;->fromString(Ljava/lang/String;)Lcom/flurry/org/apache/avro/file/CodecFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/CodecFactory;->createInstance()Lcom/flurry/org/apache/avro/file/Codec;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lcom/flurry/org/apache/avro/file/CodecFactory;->nullCodec()Lcom/flurry/org/apache/avro/file/CodecFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/CodecFactory;->createInstance()Lcom/flurry/org/apache/avro/file/Codec;

    move-result-object v0

    goto :goto_0
.end method
