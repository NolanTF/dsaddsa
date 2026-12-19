.class public abstract Lcom/chartboost/sdk/b;
.super Ljava/lang/Object;


# instance fields
.field public a:Lcom/chartboost/sdk/b$a;

.field public b:Lcom/chartboost/sdk/b$c;

.field public c:Lcom/chartboost/sdk/b$a;

.field public d:Lcom/chartboost/sdk/b$a;

.field protected e:I

.field protected f:Lorg/json/JSONObject;

.field protected g:Lcom/chartboost/sdk/impl/a;

.field private h:I

.field private i:I

.field private j:I

.field private k:Lcom/chartboost/sdk/b$b;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/a;)V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/chartboost/sdk/b;->a:Lcom/chartboost/sdk/b$a;

    iput-object v1, p0, Lcom/chartboost/sdk/b;->b:Lcom/chartboost/sdk/b$c;

    iput-object v1, p0, Lcom/chartboost/sdk/b;->c:Lcom/chartboost/sdk/b$a;

    iput-object v1, p0, Lcom/chartboost/sdk/b;->d:Lcom/chartboost/sdk/b$a;

    const/4 v0, 0x0

    iput v0, p0, Lcom/chartboost/sdk/b;->e:I

    iput-object p1, p0, Lcom/chartboost/sdk/b;->g:Lcom/chartboost/sdk/impl/a;

    iput-object v1, p0, Lcom/chartboost/sdk/b;->k:Lcom/chartboost/sdk/b$b;

    return-void
.end method


# virtual methods
.method protected abstract a(Landroid/content/Context;)Lcom/chartboost/sdk/b$b;
.end method

.method protected a(Lcom/chartboost/sdk/Libraries/a$a;)V
    .locals 2

    if-eqz p1, :cond_0

    iget v0, p0, Lcom/chartboost/sdk/b;->h:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/chartboost/sdk/b;->h:I

    :cond_0
    iget v0, p0, Lcom/chartboost/sdk/b;->i:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/chartboost/sdk/b;->i:I

    iget v0, p0, Lcom/chartboost/sdk/b;->i:I

    iget v1, p0, Lcom/chartboost/sdk/b;->e:I

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/chartboost/sdk/b;->a()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    :goto_0
    return-void

    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/b;->d:Lcom/chartboost/sdk/b$a;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/b;->d:Lcom/chartboost/sdk/b$a;

    invoke-interface {v0}, Lcom/chartboost/sdk/b$a;->a()V

    goto :goto_0
.end method

.method protected a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$b;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/chartboost/sdk/b;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$b;Z)V

    return-void
.end method

.method protected a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$b;Z)V
    .locals 2

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "paramNoMemoryCache"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object v1, p0, Lcom/chartboost/sdk/b;->f:Lorg/json/JSONObject;

    invoke-virtual {p0, v1, p1, p2, v0}, Lcom/chartboost/sdk/b;->a(Lorg/json/JSONObject;Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$b;Landroid/os/Bundle;)V

    return-void
.end method

.method public a(Lorg/json/JSONObject;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/chartboost/sdk/b;->i:I

    iput v0, p0, Lcom/chartboost/sdk/b;->j:I

    iput v0, p0, Lcom/chartboost/sdk/b;->h:I

    const-string v0, "assets"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/b;->f:Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/chartboost/sdk/b;->f:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/b;->d:Lcom/chartboost/sdk/b$a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/b;->d:Lcom/chartboost/sdk/b$a;

    invoke-interface {v0}, Lcom/chartboost/sdk/b$a;->a()V

    :cond_0
    return-void
.end method

.method protected a(Lorg/json/JSONObject;Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$b;Landroid/os/Bundle;)V
    .locals 6

    const/4 v4, 0x0

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    iget v1, p0, Lcom/chartboost/sdk/b;->j:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/chartboost/sdk/b;->j:I

    const-string v1, "url"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "checksum"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/chartboost/sdk/Libraries/e;->a()Lcom/chartboost/sdk/Libraries/e;

    move-result-object v0

    move-object v3, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$b;Landroid/widget/ImageView;Landroid/os/Bundle;)V

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0, v4}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/Libraries/a$a;)V

    goto :goto_0
.end method

.method public a()Z
    .locals 2

    iget v0, p0, Lcom/chartboost/sdk/b;->h:I

    iget v1, p0, Lcom/chartboost/sdk/b;->j:I

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/b;->c:Lcom/chartboost/sdk/b$a;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/b;->c:Lcom/chartboost/sdk/b$a;

    invoke-interface {v0}, Lcom/chartboost/sdk/b$a;->a()V

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public b()Z
    .locals 4

    const/4 v3, 0x0

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/chartboost/sdk/b;->g:Lcom/chartboost/sdk/impl/a;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/a;->c:Lcom/chartboost/sdk/impl/a$b;

    sget-object v2, Lcom/chartboost/sdk/impl/a$b;->b:Lcom/chartboost/sdk/impl/a$b;

    if-eq v1, v2, :cond_0

    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    move-result-object v1

    iget-object v2, p0, Lcom/chartboost/sdk/b;->g:Lcom/chartboost/sdk/impl/a;

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Chartboost;->a(Lcom/chartboost/sdk/impl/a;)V

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Chartboost;->b()Landroid/app/Activity;

    move-result-object v1

    if-nez v1, :cond_1

    iput-object v3, p0, Lcom/chartboost/sdk/b;->k:Lcom/chartboost/sdk/b$b;

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/b;->a(Landroid/content/Context;)Lcom/chartboost/sdk/b$b;

    move-result-object v2

    iput-object v2, p0, Lcom/chartboost/sdk/b;->k:Lcom/chartboost/sdk/b$b;

    iget-object v2, p0, Lcom/chartboost/sdk/b;->k:Lcom/chartboost/sdk/b$b;

    invoke-virtual {v2, v1}, Lcom/chartboost/sdk/b$b;->a(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    iput-object v3, p0, Lcom/chartboost/sdk/b;->k:Lcom/chartboost/sdk/b$b;

    goto :goto_0
.end method

.method public c()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0}, Lcom/chartboost/sdk/b;->e()V

    iput-object v0, p0, Lcom/chartboost/sdk/b;->c:Lcom/chartboost/sdk/b$a;

    iput-object v0, p0, Lcom/chartboost/sdk/b;->d:Lcom/chartboost/sdk/b$a;

    iput-object v0, p0, Lcom/chartboost/sdk/b;->b:Lcom/chartboost/sdk/b$c;

    iput-object v0, p0, Lcom/chartboost/sdk/b;->a:Lcom/chartboost/sdk/b$a;

    iput-object v0, p0, Lcom/chartboost/sdk/b;->f:Lorg/json/JSONObject;

    return-void
.end method

.method public d()Lcom/chartboost/sdk/b$b;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/b;->k:Lcom/chartboost/sdk/b$b;

    return-object v0
.end method

.method public e()V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/b;->k:Lcom/chartboost/sdk/b$b;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/b;->k:Lcom/chartboost/sdk/b$b;

    invoke-virtual {v0}, Lcom/chartboost/sdk/b$b;->b()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/b;->k:Lcom/chartboost/sdk/b$b;

    return-void
.end method
