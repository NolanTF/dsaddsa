.class final Lcom/flurry/android/h;
.super Ljava/lang/Object;


# instance fields
.field final synthetic u:Lcom/flurry/android/FlurryFullscreenTakeoverActivity;


# direct methods
.method synthetic constructor <init>(Lcom/flurry/android/FlurryFullscreenTakeoverActivity;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/flurry/android/h;-><init>(Lcom/flurry/android/FlurryFullscreenTakeoverActivity;B)V

    return-void
.end method

.method private constructor <init>(Lcom/flurry/android/FlurryFullscreenTakeoverActivity;B)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/h;->u:Lcom/flurry/android/FlurryFullscreenTakeoverActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/flurry/android/cf;Ljava/lang/String;Z)Z
    .locals 4

    const/4 v1, 0x1

    const/4 v0, 0x0

    invoke-static {p2}, Lcom/flurry/android/FlurryFullscreenTakeoverActivity;->v(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v0, p0, Lcom/flurry/android/h;->u:Lcom/flurry/android/FlurryFullscreenTakeoverActivity;

    new-instance v2, Landroid/widget/VideoView;

    iget-object v3, p0, Lcom/flurry/android/h;->u:Lcom/flurry/android/FlurryFullscreenTakeoverActivity;

    invoke-direct {v2, v3}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v2}, Lcom/flurry/android/FlurryFullscreenTakeoverActivity;->a(Lcom/flurry/android/FlurryFullscreenTakeoverActivity;Landroid/widget/VideoView;)Landroid/widget/VideoView;

    iget-object v0, p0, Lcom/flurry/android/h;->u:Lcom/flurry/android/FlurryFullscreenTakeoverActivity;

    invoke-static {v0}, Lcom/flurry/android/FlurryFullscreenTakeoverActivity;->a(Lcom/flurry/android/FlurryFullscreenTakeoverActivity;)Landroid/widget/VideoView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setFocusable(Z)V

    iget-object v0, p0, Lcom/flurry/android/h;->u:Lcom/flurry/android/FlurryFullscreenTakeoverActivity;

    invoke-static {v0}, Lcom/flurry/android/FlurryFullscreenTakeoverActivity;->a(Lcom/flurry/android/FlurryFullscreenTakeoverActivity;)Landroid/widget/VideoView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setFocusableInTouchMode(Z)V

    iget-object v0, p0, Lcom/flurry/android/h;->u:Lcom/flurry/android/FlurryFullscreenTakeoverActivity;

    invoke-static {v0, p3}, Lcom/flurry/android/FlurryFullscreenTakeoverActivity;->a(Lcom/flurry/android/FlurryFullscreenTakeoverActivity;Z)Z

    iget-object v0, p0, Lcom/flurry/android/h;->u:Lcom/flurry/android/FlurryFullscreenTakeoverActivity;

    invoke-static {v0, p2}, Lcom/flurry/android/FlurryFullscreenTakeoverActivity;->a(Lcom/flurry/android/FlurryFullscreenTakeoverActivity;Ljava/lang/String;)V

    :cond_0
    :goto_0
    move v0, v1

    :cond_1
    return v0

    :cond_2
    iget-object v2, p0, Lcom/flurry/android/h;->u:Lcom/flurry/android/FlurryFullscreenTakeoverActivity;

    invoke-static {v2, p2}, Lcom/flurry/android/FlurryFullscreenTakeoverActivity;->b(Lcom/flurry/android/FlurryFullscreenTakeoverActivity;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    if-nez p3, :cond_3

    iget-object v0, p0, Lcom/flurry/android/h;->u:Lcom/flurry/android/FlurryFullscreenTakeoverActivity;

    invoke-virtual {p1}, Lcom/flurry/android/cf;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, p2, v2}, Lcom/flurry/android/FlurryFullscreenTakeoverActivity;->a(Lcom/flurry/android/FlurryFullscreenTakeoverActivity;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    :cond_3
    invoke-static {}, Lcom/flurry/android/FlurryAds;->getInstance()Lcom/flurry/android/FlurryAds;

    move-result-object v0

    iget-object v2, p0, Lcom/flurry/android/h;->u:Lcom/flurry/android/FlurryFullscreenTakeoverActivity;

    iget-object v3, p0, Lcom/flurry/android/h;->u:Lcom/flurry/android/FlurryFullscreenTakeoverActivity;

    invoke-static {v3}, Lcom/flurry/android/FlurryFullscreenTakeoverActivity;->b(Lcom/flurry/android/FlurryFullscreenTakeoverActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, p2, v3}, Lcom/flurry/android/FlurryAds;->d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p3, :cond_0

    new-instance v0, Lcom/flurry/android/j;

    invoke-direct {v0, p0, p1}, Lcom/flurry/android/j;-><init>(Lcom/flurry/android/h;Lcom/flurry/android/cf;)V

    invoke-virtual {p1, v0}, Lcom/flurry/android/cf;->post(Ljava/lang/Runnable;)Z

    goto :goto_0
.end method
