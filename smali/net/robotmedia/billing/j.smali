.class public Lnet/robotmedia/billing/j;
.super Lnet/robotmedia/billing/i;


# direct methods
.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lnet/robotmedia/billing/i;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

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

    invoke-super {p0, p1}, Lnet/robotmedia/billing/i;->a(Landroid/os/Bundle;)V

    const-string v0, "ITEM_TYPE"

    const-string v1, "subs"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
