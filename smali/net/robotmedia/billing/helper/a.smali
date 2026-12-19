.class Lnet/robotmedia/billing/helper/a;
.super Lnet/robotmedia/billing/helper/b;


# instance fields
.field final synthetic a:Lnet/robotmedia/billing/helper/AbstractBillingActivity;


# direct methods
.method constructor <init>(Lnet/robotmedia/billing/helper/AbstractBillingActivity;Landroid/app/Activity;)V
    .locals 0

    iput-object p1, p0, Lnet/robotmedia/billing/helper/a;->a:Lnet/robotmedia/billing/helper/AbstractBillingActivity;

    invoke-direct {p0, p2}, Lnet/robotmedia/billing/helper/b;-><init>(Landroid/app/Activity;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lnet/robotmedia/billing/a/d;)V
    .locals 1

    iget-object v0, p0, Lnet/robotmedia/billing/helper/a;->a:Lnet/robotmedia/billing/helper/AbstractBillingActivity;

    invoke-virtual {v0, p1, p2}, Lnet/robotmedia/billing/helper/AbstractBillingActivity;->onPurchaseStateChanged(Ljava/lang/String;Lnet/robotmedia/billing/a/d;)V

    return-void
.end method

.method public a(Ljava/lang/String;Lnet/robotmedia/billing/k;)V
    .locals 1

    iget-object v0, p0, Lnet/robotmedia/billing/helper/a;->a:Lnet/robotmedia/billing/helper/AbstractBillingActivity;

    invoke-virtual {v0, p1, p2}, Lnet/robotmedia/billing/helper/AbstractBillingActivity;->onRequestPurchaseResponse(Ljava/lang/String;Lnet/robotmedia/billing/k;)V

    return-void
.end method

.method public a(Z)V
    .locals 1

    iget-object v0, p0, Lnet/robotmedia/billing/helper/a;->a:Lnet/robotmedia/billing/helper/AbstractBillingActivity;

    invoke-virtual {v0, p1}, Lnet/robotmedia/billing/helper/AbstractBillingActivity;->onBillingChecked(Z)V

    return-void
.end method

.method public b(Z)V
    .locals 1

    iget-object v0, p0, Lnet/robotmedia/billing/helper/a;->a:Lnet/robotmedia/billing/helper/AbstractBillingActivity;

    invoke-virtual {v0, p1}, Lnet/robotmedia/billing/helper/AbstractBillingActivity;->onSubscriptionChecked(Z)V

    return-void
.end method
