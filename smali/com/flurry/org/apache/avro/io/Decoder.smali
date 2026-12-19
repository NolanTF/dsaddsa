.class public abstract Lcom/flurry/org/apache/avro/io/Decoder;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract arrayNext()J
.end method

.method public abstract mapNext()J
.end method

.method public abstract readArrayStart()J
.end method

.method public abstract readBoolean()Z
.end method

.method public abstract readBytes(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
.end method

.method public abstract readDouble()D
.end method

.method public abstract readEnum()I
.end method

.method public readFixed([B)V
    .locals 2

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/flurry/org/apache/avro/io/Decoder;->readFixed([BII)V

    return-void
.end method

.method public abstract readFixed([BII)V
.end method

.method public abstract readFloat()F
.end method

.method public abstract readIndex()I
.end method

.method public abstract readInt()I
.end method

.method public abstract readLong()J
.end method

.method public abstract readMapStart()J
.end method

.method public abstract readNull()V
.end method

.method public abstract readString(Lcom/flurry/org/apache/avro/util/Utf8;)Lcom/flurry/org/apache/avro/util/Utf8;
.end method

.method public abstract readString()Ljava/lang/String;
.end method

.method public abstract skipArray()J
.end method

.method public abstract skipBytes()V
.end method

.method public abstract skipFixed(I)V
.end method

.method public abstract skipMap()J
.end method

.method public abstract skipString()V
.end method
