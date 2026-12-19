.class abstract Lcom/flurry/org/codehaus/jackson/node/NodeCursor;
.super Lcom/flurry/org/codehaus/jackson/JsonStreamContext;


# instance fields
.field final _parent:Lcom/flurry/org/codehaus/jackson/node/NodeCursor;


# direct methods
.method public constructor <init>(ILcom/flurry/org/codehaus/jackson/node/NodeCursor;)V
    .locals 1

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/JsonStreamContext;-><init>()V

    iput p1, p0, Lcom/flurry/org/codehaus/jackson/node/NodeCursor;->_type:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/node/NodeCursor;->_index:I

    iput-object p2, p0, Lcom/flurry/org/codehaus/jackson/node/NodeCursor;->_parent:Lcom/flurry/org/codehaus/jackson/node/NodeCursor;

    return-void
.end method


# virtual methods
.method public abstract currentHasChildren()Z
.end method

.method public abstract currentNode()Lcom/flurry/org/codehaus/jackson/JsonNode;
.end method

.method public abstract endToken()Lcom/flurry/org/codehaus/jackson/JsonToken;
.end method

.method public abstract getCurrentName()Ljava/lang/String;
.end method

.method public bridge synthetic getParent()Lcom/flurry/org/codehaus/jackson/JsonStreamContext;
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/node/NodeCursor;->getParent()Lcom/flurry/org/codehaus/jackson/node/NodeCursor;

    move-result-object v0

    return-object v0
.end method

.method public final getParent()Lcom/flurry/org/codehaus/jackson/node/NodeCursor;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/node/NodeCursor;->_parent:Lcom/flurry/org/codehaus/jackson/node/NodeCursor;

    return-object v0
.end method

.method public final iterateChildren()Lcom/flurry/org/codehaus/jackson/node/NodeCursor;
    .locals 4

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/node/NodeCursor;->currentNode()Lcom/flurry/org/codehaus/jackson/JsonNode;

    move-result-object v1

    if-nez v1, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No current node"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/JsonNode;->isArray()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Lcom/flurry/org/codehaus/jackson/node/NodeCursor$Array;

    invoke-direct {v0, v1, p0}, Lcom/flurry/org/codehaus/jackson/node/NodeCursor$Array;-><init>(Lcom/flurry/org/codehaus/jackson/JsonNode;Lcom/flurry/org/codehaus/jackson/node/NodeCursor;)V

    :goto_0
    return-object v0

    :cond_1
    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/JsonNode;->isObject()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Lcom/flurry/org/codehaus/jackson/node/NodeCursor$Object;

    invoke-direct {v0, v1, p0}, Lcom/flurry/org/codehaus/jackson/node/NodeCursor$Object;-><init>(Lcom/flurry/org/codehaus/jackson/JsonNode;Lcom/flurry/org/codehaus/jackson/node/NodeCursor;)V

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Current node of type "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;
.end method

.method public abstract nextValue()Lcom/flurry/org/codehaus/jackson/JsonToken;
.end method
