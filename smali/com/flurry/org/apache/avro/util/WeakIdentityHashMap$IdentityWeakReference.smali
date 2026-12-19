.class Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;
.super Ljava/lang/ref/WeakReference;


# instance fields
.field hash:I

.field final synthetic this$0:Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;


# direct methods
.method constructor <init>(Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;Ljava/lang/Object;)V
    .locals 1

    iput-object p1, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;->this$0:Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;

    invoke-static {p1}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->access$000(Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;)Ljava/lang/ref/ReferenceQueue;

    move-result-object v0

    invoke-direct {p0, p2, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V

    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    iput v0, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;->hash:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    check-cast p1, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eq v1, v2, :cond_0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public hashCode()I
    .locals 1

    iget v0, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;->hash:I

    return v0
.end method
