.class public Lcom/flurry/org/apache/avro/io/parsing/Parser;
.super Ljava/lang/Object;


# instance fields
.field protected pos:I

.field protected stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field protected final symbolHandler:Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;


# direct methods
.method public constructor <init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->symbolHandler:Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 v0, 0x1

    iput v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    return-void
.end method

.method private expandStack()V
    .locals 4

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    array-length v0, v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    array-length v1, v1

    const/16 v2, 0x400

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/2addr v0, v1

    new-array v0, v0, [Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    array-length v2, v2

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    return-void
.end method


# virtual methods
.method public final advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 4

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    aget-object v1, v0, v1

    if-ne v1, p1, :cond_1

    :goto_1
    return-object v1

    :cond_1
    iget-object v0, v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->kind:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    sget-object v2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;->IMPLICIT_ACTION:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    if-ne v0, v2, :cond_2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->symbolHandler:Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;

    invoke-interface {v0, p1, v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;->doAction(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_2
    sget-object v2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;->TERMINAL:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    if-ne v0, v2, :cond_3

    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Attempt to process a "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " when a "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " was expected."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    sget-object v2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;->REPEATER:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    if-ne v0, v2, :cond_4

    move-object v0, v1

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Repeater;

    iget-object v0, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Repeater;->end:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-ne p1, v0, :cond_4

    move-object v1, p1

    goto :goto_1

    :cond_4
    invoke-virtual {p0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pushProduction(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    goto :goto_0
.end method

.method public depth()I
    .locals 1

    iget v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    return v0
.end method

.method public popSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method public final processImplicitActions()V
    .locals 3

    :goto_0
    iget v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    iget-object v1, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->kind:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    sget-object v2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;->IMPLICIT_ACTION:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    if-ne v1, v2, :cond_0

    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->symbolHandler:Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;

    const/4 v2, 0x0

    invoke-interface {v1, v2, v0}, Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;->doAction(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->kind:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    sget-object v2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;->TERMINAL:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    if-eq v1, v2, :cond_1

    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pushProduction(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final processTrailingImplicitActions()V
    .locals 3

    :goto_0
    iget v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    add-int/lit8 v1, v1, -0x1

    aget-object v1, v0, v1

    iget-object v0, v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->kind:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    sget-object v2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;->IMPLICIT_ACTION:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    if-ne v0, v2, :cond_0

    move-object v0, v1

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ImplicitAction;

    iget-boolean v0, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ImplicitAction;->isTrailing:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->symbolHandler:Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;

    const/4 v2, 0x0

    invoke-interface {v0, v2, v1}, Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;->doAction(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final pushProduction(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V
    .locals 5

    iget-object v0, p1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->production:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    :goto_0
    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    array-length v2, v0

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    array-length v2, v2

    if-le v1, v2, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->expandStack()V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget v3, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    array-length v4, v0

    invoke-static {v0, v1, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    array-length v0, v0

    add-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    return-void
.end method

.method public pushSymbol(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V
    .locals 3

    iget v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    array-length v1, v1

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/parsing/Parser;->expandStack()V

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    aput-object p1, v0, v1

    return-void
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    return-void
.end method

.method public topSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->stack:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget v1, p0, Lcom/flurry/org/apache/avro/io/parsing/Parser;->pos:I

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    return-object v0
.end method
