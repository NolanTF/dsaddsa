.class Lcom/flurry/org/apache/avro/Schema$RecordSchema;
.super Lcom/flurry/org/apache/avro/Schema$NamedSchema;


# instance fields
.field private fieldMap:Ljava/util/Map;

.field private fields:Ljava/util/List;

.field private final isError:Z


# direct methods
.method public constructor <init>(Lcom/flurry/org/apache/avro/Schema$Name;Ljava/lang/String;Z)V
    .locals 1

    sget-object v0, Lcom/flurry/org/apache/avro/Schema$Type;->RECORD:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-direct {p0, v0, p1, p2}, Lcom/flurry/org/apache/avro/Schema$NamedSchema;-><init>(Lcom/flurry/org/apache/avro/Schema$Type;Lcom/flurry/org/apache/avro/Schema$Name;Ljava/lang/String;)V

    iput-boolean p3, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->isError:Z

    return-void
.end method


# virtual methods
.method computeHash()I
    .locals 4

    invoke-static {}, Lcom/flurry/org/apache/avro/Schema;->access$1000()Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    :try_start_0
    invoke-interface {v0, p0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-super {p0}, Lcom/flurry/org/apache/avro/Schema$NamedSchema;->computeHash()I

    move-result v1

    iget-object v3, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fields:Ljava/util/List;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v3

    add-int/2addr v1, v3

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_1
    move v0, v1

    goto :goto_0

    :catchall_0
    move-exception v1

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_2
    throw v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p1, p0, :cond_0

    move v0, v1

    :goto_0
    return v0

    :cond_0
    instance-of v0, p1, Lcom/flurry/org/apache/avro/Schema$RecordSchema;

    if-nez v0, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    move-object v0, p1

    check-cast v0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->equalCachedHash(Lcom/flurry/org/apache/avro/Schema;)Z

    move-result v3

    if-nez v3, :cond_2

    move v0, v2

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->equalNames(Lcom/flurry/org/apache/avro/Schema$NamedSchema;)Z

    move-result v3

    if-nez v3, :cond_3

    move v0, v2

    goto :goto_0

    :cond_3
    iget-object v3, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->props:Lcom/flurry/org/apache/avro/Schema$Props;

    iget-object v0, v0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->props:Lcom/flurry/org/apache/avro/Schema$Props;

    invoke-virtual {v3, v0}, Lcom/flurry/org/apache/avro/Schema$Props;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    move v0, v2

    goto :goto_0

    :cond_4
    invoke-static {}, Lcom/flurry/org/apache/avro/Schema;->access$800()Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    new-instance v2, Lcom/flurry/org/apache/avro/Schema$SeenPair;

    const/4 v3, 0x0

    invoke-direct {v2, p0, p1, v3}, Lcom/flurry/org/apache/avro/Schema$SeenPair;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lcom/flurry/org/apache/avro/Schema$1;)V

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    move v0, v1

    goto :goto_0

    :cond_5
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    :try_start_0
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fields:Ljava/util/List;

    check-cast p1, Lcom/flurry/org/apache/avro/Schema$RecordSchema;

    iget-object v2, p1, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fields:Ljava/util/List;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v1

    if-eqz v3, :cond_6

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    :cond_6
    move v0, v1

    goto :goto_0

    :catchall_0
    move-exception v1

    if-eqz v3, :cond_7

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    :cond_7
    throw v1
.end method

