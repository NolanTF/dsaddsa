.class public Lcom/flurry/org/apache/avro/io/JsonDecoder;
.super Lcom/flurry/org/apache/avro/io/ParsingDecoder;

# interfaces
.implements Lcom/flurry/org/apache/avro/io/parsing/Parser$ActionHandler;


# static fields
.field static final CHARSET:Ljava/lang/String; = "ISO-8859-1"

.field private static jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;


# instance fields
.field currentReorderBuffer:Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;

.field private in:Lcom/flurry/org/codehaus/jackson/JsonParser;

.field reorderBuffers:Ljava/util/Stack;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-direct {v0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;-><init>()V

    sput-object v0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    return-void
.end method

.method constructor <init>(Lcom/flurry/org/apache/avro/Schema;Ljava/io/InputStream;)V
    .locals 1

    invoke-static {p1}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->getSymbol(Lcom/flurry/org/apache/avro/Schema;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/flurry/org/apache/avro/io/JsonDecoder;-><init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Ljava/io/InputStream;)V

    return-void
.end method

.method constructor <init>(Lcom/flurry/org/apache/avro/Schema;Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->getSymbol(Lcom/flurry/org/apache/avro/Schema;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/flurry/org/apache/avro/io/JsonDecoder;-><init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Ljava/io/InputStream;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/flurry/org/apache/avro/io/ParsingDecoder;-><init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->reorderBuffers:Ljava/util/Stack;

    invoke-virtual {p0, p2}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->configure(Ljava/io/InputStream;)Lcom/flurry/org/apache/avro/io/JsonDecoder;

    return-void
.end method

.method private constructor <init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/flurry/org/apache/avro/io/ParsingDecoder;-><init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->reorderBuffers:Ljava/util/Stack;

    invoke-virtual {p0, p2}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->configure(Ljava/lang/String;)Lcom/flurry/org/apache/avro/io/JsonDecoder;

    return-void
.end method

.method private advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->processTrailingImplicitActions()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->depth()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v0, p1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    return-void
.end method

.method private checkFixed(I)V
    .locals 4

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FIXED:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->popSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;

    iget v1, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;->size:I

    if-eq p1, v1, :cond_0

    new-instance v1, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Incorrect length for fixed binary: expected "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v0, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;->size:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " but received "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " bytes."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_0
    return-void
.end method

.method private doArrayNext()J
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->END_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ARRAY_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    const-wide/16 v0, 0x1

    goto :goto_0
.end method

.method private doMapNext()J
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->END_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->MAP_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    const-wide/16 v0, 0x1

    goto :goto_0
.end method

.method private doSkipFixed(I)V
    .locals 4

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->readByteArray()[B

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    array-length v1, v0

    if-eq v1, p1, :cond_1

    new-instance v1, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Expected fixed length "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", but got"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v0, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_0
    const-string v0, "fixed"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0

    :cond_1
    return-void
.end method

.method private error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;
    .locals 3

    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Expected "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". Got "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static getSymbol(Lcom/flurry/org/apache/avro/Schema;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 2

    if-nez p0, :cond_0

    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Schema cannot be null!"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/JsonGrammarGenerator;

    invoke-direct {v0}, Lcom/flurry/org/apache/avro/io/parsing/JsonGrammarGenerator;-><init>()V

    invoke-virtual {v0, p0}, Lcom/flurry/org/apache/avro/io/parsing/JsonGrammarGenerator;->generate(Lcom/flurry/org/apache/avro/Schema;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    return-object v0
.end method

.method private static getVaueAsTree(Lcom/flurry/org/codehaus/jackson/JsonParser;)Ljava/util/List;
    .locals 5

    const/4 v0, 0x0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :cond_0
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v2

    sget-object v3, Lcom/flurry/org/apache/avro/io/JsonDecoder$2;->$SwitchMap$org$codehaus$jackson$JsonToken:[I

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/JsonToken;->ordinal()I

    move-result v4

    aget v3, v3, v4

    packed-switch v3, :pswitch_data_0

    :goto_0
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-nez v0, :cond_0

    new-instance v0, Lcom/flurry/org/apache/avro/io/JsonDecoder$JsonElement;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Lcom/flurry/org/apache/avro/io/JsonDecoder$JsonElement;-><init>(Lcom/flurry/org/codehaus/jackson/JsonToken;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v1

    :pswitch_0
    add-int/lit8 v0, v0, 0x1

    new-instance v3, Lcom/flurry/org/apache/avro/io/JsonDecoder$JsonElement;

    invoke-direct {v3, v2}, Lcom/flurry/org/apache/avro/io/JsonDecoder$JsonElement;-><init>(Lcom/flurry/org/codehaus/jackson/JsonToken;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :pswitch_1
    add-int/lit8 v0, v0, -0x1

    new-instance v3, Lcom/flurry/org/apache/avro/io/JsonDecoder$JsonElement;

    invoke-direct {v3, v2}, Lcom/flurry/org/apache/avro/io/JsonDecoder$JsonElement;-><init>(Lcom/flurry/org/codehaus/jackson/JsonToken;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :pswitch_2
    new-instance v3, Lcom/flurry/org/apache/avro/io/JsonDecoder$JsonElement;

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Lcom/flurry/org/apache/avro/io/JsonDecoder$JsonElement;-><init>(Lcom/flurry/org/codehaus/jackson/JsonToken;Ljava/lang/String;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method private makeParser(Ljava/util/List;)Lcom/flurry/org/codehaus/jackson/JsonParser;
    .locals 1

    new-instance v0, Lcom/flurry/org/apache/avro/io/JsonDecoder$1;

    invoke-direct {v0, p0, p1}, Lcom/flurry/org/apache/avro/io/JsonDecoder$1;-><init>(Lcom/flurry/org/apache/avro/io/JsonDecoder;Ljava/util/List;)V

    return-object v0
.end method

.method private readByteArray()[B
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getText()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ISO-8859-1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public arrayNext()J
    .locals 2

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ITEM_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->doArrayNext()J

    move-result-wide v0

    return-wide v0
.end method

.method public configure(Ljava/io/InputStream;)Lcom/flurry/org/apache/avro/io/JsonDecoder;
    .locals 2

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "InputStream to read from cannot be null!"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->reset()V

    sget-object v0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->createJsonParser(Ljava/io/InputStream;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    return-object p0
.end method

.method public configure(Ljava/lang/String;)Lcom/flurry/org/apache/avro/io/JsonDecoder;
    .locals 2

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "String to read from cannot be null!"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->reset()V

    new-instance v0, Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-direct {v0}, Lcom/flurry/org/codehaus/jackson/JsonFactory;-><init>()V

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->createJsonParser(Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    return-object p0
.end method

.method public doAction(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 5

    const/4 v4, 0x0

    instance-of v0, p2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$FieldAdjustAction;

    if-eqz v0, :cond_4

    check-cast p2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$FieldAdjustAction;

    iget-object v1, p2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$FieldAdjustAction;->fname:Ljava/lang/String;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->currentReorderBuffer:Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->currentReorderBuffer:Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;

    iget-object v0, v0, Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;->savedFields:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->currentReorderBuffer:Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;

    iget-object v2, v2, Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;->savedFields:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->currentReorderBuffer:Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    iput-object v2, v1, Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;->origParser:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->makeParser(Ljava/util/List;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    :cond_0
    :goto_0
    return-object v4

    :cond_1
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v2, :cond_0

    :cond_2
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getText()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->currentReorderBuffer:Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;

    if-nez v2, :cond_3

    new-instance v2, Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;

    invoke-direct {v2, v4}, Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;-><init>(Lcom/flurry/org/apache/avro/io/JsonDecoder$1;)V

    iput-object v2, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->currentReorderBuffer:Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;

    :cond_3
    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->currentReorderBuffer:Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;

    iget-object v2, v2, Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;->savedFields:Ljava/util/Map;

    iget-object v3, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-static {v3}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->getVaueAsTree(Lcom/flurry/org/codehaus/jackson/JsonParser;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eq v0, v2, :cond_2

    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Expected field name not found: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p2, Lcom/flurry/org/apache/avro/io/parsing/Symbol$FieldAdjustAction;->fname:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FIELD_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-ne p2, v0, :cond_5

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->currentReorderBuffer:Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->currentReorderBuffer:Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;

    iget-object v0, v0, Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;->origParser:Lcom/flurry/org/codehaus/jackson/JsonParser;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->currentReorderBuffer:Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;

    iget-object v0, v0, Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;->origParser:Lcom/flurry/org/codehaus/jackson/JsonParser;

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->currentReorderBuffer:Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;

    iput-object v4, v0, Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;->origParser:Lcom/flurry/org/codehaus/jackson/JsonParser;

    goto :goto_0

    :cond_5
    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->RECORD_START:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-ne p2, v0, :cond_7

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_6

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->reorderBuffers:Ljava/util/Stack;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->currentReorderBuffer:Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;

    invoke-virtual {v0, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object v4, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->currentReorderBuffer:Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;

    goto/16 :goto_0

    :cond_6
    const-string v0, "record-start"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0

    :cond_7
    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->RECORD_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-eq p2, v0, :cond_8

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->UNION_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-ne p2, v0, :cond_c

    :cond_8
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->END_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_a

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->RECORD_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-ne p2, v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->currentReorderBuffer:Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->currentReorderBuffer:Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;

    iget-object v0, v0, Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;->savedFields:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown fields: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->currentReorderBuffer:Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;

    iget-object v1, v1, Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;->savedFields:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0

    :cond_9
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->reorderBuffers:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->currentReorderBuffer:Lcom/flurry/org/apache/avro/io/JsonDecoder$ReorderBuffer;

    goto/16 :goto_0

    :cond_a
    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->RECORD_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-ne p2, v0, :cond_b

    const-string v0, "record-end"

    :goto_1
    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0

    :cond_b
    const-string v0, "union-end"

    goto :goto_1

    :cond_c
    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown action symbol "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public mapNext()J
    .locals 2

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ITEM_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->doMapNext()J

    move-result-wide v0

    return-wide v0
.end method

.method public readArrayStart()J
    .locals 2

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ARRAY_START:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->doArrayNext()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-string v0, "array-start"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0
.end method

.method public readBoolean()Z
    .locals 2

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->BOOLEAN:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_TRUE:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_FALSE:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_2

    :cond_0
    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_TRUE:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    const-string v0, "boolean"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0
.end method

.method public readBytes(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 2

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->BYTES:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->readByteArray()[B

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, "bytes"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0
.end method

.method public readDouble()D
    .locals 3

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->DOUBLE:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NUMBER_FLOAT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getDoubleValue()D

    move-result-wide v0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    return-wide v0

    :cond_0
    const-string v0, "double"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0
.end method

.method public readEnum()I
    .locals 3

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ENUM:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->popSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$EnumLabelsAction;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v1

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getText()Ljava/lang/String;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$EnumLabelsAction;->findLabel(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    return v0

    :cond_0
    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown symbol in enum "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    const-string v0, "fixed"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0
.end method

.method public readFixed([BII)V
    .locals 4

    invoke-direct {p0, p3}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->checkFixed(I)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_1

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->readByteArray()[B

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    array-length v1, v0

    if-eq v1, p3, :cond_0

    new-instance v1, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Expected fixed length "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", but got"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v0, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_0
    const/4 v1, 0x0

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    :cond_1
    const-string v0, "fixed"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0
.end method

.method public readFloat()F
    .locals 2

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FLOAT:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NUMBER_FLOAT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getFloatValue()F

    move-result v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    return v0

    :cond_0
    const-string v0, "float"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0
.end method

.method public readIndex()I
    .locals 4

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->UNION:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->popSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Alternative;

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v1

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NULL:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v1, v2, :cond_0

    const-string v1, "null"

    :goto_0
    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Alternative;->findLabel(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_2

    new-instance v0, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown union branch "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v1

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v1

    sget-object v2, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getText()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v3, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->UNION_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v2, v3}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->pushSymbol(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    goto :goto_0

    :cond_1
    const-string v0, "start-union"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0

    :cond_2
    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v0, v2}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Alternative;->getSymbol(I)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->pushSymbol(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    return v2
.end method

.method public readInt()I
    .locals 2

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->INT:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NUMBER_INT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getIntValue()I

    move-result v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    return v0

    :cond_0
    const-string v0, "int"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0
.end method

.method public readLong()J
    .locals 3

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->LONG:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NUMBER_INT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getLongValue()J

    move-result-wide v0

    iget-object v2, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    return-wide v0

    :cond_0
    const-string v0, "long"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0
.end method

.method public readMapStart()J
    .locals 2

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->MAP_START:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->doMapNext()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-string v0, "map-start"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0
.end method

.method public readNull()V
    .locals 2

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->NULL:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NULL:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    return-void

    :cond_0
    const-string v0, "null"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0
.end method

.method public readString(Lcom/flurry/org/apache/avro/util/Utf8;)Lcom/flurry/org/apache/avro/util/Utf8;
    .locals 2

    new-instance v0, Lcom/flurry/org/apache/avro/util/Utf8;

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->readString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/util/Utf8;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public readString()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->STRING:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->topSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->MAP_KEY_MARKER:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->MAP_KEY_MARKER:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eq v0, v1, :cond_1

    const-string v0, "map-key"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eq v0, v1, :cond_1

    const-string v0, "string"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0

    :cond_1
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getText()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    return-object v0
.end method

.method public skipArray()J
    .locals 2

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ARRAY_START:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->skipChildren()Lcom/flurry/org/codehaus/jackson/JsonParser;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ARRAY_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    const-string v0, "array-start"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0
.end method

.method public skipBytes()V
    .locals 2

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->BYTES:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    return-void

    :cond_0
    const-string v0, "bytes"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0
.end method

.method protected skipFixed()V
    .locals 1

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FIXED:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->popSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;

    iget v0, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;->size:I

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->doSkipFixed(I)V

    return-void
.end method

.method public skipFixed(I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->checkFixed(I)V

    invoke-direct {p0, p1}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->doSkipFixed(I)V

    return-void
.end method

.method public skipMap()J
    .locals 2

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->MAP_START:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->skipChildren()Lcom/flurry/org/codehaus/jackson/JsonParser;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->MAP_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    const-string v0, "map-start"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0
.end method

.method public skipString()V
    .locals 2

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->STRING:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->topSymbol()Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->MAP_KEY_MARKER:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->parser:Lcom/flurry/org/apache/avro/io/parsing/SkipParser;

    sget-object v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->MAP_KEY_MARKER:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/SkipParser;->advance(Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eq v0, v1, :cond_1

    const-string v0, "map-key"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_STRING:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eq v0, v1, :cond_1

    const-string v0, "string"

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/JsonDecoder;->error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/AvroTypeException;

    move-result-object v0

    throw v0

    :cond_1
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/JsonDecoder;->in:Lcom/flurry/org/codehaus/jackson/JsonParser;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    return-void
.end method
