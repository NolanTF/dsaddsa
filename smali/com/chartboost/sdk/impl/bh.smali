.class public abstract Lcom/chartboost/sdk/impl/bh;
.super Ljava/lang/Object;


# instance fields
.field final a:I

.field private b:Ljava/util/Queue;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bh;->b:Ljava/util/Queue;

    iput p1, p0, Lcom/chartboost/sdk/impl/bh;->a:I

    return-void
.end method


# virtual methods
.method protected a(Ljava/lang/Object;)Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected abstract b()Ljava/lang/Object;
.end method

.method public b(Ljava/lang/Object;)V
    .locals 2

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/bh;->a(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh;->b:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->size()I

    move-result v0

    iget v1, p0, Lcom/chartboost/sdk/impl/bh;->a:I

    if-gt v0, v1, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh;->b:Ljava/util/Queue;

    invoke-interface {v0, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public c()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh;->b:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bh;->b()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0
.end method
