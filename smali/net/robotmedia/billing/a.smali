.class public Lnet/robotmedia/billing/a;
.super Ljava/lang/Object;


# static fields
.field private static a:Lnet/robotmedia/billing/b;

.field private static b:Lnet/robotmedia/billing/b;

.field private static c:Ljava/util/Set;

.field private static d:Lnet/robotmedia/billing/c;

.field private static e:Z

.field private static f:Lnet/robotmedia/billing/b/b;

.field private static g:Ljava/util/HashMap;

.field private static h:Ljava/util/Set;

.field private static i:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v1, 0x0

    sget-object v0, Lnet/robotmedia/billing/b;->a:Lnet/robotmedia/billing/b;

    sput-object v0, Lnet/robotmedia/billing/a;->a:Lnet/robotmedia/billing/b;

    sget-object v0, Lnet/robotmedia/billing/b;->a:Lnet/robotmedia/billing/b;

    sput-object v0, Lnet/robotmedia/billing/a;->b:Lnet/robotmedia/billing/b;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lnet/robotmedia/billing/a;->c:Ljava/util/Set;

    sput-object v1, Lnet/robotmedia/billing/a;->d:Lnet/robotmedia/billing/c;

    const/4 v0, 0x0

    sput-boolean v0, Lnet/robotmedia/billing/a;->e:Z

    sput-object v1, Lnet/robotmedia/billing/a;->f:Lnet/robotmedia/billing/b/b;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lnet/robotmedia/billing/a;->g:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lnet/robotmedia/billing/a;->h:Ljava/util/Set;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lnet/robotmedia/billing/a;->i:Ljava/util/HashMap;

    return-void
.end method

.method private static a(Lorg/json/JSONObject;)Ljava/util/List;
    .locals 5

    const/4 v1, 0x0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const-string v0, "orders"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v0

    :goto_0
    if-lt v1, v0, :cond_0

    return-object v2

    :cond_0
    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {v4}, Lnet/robotmedia/billing/a/c;->a(Lorg/json/JSONObject;)Lnet/robotmedia/billing/a/c;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_0
.end method

.method public static a(Landroid/content/Context;)Lnet/robotmedia/billing/b;
    .locals 2

    sget-object v0, Lnet/robotmedia/billing/a;->a:Lnet/robotmedia/billing/b;

    sget-object v1, Lnet/robotmedia/billing/b;->a:Lnet/robotmedia/billing/b;

    if-ne v0, v1, :cond_0

    invoke-static {p0}, Lnet/robotmedia/billing/BillingService;->a(Landroid/content/Context;)V

    :goto_0
    sget-object v0, Lnet/robotmedia/billing/a;->a:Lnet/robotmedia/billing/b;

    return-object v0

    :cond_0
    sget-object v0, Lnet/robotmedia/billing/a;->a:Lnet/robotmedia/billing/b;

    sget-object v1, Lnet/robotmedia/billing/b;->b:Lnet/robotmedia/billing/b;

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    :goto_1
    invoke-static {v0}, Lnet/robotmedia/billing/a;->a(Z)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method protected static a()V
    .locals 2

    sget-object v0, Lnet/robotmedia/billing/a;->h:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/robotmedia/billing/n;

    invoke-interface {v0}, Lnet/robotmedia/billing/n;->a()V

    goto :goto_0
.end method

.method protected static a(JLnet/robotmedia/billing/d;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Request "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " of type "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Lnet/robotmedia/billing/d;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " sent"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/robotmedia/billing/a;->a(Ljava/lang/String;)V

    invoke-virtual {p2}, Lnet/robotmedia/billing/d;->e()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lnet/robotmedia/billing/a;->i:Ljava/util/HashMap;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p2}, Lnet/robotmedia/billing/d;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lnet/robotmedia/billing/d;->b()J

    move-result-wide v0

    invoke-static {v0, v1}, Lnet/robotmedia/billing/c/g;->b(J)V

    goto :goto_0
