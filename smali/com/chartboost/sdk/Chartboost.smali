.class public final Lcom/chartboost/sdk/Chartboost;
.super Ljava/lang/Object;


# static fields
.field private static b:Lcom/chartboost/sdk/Chartboost;


# instance fields
.field private A:Lcom/chartboost/sdk/impl/m$a;

.field private B:Lcom/chartboost/sdk/impl/a$a;

.field private C:Lcom/chartboost/sdk/impl/j$c;

.field protected a:Landroid/os/Handler;

.field private c:Lcom/chartboost/sdk/a;

.field private d:Lcom/chartboost/sdk/impl/m;

.field private e:Landroid/content/Context;

.field private f:Landroid/app/Activity;

.field private g:Lcom/chartboost/sdk/CBImpressionActivity;

.field private h:Lcom/chartboost/sdk/impl/j;

.field private i:Ljava/util/List;

.field private j:Ljava/util/Map;

.field private k:Lcom/chartboost/sdk/impl/a;

.field private l:Lcom/chartboost/sdk/impl/a;

.field private m:Ljava/lang/String;

.field private n:Ljava/lang/String;

.field private o:Lcom/chartboost/sdk/ChartboostDelegate;

.field private p:I

.field private q:Z

.field private r:Lcom/chartboost/sdk/Libraries/CBOrientation;

.field private s:Z

.field private t:Z

.field private u:Ljava/util/Map;

.field private v:Ljava/util/Map;

.field private w:Z

.field private x:J

.field private y:Z

.field private z:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/chartboost/sdk/Chartboost;->b:Lcom/chartboost/sdk/Chartboost;

    return-void
.end method

.method private constructor <init>()V
    .locals 4

    const/4 v3, 0x0

    const/4 v2, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/chartboost/sdk/Chartboost;->e:Landroid/content/Context;

    iput-object v2, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    iput-object v2, p0, Lcom/chartboost/sdk/Chartboost;->g:Lcom/chartboost/sdk/CBImpressionActivity;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/Chartboost;->i:Ljava/util/List;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/Chartboost;->a:Landroid/os/Handler;

    const/16 v0, 0x7530

    iput v0, p0, Lcom/chartboost/sdk/Chartboost;->p:I

    iput-boolean v3, p0, Lcom/chartboost/sdk/Chartboost;->q:Z

    iput-boolean v3, p0, Lcom/chartboost/sdk/Chartboost;->t:Z

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/Chartboost;->u:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/Chartboost;->v:Ljava/util/Map;

    iput-boolean v3, p0, Lcom/chartboost/sdk/Chartboost;->w:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/chartboost/sdk/Chartboost;->x:J

    iput-boolean v3, p0, Lcom/chartboost/sdk/Chartboost;->y:Z

    new-instance v0, Lcom/chartboost/sdk/Chartboost$a;

    invoke-direct {v0, p0, v2}, Lcom/chartboost/sdk/Chartboost$a;-><init>(Lcom/chartboost/sdk/Chartboost;Lcom/chartboost/sdk/Chartboost$a;)V

    iput-object v0, p0, Lcom/chartboost/sdk/Chartboost;->z:Ljava/lang/Runnable;

    new-instance v0, Lcom/chartboost/sdk/Chartboost$1;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$1;-><init>(Lcom/chartboost/sdk/Chartboost;)V

    iput-object v0, p0, Lcom/chartboost/sdk/Chartboost;->A:Lcom/chartboost/sdk/impl/m$a;

    new-instance v0, Lcom/chartboost/sdk/Chartboost$2;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$2;-><init>(Lcom/chartboost/sdk/Chartboost;)V

    iput-object v0, p0, Lcom/chartboost/sdk/Chartboost;->B:Lcom/chartboost/sdk/impl/a$a;

    new-instance v0, Lcom/chartboost/sdk/Chartboost$3;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$3;-><init>(Lcom/chartboost/sdk/Chartboost;)V

    iput-object v0, p0, Lcom/chartboost/sdk/Chartboost;->C:Lcom/chartboost/sdk/impl/j$c;

    new-instance v0, Lcom/chartboost/sdk/impl/j;

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->C:Lcom/chartboost/sdk/impl/j$c;

    invoke-direct {v0, v2, v1, v2}, Lcom/chartboost/sdk/impl/j;-><init>(Ljava/lang/String;Lcom/chartboost/sdk/impl/j$c;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/chartboost/sdk/Chartboost;->h:Lcom/chartboost/sdk/impl/j;

    new-instance v0, Lcom/chartboost/sdk/impl/m;

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->A:Lcom/chartboost/sdk/impl/m$a;

    invoke-direct {v0, v1}, Lcom/chartboost/sdk/impl/m;-><init>(Lcom/chartboost/sdk/impl/m$a;)V

    iput-object v0, p0, Lcom/chartboost/sdk/Chartboost;->d:Lcom/chartboost/sdk/impl/m;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/Chartboost;->j:Ljava/util/Map;

    iput-object v2, p0, Lcom/chartboost/sdk/Chartboost;->k:Lcom/chartboost/sdk/impl/a;

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/Chartboost;)Lcom/chartboost/sdk/a;
    .locals 1

    invoke-direct {p0}, Lcom/chartboost/sdk/Chartboost;->e()Lcom/chartboost/sdk/a;

    move-result-object v0

    return-object v0
