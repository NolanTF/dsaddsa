.class public Lnet/robotmedia/billing/f;
.super Lnet/robotmedia/billing/d;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lnet/robotmedia/billing/d;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method protected a()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method protected a(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "ITEM_TYPE"

    const-string v1, "subs"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected b(Landroid/os/Bundle;)V
    .locals 1

    invoke-virtual {p0}, Lnet/robotmedia/billing/f;->e()Z

    move-result v0

    invoke-static {v0}, Lnet/robotmedia/billing/a;->b(Z)V

    return-void
.end method

.method public c()Ljava/lang/String;
    .locals 1

    const-string v0, "CHECK_BILLING_SUPPORTED"

    return-object v0
.end method
