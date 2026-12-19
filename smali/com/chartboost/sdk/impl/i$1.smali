.class Lcom/chartboost/sdk/impl/i$1;
.super Landroid/webkit/WebViewClient;


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/i;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/i;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/i$1;->a:Lcom/chartboost/sdk/impl/i;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 2

    if-nez p2, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const-string v0, "chartboost"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "click"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/i$1;->a:Lcom/chartboost/sdk/impl/i;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/i;->a:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/i$1;->a:Lcom/chartboost/sdk/impl/i;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/i;->a:Landroid/view/View$OnClickListener;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/i$1;->a:Lcom/chartboost/sdk/impl/i;

    invoke-interface {v0, v1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method
