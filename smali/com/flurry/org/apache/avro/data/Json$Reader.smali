.class public Lcom/flurry/org/apache/avro/data/Json$Reader;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/flurry/org/apache/avro/io/DatumReader;


# instance fields
.field private resolver:Lcom/flurry/org/apache/avro/io/ResolvingDecoder;

.field private written:Lcom/flurry/org/apache/avro/Schema;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public read(Lcom/flurry/org/codehaus/jackson/JsonNode;Lcom/flurry/org/apache/avro/io/Decoder;)Lcom/flurry/org/codehaus/jackson/JsonNode;
    .locals 4

    iget-object v0, p0, Lcom/flurry/org/apache/avro/data/Json$Reader;->written:Lcom/flurry/org/apache/avro/Schema;

    if-nez v0, :cond_0

    invoke-static {p2}, Lcom/flurry/org/apache/avro/data/Json;->read(Lcom/flurry/org/apache/avro/io/Decoder;)Lcom/flurry/org/codehaus/jackson/JsonNode;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/data/Json$Reader;->resolver:Lcom/flurry/org/apache/avro/io/ResolvingDecoder;

    if-nez v0, :cond_1

    invoke-static {}, Lcom/flurry/org/apache/avro/io/DecoderFactory;->get()Lcom/flurry/org/apache/avro/io/DecoderFactory;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/data/Json$Reader;->written:Lcom/flurry/org/apache/avro/Schema;

    sget-object v2, Lcom/flurry/org/apache/avro/data/Json;->SCHEMA:Lcom/flurry/org/apache/avro/Schema;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/flurry/org/apache/avro/io/DecoderFactory;->resolvingDecoder(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/io/Decoder;)Lcom/flurry/org/apache/avro/io/ResolvingDecoder;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/data/Json$Reader;->resolver:Lcom/flurry/org/apache/avro/io/ResolvingDecoder;

    :cond_1
    iget-object v0, p0, Lcom/flurry/org/apache/avro/data/Json$Reader;->resolver:Lcom/flurry/org/apache/avro/io/ResolvingDecoder;

    invoke-virtual {v0, p2}, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->configure(Lcom/flurry/org/apache/avro/io/Decoder;)Lcom/flurry/org/apache/avro/io/ValidatingDecoder;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/data/Json$Reader;->resolver:Lcom/flurry/org/apache/avro/io/ResolvingDecoder;

    invoke-static {v0}, Lcom/flurry/org/apache/avro/data/Json;->read(Lcom/flurry/org/apache/avro/io/Decoder;)Lcom/flurry/org/codehaus/jackson/JsonNode;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/data/Json$Reader;->resolver:Lcom/flurry/org/apache/avro/io/ResolvingDecoder;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/io/ResolvingDecoder;->drain()V

    goto :goto_0
.end method

.method public bridge synthetic read(Ljava/lang/Object;Lcom/flurry/org/apache/avro/io/Decoder;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lcom/flurry/org/codehaus/jackson/JsonNode;

    invoke-virtual {p0, p1, p2}, Lcom/flurry/org/apache/avro/data/Json$Reader;->read(Lcom/flurry/org/codehaus/jackson/JsonNode;Lcom/flurry/org/apache/avro/io/Decoder;)Lcom/flurry/org/codehaus/jackson/JsonNode;

    move-result-object v0

    return-object v0
.end method

.method public setSchema(Lcom/flurry/org/apache/avro/Schema;)V
    .locals 2

    sget-object v0, Lcom/flurry/org/apache/avro/data/Json;->SCHEMA:Lcom/flurry/org/apache/avro/Schema;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/data/Json$Reader;->written:Lcom/flurry/org/apache/avro/Schema;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/Schema;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    :cond_0
    iput-object p1, p0, Lcom/flurry/org/apache/avro/data/Json$Reader;->written:Lcom/flurry/org/apache/avro/Schema;

    return-void
.end method
