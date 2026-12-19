.class public Lcom/flurry/org/codehaus/jackson/map/deser/std/FromStringDeserializer$CharsetDeserializer;
.super Lcom/flurry/org/codehaus/jackson/map/deser/std/FromStringDeserializer;


# direct methods
.method public constructor <init>()V
    .locals 1

    const-class v0, Ljava/nio/charset/Charset;

    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/deser/std/FromStringDeserializer;-><init>(Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic _deserialize(Ljava/lang/String;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;)Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0, p1, p2}, Lcom/flurry/org/codehaus/jackson/map/deser/std/FromStringDeserializer$CharsetDeserializer;->_deserialize(Ljava/lang/String;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;)Ljava/nio/charset/Charset;

    move-result-object v0

    return-object v0
.end method

.method protected _deserialize(Ljava/lang/String;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;)Ljava/nio/charset/Charset;
    .locals 1

    invoke-static {p1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    return-object v0
.end method
