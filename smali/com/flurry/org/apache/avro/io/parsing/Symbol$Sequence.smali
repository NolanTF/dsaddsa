.class public Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;
.super Lcom/flurry/org/apache/avro/io/parsing/Symbol;

# interfaces
.implements Ljava/lang/Iterable;


# direct methods
.method private constructor <init>([Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V
    .locals 1

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;->SEQUENCE:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    invoke-direct {p0, v0, p1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol;-><init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;[Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    return-void
.end method

.method synthetic constructor <init>([Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Symbol$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;-><init>([Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    return-void
.end method


# virtual methods
.method public flatten(Ljava/util/Map;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;
    .locals 8

    const/4 v1, 0x0

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;

    if-nez v0, :cond_1

    new-instance v6, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;->flattenedSize()I

    move-result v0

    new-array v0, v0, [Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {v6, v0}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;-><init>([Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    invoke-interface {p1, p0, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p2, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;->production:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v2, v6, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;->production:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move v3, v1

    move-object v4, p1

    move-object v5, p2

    invoke-static/range {v0 .. v5}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;->flatten([Lcom/flurry/org/apache/avro/io/parsing/Symbol;I[Lcom/flurry/org/apache/avro/io/parsing/Symbol;ILjava/util/Map;Ljava/util/Map;)V

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Fixup;

    iget-object v3, v6, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;->production:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v4, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Fixup;->symbols:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget v0, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Fixup;->pos:I

    iget-object v5, v6, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;->production:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    array-length v5, v5

    invoke-static {v3, v1, v4, v0, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0

    :cond_0
    invoke-interface {p2, v6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, v6

    :cond_1
    return-object v0
.end method

.method public bridge synthetic flatten(Ljava/util/Map;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 1

    invoke-virtual {p0, p1, p2}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;->flatten(Ljava/util/Map;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;

    move-result-object v0

    return-object v0
.end method

.method public final flattenedSize()I
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;->production:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;->flattenedSize([Lcom/flurry/org/apache/avro/io/parsing/Symbol;I)I

    move-result v0

    return v0
.end method

.method public get(I)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;->production:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence$1;

    invoke-direct {v0, p0}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence$1;-><init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;)V

    return-object v0
.end method

.method public size()I
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;->production:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    array-length v0, v0

    return v0
.end method
