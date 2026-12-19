.class public abstract Lcom/flurry/org/codehaus/jackson/map/SerializerFactory$Config;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract hasKeySerializers()Z
.end method

.method public abstract hasSerializerModifiers()Z
.end method

.method public abstract hasSerializers()Z
.end method

.method public abstract keySerializers()Ljava/lang/Iterable;
.end method

.method public abstract serializerModifiers()Ljava/lang/Iterable;
.end method

.method public abstract serializers()Ljava/lang/Iterable;
.end method

.method public abstract withAdditionalKeySerializers(Lcom/flurry/org/codehaus/jackson/map/Serializers;)Lcom/flurry/org/codehaus/jackson/map/SerializerFactory$Config;
.end method

.method public abstract withAdditionalSerializers(Lcom/flurry/org/codehaus/jackson/map/Serializers;)Lcom/flurry/org/codehaus/jackson/map/SerializerFactory$Config;
.end method

.method public abstract withSerializerModifier(Lcom/flurry/org/codehaus/jackson/map/ser/BeanSerializerModifier;)Lcom/flurry/org/codehaus/jackson/map/SerializerFactory$Config;
.end method
