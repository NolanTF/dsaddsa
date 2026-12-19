.class public Lcom/customRobTop/GameAdManagerCB;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/chartboost/sdk/ChartboostDelegate;


# instance fields
.field public cAct_:Lcom/customRobTop/BaseRobTopActivity;

.field private cb:Lcom/chartboost/sdk/Chartboost;

.field public me_:Lcom/customRobTop/GameAdManagerCB;

.field private tryingToDisplay_:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/customRobTop/GameAdManagerCB;->tryingToDisplay_:Z

    return-void
.end method

.method static synthetic access$0(Lcom/customRobTop/GameAdManagerCB;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/customRobTop/GameAdManagerCB;->tryingToDisplay_:Z

    return-void
.end method

.method static synthetic access$1(Lcom/customRobTop/GameAdManagerCB;)Lcom/chartboost/sdk/Chartboost;
    .locals 1

    iget-object v0, p0, Lcom/customRobTop/GameAdManagerCB;->cb:Lcom/chartboost/sdk/Chartboost;

    return-object v0
.end method


# virtual methods
.method public cacheInterstitial()V
    .locals 1

    invoke-virtual {p0}, Lcom/customRobTop/GameAdManagerCB;->hasCachedInterstitial()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/customRobTop/GameAdManagerCB;->cb:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->cacheInterstitial()V

    goto :goto_0
.end method

.method public cacheInterstitial(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0, p1}, Lcom/customRobTop/GameAdManagerCB;->hasCachedInterstitial(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/customRobTop/GameAdManagerCB;->cb:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/Chartboost;->cacheInterstitial(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public createBanner()V
    .locals 0

    return-void
.end method

.method public didCacheInterstitial(Ljava/lang/String;)V
    .locals 0

    invoke-static {p1}, Lcom/customRobTop/JniToCpp;->didCacheInterstitial(Ljava/lang/String;)V

    return-void
.end method

.method public didCacheMoreApps()V
    .locals 0

    return-void
.end method

.method public didClickInterstitial(Ljava/lang/String;)V
    .locals 0

    invoke-static {}, Lcom/customRobTop/JniToCpp;->didClickInterstitial()V

    return-void
.end method

.method public didClickMoreApps()V
    .locals 0

    return-void
.end method

.method public didCloseInterstitial(Ljava/lang/String;)V
    .locals 0

    invoke-static {}, Lcom/customRobTop/JniToCpp;->didCloseInterstitial()V

    return-void
.end method

.method public didCloseMoreApps()V
    .locals 0

    return-void
.end method

.method public didDismissInterstitial(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/customRobTop/GameAdManagerCB;->cb:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->cacheInterstitial()V

    return-void
.end method

.method public didDismissMoreApps()V
    .locals 0

    return-void
.end method

.method public didFailToLoadInterstitial(Ljava/lang/String;)V
    .locals 1

    iget-boolean v0, p0, Lcom/customRobTop/GameAdManagerCB;->tryingToDisplay_:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/customRobTop/GameAdManagerCB;->tryingToDisplay_:Z

    invoke-static {}, Lcom/customRobTop/JniToCpp;->didDismissInterstitial()V

    :cond_0
    return-void
.end method

.method public didFailToLoadMoreApps()V
    .locals 0

    return-void
.end method

.method public didShowInterstitial(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public didShowMoreApps()V
    .locals 0

    return-void
.end method

.method public disableBanner()V
    .locals 0

    return-void
.end method

.method public enableBanner()V
    .locals 0

    return-void
.end method

.method public hasCachedInterstitial()Z
    .locals 1

    iget-object v0, p0, Lcom/customRobTop/GameAdManagerCB;->cb:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->hasCachedInterstitial()Z

    move-result v0

    return v0
.end method

.method public hasCachedInterstitial(Ljava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/customRobTop/GameAdManagerCB;->cb:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/Chartboost;->hasCachedInterstitial(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public onBackPressed()Z
    .locals 1

    iget-object v0, p0, Lcom/customRobTop/GameAdManagerCB;->cb:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->onBackPressed()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/customRobTop/JniToCpp;->didCloseInterstitial()V

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public onDestroy()V
    .locals 2

    iget-object v0, p0, Lcom/customRobTop/GameAdManagerCB;->cb:Lcom/chartboost/sdk/Chartboost;

    iget-object v1, p0, Lcom/customRobTop/GameAdManagerCB;->cAct_:Lcom/customRobTop/BaseRobTopActivity;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Chartboost;->onDestroy(Landroid/app/Activity;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    iget-object v0, p0, Lcom/customRobTop/GameAdManagerCB;->cb:Lcom/chartboost/sdk/Chartboost;

    iget-object v1, p0, Lcom/customRobTop/GameAdManagerCB;->cAct_:Lcom/customRobTop/BaseRobTopActivity;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Chartboost;->onStart(Landroid/app/Activity;)V

    return-void
.end method

.method public onStop()V
    .locals 2

    iget-object v0, p0, Lcom/customRobTop/GameAdManagerCB;->cb:Lcom/chartboost/sdk/Chartboost;

    iget-object v1, p0, Lcom/customRobTop/GameAdManagerCB;->cAct_:Lcom/customRobTop/BaseRobTopActivity;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Chartboost;->onStop(Landroid/app/Activity;)V

    return-void
.end method

.method public pauseBanner()V
    .locals 0

    return-void
.end method

.method public resumeBanner()V
    .locals 0

    return-void
.end method

.method public setup(Lcom/customRobTop/BaseRobTopActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iput-object p1, p0, Lcom/customRobTop/GameAdManagerCB;->cAct_:Lcom/customRobTop/BaseRobTopActivity;

    iput-object p0, p0, Lcom/customRobTop/GameAdManagerCB;->me_:Lcom/customRobTop/GameAdManagerCB;

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    move-result-object v0

    iput-object v0, p0, Lcom/customRobTop/GameAdManagerCB;->cb:Lcom/chartboost/sdk/Chartboost;

    iget-object v0, p0, Lcom/customRobTop/GameAdManagerCB;->cb:Lcom/chartboost/sdk/Chartboost;

    iget-object v1, p0, Lcom/customRobTop/GameAdManagerCB;->cAct_:Lcom/customRobTop/BaseRobTopActivity;

    invoke-virtual {v0, v1, p3, p4, p0}, Lcom/chartboost/sdk/Chartboost;->onCreate(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/chartboost/sdk/ChartboostDelegate;)V

    iget-object v0, p0, Lcom/customRobTop/GameAdManagerCB;->cb:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->startSession()V

    return-void
.end method

.method public shouldDisplayInterstitial(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    const-string v1, "CB"

    const-string v2, "Should display"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v1, p0, Lcom/customRobTop/GameAdManagerCB;->tryingToDisplay_:Z

    if-eqz v1, :cond_0

    iput-boolean v0, p0, Lcom/customRobTop/GameAdManagerCB;->tryingToDisplay_:Z

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public shouldDisplayLoadingViewForMoreApps()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public shouldDisplayMoreApps()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public shouldRequestInterstitial(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public shouldRequestInterstitialsInFirstSession()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public shouldRequestMoreApps()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public showInterstitial()V
    .locals 2

    iget-object v0, p0, Lcom/customRobTop/GameAdManagerCB;->cAct_:Lcom/customRobTop/BaseRobTopActivity;

    new-instance v1, Lcom/customRobTop/GameAdManagerCB$1;

    invoke-direct {v1, p0}, Lcom/customRobTop/GameAdManagerCB$1;-><init>(Lcom/customRobTop/GameAdManagerCB;)V

    invoke-virtual {v0, v1}, Lcom/customRobTop/BaseRobTopActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public showInterstitial(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/customRobTop/GameAdManagerCB;->cAct_:Lcom/customRobTop/BaseRobTopActivity;

    new-instance v1, Lcom/customRobTop/GameAdManagerCB$2;

    invoke-direct {v1, p0, p1}, Lcom/customRobTop/GameAdManagerCB$2;-><init>(Lcom/customRobTop/GameAdManagerCB;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/customRobTop/BaseRobTopActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
