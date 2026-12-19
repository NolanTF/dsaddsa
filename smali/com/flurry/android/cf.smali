.class final Lcom/flurry/android/cf;
.super Landroid/widget/RelativeLayout;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final TAG:Ljava/lang/String;

.field private eA:Z

.field private eq:Landroid/webkit/WebView;

.field private er:Landroid/webkit/WebViewClient;

.field private es:Landroid/webkit/WebChromeClient;

.field private et:Z

.field private eu:Landroid/widget/ImageView;

.field private ev:Landroid/widget/ImageView;

.field private ew:Landroid/widget/ImageView;

.field private ex:Lcom/flurry/android/h;

.field private ey:Lcom/flurry/android/ee;

.field private ez:Lcom/flurry/android/aq;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 7

    const/16 v6, 0xb

    const/4 v2, 0x0

    const/4 v5, -0x1

    const/4 v4, 0x1

    const/4 v3, -0x2

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/android/cf;->TAG:Ljava/lang/String;

    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    new-instance v0, Lcom/flurry/android/db;

    invoke-direct {v0, p0}, Lcom/flurry/android/db;-><init>(Lcom/flurry/android/cf;)V

    iput-object v0, p0, Lcom/flurry/android/cf;->er:Landroid/webkit/WebViewClient;

    new-instance v0, Lcom/flurry/android/ab;

    invoke-direct {v0, p0}, Lcom/flurry/android/ab;-><init>(Lcom/flurry/android/cf;)V

    iput-object v0, p0, Lcom/flurry/android/cf;->es:Landroid/webkit/WebChromeClient;

    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    sget v0, Lcom/flurry/android/n;->SDK_INT:I

    const/4 v1, 0x7

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    :cond_0
    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    sget v0, Lcom/flurry/android/n;->SDK_INT:I

    if-lt v0, v6, :cond_1

    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    :cond_1
    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/flurry/android/cf;->er:Landroid/webkit/WebViewClient;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/flurry/android/cf;->es:Landroid/webkit/WebChromeClient;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    invoke-virtual {v0, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/flurry/android/cf;->eu:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/flurry/android/cf;->eu:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setId(I)V

    iget-object v0, p0, Lcom/flurry/android/cf;->eu:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/flurry/android/cf;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x1080038

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/flurry/android/cf;->eu:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/flurry/android/cf;->ev:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/flurry/android/cf;->ev:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setId(I)V

    iget-object v0, p0, Lcom/flurry/android/cf;->ev:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/flurry/android/cf;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x108004c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/flurry/android/cf;->ev:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/flurry/android/cf;->ew:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/flurry/android/cf;->ew:Landroid/widget/ImageView;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setId(I)V

    iget-object v0, p0, Lcom/flurry/android/cf;->ew:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/flurry/android/cf;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x108003d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/flurry/android/cf;->ew:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, v5, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/flurry/android/cf;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    invoke-virtual {p0, v0}, Lcom/flurry/android/cf;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v1, p0, Lcom/flurry/android/cf;->eu:Landroid/widget/ImageView;

    invoke-virtual {p0, v1, v0}, Lcom/flurry/android/cf;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v1, p0, Lcom/flurry/android/cf;->ev:Landroid/widget/ImageView;

    invoke-virtual {p0, v1, v0}, Lcom/flurry/android/cf;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v1, p0, Lcom/flurry/android/cf;->ew:Landroid/widget/ImageView;

    invoke-virtual {p0, v1, v0}, Lcom/flurry/android/cf;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic a(Lcom/flurry/android/cf;)Landroid/webkit/WebView;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    return-object v0
.end method

.method static synthetic a(Lcom/flurry/android/cf;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/flurry/android/cf;->eA:Z

    return p1
.end method

.method static synthetic b(Lcom/flurry/android/cf;)Lcom/flurry/android/h;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/cf;->ex:Lcom/flurry/android/h;

    return-object v0
.end method

.method static synthetic b(Lcom/flurry/android/cf;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/flurry/android/cf;->et:Z

    return p1
.end method

.method static synthetic c(Lcom/flurry/android/cf;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/android/cf;->eA:Z

    return v0
.end method

.method static synthetic d(Lcom/flurry/android/cf;)Lcom/flurry/android/aq;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/cf;->ez:Lcom/flurry/android/aq;

    return-object v0
.end method


# virtual methods
.method public final a(Lcom/flurry/android/aq;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/cf;->ez:Lcom/flurry/android/aq;

    return-void
.end method

.method public final a(Lcom/flurry/android/ee;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/cf;->ey:Lcom/flurry/android/ee;

    return-void
.end method

.method public final a(Lcom/flurry/android/h;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/cf;->ex:Lcom/flurry/android/h;

    return-void
.end method

.method public final canGoBack()Z
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/android/cf;->et:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public final destroy()V
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    invoke-virtual {p0, v0}, Lcom/flurry/android/cf;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    sget v0, Lcom/flurry/android/n;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onPause()V

    :cond_0
    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    :cond_1
    return-void
.end method

.method public final getUrl()Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public final goBack()V
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/android/cf;->et:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/flurry/android/cf;->es:Landroid/webkit/WebChromeClient;

    invoke-virtual {v0}, Landroid/webkit/WebChromeClient;->onHideCustomView()V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    goto :goto_0
.end method

.method public final onClick(Landroid/view/View;)V
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    :cond_0
    :goto_0
    return-void

    :pswitch_0
    iget-object v0, p0, Lcom/flurry/android/cf;->ey:Lcom/flurry/android/ee;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/cf;->ey:Lcom/flurry/android/ee;

    iget-object v0, v0, Lcom/flurry/android/ee;->u:Lcom/flurry/android/FlurryFullscreenTakeoverActivity;

    invoke-virtual {v0}, Lcom/flurry/android/FlurryFullscreenTakeoverActivity;->finish()V

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoForward()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goForward()V

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/flurry/android/cf;->eq:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/flurry/android/cf;->ey:Lcom/flurry/android/ee;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/cf;->ey:Lcom/flurry/android/ee;

    iget-object v0, v0, Lcom/flurry/android/ee;->u:Lcom/flurry/android/FlurryFullscreenTakeoverActivity;

    invoke-virtual {v0}, Lcom/flurry/android/FlurryFullscreenTakeoverActivity;->finish()V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
