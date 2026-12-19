.class public Lcom/customRobTop/BillingRobTopActivity;
.super Lnet/robotmedia/billing/helper/AbstractBillingActivity;


# static fields
.field private static billingSupported_:Z

.field private static me:Lcom/customRobTop/BillingRobTopActivity;

.field public static transactionsRestored_:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x0

    sput-object v0, Lcom/customRobTop/BillingRobTopActivity;->me:Lcom/customRobTop/BillingRobTopActivity;

    sput-boolean v1, Lcom/customRobTop/BillingRobTopActivity;->billingSupported_:Z

    sput-boolean v1, Lcom/customRobTop/BillingRobTopActivity;->transactionsRestored_:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lnet/robotmedia/billing/helper/AbstractBillingActivity;-><init>()V

    return-void
.end method

.method public static isBillingSupported()Z
    .locals 1

    sget-boolean v0, Lcom/customRobTop/BillingRobTopActivity;->billingSupported_:Z

    return v0
.end method

.method public static purchaseItem(Ljava/lang/String;)V
    .locals 3

    const-string v0, "IAP"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "IAP Purchase item: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/customRobTop/BillingRobTopActivity;->me:Lcom/customRobTop/BillingRobTopActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, p0, v1, v2}, Lnet/robotmedia/billing/a;->a(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;)V

    return-void
.end method

.method public static restorePurchases()V
    .locals 1

    sget-object v0, Lcom/customRobTop/BillingRobTopActivity;->me:Lcom/customRobTop/BillingRobTopActivity;

    invoke-virtual {v0}, Lcom/customRobTop/BillingRobTopActivity;->doRestoreCheck()V

    return-void
.end method

.method private updateOwnedItems()V
    .locals 6

    invoke-static {p0}, Lnet/robotmedia/billing/a;->c(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    const-string v0, "IAP"

    const-string v2, "IAP Update owned items"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_3

    return-void

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/robotmedia/billing/a/c;

    const-string v3, "IAP"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "IAP: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v0, Lnet/robotmedia/billing/a/c;->e:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v3, v0, Lnet/robotmedia/billing/a/c;->f:Lnet/robotmedia/billing/a/d;

    sget-object v4, Lnet/robotmedia/billing/a/d;->a:Lnet/robotmedia/billing/a/d;

    if-ne v3, v4, :cond_2

    iget-object v0, v0, Lnet/robotmedia/billing/a/c;->e:Ljava/lang/String;

    invoke-static {v0}, Lcom/customRobTop/JniToCpp;->itemPurchased(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    iget-object v3, v0, Lnet/robotmedia/billing/a/c;->f:Lnet/robotmedia/billing/a/d;

    sget-object v4, Lnet/robotmedia/billing/a/d;->c:Lnet/robotmedia/billing/a/d;

    if-ne v3, v4, :cond_0

    iget-object v0, v0, Lnet/robotmedia/billing/a/c;->e:Ljava/lang/String;

    invoke-static {v0}, Lcom/customRobTop/JniToCpp;->itemRefunded(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/robotmedia/billing/a/c;

    invoke-static {p0, v0}, Lnet/robotmedia/billing/a;->c(Landroid/content/Context;Lnet/robotmedia/billing/a/c;)V

    goto :goto_1
.end method


# virtual methods
.method public getObfuscationSalt()[B
    .locals 1

    const/16 v0, 0x14

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    return-object v0

    :array_0
    .array-data 1
        0x28t
        -0x5ct
        -0x70t
        -0x1ft
        0x34t
        -0x2bt
        0x7at
        -0x78t
        -0x70t
        -0x56t
        -0x57t
        0x4bt
        0x7bt
        0x69t
        0x2t
        0x47t
        0x37t
        0x6ct
        0x32t
        -0x70t
    .end array-data
.end method

.method public getPublicKey()Ljava/lang/String;
    .locals 1

    const-string v0, "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAj5ns81HIg1bXgBl4/ftMRD75LqUaM9TsYUBA3edPPPqNgu1YPDUSjnSQlVndpQRCBWUjQ7teuTjzK+VZTZErLu4uaoaWSplbJ7dAu+TyVJRI81K/RvwM/uFU4chgk628GpnoGqh7eNTG29Ol1FO/Q1KoQA1SXuJbwvdkiSxry4pTPgpdnGaOfs3DyBADe2jLKvRD6zS4o0NaM1w/NLEl5GytayK25oLM6s0gdbpqc8voX8bo8GDHTJwiLlnP6paRe2KkY1tFdifP4bzoEVR7i3v0zxq40Zku5W3tZJepGIg0tJVzvy9eRgxSpGycNdRITRoHLvpvyd1O7PvFajl4fQIDAQAB"

    return-object v0
.end method

.method public onBillingChecked(Z)V
    .locals 2

    if-eqz p1, :cond_0

    const-string v0, "IAP"

    const-string v1, "IAP Billing Supported!"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    sput-boolean p1, Lcom/customRobTop/BillingRobTopActivity;->billingSupported_:Z

    return-void

    :cond_0
    const-string v0, "IAP"

    const-string v1, "IAP Billing NOT Supported!"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Lnet/robotmedia/billing/helper/AbstractBillingActivity;->onCreate(Landroid/os/Bundle;)V

    sput-object p0, Lcom/customRobTop/BillingRobTopActivity;->me:Lcom/customRobTop/BillingRobTopActivity;

    return-void
.end method

.method public onPurchaseStateChanged(Ljava/lang/String;Lnet/robotmedia/billing/a/d;)V
    .locals 3

    const-string v0, "IAP"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "IAP onPurchaseStateChanged() itemId: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/customRobTop/BillingRobTopActivity;->updateOwnedItems()V

    return-void
.end method

.method public onRequestPurchaseResponse(Ljava/lang/String;Lnet/robotmedia/billing/k;)V
    .locals 3

    const-string v0, "IAP"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "IAP onRequestPurchaseResponse(): "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/customRobTop/JniToCpp;->hideLoadingCircle()V

    return-void
.end method

.method public onSubscriptionChecked(Z)V
    .locals 3

    const-string v0, "IAP"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "IAP onSubscriptionChecked(): "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