.end method

.method public static a(Landroid/app/Activity;Landroid/app/PendingIntent;Landroid/content/Intent;)V
    .locals 3

    invoke-static {}, Lnet/robotmedia/billing/c/e;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object v0

    invoke-static {p0, v0, p2}, Lnet/robotmedia/billing/c/e;->a(Landroid/app/Activity;Landroid/content/IntentSender;Landroid/content/Intent;)V

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1, p0, v0, p2}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;)V
    :try_end_0
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "Billing"

    const-string v2, "Error starting purchase intent"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method protected static a(Landroid/content/Context;JI)V
    .locals 4

    invoke-static {p3}, Lnet/robotmedia/billing/k;->b(I)Lnet/robotmedia/billing/k;

    move-result-object v1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Request "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " received response "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/robotmedia/billing/a;->a(Ljava/lang/String;)V

    sget-object v0, Lnet/robotmedia/billing/a;->i:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/robotmedia/billing/d;

    if-eqz v0, :cond_0

    sget-object v2, Lnet/robotmedia/billing/a;->i:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lnet/robotmedia/billing/d;->a(Lnet/robotmedia/billing/k;)V

    :cond_0
    return-void
.end method

.method protected static a(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Notification "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " available"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/robotmedia/billing/a;->a(Ljava/lang/String;)V

    invoke-static {p0, p1}, Lnet/robotmedia/billing/a;->d(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method protected static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    const-string v0, "Purchase state changed"

    invoke-static {v0}, Lnet/robotmedia/billing/a;->a(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "Billing"

    const-string v1, "Signed data is empty"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {p1}, Lnet/robotmedia/billing/a;->a(Ljava/lang/String;)V

    sget-boolean v0, Lnet/robotmedia/billing/a;->e:Z

    if-nez v0, :cond_4

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "Billing"

    const-string v1, "Empty signature requires debug mode"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_2
    sget-object v0, Lnet/robotmedia/billing/a;->f:Lnet/robotmedia/billing/b/b;

    if-eqz v0, :cond_3

    sget-object v0, Lnet/robotmedia/billing/a;->f:Lnet/robotmedia/billing/b/b;

    :goto_1
    invoke-interface {v0, p1, p2}, Lnet/robotmedia/billing/b/b;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "Billing"

    const-string v1, "Signature does not match data."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_3
    new-instance v0, Lnet/robotmedia/billing/b/a;

    sget-object v1, Lnet/robotmedia/billing/a;->d:Lnet/robotmedia/billing/c;

    invoke-direct {v0, v1}, Lnet/robotmedia/billing/b/a;-><init>(Lnet/robotmedia/billing/c;)V

    goto :goto_1

    :cond_4
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lnet/robotmedia/billing/a;->b(Lorg/json/JSONObject;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v0, "Billing"

    const-string v1, "Invalid nonce"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "Billing"

    const-string v2, "JSON exception: "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :cond_5
    :try_start_1
    invoke-static {v0}, Lnet/robotmedia/billing/a;->a(Lorg/json/JSONObject;)Ljava/util/List;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-static {p0, v0}, Lnet/robotmedia/billing/a;->a(Landroid/content/Context;[Ljava/lang/String;)V

    goto :goto_0

    :cond_6
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/robotmedia/billing/a/c;

    iget-object v3, v0, Lnet/robotmedia/billing/a/c;->b:Ljava/lang/String;

    if-eqz v3, :cond_7

    sget-object v3, Lnet/robotmedia/billing/a;->c:Ljava/util/Set;

    iget-object v4, v0, Lnet/robotmedia/billing/a/c;->e:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    iget-object v3, v0, Lnet/robotmedia/billing/a/c;->b:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_3
    invoke-static {p0, v0}, Lnet/robotmedia/billing/a;->b(Landroid/content/Context;Lnet/robotmedia/billing/a/c;)V

    iget-object v3, v0, Lnet/robotmedia/billing/a/c;->e:Ljava/lang/String;

    iget-object v0, v0, Lnet/robotmedia/billing/a/c;->f:Lnet/robotmedia/billing/a/d;

    invoke-static {v3, v0}, Lnet/robotmedia/billing/a;->a(Ljava/lang/String;Lnet/robotmedia/billing/a/d;)V

    goto :goto_2

    :cond_7
    iget-object v3, v0, Lnet/robotmedia/billing/a/c;->e:Ljava/lang/String;

    iget-object v4, v0, Lnet/robotmedia/billing/a/c;->b:Ljava/lang/String;

    invoke-static {v3, v4}, Lnet/robotmedia/billing/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 1

    if-eqz p2, :cond_0

    sget-object v0, Lnet/robotmedia/billing/a;->c:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    invoke-static {p0, p1, p3}, Lnet/robotmedia/billing/BillingService;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/util/List;)V
    .locals 2

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/robotmedia/billing/a/c;

    invoke-static {p0, v0}, Lnet/robotmedia/billing/a;->d(Landroid/content/Context;Lnet/robotmedia/billing/a/c;)V

    goto :goto_0
.end method

.method static a(Landroid/content/Context;Lnet/robotmedia/billing/a/c;)V
    .locals 2

    invoke-static {}, Lnet/robotmedia/billing/a;->b()[B

    move-result-object v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v1, p1, Lnet/robotmedia/billing/a/c;->c:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lnet/robotmedia/billing/c/g;->a(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lnet/robotmedia/billing/a/c;->c:Ljava/lang/String;

    iget-object v1, p1, Lnet/robotmedia/billing/a/c;->e:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lnet/robotmedia/billing/c/g;->a(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lnet/robotmedia/billing/a/c;->e:Ljava/lang/String;

    iget-object v1, p1, Lnet/robotmedia/billing/a/c;->a:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lnet/robotmedia/billing/c/g;->a(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lnet/robotmedia/billing/a/c;->a:Ljava/lang/String;

    goto :goto_0
.end method

.method private static a(Landroid/content/Context;[Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lnet/robotmedia/billing/BillingService;->a(Landroid/content/Context;[Ljava/lang/String;)V

    return-void
.end method

.method protected static a(Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lnet/robotmedia/billing/a;->e:Z

    if-eqz v0, :cond_0

    const-string v0, "Billing"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method protected static a(Ljava/lang/String;Landroid/app/PendingIntent;)V
    .locals 2

    sget-object v0, Lnet/robotmedia/billing/a;->h:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/robotmedia/billing/n;

    invoke-interface {v0, p0, p1}, Lnet/robotmedia/billing/n;->a(Ljava/lang/String;Landroid/app/PendingIntent;)V

    goto :goto_0
.end method

.method private static final a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lnet/robotmedia/billing/a;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sget-object v1, Lnet/robotmedia/billing/a;->g:Ljava/util/HashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static a(Ljava/lang/String;Lnet/robotmedia/billing/a/d;)V
    .locals 2

    sget-object v0, Lnet/robotmedia/billing/a;->h:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/robotmedia/billing/n;

    invoke-interface {v0, p0, p1}, Lnet/robotmedia/billing/n;->a(Ljava/lang/String;Lnet/robotmedia/billing/a/d;)V

    goto :goto_0
.end method

.method protected static a(Ljava/lang/String;Lnet/robotmedia/billing/k;)V
    .locals 2

    sget-object v0, Lnet/robotmedia/billing/a;->h:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/robotmedia/billing/n;

    invoke-interface {v0, p0, p1}, Lnet/robotmedia/billing/n;->a(Ljava/lang/String;Lnet/robotmedia/billing/k;)V

    goto :goto_0
.end method

.method public static a(Lnet/robotmedia/billing/c;)V
    .locals 0

    sput-object p0, Lnet/robotmedia/billing/a;->d:Lnet/robotmedia/billing/c;

    return-void
.end method

.method protected static a(Z)V
    .locals 2

    if-eqz p0, :cond_1

    sget-object v0, Lnet/robotmedia/billing/b;->b:Lnet/robotmedia/billing/b;

    :goto_0
    sput-object v0, Lnet/robotmedia/billing/a;->a:Lnet/robotmedia/billing/b;

    sget-object v0, Lnet/robotmedia/billing/a;->a:Lnet/robotmedia/billing/b;

    sget-object v1, Lnet/robotmedia/billing/b;->c:Lnet/robotmedia/billing/b;

    if-ne v0, v1, :cond_0

    sget-object v0, Lnet/robotmedia/billing/b;->c:Lnet/robotmedia/billing/b;

    sput-object v0, Lnet/robotmedia/billing/a;->b:Lnet/robotmedia/billing/b;

    :cond_0
    sget-object v0, Lnet/robotmedia/billing/a;->h:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    :cond_1
    sget-object v0, Lnet/robotmedia/billing/b;->c:Lnet/robotmedia/billing/b;

    goto :goto_0

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/robotmedia/billing/n;

    invoke-interface {v0, p0}, Lnet/robotmedia/billing/n;->a(Z)V

    goto :goto_1
.end method

.method public static a(Lnet/robotmedia/billing/n;)Z
    .locals 1

    sget-object v0, Lnet/robotmedia/billing/a;->h:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static b(Landroid/content/Context;)Lnet/robotmedia/billing/b;
    .locals 2

    sget-object v0, Lnet/robotmedia/billing/a;->b:Lnet/robotmedia/billing/b;

    sget-object v1, Lnet/robotmedia/billing/b;->a:Lnet/robotmedia/billing/b;

    if-ne v0, v1, :cond_0

    invoke-static {p0}, Lnet/robotmedia/billing/BillingService;->b(Landroid/content/Context;)V

    :goto_0
    sget-object v0, Lnet/robotmedia/billing/a;->b:Lnet/robotmedia/billing/b;

    return-object v0

    :cond_0
    sget-object v0, Lnet/robotmedia/billing/a;->b:Lnet/robotmedia/billing/b;

    sget-object v1, Lnet/robotmedia/billing/b;->b:Lnet/robotmedia/billing/b;

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    :goto_1
    invoke-static {v0}, Lnet/robotmedia/billing/a;->b(Z)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public static b(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Lnet/robotmedia/billing/a;->a(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;)V

    return-void
.end method

.method public static b(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 1

    if-eqz p2, :cond_0

    sget-object v0, Lnet/robotmedia/billing/a;->c:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    invoke-static {p0, p1, p3}, Lnet/robotmedia/billing/BillingService;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static b(Landroid/content/Context;Lnet/robotmedia/billing/a/c;)V
    .locals 1

    invoke-virtual {p1}, Lnet/robotmedia/billing/a/c;->a()Lnet/robotmedia/billing/a/c;

    move-result-object v0

    invoke-static {p0, v0}, Lnet/robotmedia/billing/a;->a(Landroid/content/Context;Lnet/robotmedia/billing/a/c;)V

    invoke-static {p0, v0}, Lnet/robotmedia/billing/a/e;->a(Landroid/content/Context;Lnet/robotmedia/billing/a/c;)V

    return-void
.end method

.method protected static b(Z)V
    .locals 2

    if-eqz p0, :cond_1

    sget-object v0, Lnet/robotmedia/billing/b;->b:Lnet/robotmedia/billing/b;

    :goto_0
    sput-object v0, Lnet/robotmedia/billing/a;->b:Lnet/robotmedia/billing/b;

    sget-object v0, Lnet/robotmedia/billing/a;->b:Lnet/robotmedia/billing/b;

    sget-object v1, Lnet/robotmedia/billing/b;->b:Lnet/robotmedia/billing/b;

    if-ne v0, v1, :cond_0

    sget-object v0, Lnet/robotmedia/billing/b;->b:Lnet/robotmedia/billing/b;

    sput-object v0, Lnet/robotmedia/billing/a;->a:Lnet/robotmedia/billing/b;

    :cond_0
    sget-object v0, Lnet/robotmedia/billing/a;->h:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    :cond_1
    sget-object v0, Lnet/robotmedia/billing/b;->c:Lnet/robotmedia/billing/b;

    goto :goto_0

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/robotmedia/billing/n;

    invoke-interface {v0, p0}, Lnet/robotmedia/billing/n;->b(Z)V

    goto :goto_1
.end method

.method public static b(Lnet/robotmedia/billing/n;)Z
    .locals 1

    sget-object v0, Lnet/robotmedia/billing/a;->h:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static b(Lorg/json/JSONObject;)Z
    .locals 3

    const-string v0, "nonce"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lnet/robotmedia/billing/c/g;->a(J)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {v0, v1}, Lnet/robotmedia/billing/c/g;->b(J)V

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static b()[B
    .locals 3

    const/4 v0, 0x0

    sget-object v1, Lnet/robotmedia/billing/a;->d:Lnet/robotmedia/billing/c;

    if-eqz v1, :cond_0

    sget-object v0, Lnet/robotmedia/billing/a;->d:Lnet/robotmedia/billing/c;

    invoke-interface {v0}, Lnet/robotmedia/billing/c;->getObfuscationSalt()[B

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    const-string v1, "Billing"

    const-string v2, "Can\'t (un)obfuscate purchases without salt"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-object v0
.end method

.method public static c(Landroid/content/Context;)Ljava/util/List;
    .locals 1

    invoke-static {p0}, Lnet/robotmedia/billing/a/e;->a(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0}, Lnet/robotmedia/billing/a;->a(Landroid/content/Context;Ljava/util/List;)V

    return-object v0
.end method

.method public static c(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Lnet/robotmedia/billing/a;->b(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;)V

    return-void
.end method

.method public static c(Landroid/content/Context;Lnet/robotmedia/billing/a/c;)V
    .locals 1

    invoke-virtual {p1}, Lnet/robotmedia/billing/a/c;->a()Lnet/robotmedia/billing/a/c;

    move-result-object v0

    invoke-static {p0, v0}, Lnet/robotmedia/billing/a;->a(Landroid/content/Context;Lnet/robotmedia/billing/a/c;)V

    invoke-static {p0, v0}, Lnet/robotmedia/billing/a/e;->b(Landroid/content/Context;Lnet/robotmedia/billing/a/c;)V

    return-void
.end method

.method public static d(Landroid/content/Context;)V
    .locals 2

    invoke-static {}, Lnet/robotmedia/billing/c/g;->a()J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lnet/robotmedia/billing/BillingService;->a(Landroid/content/Context;J)V

    return-void
.end method

.method private static d(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    invoke-static {}, Lnet/robotmedia/billing/c/g;->a()J

    move-result-wide v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {p0, v2, v0, v1}, Lnet/robotmedia/billing/BillingService;->a(Landroid/content/Context;[Ljava/lang/String;J)V

    return-void
.end method

.method static d(Landroid/content/Context;Lnet/robotmedia/billing/a/c;)V
    .locals 2

    invoke-static {}, Lnet/robotmedia/billing/a;->b()[B

    move-result-object v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v1, p1, Lnet/robotmedia/billing/a/c;->c:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lnet/robotmedia/billing/c/g;->b(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lnet/robotmedia/billing/a/c;->c:Ljava/lang/String;

    iget-object v1, p1, Lnet/robotmedia/billing/a/c;->e:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lnet/robotmedia/billing/c/g;->b(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lnet/robotmedia/billing/a/c;->e:Ljava/lang/String;

    iget-object v1, p1, Lnet/robotmedia/billing/a/c;->a:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lnet/robotmedia/billing/c/g;->b(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lnet/robotmedia/billing/a/c;->a:Ljava/lang/String;

    goto :goto_0
.end method
