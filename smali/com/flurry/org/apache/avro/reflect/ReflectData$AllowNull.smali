.class public Lcom/flurry/org/apache/avro/reflect/ReflectData$AllowNull;
.super Lcom/flurry/org/apache/avro/reflect/ReflectData;


# static fields
.field private static final INSTANCE:Lcom/flurry/org/apache/avro/reflect/ReflectData$AllowNull;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/flurry/org/apache/avro/reflect/ReflectData$AllowNull;

    invoke-direct {v0}, Lcom/flurry/org/apache/avro/reflect/ReflectData$AllowNull;-><init>()V

    sput-object v0, Lcom/flurry/org/apache/avro/reflect/ReflectData$AllowNull;->INSTANCE:Lcom/flurry/org/apache/avro/reflect/ReflectData$AllowNull;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/reflect/ReflectData;-><init>()V

    return-void
.end method

.method public static get()Lcom/flurry/org/apache/avro/reflect/ReflectData$AllowNull;
    .locals 1

    sget-object v0, Lcom/flurry/org/apache/avro/reflect/ReflectData$AllowNull;->INSTANCE:Lcom/flurry/org/apache/avro/reflect/ReflectData$AllowNull;

    return-object v0
.end method


# virtual methods
.method protected createFieldSchema(Ljava/lang/reflect/Field;Ljava/util/Map;)Lcom/flurry/org/apache/avro/Schema;
    .locals 1

    invoke-super {p0, p1, p2}, Lcom/flurry/org/apache/avro/reflect/ReflectData;->createFieldSchema(Ljava/lang/reflect/Field;Ljava/util/Map;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    invoke-static {v0}, Lcom/flurry/org/apache/avro/reflect/ReflectData$AllowNull;->makeNullable(Lcom/flurry/org/apache/avro/Schema;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    return-object v0
.end method
