.class public Lcom/flurry/org/codehaus/jackson/map/ser/std/EnumSerializer;
.super Lcom/flurry/org/codehaus/jackson/map/ser/std/ScalarSerializerBase;


# annotations
.annotation runtime Lcom/flurry/org/codehaus/jackson/map/annotate/JacksonStdImpl;
.end annotation


# instance fields
.field protected final _values:Lcom/flurry/org/codehaus/jackson/map/util/EnumValues;


# direct methods
.method public constructor <init>(Lcom/flurry/org/codehaus/jackson/map/util/EnumValues;)V
    .locals 2

    const-class v0, Ljava/lang/Enum;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/flurry/org/codehaus/jackson/map/ser/std/ScalarSerializerBase;-><init>(Ljava/lang/Class;Z)V

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/EnumSerializer;->_values:Lcom/flurry/org/codehaus/jackson/map/util/EnumValues;

    return-void
.end method

.method public static construct(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;)Lcom/flurry/org/codehaus/jackson/map/ser/std/EnumSerializer;
    .locals 2

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->getAnnotationIntrospector()Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->WRITE_ENUMS_USING_TO_STRING:Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-virtual {p1, v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->isEnabled(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/util/EnumValues;->constructFromToString(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;)Lcom/flurry/org/codehaus/jackson/map/util/EnumValues;

    move-result-object v0

    :goto_0
    new-instance v1, Lcom/flurry/org/codehaus/jackson/map/ser/std/EnumSerializer;

    invoke-direct {v1, v0}, Lcom/flurry/org/codehaus/jackson/map/ser/std/EnumSerializer;-><init>(Lcom/flurry/org/codehaus/jackson/map/util/EnumValues;)V

    return-object v1

    :cond_0
    invoke-static {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/util/EnumValues;->constructFromName(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;)Lcom/flurry/org/codehaus/jackson/map/util/EnumValues;

    move-result-object v0

    goto :goto_0
.end method


# virtual methods
.method public getEnumValues()Lcom/flurry/org/codehaus/jackson/map/util/EnumValues;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/EnumSerializer;->_values:Lcom/flurry/org/codehaus/jackson/map/util/EnumValues;

    return-object v0
.end method

.method public getSchema(Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;Ljava/lang/reflect/Type;)Lcom/flurry/org/codehaus/jackson/JsonNode;
    .locals 4

    const/4 v1, 0x1

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->WRITE_ENUMS_USING_INDEX:Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-virtual {p1, v0}, Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;->isEnabled(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "integer"

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/codehaus/jackson/map/ser/std/EnumSerializer;->createSchemaNode(Ljava/lang/String;Z)Lcom/flurry/org/codehaus/jackson/node/ObjectNode;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const-string v0, "string"

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/codehaus/jackson/map/ser/std/EnumSerializer;->createSchemaNode(Ljava/lang/String;Z)Lcom/flurry/org/codehaus/jackson/node/ObjectNode;

    move-result-object v1

    if-eqz p2, :cond_1

    invoke-virtual {p1, p2}, Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;->constructType(Ljava/lang/reflect/Type;)Lcom/flurry/org/codehaus/jackson/type/JavaType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->isEnumType()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "enum"

    invoke-virtual {v1, v0}, Lcom/flurry/org/codehaus/jackson/node/ObjectNode;->putArray(Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/node/ArrayNode;

    move-result-object v2

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/EnumSerializer;->_values:Lcom/flurry/org/codehaus/jackson/map/util/EnumValues;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/map/util/EnumValues;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/codehaus/jackson/io/SerializedString;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/io/SerializedString;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/flurry/org/codehaus/jackson/node/ArrayNode;->add(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    move-object v0, v1

    goto :goto_0
.end method

.method public final serialize(Ljava/lang/Enum;Lcom/flurry/org/codehaus/jackson/JsonGenerator;Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;)V
    .locals 1

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->WRITE_ENUMS_USING_INDEX:Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-virtual {p3, v0}, Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;->isEnabled(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeNumber(I)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/EnumSerializer;->_values:Lcom/flurry/org/codehaus/jackson/map/util/EnumValues;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/map/util/EnumValues;->serializedValueFor(Ljava/lang/Enum;)Lcom/flurry/org/codehaus/jackson/io/SerializedString;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeString(Lcom/flurry/org/codehaus/jackson/SerializableString;)V

    goto :goto_0
.end method

.method public bridge synthetic serialize(Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/JsonGenerator;Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;)V
    .locals 0

    check-cast p1, Ljava/lang/Enum;

    invoke-virtual {p0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/map/ser/std/EnumSerializer;->serialize(Ljava/lang/Enum;Lcom/flurry/org/codehaus/jackson/JsonGenerator;Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;)V

    return-void
.end method