.method fieldsToJson(Lcom/flurry/org/apache/avro/Schema$Names;Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V
    .locals 4

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeStartArray()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fields:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/Schema$Field;

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeStartObject()V

    const-string v1, "name"

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v1, v3}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeStringField(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "type"

    invoke-virtual {p2, v1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeFieldName(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Lcom/flurry/org/apache/avro/Schema;->toJson(Lcom/flurry/org/apache/avro/Schema$Names;Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->doc()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v1, "doc"

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->doc()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v1, v3}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeStringField(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->defaultValue()Lcom/flurry/org/codehaus/jackson/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v1, "default"

    invoke-virtual {p2, v1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeFieldName(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->defaultValue()Lcom/flurry/org/codehaus/jackson/JsonNode;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeTree(Lcom/flurry/org/codehaus/jackson/JsonNode;)V

    :cond_1
    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->order()Lcom/flurry/org/apache/avro/Schema$Field$Order;

    move-result-object v1

    sget-object v3, Lcom/flurry/org/apache/avro/Schema$Field$Order;->ASCENDING:Lcom/flurry/org/apache/avro/Schema$Field$Order;

    if-eq v1, v3, :cond_2

    const-string v1, "order"

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->order()Lcom/flurry/org/apache/avro/Schema$Field$Order;

    move-result-object v3

    invoke-static {v3}, Lcom/flurry/org/apache/avro/Schema$Field$Order;->access$1200(Lcom/flurry/org/apache/avro/Schema$Field$Order;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v1, v3}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeStringField(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    invoke-static {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->access$1300(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-static {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->access$1300(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "aliases"

    invoke-virtual {p2, v1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeFieldName(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeStartArray()V

    invoke-static {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->access$1300(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p2, v1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeString(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeEndArray()V

    :cond_4
    invoke-static {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->access$1400(Lcom/flurry/org/apache/avro/Schema$Field;)Lcom/flurry/org/apache/avro/Schema$Props;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/flurry/org/apache/avro/Schema$Props;->write(Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeEndObject()V

    goto/16 :goto_0

    :cond_5
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeEndArray()V

    return-void
.end method

.method public getField(Ljava/lang/String;)Lcom/flurry/org/apache/avro/Schema$Field;
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fieldMap:Ljava/util/Map;

    if-nez v0, :cond_0

    new-instance v0, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    const-string v1, "Schema fields not set yet"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fieldMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/Schema$Field;

    return-object v0
.end method

.method public getFields()Ljava/util/List;
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fields:Ljava/util/List;

    if-nez v0, :cond_0

    new-instance v0, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    const-string v1, "Schema fields not set yet"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fields:Ljava/util/List;

    return-object v0
.end method

.method public isError()Z
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->isError:Z

    return v0
.end method

.method public setFields(Ljava/util/List;)V
    .locals 6

    iget-object v0, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fields:Ljava/util/List;

    if-eqz v0, :cond_0

    new-instance v0, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    const-string v1, "Fields are already set"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    const/4 v0, 0x0

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fieldMap:Ljava/util/Map;

    new-instance v3, Lcom/flurry/org/apache/avro/Schema$LockableArrayList;

    invoke-direct {v3}, Lcom/flurry/org/apache/avro/Schema$LockableArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v1, v0

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/Schema$Field;

    invoke-static {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->access$700(Lcom/flurry/org/apache/avro/Schema$Field;)I

    move-result v2

    const/4 v5, -0x1

    if-eq v2, v5, :cond_1

    new-instance v1, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Field already used: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    add-int/lit8 v2, v1, 0x1

    invoke-static {v0, v1}, Lcom/flurry/org/apache/avro/Schema$Field;->access$702(Lcom/flurry/org/apache/avro/Schema$Field;I)I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fieldMap:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->name()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v3, v0}, Lcom/flurry/org/apache/avro/Schema$LockableArrayList;->add(Ljava/lang/Object;)Z

    move v1, v2

    goto :goto_0

    :cond_2
    invoke-virtual {v3}, Lcom/flurry/org/apache/avro/Schema$LockableArrayList;->lock()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fields:Ljava/util/List;

    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->hashCode:I

    return-void
.end method

.method toJson(Lcom/flurry/org/apache/avro/Schema$Names;Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V
    .locals 3

    invoke-virtual {p0, p1, p2}, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->writeNameRef(Lcom/flurry/org/apache/avro/Schema$Names;Lcom/flurry/org/codehaus/jackson/JsonGenerator;)Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-static {p1}, Lcom/flurry/org/apache/avro/Schema$Names;->access$1100(Lcom/flurry/org/apache/avro/Schema$Names;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeStartObject()V

    const-string v2, "type"

    iget-boolean v0, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->isError:Z

    if-eqz v0, :cond_2

    const-string v0, "error"

    :goto_1
    invoke-virtual {p2, v2, v0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeStringField(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->writeName(Lcom/flurry/org/apache/avro/Schema$Names;Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->name:Lcom/flurry/org/apache/avro/Schema$Name;

    invoke-static {v0}, Lcom/flurry/org/apache/avro/Schema$Name;->access$600(Lcom/flurry/org/apache/avro/Schema$Name;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/flurry/org/apache/avro/Schema$Names;->access$1102(Lcom/flurry/org/apache/avro/Schema$Names;Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->getDoc()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v0, "doc"

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->getDoc()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v0, v2}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeStringField(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-string v0, "fields"

    invoke-virtual {p2, v0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeFieldName(Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fieldsToJson(Lcom/flurry/org/apache/avro/Schema$Names;Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->props:Lcom/flurry/org/apache/avro/Schema$Props;

    invoke-virtual {v0, p2}, Lcom/flurry/org/apache/avro/Schema$Props;->write(Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V

    invoke-virtual {p0, p2}, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->aliasesToJson(Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeEndObject()V

    invoke-static {p1, v1}, Lcom/flurry/org/apache/avro/Schema$Names;->access$1102(Lcom/flurry/org/apache/avro/Schema$Names;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    :cond_2
    const-string v0, "record"

    goto :goto_1
.end method
