.class public Lnet/robotmedia/billing/a/c;
.super Ljava/lang/Object;


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:Lnet/robotmedia/billing/a/d;

.field public g:J


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lnet/robotmedia/billing/a/d;Ljava/lang/String;JLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/robotmedia/billing/a/c;->c:Ljava/lang/String;

    iput-object p2, p0, Lnet/robotmedia/billing/a/c;->e:Ljava/lang/String;

    iput-object p3, p0, Lnet/robotmedia/billing/a/c;->d:Ljava/lang/String;

    iput-object p4, p0, Lnet/robotmedia/billing/a/c;->f:Lnet/robotmedia/billing/a/d;

    iput-object p5, p0, Lnet/robotmedia/billing/a/c;->b:Ljava/lang/String;

    iput-wide p6, p0, Lnet/robotmedia/billing/a/c;->g:J

    iput-object p8, p0, Lnet/robotmedia/billing/a/c;->a:Ljava/lang/String;

    return-void
.end method

.method public static a(Lorg/json/JSONObject;)Lnet/robotmedia/billing/a/c;
    .locals 4

    const/4 v3, 0x0

    new-instance v0, Lnet/robotmedia/billing/a/c;

    invoke-direct {v0}, Lnet/robotmedia/billing/a/c;-><init>()V

    const-string v1, "purchaseState"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Lnet/robotmedia/billing/a/d;->a(I)Lnet/robotmedia/billing/a/d;

    move-result-object v1

    iput-object v1, v0, Lnet/robotmedia/billing/a/c;->f:Lnet/robotmedia/billing/a/d;

    const-string v1, "productId"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/robotmedia/billing/a/c;->e:Ljava/lang/String;

    const-string v1, "packageName"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/robotmedia/billing/a/c;->d:Ljava/lang/String;

    const-string v1, "purchaseTime"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, v0, Lnet/robotmedia/billing/a/c;->g:J

    const-string v1, "orderId"

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/robotmedia/billing/a/c;->c:Ljava/lang/String;

    const-string v1, "notificationId"

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/robotmedia/billing/a/c;->b:Ljava/lang/String;

    const-string v1, "developerPayload"

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/robotmedia/billing/a/c;->a:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public a()Lnet/robotmedia/billing/a/c;
    .locals 9

    new-instance v0, Lnet/robotmedia/billing/a/c;

    iget-object v1, p0, Lnet/robotmedia/billing/a/c;->c:Ljava/lang/String;

    iget-object v2, p0, Lnet/robotmedia/billing/a/c;->e:Ljava/lang/String;

    iget-object v3, p0, Lnet/robotmedia/billing/a/c;->d:Ljava/lang/String;

    iget-object v4, p0, Lnet/robotmedia/billing/a/c;->f:Lnet/robotmedia/billing/a/d;

    iget-object v5, p0, Lnet/robotmedia/billing/a/c;->b:Ljava/lang/String;

    iget-wide v6, p0, Lnet/robotmedia/billing/a/c;->g:J

    iget-object v8, p0, Lnet/robotmedia/billing/a/c;->a:Ljava/lang/String;

    invoke-direct/range {v0 .. v8}, Lnet/robotmedia/billing/a/c;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lnet/robotmedia/billing/a/d;Ljava/lang/String;JLjava/lang/String;)V

    return-object v0
.end method

.method public synthetic clone()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lnet/robotmedia/billing/a/c;->a()Lnet/robotmedia/billing/a/c;

    move-result-object v0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p0, p1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    if-nez p1, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_3

    move v0, v1

    goto :goto_0

    :cond_3
    check-cast p1, Lnet/robotmedia/billing/a/c;

    iget-object v2, p0, Lnet/robotmedia/billing/a/c;->a:Ljava/lang/String;

    if-nez v2, :cond_4

    iget-object v2, p1, Lnet/robotmedia/billing/a/c;->a:Ljava/lang/String;

    if-eqz v2, :cond_5

    move v0, v1

    goto :goto_0

    :cond_4
    iget-object v2, p0, Lnet/robotmedia/billing/a/c;->a:Ljava/lang/String;

    iget-object v3, p1, Lnet/robotmedia/billing/a/c;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    move v0, v1

    goto :goto_0

    :cond_5
    iget-object v2, p0, Lnet/robotmedia/billing/a/c;->b:Ljava/lang/String;

    if-nez v2, :cond_6

    iget-object v2, p1, Lnet/robotmedia/billing/a/c;->b:Ljava/lang/String;

    if-eqz v2, :cond_7

    move v0, v1

    goto :goto_0

    :cond_6
    iget-object v2, p0, Lnet/robotmedia/billing/a/c;->b:Ljava/lang/String;

    iget-object v3, p1, Lnet/robotmedia/billing/a/c;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    move v0, v1

    goto :goto_0

    :cond_7
    iget-object v2, p0, Lnet/robotmedia/billing/a/c;->c:Ljava/lang/String;

    if-nez v2, :cond_8

    iget-object v2, p1, Lnet/robotmedia/billing/a/c;->c:Ljava/lang/String;

    if-eqz v2, :cond_9

    move v0, v1

    goto :goto_0

    :cond_8
    iget-object v2, p0, Lnet/robotmedia/billing/a/c;->c:Ljava/lang/String;

    iget-object v3, p1, Lnet/robotmedia/billing/a/c;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    move v0, v1

    goto :goto_0

    :cond_9
    iget-object v2, p0, Lnet/robotmedia/billing/a/c;->d:Ljava/lang/String;

    if-nez v2, :cond_a

    iget-object v2, p1, Lnet/robotmedia/billing/a/c;->d:Ljava/lang/String;

    if-eqz v2, :cond_b

    move v0, v1

    goto :goto_0

    :cond_a
    iget-object v2, p0, Lnet/robotmedia/billing/a/c;->d:Ljava/lang/String;

    iget-object v3, p1, Lnet/robotmedia/billing/a/c;->d:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    move v0, v1

    goto :goto_0

    :cond_b
    iget-object v2, p0, Lnet/robotmedia/billing/a/c;->e:Ljava/lang/String;

    if-nez v2, :cond_c

    iget-object v2, p1, Lnet/robotmedia/billing/a/c;->e:Ljava/lang/String;

    if-eqz v2, :cond_d

    move v0, v1

    goto :goto_0

    :cond_c
    iget-object v2, p0, Lnet/robotmedia/billing/a/c;->e:Ljava/lang/String;

    iget-object v3, p1, Lnet/robotmedia/billing/a/c;->e:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d

    move v0, v1

    goto :goto_0

    :cond_d
    iget-object v2, p0, Lnet/robotmedia/billing/a/c;->f:Lnet/robotmedia/billing/a/d;

    iget-object v3, p1, Lnet/robotmedia/billing/a/c;->f:Lnet/robotmedia/billing/a/d;

    if-eq v2, v3, :cond_e

    move v0, v1

    goto/16 :goto_0

    :cond_e
    iget-wide v2, p0, Lnet/robotmedia/billing/a/c;->g:J

    iget-wide v4, p1, Lnet/robotmedia/billing/a/c;->g:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_0

    move v0, v1

    goto/16 :goto_0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/robotmedia/billing/a/c;->c:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
