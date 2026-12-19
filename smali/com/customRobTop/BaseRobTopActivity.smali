.class public Lcom/customRobTop/BaseRobTopActivity;
.super Lcom/customRobTop/DefaultRobTopActivity;


# static fields
.field public static GAM_:Lcom/customRobTop/GameAdManagerCB; = null

.field public static final TAG:Ljava/lang/String; = "RobTopBase"

.field public static blockBackButton_:Z

.field public static focusState_:Z

.field public static isLoaded_:Z

.field public static isPaused_:Z

.field public static keyboardActive_:Z

.field private static me:Lcom/customRobTop/BaseRobTopActivity;

.field public static receiver_:Landroid/content/BroadcastReceiver;

.field public static shouldResumeSound_:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v2, 0x0

    const/4 v1, 0x1

    const/4 v0, 0x0

    sput-object v2, Lcom/customRobTop/BaseRobTopActivity;->me:Lcom/customRobTop/BaseRobTopActivity;

    sput-boolean v0, Lcom/customRobTop/BaseRobTopActivity;->isLoaded_:Z

    sput-boolean v0, Lcom/customRobTop/BaseRobTopActivity;->keyboardActive_:Z

    sput-boolean v0, Lcom/customRobTop/BaseRobTopActivity;->blockBackButton_:Z

    sput-boolean v1, Lcom/customRobTop/BaseRobTopActivity;->focusState_:Z

    sput-boolean v1, Lcom/customRobTop/BaseRobTopActivity;->shouldResumeSound_:Z

    sput-boolean v0, Lcom/customRobTop/BaseRobTopActivity;->isPaused_:Z

    sput-object v2, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/customRobTop/DefaultRobTopActivity;-><init>()V

    return-void
.end method

.method static synthetic access$0()Lcom/customRobTop/BaseRobTopActivity;
    .locals 1

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->me:Lcom/customRobTop/BaseRobTopActivity;

    return-object v0
.end method

.method public static admobKey()Ljava/lang/String;
    .locals 2

    const-string v0, "RobTopBase"

    const-string v1, "Getting admobKey"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, ""

    return-object v0
.end method

.method public static cacheInterstitial()V
    .locals 1

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    invoke-virtual {v0}, Lcom/customRobTop/GameAdManagerCB;->cacheInterstitial()V

    :cond_0
    return-void
.end method