.end method

.method private a(Landroid/app/Activity;Z)V
    .locals 3

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->u:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method static synthetic a(Lcom/chartboost/sdk/Chartboost;Landroid/app/Activity;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/Chartboost;Lcom/chartboost/sdk/CBImpressionActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/Chartboost;->g:Lcom/chartboost/sdk/CBImpressionActivity;

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/Chartboost;Lcom/chartboost/sdk/ChartboostDelegate;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/Chartboost;->o:Lcom/chartboost/sdk/ChartboostDelegate;

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/Chartboost;Lcom/chartboost/sdk/impl/a$c;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/Chartboost;->a(Lcom/chartboost/sdk/impl/a$c;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/Chartboost;Lcom/chartboost/sdk/impl/a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/Chartboost;->b(Lcom/chartboost/sdk/impl/a;)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/Chartboost;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/Chartboost;Lorg/json/JSONObject;Lcom/chartboost/sdk/impl/a$c;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/chartboost/sdk/Chartboost;->a(Lorg/json/JSONObject;Lcom/chartboost/sdk/impl/a$c;ZLjava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/Chartboost;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/Chartboost;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/Chartboost;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/Chartboost;->a(Z)V

    return-void
.end method

.method private a(Lcom/chartboost/sdk/impl/a$c;Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Lcom/chartboost/sdk/Chartboost;->e()Lcom/chartboost/sdk/a;

    move-result-object v0

    sget-object v1, Lcom/chartboost/sdk/impl/a$c;->c:Lcom/chartboost/sdk/impl/a$c;

    if-ne p1, v1, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/a;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/a;->a(Z)V

    :cond_0
    sget-object v0, Lcom/chartboost/sdk/impl/a$c;->b:Lcom/chartboost/sdk/impl/a$c;

    if-ne p1, v0, :cond_1

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0, p2}, Lcom/chartboost/sdk/ChartboostDelegate;->didFailToLoadInterstitial(Ljava/lang/String;)V

    :cond_1
    sget-object v0, Lcom/chartboost/sdk/impl/a$c;->c:Lcom/chartboost/sdk/impl/a$c;

    if-ne p1, v0, :cond_2

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/ChartboostDelegate;->didFailToLoadMoreApps()V

    :cond_2
    return-void
.end method

.method private a(Ljava/lang/String;Z)V
    .locals 3

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/chartboost/sdk/ChartboostDelegate;->shouldRequestInterstitial(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/chartboost/sdk/impl/l;->a()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/chartboost/sdk/ChartboostDelegate;->didFailToLoadInterstitial(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    new-instance v0, Lcom/chartboost/sdk/impl/k;

    const-string v1, "api"

    const-string v2, "get"

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/impl/k;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/k;->a(Landroid/content/Context;)V

    const-string v1, "location"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/sdk/impl/k;->a(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_3

    const-string v1, "cache"

    const-string v2, "1"

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/k;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getAppID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getAppSignature()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/k;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/chartboost/sdk/Chartboost$5;

    invoke-direct {v1, p0, p2, p1}, Lcom/chartboost/sdk/Chartboost$5;-><init>(Lcom/chartboost/sdk/Chartboost;ZLjava/lang/String;)V

    iput-object v1, v0, Lcom/chartboost/sdk/impl/k;->h:Lcom/chartboost/sdk/impl/k$a;

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->h:Lcom/chartboost/sdk/impl/j;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/j;->a(Lcom/chartboost/sdk/impl/k;)V

    goto :goto_0
.end method

.method private a(Lorg/json/JSONObject;Lcom/chartboost/sdk/impl/a$c;ZLjava/lang/String;)V
    .locals 6

    const/4 v2, 0x1

    const/4 v1, 0x0

    const-string v0, "status"

    const-string v3, ""

    invoke-virtual {p1, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "200"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0, p2, p4}, Lcom/chartboost/sdk/Chartboost;->a(Lcom/chartboost/sdk/impl/a$c;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/ChartboostDelegate;->shouldDisplayLoadingViewForMoreApps()Z

    move-result v0

    if-nez v0, :cond_4

    move v0, v1

    :goto_1
    invoke-direct {p0}, Lcom/chartboost/sdk/Chartboost;->e()Lcom/chartboost/sdk/a;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-direct {p0}, Lcom/chartboost/sdk/Chartboost;->e()Lcom/chartboost/sdk/a;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chartboost/sdk/a;->a()Z

    move-result v3

    if-eqz v3, :cond_2

    move v1, v2

    :cond_2
    sget-object v2, Lcom/chartboost/sdk/impl/a$c;->c:Lcom/chartboost/sdk/impl/a$c;

    if-ne p2, v2, :cond_3

    if-nez p3, :cond_3

    if-eqz v0, :cond_3

    if-eqz v1, :cond_0

    :cond_3
    if-eqz p3, :cond_5

    sget-object v4, Lcom/chartboost/sdk/impl/a$b;->e:Lcom/chartboost/sdk/impl/a$b;

    :goto_2
    new-instance v0, Lcom/chartboost/sdk/impl/a;

    iget-object v3, p0, Lcom/chartboost/sdk/Chartboost;->B:Lcom/chartboost/sdk/impl/a$a;

    move-object v1, p1

    move-object v2, p2

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/chartboost/sdk/impl/a;-><init>(Lorg/json/JSONObject;Lcom/chartboost/sdk/impl/a$c;Lcom/chartboost/sdk/impl/a$a;Lcom/chartboost/sdk/impl/a$b;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    move v0, v2

    goto :goto_1

    :cond_5
    sget-object v4, Lcom/chartboost/sdk/impl/a$b;->b:Lcom/chartboost/sdk/impl/a$b;

    goto :goto_2
.end method

.method private a(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->d:Lcom/chartboost/sdk/impl/m;

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    invoke-virtual {v0, p2, v1}, Lcom/chartboost/sdk/impl/m;->a(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.method private a(Z)V
    .locals 3

    invoke-static {}, Lcom/chartboost/sdk/impl/l;->a()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/ChartboostDelegate;->didFailToLoadMoreApps()V

    :cond_0
    :goto_0
    return-void

    :cond_1
    if-nez p1, :cond_3

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/ChartboostDelegate;->shouldDisplayLoadingViewForMoreApps()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    new-instance v0, Lcom/chartboost/sdk/a$a;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/a$a;-><init>(ZLcom/chartboost/sdk/impl/a;)V

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/Chartboost;->a(Lcom/chartboost/sdk/a$a;)V

    :cond_3
    new-instance v0, Lcom/chartboost/sdk/impl/k;

    const-string v1, "api"

    const-string v2, "more"

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/impl/k;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/k;->a(Landroid/content/Context;)V

    if-eqz p1, :cond_4

    const-string v1, "cache"

    const-string v2, "1"

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/k;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getAppID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getAppSignature()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/k;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/chartboost/sdk/Chartboost$6;

    invoke-direct {v1, p0, p1}, Lcom/chartboost/sdk/Chartboost$6;-><init>(Lcom/chartboost/sdk/Chartboost;Z)V

    iput-object v1, v0, Lcom/chartboost/sdk/impl/k;->h:Lcom/chartboost/sdk/impl/k$a;

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->h:Lcom/chartboost/sdk/impl/j;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/j;->a(Lcom/chartboost/sdk/impl/k;)V

    goto :goto_0
.end method

.method static synthetic b(Lcom/chartboost/sdk/Chartboost;)Ljava/util/Map;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->j:Ljava/util/Map;

    return-object v0
.end method

.method private b(Landroid/app/Activity;Z)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->v:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/a;

    if-nez v0, :cond_2

    if-eqz p2, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->c:Lcom/chartboost/sdk/a;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->c:Lcom/chartboost/sdk/a;

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/chartboost/sdk/Chartboost;->c:Lcom/chartboost/sdk/a;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/a;->a(Landroid/app/Activity;)V

    :goto_0
    iget-object v2, p0, Lcom/chartboost/sdk/Chartboost;->v:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    :goto_1
    return-void

    :cond_1
    new-instance v0, Lcom/chartboost/sdk/a;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/sdk/a;-><init>(Lcom/chartboost/sdk/Chartboost;Landroid/app/Activity;)V

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_0

    if-nez p2, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->v:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/a;

    iput-object v0, p0, Lcom/chartboost/sdk/Chartboost;->c:Lcom/chartboost/sdk/a;

    goto :goto_1
.end method

.method static synthetic b(Lcom/chartboost/sdk/Chartboost;Lcom/chartboost/sdk/impl/a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/Chartboost;->c(Lcom/chartboost/sdk/impl/a;)V

    return-void
.end method

.method private b(Lcom/chartboost/sdk/impl/a;)V
    .locals 3

    iget-boolean v0, p1, Lcom/chartboost/sdk/impl/a;->k:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    iget-object v1, p1, Lcom/chartboost/sdk/impl/a;->e:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/ChartboostDelegate;->shouldDisplayInterstitial(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p1, Lcom/chartboost/sdk/impl/a;->c:Lcom/chartboost/sdk/impl/a$b;

    sget-object v1, Lcom/chartboost/sdk/impl/a$b;->f:Lcom/chartboost/sdk/impl/a$b;

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->j:Ljava/util/Map;

    iget-object v1, p1, Lcom/chartboost/sdk/impl/a;->e:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->j:Ljava/util/Map;

    iget-object v1, p1, Lcom/chartboost/sdk/impl/a;->e:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/chartboost/sdk/impl/k;

    const-string v1, "api"

    const-string v2, "show"

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/impl/k;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/k;->a(Landroid/content/Context;)V

    iget-object v1, p1, Lcom/chartboost/sdk/impl/a;->a:Lorg/json/JSONObject;

    const-string v2, "ad_id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v2, "ad_id"

    invoke-virtual {v0, v2, v1}, Lcom/chartboost/sdk/impl/k;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getAppID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getAppSignature()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/k;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->h:Lcom/chartboost/sdk/impl/j;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/j;->a(Lcom/chartboost/sdk/impl/k;)V

    :cond_2
    sget-object v0, Lcom/chartboost/sdk/impl/a$b;->b:Lcom/chartboost/sdk/impl/a$b;

    iput-object v0, p1, Lcom/chartboost/sdk/impl/a;->c:Lcom/chartboost/sdk/impl/a$b;

    new-instance v0, Lcom/chartboost/sdk/a$a;

    invoke-direct {v0, p1}, Lcom/chartboost/sdk/a$a;-><init>(Lcom/chartboost/sdk/impl/a;)V

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/Chartboost;->a(Lcom/chartboost/sdk/a$a;)V

    goto :goto_0
.end method

.method static synthetic c(Lcom/chartboost/sdk/Chartboost;)Lcom/chartboost/sdk/impl/a;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->k:Lcom/chartboost/sdk/impl/a;

    return-object v0
.end method

.method private c(Landroid/app/Activity;)V
    .locals 1

    iput-object p1, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/Chartboost;->e:Landroid/content/Context;

    return-void
.end method

.method static synthetic c(Lcom/chartboost/sdk/Chartboost;Lcom/chartboost/sdk/impl/a;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/Chartboost;->k:Lcom/chartboost/sdk/impl/a;

    return-void
.end method

.method private c(Lcom/chartboost/sdk/impl/a;)V
    .locals 5

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget-boolean v0, p1, Lcom/chartboost/sdk/impl/a;->k:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/ChartboostDelegate;->shouldDisplayMoreApps()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->k:Lcom/chartboost/sdk/impl/a;

    if-ne p1, v0, :cond_1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/Chartboost;->k:Lcom/chartboost/sdk/impl/a;

    :cond_1
    iget-object v0, p1, Lcom/chartboost/sdk/impl/a;->c:Lcom/chartboost/sdk/impl/a$b;

    sget-object v3, Lcom/chartboost/sdk/impl/a$b;->f:Lcom/chartboost/sdk/impl/a$b;

    if-ne v0, v3, :cond_5

    move v0, v1

    :goto_1
    sget-object v3, Lcom/chartboost/sdk/impl/a$b;->a:Lcom/chartboost/sdk/impl/a$b;

    iput-object v3, p1, Lcom/chartboost/sdk/impl/a;->c:Lcom/chartboost/sdk/impl/a$b;

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v3

    invoke-interface {v3}, Lcom/chartboost/sdk/ChartboostDelegate;->shouldDisplayLoadingViewForMoreApps()Z

    move-result v3

    if-nez v3, :cond_2

    move v1, v2

    :cond_2
    invoke-direct {p0}, Lcom/chartboost/sdk/Chartboost;->e()Lcom/chartboost/sdk/a;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Lcom/chartboost/sdk/a;->a()Z

    move-result v4

    if-nez v4, :cond_3

    if-nez v1, :cond_6

    :cond_3
    if-eqz v1, :cond_4

    invoke-virtual {v3, v2}, Lcom/chartboost/sdk/a;->a(Z)V

    :cond_4
    sget-object v0, Lcom/chartboost/sdk/impl/a$b;->b:Lcom/chartboost/sdk/impl/a$b;

    iput-object v0, p1, Lcom/chartboost/sdk/impl/a;->c:Lcom/chartboost/sdk/impl/a$b;

    new-instance v0, Lcom/chartboost/sdk/a$a;

    invoke-direct {v0, p1}, Lcom/chartboost/sdk/a$a;-><init>(Lcom/chartboost/sdk/impl/a;)V

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/Chartboost;->a(Lcom/chartboost/sdk/a$a;)V

    goto :goto_0

    :cond_5
    move v0, v2

    goto :goto_1

    :cond_6
    if-nez v0, :cond_4

    iget-boolean v0, p1, Lcom/chartboost/sdk/impl/a;->j:Z

    if-nez v0, :cond_4

    goto :goto_0
.end method

.method static synthetic d(Lcom/chartboost/sdk/Chartboost;)Landroid/app/Activity;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic d(Lcom/chartboost/sdk/Chartboost;Lcom/chartboost/sdk/impl/a;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/Chartboost;->l:Lcom/chartboost/sdk/impl/a;

    return-void
.end method

.method private d()Z
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/Chartboost;->d(Landroid/app/Activity;)Z

    move-result v0

    return v0
.end method

.method private d(Landroid/app/Activity;)Z
    .locals 3

    const/4 v1, 0x0

    if-nez p1, :cond_0

    :goto_0
    return v1

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->u:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    :goto_1
    move v1, v0

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1
.end method

.method private e()Lcom/chartboost/sdk/a;
    .locals 2

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->b()Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->v:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->b()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/a;

    goto :goto_0
.end method

.method static synthetic e(Lcom/chartboost/sdk/Chartboost;)Lcom/chartboost/sdk/impl/j;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->h:Lcom/chartboost/sdk/impl/j;

    return-object v0
.end method

.method static synthetic f(Lcom/chartboost/sdk/Chartboost;)Lcom/chartboost/sdk/CBImpressionActivity;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->g:Lcom/chartboost/sdk/CBImpressionActivity;

    return-object v0
.end method

.method private f()V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->l:Lcom/chartboost/sdk/impl/a;

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->B:Lcom/chartboost/sdk/impl/a$a;

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->l:Lcom/chartboost/sdk/impl/a;

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/impl/a$a;->b(Lcom/chartboost/sdk/impl/a;)V

    goto :goto_0
.end method

.method static synthetic g(Lcom/chartboost/sdk/Chartboost;)Lcom/chartboost/sdk/ChartboostDelegate;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->o:Lcom/chartboost/sdk/ChartboostDelegate;

    return-object v0
.end method

.method public static declared-synchronized sharedChartboost()Lcom/chartboost/sdk/Chartboost;
    .locals 2

    const-class v1, Lcom/chartboost/sdk/Chartboost;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/Chartboost;->b:Lcom/chartboost/sdk/Chartboost;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chartboost/sdk/Chartboost;

    invoke-direct {v0}, Lcom/chartboost/sdk/Chartboost;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/Chartboost;->b:Lcom/chartboost/sdk/Chartboost;

    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Chartboost;->b:Lcom/chartboost/sdk/Chartboost;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method


# virtual methods
.method protected a(Landroid/app/Activity;)V
    .locals 5

    const/4 v3, 0x1

    const/4 v2, 0x0

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/Chartboost;->e:Landroid/content/Context;

    instance-of v0, p1, Lcom/chartboost/sdk/CBImpressionActivity;

    if-nez v0, :cond_1

    iput-object p1, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    invoke-direct {p0, v0, v3}, Lcom/chartboost/sdk/Chartboost;->a(Landroid/app/Activity;Z)V

    :goto_0
    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->a:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->z:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->b()Landroid/app/Activity;

    move-result-object v0

    if-eq p1, v0, :cond_2

    :cond_0
    :goto_1
    return-void

    :cond_1
    move-object v0, p1

    check-cast v0, Lcom/chartboost/sdk/CBImpressionActivity;

    iput-object v0, p0, Lcom/chartboost/sdk/Chartboost;->g:Lcom/chartboost/sdk/CBImpressionActivity;

    goto :goto_0

    :cond_2
    invoke-direct {p0, p1, v3}, Lcom/chartboost/sdk/Chartboost;->b(Landroid/app/Activity;Z)V

    instance-of v0, p1, Lcom/chartboost/sdk/CBImpressionActivity;

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/chartboost/sdk/Chartboost;->e()Lcom/chartboost/sdk/a;

    move-result-object v4

    if-eqz v4, :cond_3

    move v1, v2

    :goto_2
    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->i:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt v1, v0, :cond_6

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->i:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    :cond_3
    iput-boolean v2, p0, Lcom/chartboost/sdk/Chartboost;->y:Z

    :cond_4
    iget-boolean v0, p0, Lcom/chartboost/sdk/Chartboost;->w:Z

    if-eqz v0, :cond_7

    iput-boolean v2, p0, Lcom/chartboost/sdk/Chartboost;->w:Z

    move v0, v3

    :goto_3
    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->l:Lcom/chartboost/sdk/impl/a;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->l:Lcom/chartboost/sdk/impl/a;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/a;->c:Lcom/chartboost/sdk/impl/a$b;

    sget-object v4, Lcom/chartboost/sdk/impl/a$b;->b:Lcom/chartboost/sdk/impl/a$b;

    if-ne v1, v4, :cond_5

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->l:Lcom/chartboost/sdk/impl/a;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/a;->a()Z

    move-result v1

    if-eqz v1, :cond_5

    move v0, v2

    :cond_5
    if-eqz v0, :cond_0

    new-instance v0, Lcom/chartboost/sdk/a$a;

    const/4 v1, 0x0

    invoke-direct {v0, v3, v1}, Lcom/chartboost/sdk/a$a;-><init>(ZLcom/chartboost/sdk/impl/a;)V

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/Chartboost;->a(Lcom/chartboost/sdk/a$a;)V

    goto :goto_1

    :cond_6
    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->i:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/a$a;

    invoke-virtual {v4, v0}, Lcom/chartboost/sdk/a;->a(Lcom/chartboost/sdk/a$a;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    :cond_7
    move v0, v2

    goto :goto_3
.end method

.method protected a(Lcom/chartboost/sdk/CBImpressionActivity;)V
    .locals 2

    iget-boolean v0, p0, Lcom/chartboost/sdk/Chartboost;->t:Z

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/chartboost/sdk/CBImpressionActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/Chartboost;->e:Landroid/content/Context;

    iput-object p1, p0, Lcom/chartboost/sdk/Chartboost;->g:Lcom/chartboost/sdk/CBImpressionActivity;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/Chartboost;->t:Z

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->a:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->z:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected a(Lcom/chartboost/sdk/a$a;)V
    .locals 6

    const/4 v2, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getImpressionsUseActivities()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-direct {p0}, Lcom/chartboost/sdk/Chartboost;->e()Lcom/chartboost/sdk/a;

    move-result-object v0

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->b()Landroid/app/Activity;

    move-result-object v3

    if-eqz v3, :cond_1

    iget-boolean v3, p0, Lcom/chartboost/sdk/Chartboost;->t:Z

    if-eqz v3, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/a;->a(Lcom/chartboost/sdk/a$a;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-direct {p0}, Lcom/chartboost/sdk/Chartboost;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->i:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v4, Landroid/content/Intent;

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    const-class v3, Lcom/chartboost/sdk/CBImpressionActivity;

    invoke-direct {v4, v0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit16 v0, v0, 0x400

    if-eqz v0, :cond_2

    move v0, v1

    :goto_1
    iget-object v3, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit16 v3, v3, 0x800

    if-eqz v3, :cond_3

    move v3, v1

    :goto_2
    const-string v5, "paramFullscreen"

    if-eqz v0, :cond_4

    if-nez v3, :cond_4

    :goto_3
    invoke-virtual {v4, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    invoke-virtual {v0, v4}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/Chartboost;->y:Z
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Chartboost impression activity not declared in manifest. Please add the following inside your manifest\'s <application> tag: \n<activity android:name=\"com.chartboost.sdk.CBImpressionActivity\" android:theme=\"@android:style/Theme.Translucent.NoTitleBar\" android:excludeFromRecents=\"true\" />"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    move v0, v2

    goto :goto_1

    :cond_3
    move v3, v2

    goto :goto_2

    :cond_4
    move v1, v2

    goto :goto_3

    :cond_5
    invoke-direct {p0}, Lcom/chartboost/sdk/Chartboost;->e()Lcom/chartboost/sdk/a;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/a;->a(Lcom/chartboost/sdk/a$a;)V

    goto :goto_0
.end method

.method protected a(Lcom/chartboost/sdk/impl/a;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/Chartboost;->l:Lcom/chartboost/sdk/impl/a;

    return-void
.end method

.method protected a()Z
    .locals 3

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->l:Lcom/chartboost/sdk/impl/a;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->l:Lcom/chartboost/sdk/impl/a;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/a;->c:Lcom/chartboost/sdk/impl/a$b;

    sget-object v2, Lcom/chartboost/sdk/impl/a$b;->c:Lcom/chartboost/sdk/impl/a$b;

    if-ne v1, v2, :cond_0

    invoke-direct {p0}, Lcom/chartboost/sdk/Chartboost;->f()V

    :goto_0
    return v0

    :cond_0
    invoke-direct {p0}, Lcom/chartboost/sdk/Chartboost;->e()Lcom/chartboost/sdk/a;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/chartboost/sdk/a;->a()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/a;->a(Z)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected b()Landroid/app/Activity;
    .locals 1

    iget-boolean v0, p0, Lcom/chartboost/sdk/Chartboost;->q:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->g:Lcom/chartboost/sdk/CBImpressionActivity;

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    goto :goto_0
.end method

.method protected b(Landroid/app/Activity;)V
    .locals 3

    const/4 v2, 0x0

    invoke-direct {p0}, Lcom/chartboost/sdk/Chartboost;->e()Lcom/chartboost/sdk/a;

    move-result-object v0

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->b()Landroid/app/Activity;

    move-result-object v1

    if-ne p1, v1, :cond_1

    if-eqz v0, :cond_1

    invoke-direct {p0, p1, v2}, Lcom/chartboost/sdk/Chartboost;->b(Landroid/app/Activity;Z)V

    iput-boolean v2, p0, Lcom/chartboost/sdk/Chartboost;->w:Z

    invoke-virtual {v0}, Lcom/chartboost/sdk/a;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/a;->a(Z)V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/chartboost/sdk/Chartboost;->w:Z

    :cond_0
    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->l:Lcom/chartboost/sdk/impl/a;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->l:Lcom/chartboost/sdk/impl/a;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/a;->a(Lcom/chartboost/sdk/impl/a;)V

    :cond_1
    instance-of v0, p1, Lcom/chartboost/sdk/CBImpressionActivity;

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    invoke-direct {p0, v0, v2}, Lcom/chartboost/sdk/Chartboost;->a(Landroid/app/Activity;Z)V

    :cond_2
    return-void
.end method

.method protected c()V
    .locals 1

    iget-boolean v0, p0, Lcom/chartboost/sdk/Chartboost;->t:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/Chartboost;->e:Landroid/content/Context;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/Chartboost;->g:Lcom/chartboost/sdk/CBImpressionActivity;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/Chartboost;->t:Z

    :cond_0
    return-void
.end method

.method public cacheInterstitial()V
    .locals 1

    const-string v0, "Default"

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/Chartboost;->cacheInterstitial(Ljava/lang/String;)V

    return-void
.end method

.method public cacheInterstitial(Ljava/lang/String;)V
    .locals 4

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The context must be set through the Chartboost method onCreate() before calling cacheInterstitial()."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/ChartboostDelegate;->shouldRequestInterstitialsInFirstSession()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/chartboost/sdk/Libraries/d;->a()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cbPrefSessionCount"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-gt v0, v3, :cond_1

    :goto_0
    return-void

    :cond_1
    invoke-direct {p0, p1, v3}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/String;Z)V

    goto :goto_0
.end method

.method public cacheMoreApps()V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The context must be set through the Chartboost method onCreate() before calling cacheMoreApps()."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/Chartboost;->a(Z)V

    return-void
.end method

.method public clearCache()V
    .locals 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/Chartboost;->j:Ljava/util/Map;

    return-void
.end method

.method public clearImageCache()V
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/Libraries/e;->a()Lcom/chartboost/sdk/Libraries/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e;->b()V

    return-void
.end method

.method public getAppID()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->m:Ljava/lang/String;

    return-object v0
.end method

.method public getAppSignature()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->n:Ljava/lang/String;

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->e:Landroid/content/Context;

    return-object v0
.end method

.method public getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->o:Lcom/chartboost/sdk/ChartboostDelegate;

    return-object v0
.end method

.method public getForcedOrientationDifference()Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;
    .locals 3

    iget-boolean v0, p0, Lcom/chartboost/sdk/Chartboost;->s:Z

    if-nez v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ANGLE_0:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/Libraries/d;->c(Landroid/content/Context;)Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v0

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->orientation()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v1

    sget-object v2, Lcom/chartboost/sdk/Libraries/CBOrientation;->UNSPECIFIED:Lcom/chartboost/sdk/Libraries/CBOrientation;

    if-eq v1, v2, :cond_1

    if-ne v1, v0, :cond_2

    :cond_1
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ANGLE_0:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/CBOrientation;->rotate90()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v2

    if-ne v1, v2, :cond_3

    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ANGLE_90:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    goto :goto_0

    :cond_3
    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/CBOrientation;->rotate180()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v0

    if-ne v1, v0, :cond_4

    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ANGLE_180:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    goto :goto_0

    :cond_4
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ANGLE_270:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    goto :goto_0
.end method

.method public getImpressionsUseActivities()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chartboost/sdk/Chartboost;->q:Z

    return v0
.end method

.method public getTimeout()I
    .locals 1

    iget v0, p0, Lcom/chartboost/sdk/Chartboost;->p:I

    return v0
.end method

.method public hasCachedInterstitial()Z
    .locals 1

    const-string v0, "Default"

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/Chartboost;->hasCachedInterstitial(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public hasCachedInterstitial(Ljava/lang/String;)Z
    .locals 7

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->j:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/a;

    if-nez v0, :cond_0

    :goto_0
    return v1

    :cond_0
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    iget-object v0, v0, Lcom/chartboost/sdk/impl/a;->b:Ljava/util/Date;

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v5

    sub-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/TimeUnit;->toSeconds(J)J

    move-result-wide v2

    const-wide/32 v4, 0x15180

    cmp-long v0, v2, v4

    if-gez v0, :cond_1

    const/4 v0, 0x1

    :goto_1
    move v1, v0

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1
.end method

.method public hasCachedMoreApps()Z
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->k:Lcom/chartboost/sdk/impl/a;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isIdentityTrackingDisabledOnThisDevice()Z
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/Libraries/d;->c()Z

    move-result v0

    return v0
.end method

.method public onBackPressed()Z
    .locals 2

    const/4 v0, 0x0

    invoke-static {}, Lcom/chartboost/sdk/Libraries/d;->d()Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "It is illegal to call this method from any thread other than the UI thread. Please call it from the onBackPressed() method of your host activity."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    if-nez v1, :cond_1

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The Chartboost methods onCreate(), onStart(), onStop(), and onDestroy() must be called in the corresponding methods of your activity in order for Chartboost to function properly."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-boolean v1, p0, Lcom/chartboost/sdk/Chartboost;->q:Z

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lcom/chartboost/sdk/Chartboost;->y:Z

    if-eqz v1, :cond_2

    iput-boolean v0, p0, Lcom/chartboost/sdk/Chartboost;->y:Z

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->a()Z

    const/4 v0, 0x1

    :cond_2
    :goto_0
    return v0

    :cond_3
    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->a()Z

    move-result v0

    goto :goto_0
.end method

.method public onCreate(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/chartboost/sdk/ChartboostDelegate;)V
    .locals 2

    invoke-static {}, Lcom/chartboost/sdk/Libraries/d;->d()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "It is illegal to call this method from any thread other than the UI thread. Please call it from the onCreate() method of your host activity."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/chartboost/sdk/Chartboost;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    if-eq v0, p1, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/Chartboost;->onStop(Landroid/app/Activity;)V

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/chartboost/sdk/Chartboost;->a(Landroid/app/Activity;Z)V

    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->a:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->z:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/Chartboost;->c(Landroid/app/Activity;)V

    invoke-virtual {p0, p2}, Lcom/chartboost/sdk/Chartboost;->setAppID(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Lcom/chartboost/sdk/Chartboost;->setAppSignature(Ljava/lang/String;)V

    invoke-virtual {p0, p4}, Lcom/chartboost/sdk/Chartboost;->setDelegate(Lcom/chartboost/sdk/ChartboostDelegate;)V

    return-void
.end method

.method public onDestroy(Landroid/app/Activity;)V
    .locals 4

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->a:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->z:Ljava/lang/Runnable;

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onStart(Landroid/app/Activity;)V
    .locals 2

    invoke-static {}, Lcom/chartboost/sdk/Libraries/d;->d()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "It is illegal to call this method from any thread other than the UI thread. Please call it from the onStart() method of your host activity."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->a:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->z:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/chartboost/sdk/Chartboost;->a(Landroid/app/Activity;Z)V

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/Chartboost;->c(Landroid/app/Activity;)V

    iget-boolean v0, p0, Lcom/chartboost/sdk/Chartboost;->q:Z

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/Chartboost;->a(Landroid/app/Activity;)V

    :cond_1
    return-void
.end method

.method public onStop(Landroid/app/Activity;)V
    .locals 4

    invoke-static {}, Lcom/chartboost/sdk/Libraries/d;->d()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "It is illegal to call this method from any thread other than the UI thread. Please call it from the onStop() method of your host activity."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iget-boolean v0, p0, Lcom/chartboost/sdk/Chartboost;->q:Z

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/Chartboost;->b(Landroid/app/Activity;)V

    :cond_1
    instance-of v0, p1, Lcom/chartboost/sdk/CBImpressionActivity;

    if-nez v0, :cond_2

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/chartboost/sdk/Chartboost;->a(Landroid/app/Activity;Z)V

    :cond_2
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    long-to-double v0, v0

    const-wide v2, 0x412e848000000000L    # 1000000.0

    div-double/2addr v0, v2

    double-to-long v0, v0

    iput-wide v0, p0, Lcom/chartboost/sdk/Chartboost;->x:J

    return-void
.end method

.method public orientation()Lcom/chartboost/sdk/Libraries/CBOrientation;
    .locals 2

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The context must be set through the Chartboost method onCreate() before calling orientation()."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iget-boolean v0, p0, Lcom/chartboost/sdk/Chartboost;->s:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->r:Lcom/chartboost/sdk/Libraries/CBOrientation;

    sget-object v1, Lcom/chartboost/sdk/Libraries/CBOrientation;->UNSPECIFIED:Lcom/chartboost/sdk/Libraries/CBOrientation;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->r:Lcom/chartboost/sdk/Libraries/CBOrientation;

    :goto_0
    return-object v0

    :cond_1
    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/Libraries/d;->c(Landroid/content/Context;)Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v0

    goto :goto_0
.end method

.method public setAppID(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/Chartboost;->m:Ljava/lang/String;

    return-void
.end method

.method public setAppSignature(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/Chartboost;->n:Ljava/lang/String;

    return-void
.end method

.method public setDelegate(Lcom/chartboost/sdk/ChartboostDelegate;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/Chartboost;->o:Lcom/chartboost/sdk/ChartboostDelegate;

    return-void
.end method

.method public setIdentityTrackingDisabledOnThisDevice(Z)V
    .locals 2

    invoke-static {}, Lcom/chartboost/sdk/Libraries/d;->a()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cbIdentityTrackingDisabled"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public setImpressionsUseActivities(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/chartboost/sdk/Chartboost;->q:Z

    return-void
.end method

.method public setOrientation(Lcom/chartboost/sdk/Libraries/CBOrientation;)V
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->UNSPECIFIED:Lcom/chartboost/sdk/Libraries/CBOrientation;

    if-eq p1, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    iput-boolean v0, p0, Lcom/chartboost/sdk/Chartboost;->s:Z

    iput-object p1, p0, Lcom/chartboost/sdk/Chartboost;->r:Lcom/chartboost/sdk/Libraries/CBOrientation;

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setTimeout(I)V
    .locals 0

    iput p1, p0, Lcom/chartboost/sdk/Chartboost;->p:I

    return-void
.end method

.method public showInterstitial()V
    .locals 1

    const-string v0, "Default"

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/Chartboost;->showInterstitial(Ljava/lang/String;)V

    return-void
.end method

.method public showInterstitial(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The context must be set through the Chartboost method onCreate() before calling showInterstitial()."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/ChartboostDelegate;->shouldRequestInterstitialsInFirstSession()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/chartboost/sdk/Libraries/d;->a()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cbPrefSessionCount"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    :goto_0
    return-void

    :cond_1
    new-instance v0, Lcom/chartboost/sdk/Chartboost$b;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/sdk/Chartboost$b;-><init>(Lcom/chartboost/sdk/Chartboost;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->a:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0
.end method

.method public showMoreApps()V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The context must be set through the Chartboost method onCreate() before calling showMoreApps()."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    new-instance v0, Lcom/chartboost/sdk/Chartboost$c;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chartboost/sdk/Chartboost$c;-><init>(Lcom/chartboost/sdk/Chartboost;Lcom/chartboost/sdk/Chartboost$c;)V

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->a:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public startSession()V
    .locals 4

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The context must be set through the Chartboost method onCreate() before calling startSession()."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    long-to-double v0, v0

    const-wide v2, 0x412e848000000000L    # 1000000.0

    div-double/2addr v0, v2

    double-to-long v0, v0

    iget-wide v2, p0, Lcom/chartboost/sdk/Chartboost;->x:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x2710

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/chartboost/sdk/Libraries/d;->a()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cbPrefSessionCount"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "cbPrefSessionCount"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    new-instance v0, Lcom/chartboost/sdk/impl/k;

    const-string v1, "api"

    const-string v2, "install"

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/impl/k;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->f:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/k;->a(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getAppID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/chartboost/sdk/Chartboost;->getAppSignature()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/k;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/chartboost/sdk/Chartboost$4;

    invoke-direct {v1, p0}, Lcom/chartboost/sdk/Chartboost$4;-><init>(Lcom/chartboost/sdk/Chartboost;)V

    iput-object v1, v0, Lcom/chartboost/sdk/impl/k;->h:Lcom/chartboost/sdk/impl/k$a;

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost;->h:Lcom/chartboost/sdk/impl/j;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/j;->a(Lcom/chartboost/sdk/impl/k;)V

    goto :goto_0
.end method
