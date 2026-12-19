.class public abstract Lnet/robotmedia/billing/d;
.super Ljava/lang/Object;


# instance fields
.field private a:Ljava/lang/String;

.field private b:I

.field private c:Z

.field private d:J


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/robotmedia/billing/d;->a:Ljava/lang/String;

    iput p2, p0, Lnet/robotmedia/billing/d;->b:I

    return-void
.end method


# virtual methods
.method protected a()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public a(Lcom/a/a/a/a;)J
    .locals 5

    const-wide/16 v0, -0x1

    invoke-virtual {p0}, Lnet/robotmedia/billing/d;->f()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {p0, v2}, Lnet/robotmedia/billing/d;->a(Landroid/os/Bundle;)V

    :try_start_0
    invoke-interface {p1, v2}, Lcom/a/a/a/a;->a(Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    invoke-virtual {p0, v2}, Lnet/robotmedia/billing/d;->c(Landroid/os/Bundle;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p0, v2}, Lnet/robotmedia/billing/d;->b(Landroid/os/Bundle;)V

    const-string v3, "REQUEST_ID"

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    :cond_0
    :goto_0
    return-wide v0

    :catch_0
    move-exception v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Known IAB bug. See: http://code.google.com/p/marketbilling/issues/detail?id=25"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method public a(J)V
    .locals 0

    iput-wide p1, p0, Lnet/robotmedia/billing/d;->d:J

    return-void
.end method

.method protected a(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public a(Lnet/robotmedia/billing/k;)V
    .locals 0

    return-void
.end method

.method public b()J
    .locals 2

    iget-wide v0, p0, Lnet/robotmedia/billing/d;->d:J

    return-wide v0
.end method

.method protected b(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public abstract c()Ljava/lang/String;
.end method

.method protected c(Landroid/os/Bundle;)Z
    .locals 4

    const-string v0, "RESPONSE_CODE"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lnet/robotmedia/billing/k;->a(I)Z

    move-result v1

    iput-boolean v1, p0, Lnet/robotmedia/billing/d;->c:Z

    iget-boolean v1, p0, Lnet/robotmedia/billing/d;->c:Z

    if-nez v1, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error with response code "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lnet/robotmedia/billing/k;->b(I)Lnet/robotmedia/billing/k;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-boolean v0, p0, Lnet/robotmedia/billing/d;->c:Z

    return v0
.end method

.method public d()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public e()Z
    .locals 1

    iget-boolean v0, p0, Lnet/robotmedia/billing/d;->c:Z

    return v0
.end method

.method protected f()Landroid/os/Bundle;
    .locals 4

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "BILLING_REQUEST"

    invoke-virtual {p0}, Lnet/robotmedia/billing/d;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "API_VERSION"

    invoke-virtual {p0}, Lnet/robotmedia/billing/d;->a()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "PACKAGE_NAME"

    iget-object v2, p0, Lnet/robotmedia/billing/d;->a:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lnet/robotmedia/billing/d;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "NONCE"

    iget-wide v2, p0, Lnet/robotmedia/billing/d;->d:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    :cond_0
    return-object v0
.end method

.method public g()I
    .locals 1

    iget v0, p0, Lnet/robotmedia/billing/d;->b:I

    return v0
.end method
