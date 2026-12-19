.class final Lcom/chartboost/sdk/impl/ba$e;
.super Lcom/chartboost/sdk/impl/ba$h;

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/ba;

.field private final transient b:Lcom/chartboost/sdk/impl/ba$d;

.field private final transient c:Lcom/chartboost/sdk/impl/ba$b;

.field private final transient d:Lcom/chartboost/sdk/impl/ba$g;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/ba;)V
    .locals 3

    const/4 v2, 0x0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ba$e;->a:Lcom/chartboost/sdk/impl/ba;

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/ba$h;-><init>()V

    new-instance v0, Lcom/chartboost/sdk/impl/ba$d;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$e;->a:Lcom/chartboost/sdk/impl/ba;

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/impl/ba$d;-><init>(Lcom/chartboost/sdk/impl/ba;Lcom/chartboost/sdk/impl/ba$1;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ba$e;->b:Lcom/chartboost/sdk/impl/ba$d;

    new-instance v0, Lcom/chartboost/sdk/impl/ba$b;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$e;->a:Lcom/chartboost/sdk/impl/ba;

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/impl/ba$b;-><init>(Lcom/chartboost/sdk/impl/ba;Lcom/chartboost/sdk/impl/ba$1;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ba$e;->c:Lcom/chartboost/sdk/impl/ba$b;

    new-instance v0, Lcom/chartboost/sdk/impl/ba$g;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$e;->a:Lcom/chartboost/sdk/impl/ba;

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/impl/ba$g;-><init>(Lcom/chartboost/sdk/impl/ba;Lcom/chartboost/sdk/impl/ba$1;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ba$e;->d:Lcom/chartboost/sdk/impl/ba$g;

    return-void
.end method


# virtual methods
.method public a()Ljava/util/Set;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$e;->b:Lcom/chartboost/sdk/impl/ba$d;

    return-object v0
.end method

.method public b()Ljava/util/Set;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$e;->c:Lcom/chartboost/sdk/impl/ba$b;

    return-object v0
.end method

.method public c()Ljava/util/Collection;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$e;->d:Lcom/chartboost/sdk/impl/ba$g;

    return-object v0
.end method
