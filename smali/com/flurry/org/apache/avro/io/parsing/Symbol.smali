.class public abstract Lcom/flurry/org/apache/avro/io/parsing/Symbol;
.super Ljava/lang/Object;


# static fields
.field public static final ARRAY_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final ARRAY_START:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final BOOLEAN:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final BYTES:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final DEFAULT_END_ACTION:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final DOUBLE:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final ENUM:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final FIELD_ACTION:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final FIELD_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final FIXED:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final FLOAT:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final INT:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final ITEM_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final LONG:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final MAP_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final MAP_KEY_MARKER:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final MAP_START:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final NULL:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final RECORD_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final RECORD_START:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final STRING:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final UNION:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

.field public static final UNION_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;


# instance fields
.field public final kind:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

.field public final production:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;

    const-string v1, "null"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->NULL:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;

    const-string v1, "boolean"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->BOOLEAN:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;

    const-string v1, "int"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->INT:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;

    const-string v1, "long"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->LONG:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;

    const-string v1, "float"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FLOAT:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;

    const-string v1, "double"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->DOUBLE:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;

    const-string v1, "string"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->STRING:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;

    const-string v1, "bytes"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->BYTES:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;

    const-string v1, "fixed"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FIXED:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;

    const-string v1, "enum"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ENUM:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;

    const-string v1, "union"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->UNION:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;

    const-string v1, "array-start"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ARRAY_START:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;

    const-string v1, "array-end"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ARRAY_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;

    const-string v1, "map-start"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->MAP_START:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;

    const-string v1, "map-end"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->MAP_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;

    const-string v1, "item-end"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->ITEM_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;

    const-string v1, "field-action"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FIELD_ACTION:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ImplicitAction;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v2}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ImplicitAction;-><init>(ZLcom/flurry/org/apache/avro/io/parsing/Symbol$1;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->RECORD_START:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ImplicitAction;

    invoke-direct {v0, v3, v2}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ImplicitAction;-><init>(ZLcom/flurry/org/apache/avro/io/parsing/Symbol$1;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->RECORD_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ImplicitAction;

    invoke-direct {v0, v3, v2}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ImplicitAction;-><init>(ZLcom/flurry/org/apache/avro/io/parsing/Symbol$1;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->UNION_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ImplicitAction;

    invoke-direct {v0, v3, v2}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ImplicitAction;-><init>(ZLcom/flurry/org/apache/avro/io/parsing/Symbol$1;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->FIELD_END:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ImplicitAction;

    invoke-direct {v0, v3, v2}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ImplicitAction;-><init>(ZLcom/flurry/org/apache/avro/io/parsing/Symbol$1;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->DEFAULT_END_ACTION:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;

    const-string v1, "map-key-marker"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Terminal;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->MAP_KEY_MARKER:Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/flurry/org/apache/avro/io/parsing/Symbol;-><init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;[Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;[Lcom/flurry/org/apache/avro/io/parsing/Symbol;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->production:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    iput-object p1, p0, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->kind:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    return-void
.end method

.method static alt([Lcom/flurry/org/apache/avro/io/parsing/Symbol;[Ljava/lang/String;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 2

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Alternative;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Alternative;-><init>([Lcom/flurry/org/apache/avro/io/parsing/Symbol;[Ljava/lang/String;Lcom/flurry/org/apache/avro/io/parsing/Symbol$1;)V

    return-object v0
.end method

.method static error(Ljava/lang/String;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 2

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ErrorAction;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ErrorAction;-><init>(Ljava/lang/String;Lcom/flurry/org/apache/avro/io/parsing/Symbol$1;)V

    return-object v0
.end method

.method static flatten([Lcom/flurry/org/apache/avro/io/parsing/Symbol;I[Lcom/flurry/org/apache/avro/io/parsing/Symbol;ILjava/util/Map;Ljava/util/Map;)V
    .locals 3

    :goto_0
    array-length v0, p0

    if-ge p1, v0, :cond_2

    aget-object v0, p0, p1

    invoke-virtual {v0, p4, p5}, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->flatten(Ljava/util/Map;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    move-result-object v1

    instance-of v0, v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;

    if-eqz v0, :cond_1

    iget-object v2, v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol;->production:[Lcom/flurry/org/apache/avro/io/parsing/Symbol;

    invoke-interface {p5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    array-length v1, v2

    invoke-static {v2, v0, p2, p3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_1
    array-length v0, v2

    add-int/2addr p3, v0

    :goto_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Fixup;

    invoke-direct {v1, p2, p3}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Fixup;-><init>([Lcom/flurry/org/apache/avro/io/parsing/Symbol;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    add-int/lit8 v0, p3, 0x1

    aput-object v1, p2, p3

    move p3, v0

    goto :goto_2

    :cond_2
    return-void
.end method

.method protected static flattenedSize([Lcom/flurry/org/apache/avro/io/parsing/Symbol;I)I
    .locals 2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v0, p0

    if-ge p1, v0, :cond_1

    aget-object v0, p0, p1

    instance-of v0, v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;

    if-eqz v0, :cond_0

    aget-object v0, p0, p1

    check-cast v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;->flattenedSize()I

    move-result v0

    add-int/2addr v0, v1

    :goto_1
    add-int/lit8 p1, p1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v1, 0x1

    goto :goto_1

    :cond_1
    return v1
.end method

.method static varargs repeat(Lcom/flurry/org/apache/avro/io/parsing/Symbol;[Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 2

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Repeater;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Repeater;-><init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol;[Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Symbol$1;)V

    return-object v0
.end method

.method static resolve(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 2

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ResolvingAction;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$ResolvingAction;-><init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Symbol$1;)V

    return-object v0
.end method

.method static varargs root([Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 2

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Root;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Root;-><init>([Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Symbol$1;)V

    return-object v0
.end method

.method static varargs seq([Lcom/flurry/org/apache/avro/io/parsing/Symbol;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 2

    new-instance v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Sequence;-><init>([Lcom/flurry/org/apache/avro/io/parsing/Symbol;Lcom/flurry/org/apache/avro/io/parsing/Symbol$1;)V

    return-object v0
.end method


# virtual methods
.method public flatten(Ljava/util/Map;Ljava/util/Map;)Lcom/flurry/org/apache/avro/io/parsing/Symbol;
    .locals 0

    return-object p0
.end method

.method public flattenedSize()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
