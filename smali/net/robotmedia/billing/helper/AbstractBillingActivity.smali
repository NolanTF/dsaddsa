.class public abstract Lnet/robotmedia/billing/helper/AbstractBillingActivity;
.super Landroid/app/Activity;

# interfaces
.implements Lnet/robotmedia/billing/c;


# instance fields
.field protected mBillingObserver:Lnet/robotmedia/billing/helper/b;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method public checkBillingSupported()Lnet/robotmedia/billing/b;
    .locals 1

    invoke-static {p0}, Lnet/robotmedia/billing/a;->a(Landroid/content/Context;)Lnet/robotmedia/billing/b;

    move-result-object v0

    return-object v0
.end method

.method public checkSubscriptionSupported()Lnet/robotmedia/billing/b;
    .locals 1

    invoke-static {p0}, Lnet/robotmedia/billing/a;->b(Landroid/content/Context;)Lnet/robotmedia/billing/b;

    move-result-object v0

    return-object v0
.end method

.method public doRestoreCheck()V
    .locals 0

    invoke-static {p0}, Lnet/robotmedia/billing/a;->d(Landroid/content/Context;)V

    return-void
.end method

.method public abstract onBillingChecked(Z)V
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    new-instance v0, Lnet/robotmedia/billing/helper/a;

    invoke-direct {v0, p0, p0}, Lnet/robotmedia/billing/helper/a;-><init>(Lnet/robotmedia/billing/helper/AbstractBillingActivity;Landroid/app/Activity;)V

    iput-object v0, p0, Lnet/robotmedia/billing/helper/AbstractBillingActivity;->mBillingObserver:Lnet/robotmedia/billing/helper/b;

    iget-object v0, p0, Lnet/robotmedia/billing/helper/AbstractBillingActivity;->mBillingObserver:Lnet/robotmedia/billing/helper/b;

    invoke-static {v0}, Lnet/robotmedia/billing/a;->a(Lnet/robotmedia/billing/n;)Z

    invoke-static {p0}, Lnet/robotmedia/billing/a;->a(Lnet/robotmedia/billing/c;)V

    invoke-virtual {p0}, Lnet/robotmedia/billing/helper/AbstractBillingActivity;->checkBillingSupported()Lnet/robotmedia/billing/b;

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    iget-object v0, p0, Lnet/robotmedia/billing/helper/AbstractBillingActivity;->mBillingObserver:Lnet/robotmedia/billing/helper/b;

    invoke-static {v0}, Lnet/robotmedia/billing/a;->b(Lnet/robotmedia/billing/n;)Z

    const/4 v0, 0x0

    invoke-static {v0}, Lnet/robotmedia/billing/a;->a(Lnet/robotmedia/billing/c;)V

    return-void
.end method

.method public abstract onPurchaseStateChanged(Ljava/lang/String;Lnet/robotmedia/billing/a/d;)V
.end method

.method public abstract onRequestPurchaseResponse(Ljava/lang/String;Lnet/robotmedia/billing/k;)V
.end method

.method public abstract onSubscriptionChecked(Z)V
.end method

.method public requestPurchase(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lnet/robotmedia/billing/a;->b(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public requestSubscription(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lnet/robotmedia/billing/a;->c(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public restoreTransactions()V
    .locals 0

    invoke-static {p0}, Lnet/robotmedia/billing/a;->d(Landroid/content/Context;)V

    return-void
.end method
