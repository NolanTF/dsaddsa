.class abstract Lcom/chartboost/sdk/impl/bf;
.super Lcom/chartboost/sdk/impl/ba;


# direct methods
.method protected constructor <init>(Ljava/util/Map;Lcom/chartboost/sdk/impl/ba$h$a;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/impl/ba;-><init>(Ljava/util/Map;Lcom/chartboost/sdk/impl/ba$h$a;)V

    return-void
.end method

.method public static b()Lcom/chartboost/sdk/impl/bf$a;
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/impl/bf$a;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/bf$a;-><init>()V

    return-object v0
.end method

.method public static c()Lcom/chartboost/sdk/impl/bf;
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/impl/bf;->b()Lcom/chartboost/sdk/impl/bf$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bf$a;->a()Lcom/chartboost/sdk/impl/bf;

    move-result-object v0

    return-object v0
.end method
