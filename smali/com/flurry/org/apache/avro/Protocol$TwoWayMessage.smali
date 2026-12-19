.class Lcom/flurry/org/apache/avro/Protocol$TwoWayMessage;
.super Lcom/flurry/org/apache/avro/Protocol$Message;


# instance fields
.field private errors:Lcom/flurry/org/apache/avro/Schema;

.field private response:Lcom/flurry/org/apache/avro/Schema;

.field final synthetic this$0:Lcom/flurry/org/apache/avro/Protocol;


# direct methods
.method private constructor <init>(Lcom/flurry/org/apache/avro/Protocol;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;)V
    .locals 7

    iput-object p1, p0, Lcom/flurry/org/apache/avro/Protocol$TwoWayMessage;->this$0:Lcom/flurry/org/apache/avro/Protocol;

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/flurry/org/apache/avro/Protocol$Message;-><init>(Lcom/flurry/org/apache/avro/Protocol;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Protocol$1;)V

    iput-object p6, p0, Lcom/flurry/org/apache/avro/Protocol$TwoWayMessage;->response:Lcom/flurry/org/apache/avro/Schema;

    iput-object p7, p0, Lcom/flurry/org/apache/avro/Protocol$TwoWayMessage;->errors:Lcom/flurry/org/apache/avro/Schema;

    return-void
.end method

.method synthetic constructor <init>(Lcom/flurry/org/apache/avro/Protocol;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Protocol$1;)V
    .locals 0

    invoke-direct/range {p0 .. p7}, Lcom/flurry/org/apache/avro/Protocol$TwoWayMessage;-><init>(Lcom/flurry/org/apache/avro/Protocol;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    invoke-super {p0, p1}, Lcom/flurry/org/apache/avro/Protocol$Message;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    instance-of v1, p1, Lcom/flurry/org/apache/avro/Protocol$TwoWayMessage;

    if-eqz v1, :cond_0

    check-cast p1, Lcom/flurry/org/apache/avro/Protocol$TwoWayMessage;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/Protocol$TwoWayMessage;->response:Lcom/flurry/org/apache/avro/Schema;

    iget-object v2, p1, Lcom/flurry/org/apache/avro/Protocol$TwoWayMessage;->response:Lcom/flurry/org/apache/avro/Schema;

    invoke-virtual {v1, v2}, Lcom/flurry/org/apache/avro/Schema;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/Protocol$TwoWayMessage;->errors:Lcom/flurry/org/apache/avro/Schema;

    iget-object v2, p1, Lcom/flurry/org/apache/avro/Protocol$TwoWayMessage;->errors:Lcom/flurry/org/apache/avro/Schema;

    invoke-virtual {v1, v2}, Lcom/flurry/org/apache/avro/Schema;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public getErrors()Lcom/flurry/org/apache/avro/Schema;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/Protocol$TwoWayMessage;->errors:Lcom/flurry/org/apache/avro/Schema;

    return-object v0
.end method

.method public getResponse()Lcom/flurry/org/apache/avro/Schema;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/Protocol$TwoWayMessage;->response:Lcom/flurry/org/apache/avro/Schema;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    invoke-super {p0}, Lcom/flurry/org/apache/avro/Protocol$Message;->hashCode()I

    move-result v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/Protocol$TwoWayMessage;->response:Lcom/flurry/org/apache/avro/Schema;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/Protocol$TwoWayMessage;->errors:Lcom/flurry/org/apache/avro/Schema;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public isOneWay()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method toJson1(Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V
    .locals 3

    const/4 v2, 0x1

    const-string v0, "response"

    invoke-virtual {p1, v0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeFieldName(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/Protocol$TwoWayMessage;->response:Lcom/flurry/org/apache/avro/Schema;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/Protocol$TwoWayMessage;->this$0:Lcom/flurry/org/apache/avro/Protocol;

    invoke-static {v1}, Lcom/flurry/org/apache/avro/Protocol;->access$100(Lcom/flurry/org/apache/avro/Protocol;)Lcom/flurry/org/apache/avro/Schema$Names;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/flurry/org/apache/avro/Schema;->toJson(Lcom/flurry/org/apache/avro/Schema$Names;Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/Protocol$TwoWayMessage;->errors:Lcom/flurry/org/apache/avro/Schema;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema;->getTypes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-le v1, v2, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {v0, v2, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/flurry/org/apache/avro/Schema;->createUnion(Ljava/util/List;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    const-string v1, "errors"

    invoke-virtual {p1, v1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeFieldName(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/flurry/org/apache/avro/Protocol$TwoWayMessage;->this$0:Lcom/flurry/org/apache/avro/Protocol;

    invoke-static {v1}, Lcom/flurry/org/apache/avro/Protocol;->access$100(Lcom/flurry/org/apache/avro/Protocol;)Lcom/flurry/org/apache/avro/Schema$Names;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/flurry/org/apache/avro/Schema;->toJson(Lcom/flurry/org/apache/avro/Schema$Names;Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V

    :cond_0
    return-void
.end method
