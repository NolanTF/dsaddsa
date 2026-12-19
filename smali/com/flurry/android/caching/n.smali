.class final Lcom/flurry/android/caching/n;
.super Ljava/lang/Object;


# instance fields
.field private iA:Ljava/util/LinkedList;


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/flurry/android/caching/n;->iA:Ljava/util/LinkedList;

    return-void
.end method


# virtual methods
.method public final bE()Lcom/flurry/android/caching/ObjectOperationData;
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/caching/n;->iA:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/caching/n;->iA:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/caching/ObjectOperationData;

    :goto_0
    return-object v0

    :cond_0
    const-string v0, "AppCloudOperationsManager"

    const-string v1, "NO SUCH OPERATION"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public final bF()Lcom/flurry/android/caching/ObjectOperationData;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/caching/n;->iA:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/caching/ObjectOperationData;

    return-object v0
.end method

.method public final j(Lcom/flurry/android/caching/ObjectOperationData;)V
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/caching/n;->iA:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void
.end method
