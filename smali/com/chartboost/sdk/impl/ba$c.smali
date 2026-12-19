.class final Lcom/chartboost/sdk/impl/ba$c;
.super Lcom/chartboost/sdk/impl/ba$h;

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/ba;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/ba;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ba$c;->a:Lcom/chartboost/sdk/impl/ba;

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/ba$h;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/util/Set;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$c;->a:Lcom/chartboost/sdk/impl/ba;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ba;->a(Lcom/chartboost/sdk/impl/ba;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public b()Ljava/util/Set;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$c;->a:Lcom/chartboost/sdk/impl/ba;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ba;->a(Lcom/chartboost/sdk/impl/ba;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public c()Ljava/util/Collection;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$c;->a:Lcom/chartboost/sdk/impl/ba;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ba;->a(Lcom/chartboost/sdk/impl/ba;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method
