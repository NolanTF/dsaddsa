.class public Lcom/flurry/org/apache/avro/file/DataFileReader12;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/flurry/org/apache/avro/file/FileReader;
.implements Ljava/io/Closeable;


# static fields
.field private static final CODEC:Ljava/lang/String; = "codec"

.field private static final COUNT:Ljava/lang/String; = "count"

.field private static final FOOTER_BLOCK:J = -0x1L

.field static final MAGIC:[B

.field private static final NULL_CODEC:Ljava/lang/String; = "null"

.field private static final SCHEMA:Ljava/lang/String; = "schema"

.field private static final SYNC:Ljava/lang/String; = "sync"

.field private static final SYNC_INTERVAL:I = 0x3e80

.field private static final SYNC_SIZE:I = 0x10

.field private static final VERSION:B


# instance fields
.field private blockCount:J

.field private blockStart:J

.field private count:J

.field private in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

.field private meta:Ljava/util/Map;

.field private peek:Ljava/lang/Object;

.field private reader:Lcom/flurry/org/apache/avro/io/DatumReader;

.field private schema:Lcom/flurry/org/apache/avro/Schema;

.field private sync:[B

.field private syncBuffer:[B

.field private vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->MAGIC:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x4ft
        0x62t
        0x6at
        0x0t
    .end array-data
.end method

.method public constructor <init>(Lcom/flurry/org/apache/avro/file/SeekableInput;Lcom/flurry/org/apache/avro/io/DatumReader;)V
    .locals 10

    const/4 v9, 0x0

    const/16 v1, 0x10

    const-wide/16 v4, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->meta:Ljava/util/Map;

    new-array v0, v1, [B

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->sync:[B

    new-array v0, v1, [B

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->syncBuffer:[B

    new-instance v0, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-direct {v0, p1}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;-><init>(Lcom/flurry/org/apache/avro/file/SeekableInput;)V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    const/4 v0, 0x4

    new-array v0, v0, [B

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v1, v0}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->read([B)I

    sget-object v1, Lcom/flurry/org/apache/avro/file/DataFileReader12;->MAGIC:[B

    invoke-static {v1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Not a data file."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->length()J

    move-result-wide v0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    const-wide/16 v6, 0x4

    sub-long v6, v0, v6

    invoke-virtual {v2, v6, v7}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->seek(J)V

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->read()I

    move-result v2

    shl-int/lit8 v2, v2, 0x18

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v3}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->read()I

    move-result v3

    shl-int/lit8 v3, v3, 0x10

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v3}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->read()I

    move-result v3

    shl-int/lit8 v3, v3, 0x8

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v3}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->read()I

    move-result v3

    add-int/2addr v2, v3

    int-to-long v2, v2

    sub-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->seek(J)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readMapStart()J

    move-result-wide v0

    cmp-long v2, v0, v4

    if-lez v2, :cond_3

    :cond_1
    move-wide v2, v4

    :goto_0
    cmp-long v6, v2, v0

    if-gez v6, :cond_2

    iget-object v6, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v6, v9}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readString(Lcom/flurry/org/apache/avro/util/Utf8;)Lcom/flurry/org/apache/avro/util/Utf8;

    move-result-object v6

    invoke-virtual {v6}, Lcom/flurry/org/apache/avro/util/Utf8;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v7, v9}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readBytes(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v8

    new-array v8, v8, [B

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    iget-object v7, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->meta:Ljava/util/Map;

    invoke-interface {v7, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/16 v6, 0x1

    add-long/2addr v2, v6

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->mapNext()J

    move-result-wide v0

    cmp-long v2, v0, v4

    if-nez v2, :cond_1

    :cond_3
    const-string v0, "sync"

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->getMeta(Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->sync:[B

    const-string v0, "count"

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->getMetaLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->count:J

    const-string v0, "codec"

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->getMetaString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown codec: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4
    const-string v0, "schema"

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->getMetaString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/flurry/org/apache/avro/Schema;->parse(Ljava/lang/String;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->schema:Lcom/flurry/org/apache/avro/Schema;

    iput-object p2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->reader:Lcom/flurry/org/apache/avro/io/DatumReader;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->schema:Lcom/flurry/org/apache/avro/Schema;

    invoke-interface {p2, v0}, Lcom/flurry/org/apache/avro/io/DatumReader;->setSchema(Lcom/flurry/org/apache/avro/Schema;)V

    sget-object v0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->MAGIC:[B

    array-length v0, v0

    int-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->seek(J)V

    return-void
.end method

.method private skipSync()V
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->syncBuffer:[B

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readFixed([B)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->syncBuffer:[B

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->sync:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid sync!"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    return-void
.end method


# virtual methods
.method public declared-synchronized close()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getMeta(Ljava/lang/String;)[B
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->meta:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getMetaLong(Ljava/lang/String;)J
    .locals 2

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->getMetaString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-wide v0

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getMetaString(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->getMeta(Ljava/lang/String;)[B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return-object v0

    :cond_0
    :try_start_1
    new-instance v0, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_2
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getSchema()Lcom/flurry/org/apache/avro/Schema;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->schema:Lcom/flurry/org/apache/avro/Schema;

    return-object v0
.end method

.method public hasNext()Z
    .locals 5

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->peek:Ljava/lang/Object;

    if-nez v1, :cond_0

    iget-wide v1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->blockCount:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->next()Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->peek:Ljava/lang/Object;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->peek:Ljava/lang/Object;

    if-nez v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0

    return-object p0
.end method

.method public next()Ljava/lang/Object;
    .locals 2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->peek:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->peek:Ljava/lang/Object;

    iput-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->peek:Ljava/lang/Object;

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->next(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public declared-synchronized next(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    monitor-enter p0

    :cond_0
    :goto_0
    :try_start_0
    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->blockCount:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->tell()J

    move-result-wide v0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->length()J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    const/4 v0, 0x0

    :goto_1
    monitor-exit p0

    return-object v0

    :cond_1
    :try_start_1
    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->skipSync()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->blockCount:J

    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->blockCount:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readLong()J

    move-result-wide v0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->tell()J

    move-result-wide v2

    add-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->seek(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_2
    :try_start_2
    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->blockCount:J

    const-wide/16 v2, 0x1

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->blockCount:J

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->reader:Lcom/flurry/org/apache/avro/io/DatumReader;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-interface {v0, p1, v1}, Lcom/flurry/org/apache/avro/io/DatumReader;->read(Ljava/lang/Object;Lcom/flurry/org/apache/avro/io/Decoder;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-result-object v0

    goto :goto_1
.end method

.method public pastSync(J)Z
    .locals 4

    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->blockStart:J

    const-wide/16 v2, 0x10

    add-long/2addr v2, p1

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    iget-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->blockStart:J

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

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

.method public remove()V
    .locals 1

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public declared-synchronized seek(J)V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0, p1, p2}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->seek(J)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->blockCount:J

    iput-wide p1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->blockStart:J

    invoke-static {}, Lcom/flurry/org/apache/avro/io/DecoderFactory;->get()Lcom/flurry/org/apache/avro/io/DecoderFactory;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-virtual {v0, v1, v2}, Lcom/flurry/org/apache/avro/io/DecoderFactory;->binaryDecoder(Ljava/io/InputStream;Lcom/flurry/org/apache/avro/io/BinaryDecoder;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized sync(J)V
    .locals 9

    const-wide/16 v7, 0x10

    const/4 v1, 0x0

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->tell()J

    move-result-wide v2

    add-long/2addr v2, v7

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->length()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-ltz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->length()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->seek(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0, p1, p2}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->seek(J)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->vin:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->syncBuffer:[B

    invoke-virtual {v0, v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->readFixed([B)V

    move v2, v1

    :goto_1
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->tell()J

    move-result-wide v3

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->length()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-gez v0, :cond_4

    move v0, v1

    :goto_2
    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->sync:[B

    array-length v3, v3

    if-ge v0, v3, :cond_1

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->sync:[B

    aget-byte v3, v3, v0

    iget-object v4, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->syncBuffer:[B

    add-int v5, v2, v0

    iget-object v6, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->sync:[B

    array-length v6, v6

    rem-int/2addr v5, v6

    aget-byte v4, v4, v5

    if-eq v3, v4, :cond_2

    :cond_1
    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->sync:[B

    array-length v3, v3

    if-ne v0, v3, :cond_3

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->tell()J

    move-result-wide v0

    sub-long/2addr v0, v7

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->seek(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_3
    :try_start_2
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->syncBuffer:[B

    iget-object v3, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->sync:[B

    array-length v3, v3

    rem-int v3, v2, v3

    iget-object v4, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v4}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->read()I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v0, v3

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->length()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/apache/avro/file/DataFileReader12;->seek(J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0
.end method

.method public tell()J
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileReader12;->in:Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/file/DataFileReader$SeekableInputStream;->tell()J

    move-result-wide v0

    return-wide v0
.end method
