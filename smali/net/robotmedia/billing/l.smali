.class public Lnet/robotmedia/billing/l;
.super Lnet/robotmedia/billing/d;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lnet/robotmedia/billing/d;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public a(Lnet/robotmedia/billing/k;)V
    .locals 1

    invoke-super {p0, p1}, Lnet/robotmedia/billing/d;->a(Lnet/robotmedia/billing/k;)V

    sget-object v0, Lnet/robotmedia/billing/k;->a:Lnet/robotmedia/billing/k;

    if-ne p1, v0, :cond_0

    invoke-static {}, Lnet/robotmedia/billing/a;->a()V

    :cond_0
    return-void
.end method

.method public c()Ljava/lang/String;
    .locals 1

    const-string v0, "RESTORE_TRANSACTIONS"

    return-object v0
.end method

.method public d()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
