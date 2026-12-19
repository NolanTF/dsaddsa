.class public final Lcom/flurry/org/apache/avro/file/DataFileStream$Header;
.super Ljava/lang/Object;


# instance fields
.field meta:Ljava/util/Map;

.field private transient metaKeyList:Ljava/util/List;

.field schema:Lcom/flurry/org/apache/avro/Schema;

.field sync:[B


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->meta:Ljava/util/Map;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->metaKeyList:Ljava/util/List;

    const/16 v0, 0x10

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->sync:[B

    return-void
.end method

.method synthetic constructor <init>(Lcom/flurry/org/apache/avro/file/DataFileStream$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lcom/flurry/org/apache/avro/file/DataFileStream$Header;)Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->metaKeyList:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$102(Lcom/flurry/org/apache/avro/file/DataFileStream$Header;Ljava/util/List;)Ljava/util/List;
    .locals 0

    iput-object p1, p0, Lcom/flurry/org/apache/avro/file/DataFileStream$Header;->metaKeyList:Ljava/util/List;

    return-object p1
.end method
