.class Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;
.super Ljava/lang/Object;


# instance fields
.field public origParser:Lcom/flurry/org/codehaus/jackson/JsonParser;

.field public savedFields:Ljava/util/Map;


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;->savedFields:Ljava/util/Map;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;->origParser:Lcom/flurry/org/codehaus/jackson/JsonParser;

    return-void
.end method

.method synthetic constructor <init>(Lcom/flurry/org/apache/avro/io/JsonDecoder$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;-><init>()V

    return-void
.end method
