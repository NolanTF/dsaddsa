.class public Lcom/chartboost/sdk/impl/bb;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    if-nez p1, :cond_0

    new-instance v0, Lcom/chartboost/sdk/impl/bb$a;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/bb$a;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    return-object p1
.end method
