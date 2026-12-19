.class public abstract Lcom/flurry/org/codehaus/jackson/map/deser/std/ContainerDeserializerBase;
.super Lcom/flurry/org/codehaus/jackson/map/deser/std/StdDeserializer;


# direct methods
.method protected constructor <init>(Ljava/lang/Class;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/deser/std/StdDeserializer;-><init>(Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public abstract getContentDeserializer()Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;
.end method

.method public abstract getContentType()Lcom/flurry/org/codehaus/jackson/type/JavaType;
.end method
