.class final Lcom/chartboost/sdk/impl/ag$2;
.super Ljava/lang/ThreadLocal;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/ThreadLocal;-><init>()V

    return-void
.end method


# virtual methods
.method protected a()Lcom/chartboost/sdk/impl/ah;
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/impl/ak;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/ak;-><init>()V

    return-object v0
.end method

.method protected synthetic initialValue()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ag$2;->a()Lcom/chartboost/sdk/impl/ah;

    move-result-object v0

    return-object v0
.end method
