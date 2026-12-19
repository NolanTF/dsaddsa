.class public Lnet/robotmedia/billing/i;
.super Lnet/robotmedia/billing/d;


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lnet/robotmedia/billing/d;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lnet/robotmedia/billing/i;->a:Ljava/lang/String;

    iput-object p4, p0, Lnet/robotmedia/billing/i;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected a(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "ITEM_ID"

    iget-object v1, p0, Lnet/robotmedia/billing/i;->a:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lnet/robotmedia/billing/i;->b:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v0, "DEVELOPER_PAYLOAD"

    iget-object v1, p0, Lnet/robotmedia/billing/i;->b:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public a(Lnet/robotmedia/billing/k;)V
    .locals 1

    invoke-super {p0, p1}, Lnet/robotmedia/billing/d;->a(Lnet/robotmedia/billing/k;)V

    iget-object v0, p0, Lnet/robotmedia/billing/i;->a:Ljava/lang/String;

    invoke-static {v0, p1}, Lnet/robotmedia/billing/a;->a(Ljava/lang/String;Lnet/robotmedia/billing/k;)V

    return-void
.end method

.method protected b(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "PURCHASE_INTENT"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/app/PendingIntent;

    iget-object v1, p0, Lnet/robotmedia/billing/i;->a:Ljava/lang/String;

    invoke-static {v1, v0}, Lnet/robotmedia/billing/a;->a(Ljava/lang/String;Landroid/app/PendingIntent;)V

    return-void
.end method

.method public c()Ljava/lang/String;
    .locals 1

    const-string v0, "REQUEST_PURCHASE"

    return-object v0
.end method
