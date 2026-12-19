.class final Lcom/flurry/org/codehaus/jackson/map/ser/impl/JsonSerializerMap$Bucket;
.super Ljava/lang/Object;


# instance fields
.field public final key:Lcom/flurry/org/codehaus/jackson/map/ser/impl/SerializerCache$TypeKey;

.field public final next:Lcom/flurry/org/codehaus/jackson/map/ser/impl/JsonSerializerMap$Bucket;

.field public final value:Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;


# direct methods
.method public constructor <init>(Lcom/flurry/org/codehaus/jackson/map/ser/impl/JsonSerializerMap$Bucket;Lcom/flurry/org/codehaus/jackson/map/ser/impl/SerializerCache$TypeKey;Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/map/ser/impl/JsonSerializerMap$Bucket;->next:Lcom/flurry/org/codehaus/jackson/map/ser/impl/JsonSerializerMap$Bucket;

    iput-object p2, p0, Lcom/flurry/org/codehaus/jackson/map/ser/impl/JsonSerializerMap$Bucket;->key:Lcom/flurry/org/codehaus/jackson/map/ser/impl/SerializerCache$TypeKey;

    iput-object p3, p0, Lcom/flurry/org/codehaus/jackson/map/ser/impl/JsonSerializerMap$Bucket;->value:Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;

    return-void
.end method
