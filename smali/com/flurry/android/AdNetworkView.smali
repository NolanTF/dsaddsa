.class public abstract Lcom/flurry/android/AdNetworkView;
.super Lcom/flurry/android/p;


# instance fields
.field private final iB:Lcom/flurry/android/AdCreative;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/flurry/android/AdCreative;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v0}, Lcom/flurry/android/p;-><init>(Landroid/content/Context;Lcom/flurry/android/FlurryAds;Lcom/flurry/android/cw;)V

    iput-object p2, p0, Lcom/flurry/android/AdNetworkView;->iB:Lcom/flurry/android/AdCreative;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/flurry/android/FlurryAds;Lcom/flurry/android/cw;Lcom/flurry/android/AdCreative;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/flurry/android/p;-><init>(Landroid/content/Context;Lcom/flurry/android/FlurryAds;Lcom/flurry/android/cw;)V

    iput-object p4, p0, Lcom/flurry/android/AdNetworkView;->iB:Lcom/flurry/android/AdCreative;

    return-void
.end method


# virtual methods
.method public getAdCreative()Lcom/flurry/android/AdCreative;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdNetworkView;->iB:Lcom/flurry/android/AdCreative;

    return-object v0
.end method

.method public onAdClicked(Ljava/util/Map;)V
    .locals 1

    const-string v0, "clicked"

    invoke-super {p0, v0, p1}, Lcom/flurry/android/p;->onEvent(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onAdClosed(Ljava/util/Map;)V
    .locals 1

    const-string v0, "adClosed"

    invoke-super {p0, v0, p1}, Lcom/flurry/android/p;->onEvent(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onAdFilled(Ljava/util/Map;)V
    .locals 1

    const-string v0, "filled"

    invoke-super {p0, v0, p1}, Lcom/flurry/android/p;->onEvent(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onAdShown(Ljava/util/Map;)V
    .locals 1

    const-string v0, "rendered"

    invoke-super {p0, v0, p1}, Lcom/flurry/android/p;->onEvent(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onAdUnFilled(Ljava/util/Map;)V
    .locals 1

    const-string v0, "unfilled"

    invoke-super {p0, v0, p1}, Lcom/flurry/android/p;->onEvent(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onRenderFailed(Ljava/util/Map;)V
    .locals 1

    const-string v0, "renderFailed"

    invoke-super {p0, v0, p1}, Lcom/flurry/android/p;->onEvent(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public bridge synthetic stop()V
    .locals 0

    invoke-super {p0}, Lcom/flurry/android/p;->stop()V

    return-void
.end method
