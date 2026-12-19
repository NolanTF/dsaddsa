.class public Lnet/robotmedia/billing/e;
.super Lnet/robotmedia/billing/d;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lnet/robotmedia/billing/d;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method protected b(Landroid/os/Bundle;)V
    .locals 1

    invoke-virtual {p0}, Lnet/robotmedia/billing/e;->e()Z

    move-result v0

    invoke-static {v0}, Lnet/robotmedia/billing/a;->a(Z)V

    return-void
.end method

.method public c()Ljava/lang/String;
    .locals 1

    const-string v0, "CHECK_BILLING_SUPPORTED"

    return-object v0
.end method