.method public static cacheInterstitial(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    invoke-virtual {v0, p0}, Lcom/customRobTop/GameAdManagerCB;->cacheInterstitial(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static cbAppID()Ljava/lang/String;
    .locals 2

    const-string v0, "RobTopBase"

    const-string v1, "Getting cbAppID"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, ""

    return-object v0
.end method

.method public static cbAppSignature()Ljava/lang/String;
    .locals 2

    const-string v0, "RobTopBase"

    const-string v1, "Getting cbAppSignature"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, ""

    return-object v0
.end method

.method public static disableBanner()V
    .locals 1

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    invoke-virtual {v0}, Lcom/customRobTop/GameAdManagerCB;->disableBanner()V

    :cond_0
    return-void
.end method

.method public static doesFileExist(Ljava/lang/String;)Z
    .locals 1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    return v0
.end method

.method public static downloadImage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/customRobTop/BaseRobTopActivity$6;

    invoke-direct {v1, p2, p1, p0}, Lcom/customRobTop/BaseRobTopActivity$6;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static enableBanner()V
    .locals 1

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    invoke-virtual {v0}, Lcom/customRobTop/GameAdManagerCB;->enableBanner()V

    :cond_0
    return-void
.end method

.method public static getUserID()Ljava/lang/String;
    .locals 8

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->me:Lcom/customRobTop/BaseRobTopActivity;

    invoke-virtual {v0}, Lcom/customRobTop/BaseRobTopActivity;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimSerialNumber()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/customRobTop/BaseRobTopActivity;->me:Lcom/customRobTop/BaseRobTopActivity;

    invoke-virtual {v3}, Lcom/customRobTop/BaseRobTopActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "android_id"

    invoke-static {v3, v4}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/util/UUID;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    int-to-long v4, v2

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    int-to-long v1, v1

    const/16 v6, 0x20

    shl-long/2addr v1, v6

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    int-to-long v6, v0

    or-long v0, v1, v6

    invoke-direct {v3, v4, v5, v0, v1}, Ljava/util/UUID;-><init>(JJ)V

    invoke-virtual {v3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static hasCachedInterstitial()Z
    .locals 1

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    invoke-virtual {v0}, Lcom/customRobTop/GameAdManagerCB;->hasCachedInterstitial()Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static hasCachedInterstitial(Ljava/lang/String;)Z
    .locals 1

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    invoke-virtual {v0, p0}, Lcom/customRobTop/GameAdManagerCB;->hasCachedInterstitial(Ljava/lang/String;)Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static isNetworkAvailable()Z
    .locals 10

    const/4 v1, 0x1

    const/4 v3, 0x0

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->me:Lcom/customRobTop/BaseRobTopActivity;

    const-string v2, "connectivity"

    invoke-virtual {v0, v2}, Lcom/customRobTop/BaseRobTopActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getAllNetworkInfo()[Landroid/net/NetworkInfo;

    move-result-object v5

    array-length v6, v5

    move v4, v3

    move v2, v3

    move v0, v3

    :goto_0
    if-lt v4, v6, :cond_1

    if-nez v0, :cond_0

    if-nez v2, :cond_0

    move v1, v3

    :cond_0
    return v1

    :cond_1
    aget-object v7, v5, v4

    invoke-virtual {v7}, Landroid/net/NetworkInfo;->getTypeName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "WIFI"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {v7}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v8

    if-eqz v8, :cond_2

    move v0, v1

    :cond_2
    invoke-virtual {v7}, Landroid/net/NetworkInfo;->getTypeName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "MOBILE"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual {v7}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v7

    if-eqz v7, :cond_3

    move v2, v1

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0
.end method

.method public static loadingFinished()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/customRobTop/BaseRobTopActivity;->isLoaded_:Z

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->me:Lcom/customRobTop/BaseRobTopActivity;

    invoke-virtual {v0}, Lcom/customRobTop/BaseRobTopActivity;->doRestoreCheck()V

    return-void
.end method

.method public static logEvent(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;)V

    return-void
.end method

.method public static onNativePause()V
    .locals 2

    const-string v0, "RobTopBase"

    const-string v1, "ON NATIVE PAUSE"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    invoke-virtual {v0}, Lcom/customRobTop/GameAdManagerCB;->pauseBanner()V

    :cond_0
    return-void
.end method

.method public static onNativeResume()V
    .locals 2

    const-string v0, "RobTopBase"

    const-string v1, "ON NATIVE RESUME"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    invoke-virtual {v0}, Lcom/customRobTop/GameAdManagerCB;->resumeBanner()V

    :cond_0
    return-void
.end method

.method public static onToggleKeyboard()V
    .locals 2

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->me:Lcom/customRobTop/BaseRobTopActivity;

    new-instance v1, Lcom/customRobTop/BaseRobTopActivity$1;

    invoke-direct {v1}, Lcom/customRobTop/BaseRobTopActivity$1;-><init>()V

    invoke-virtual {v0, v1}, Lcom/customRobTop/BaseRobTopActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static openAppPage()V
    .locals 2

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->me:Lcom/customRobTop/BaseRobTopActivity;

    new-instance v1, Lcom/customRobTop/BaseRobTopActivity$2;

    invoke-direct {v1}, Lcom/customRobTop/BaseRobTopActivity$2;-><init>()V

    invoke-virtual {v0, v1}, Lcom/customRobTop/BaseRobTopActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static openURL(Ljava/lang/String;)V
    .locals 2

    const-string v0, "MAIN"

    const-string v1, "Open URL"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->me:Lcom/customRobTop/BaseRobTopActivity;

    new-instance v1, Lcom/customRobTop/BaseRobTopActivity$4;

    invoke-direct {v1, p0}, Lcom/customRobTop/BaseRobTopActivity$4;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/customRobTop/BaseRobTopActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static pauseAds()V
    .locals 1

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    invoke-virtual {v0}, Lcom/customRobTop/GameAdManagerCB;->pauseBanner()V

    :cond_0
    return-void
.end method

.method public static resumeAds()V
    .locals 1

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    invoke-virtual {v0}, Lcom/customRobTop/GameAdManagerCB;->resumeBanner()V

    :cond_0
    return-void
.end method

.method public static sendMail(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->me:Lcom/customRobTop/BaseRobTopActivity;

    new-instance v1, Lcom/customRobTop/BaseRobTopActivity$5;

    invoke-direct {v1, p2, p0, p1}, Lcom/customRobTop/BaseRobTopActivity$5;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/customRobTop/BaseRobTopActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static setBlockBackButton(Z)V
    .locals 0

    sput-boolean p0, Lcom/customRobTop/BaseRobTopActivity;->blockBackButton_:Z

    return-void
.end method

.method public static setKeyboardState(Z)V
    .locals 0

    sput-boolean p0, Lcom/customRobTop/BaseRobTopActivity;->keyboardActive_:Z

    return-void
.end method

.method public static shouldResumeSound()Z
    .locals 1

    sget-boolean v0, Lcom/customRobTop/BaseRobTopActivity;->shouldResumeSound_:Z

    return v0
.end method

.method public static showInterstitial()V
    .locals 1

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    invoke-virtual {v0}, Lcom/customRobTop/GameAdManagerCB;->showInterstitial()V

    :cond_0
    return-void
.end method

.method public static showInterstitial(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    invoke-virtual {v0, p0}, Lcom/customRobTop/GameAdManagerCB;->showInterstitial(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static tryShowRateDialog(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->me:Lcom/customRobTop/BaseRobTopActivity;

    new-instance v1, Lcom/customRobTop/BaseRobTopActivity$3;

    invoke-direct {v1, p0}, Lcom/customRobTop/BaseRobTopActivity$3;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/customRobTop/BaseRobTopActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 1

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    invoke-virtual {v0}, Lcom/customRobTop/GameAdManagerCB;->onBackPressed()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-super {p0}, Lcom/customRobTop/DefaultRobTopActivity;->onBackPressed()V

    goto :goto_0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/customRobTop/DefaultRobTopActivity;->onCreate(Landroid/os/Bundle;)V

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->me:Lcom/customRobTop/BaseRobTopActivity;

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/customRobTop/AppRater;->app_launched(Landroid/content/Context;)V

    :cond_0
    sput-object p0, Lcom/customRobTop/BaseRobTopActivity;->me:Lcom/customRobTop/BaseRobTopActivity;

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    invoke-super {p0}, Lcom/customRobTop/DefaultRobTopActivity;->onDestroy()V

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    invoke-virtual {v0}, Lcom/customRobTop/GameAdManagerCB;->onDestroy()V

    :cond_0
    return-void
.end method

.method protected onPause()V
    .locals 1

    invoke-super {p0}, Lcom/customRobTop/DefaultRobTopActivity;->onPause()V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/customRobTop/BaseRobTopActivity;->isPaused_:Z

    return-void
.end method

.method protected onResume()V
    .locals 1

    invoke-super {p0}, Lcom/customRobTop/DefaultRobTopActivity;->onResume()V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/customRobTop/BaseRobTopActivity;->isPaused_:Z

    return-void
.end method

.method public onStart()V
    .locals 1

    invoke-super {p0}, Lcom/customRobTop/DefaultRobTopActivity;->onStart()V

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    invoke-virtual {v0}, Lcom/customRobTop/GameAdManagerCB;->createBanner()V

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    invoke-virtual {v0}, Lcom/customRobTop/GameAdManagerCB;->onStart()V

    :cond_0
    return-void
.end method

.method protected onStop()V
    .locals 1

    invoke-super {p0}, Lcom/customRobTop/DefaultRobTopActivity;->onStop()V

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->GAM_:Lcom/customRobTop/GameAdManagerCB;

    invoke-virtual {v0}, Lcom/customRobTop/GameAdManagerCB;->onStop()V

    :cond_0
    return-void
.end method

.method registerReceiver()V
    .locals 2

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->receiver_:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/customRobTop/BaseRobTopActivity;->me:Lcom/customRobTop/BaseRobTopActivity;

    sget-object v1, Lcom/customRobTop/BaseRobTopActivity;->receiver_:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Lcom/customRobTop/BaseRobTopActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    sput-object v0, Lcom/customRobTop/BaseRobTopActivity;->receiver_:Landroid/content/BroadcastReceiver;

    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    new-instance v1, Lcom/customRobTop/BaseRobTopActivity$receiverScreen;

    invoke-direct {v1, p0}, Lcom/customRobTop/BaseRobTopActivity$receiverScreen;-><init>(Lcom/customRobTop/BaseRobTopActivity;)V

    sput-object v1, Lcom/customRobTop/BaseRobTopActivity;->receiver_:Landroid/content/BroadcastReceiver;

    sget-object v1, Lcom/customRobTop/BaseRobTopActivity;->receiver_:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/customRobTop/BaseRobTopActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
