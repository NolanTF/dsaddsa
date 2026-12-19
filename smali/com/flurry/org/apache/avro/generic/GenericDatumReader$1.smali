.class final Lcom/flurry/org/apache/avro/generic/GenericDatumReader$1;
.super Ljava/lang/ThreadLocal;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/ThreadLocal;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic initialValue()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/generic/GenericDatumReader$1;->initialValue()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method protected initialValue()Ljava/util/Map;
    .locals 1

    new-instance v0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;

    invoke-direct {v0}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;-><init>()V

    return-object v0
.end method
