.class final Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$Double;
.super Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap;


# instance fields
.field private final _serializer1:Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;

.field private final _serializer2:Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;

.field private final _type1:Ljava/lang/Class;

.field private final _type2:Ljava/lang/Class;


# direct methods
.method public constructor <init>(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;)V
    .locals 0

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap;-><init>()V

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$Double;->_type1:Ljava/lang/Class;

    iput-object p2, p0, Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$Double;->_serializer1:Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;

    iput-object p3, p0, Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$Double;->_type2:Ljava/lang/Class;

    iput-object p4, p0, Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$Double;->_serializer2:Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;

    return-void
.end method


# virtual methods
.method public newWith(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;)Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap;
    .locals 5

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$TypeAndSerializer;

    const/4 v1, 0x0

    new-instance v2, Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$TypeAndSerializer;

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$Double;->_type1:Ljava/lang/Class;

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$Double;->_serializer1:Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;

    invoke-direct {v2, v3, v4}, Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$TypeAndSerializer;-><init>(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;)V

    aput-object v2, v0, v1

    const/4 v1, 0x1

    new-instance v2, Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$TypeAndSerializer;

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$Double;->_type2:Ljava/lang/Class;

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$Double;->_serializer2:Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;

    invoke-direct {v2, v3, v4}, Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$TypeAndSerializer;-><init>(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;)V

    aput-object v2, v0, v1

    new-instance v1, Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$Multi;

    invoke-direct {v1, v0}, Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$Multi;-><init>([Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$TypeAndSerializer;)V

    return-object v1
.end method

.method public serializerFor(Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$Double;->_type1:Ljava/lang/Class;

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$Double;->_serializer1:Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$Double;->_type2:Ljava/lang/Class;

    if-ne p1, v0, :cond_1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ser/impl/PropertySerializerMap$Double;->_serializer2:Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method
