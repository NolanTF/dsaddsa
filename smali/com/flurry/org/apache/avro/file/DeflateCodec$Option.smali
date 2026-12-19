.class Lcom/flurry/org/apache/avro/file/DeflateCodec$Option;
.super Lcom/flurry/org/apache/avro/file/CodecFactory;


# instance fields
.field private compressionLevel:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/CodecFactory;-><init>()V

    iput p1, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec$Option;->compressionLevel:I

    return-void
.end method


# virtual methods
.method protected createInstance()Lcom/flurry/org/apache/avro/file/Codec;
    .locals 2

    new-instance v0, Lcom/flurry/org/apache/avro/file/DeflateCodec;

    iget v1, p0, Lcom/flurry/org/apache/avro/file/DeflateCodec$Option;->compressionLevel:I

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/file/DeflateCodec;-><init>(I)V

    return-object v0
.end method
