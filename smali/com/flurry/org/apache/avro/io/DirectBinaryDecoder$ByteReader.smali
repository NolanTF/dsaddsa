.class Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder$ByteReader;
.super Ljava/lang/Object;


# instance fields
.field final synthetic this$0:Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;


# direct methods
.method private constructor <init>(Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder$ByteReader;->this$0:Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder$ByteReader;-><init>(Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;)V

    return-void
.end method


# virtual methods
.method public read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;
    .locals 3

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    if-gt p2, v0, :cond_0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    :goto_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder$ByteReader;->this$0:Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    invoke-virtual {v0, v1, v2, p2}, Lcom/flurry/org/apache/avro/io/DirectBinaryDecoder;->doReadBytes([BII)V

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    return-object p1

    :cond_0
    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    goto :goto_0
.end method
