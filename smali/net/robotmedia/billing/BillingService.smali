.class public Lnet/robotmedia/billing/BillingService;
.super Landroid/app/Service;

# interfaces
.implements Landroid/content/ServiceConnection;


# static fields
.field private static a:Ljava/util/LinkedList;

.field private static b:Lcom/a/a/a/a;

.field private static synthetic c:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    sput-object v0, Lnet/robotmedia/billing/BillingService;->a:Ljava/util/LinkedList;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private static a(Landroid/content/Context;Lnet/robotmedia/billing/m;)Landroid/content/Intent;
    .locals 2

    invoke-static {p0, p1}, Lnet/robotmedia/billing/BillingService;->b(Landroid/content/Context;Lnet/robotmedia/billing/m;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-class v0, Lnet/robotmedia/billing/BillingService;

    invoke-virtual {v1, p0, v0}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    return-object v1
.end method

.method private a(Landroid/content/Intent;)Lnet/robotmedia/billing/m;
    .locals 3

    const/4 v0, 0x0

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    const-string v2, "\\."

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    if-lez v2, :cond_0

    array-length v0, v1

    add-int/lit8 v0, v0, -0x1

    aget-object v0, v1, v0

    invoke-static {v0}, Lnet/robotmedia/billing/m;->valueOf(Ljava/lang/String;)Lnet/robotmedia/billing/m;

    move-result-object v0

    goto :goto_0
.end method

.method private a(I)V
    .locals 2

    invoke-virtual {p0}, Lnet/robotmedia/billing/BillingService;->getPackageName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lnet/robotmedia/billing/e;

    invoke-direct {v1, v0, p1}, Lnet/robotmedia/billing/e;-><init>(Ljava/lang/String;I)V

    invoke-direct {p0, v1}, Lnet/robotmedia/billing/BillingService;->b(Lnet/robotmedia/billing/d;)V

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .locals 1

    sget-object v0, Lnet/robotmedia/billing/m;->a:Lnet/robotmedia/billing/m;

    invoke-static {p0, v0}, Lnet/robotmedia/billing/BillingService;->a(Landroid/content/Context;Lnet/robotmedia/billing/m;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method public static a(Landroid/content/Context;J)V
    .locals 2

    sget-object v0, Lnet/robotmedia/billing/m;->g:Lnet/robotmedia/billing/m;

    invoke-static {p0, v0}, Lnet/robotmedia/billing/BillingService;->a(Landroid/content/Context;Lnet/robotmedia/billing/m;)Landroid/content/Intent;

    move-result-object v0

    const-class v1, Lnet/robotmedia/billing/BillingService;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "EXTRA_NONCE"

    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lnet/robotmedia/billing/m;->e:Lnet/robotmedia/billing/m;

    invoke-static {p0, v0}, Lnet/robotmedia/billing/BillingService;->a(Landroid/content/Context;Lnet/robotmedia/billing/m;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "ITEM_ID"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "DEVELOPER_PAYLOAD"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method public static a(Landroid/content/Context;[Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lnet/robotmedia/billing/m;->c:Lnet/robotmedia/billing/m;

    invoke-static {p0, v0}, Lnet/robotmedia/billing/BillingService;->a(Landroid/content/Context;Lnet/robotmedia/billing/m;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "NOTIFY_IDS"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method public static a(Landroid/content/Context;[Ljava/lang/String;J)V
    .locals 2

    sget-object v0, Lnet/robotmedia/billing/m;->d:Lnet/robotmedia/billing/m;

    invoke-static {p0, v0}, Lnet/robotmedia/billing/BillingService;->a(Landroid/content/Context;Lnet/robotmedia/billing/m;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "NOTIFY_IDS"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "EXTRA_NONCE"

    invoke-virtual {v0, v1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method private a(Landroid/content/Intent;I)V
    .locals 3

    invoke-virtual {p0}, Lnet/robotmedia/billing/BillingService;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NOTIFY_IDS"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lnet/robotmedia/billing/g;

    invoke-direct {v2, v0, p2, v1}, Lnet/robotmedia/billing/g;-><init>(Ljava/lang/String;I[Ljava/lang/String;)V

    invoke-direct {p0, v2}, Lnet/robotmedia/billing/BillingService;->b(Lnet/robotmedia/billing/d;)V

    return-void
.end method

.method private a(Lnet/robotmedia/billing/d;)V
    .locals 2

    :try_start_0
    sget-object v0, Lnet/robotmedia/billing/BillingService;->b:Lcom/a/a/a/a;

    invoke-virtual {p1, v0}, Lnet/robotmedia/billing/d;->a(Lcom/a/a/a/a;)J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lnet/robotmedia/billing/a;->a(JLnet/robotmedia/billing/d;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Remote billing service crashed"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method static synthetic a()[I
    .locals 3

    sget-object v0, Lnet/robotmedia/billing/BillingService;->c:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lnet/robotmedia/billing/m;->values()[Lnet/robotmedia/billing/m;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lnet/robotmedia/billing/m;->a:Lnet/robotmedia/billing/m;

    invoke-virtual {v1}, Lnet/robotmedia/billing/m;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_6

    :goto_1
    :try_start_1
    sget-object v1, Lnet/robotmedia/billing/m;->b:Lnet/robotmedia/billing/m;

    invoke-virtual {v1}, Lnet/robotmedia/billing/m;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_5

    :goto_2
    :try_start_2
    sget-object v1, Lnet/robotmedia/billing/m;->c:Lnet/robotmedia/billing/m;

    invoke-virtual {v1}, Lnet/robotmedia/billing/m;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_4

    :goto_3
    :try_start_3
    sget-object v1, Lnet/robotmedia/billing/m;->d:Lnet/robotmedia/billing/m;

    invoke-virtual {v1}, Lnet/robotmedia/billing/m;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :goto_4
    :try_start_4
    sget-object v1, Lnet/robotmedia/billing/m;->e:Lnet/robotmedia/billing/m;

    invoke-virtual {v1}, Lnet/robotmedia/billing/m;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_2

    :goto_5
    :try_start_5
    sget-object v1, Lnet/robotmedia/billing/m;->f:Lnet/robotmedia/billing/m;

    invoke-virtual {v1}, Lnet/robotmedia/billing/m;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_1

    :goto_6
    :try_start_6
    sget-object v1, Lnet/robotmedia/billing/m;->g:Lnet/robotmedia/billing/m;

    invoke-virtual {v1}, Lnet/robotmedia/billing/m;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_0

    :goto_7
    sput-object v0, Lnet/robotmedia/billing/BillingService;->c:[I

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_7

    :catch_1
    move-exception v1

    goto :goto_6

    :catch_2
    move-exception v1

    goto :goto_5

    :catch_3
    move-exception v1

    goto :goto_4

    :catch_4
    move-exception v1

    goto :goto_3

    :catch_5
    move-exception v1

    goto :goto_2

    :catch_6
    move-exception v1

    goto :goto_1
.end method

.method private static final b(Landroid/content/Context;Lnet/robotmedia/billing/m;)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lnet/robotmedia/billing/m;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private b()V
    .locals 3

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.vending.billing.MarketBillingService.BIND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v0, p0, v1}, Lnet/robotmedia/billing/BillingService;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Could not bind to MarketBillingService"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Could not bind to MarketBillingService"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method private b(I)V
    .locals 2

    invoke-virtual {p0}, Lnet/robotmedia/billing/BillingService;->getPackageName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lnet/robotmedia/billing/f;

    invoke-direct {v1, v0, p1}, Lnet/robotmedia/billing/f;-><init>(Ljava/lang/String;I)V

    invoke-direct {p0, v1}, Lnet/robotmedia/billing/BillingService;->b(Lnet/robotmedia/billing/d;)V

    return-void
.end method

.method public static b(Landroid/content/Context;)V
    .locals 1

    sget-object v0, Lnet/robotmedia/billing/m;->b:Lnet/robotmedia/billing/m;

    invoke-static {p0, v0}, Lnet/robotmedia/billing/BillingService;->a(Landroid/content/Context;Lnet/robotmedia/billing/m;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method public static b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lnet/robotmedia/billing/m;->f:Lnet/robotmedia/billing/m;

    invoke-static {p0, v0}, Lnet/robotmedia/billing/BillingService;->a(Landroid/content/Context;Lnet/robotmedia/billing/m;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "ITEM_ID"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "DEVELOPER_PAYLOAD"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method private b(Landroid/content/Intent;I)V
    .locals 5

    invoke-virtual {p0}, Lnet/robotmedia/billing/BillingService;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EXTRA_NONCE"

    const-wide/16 v2, 0x0

    invoke-virtual {p1, v1, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v1

    const-string v3, "NOTIFY_IDS"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lnet/robotmedia/billing/h;

    invoke-direct {v4, v0, p2, v3}, Lnet/robotmedia/billing/h;-><init>(Ljava/lang/String;I[Ljava/lang/String;)V

    invoke-virtual {v4, v1, v2}, Lnet/robotmedia/billing/h;->a(J)V

    invoke-direct {p0, v4}, Lnet/robotmedia/billing/BillingService;->b(Lnet/robotmedia/billing/d;)V

    return-void
.end method

.method private b(Lnet/robotmedia/billing/d;)V
    .locals 1

    sget-object v0, Lnet/robotmedia/billing/BillingService;->a:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    sget-object v0, Lnet/robotmedia/billing/BillingService;->b:Lcom/a/a/a/a;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lnet/robotmedia/billing/BillingService;->b()V

    :goto_0
    return-void

    :cond_0
    invoke-direct {p0}, Lnet/robotmedia/billing/BillingService;->c()V

    goto :goto_0
.end method

.method private c()V
    .locals 3

    const/4 v0, -0x1

    move v1, v0

    :cond_0
    :goto_0
    sget-object v0, Lnet/robotmedia/billing/BillingService;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/robotmedia/billing/d;

    if-nez v0, :cond_2

    if-ltz v1, :cond_1

    invoke-virtual {p0, v1}, Lnet/robotmedia/billing/BillingService;->stopSelf(I)V

    :cond_1
    :goto_1
    return-void

    :cond_2
    sget-object v2, Lnet/robotmedia/billing/BillingService;->b:Lcom/a/a/a/a;

    if-eqz v2, :cond_3

    invoke-direct {p0, v0}, Lnet/robotmedia/billing/BillingService;->a(Lnet/robotmedia/billing/d;)V

    sget-object v2, Lnet/robotmedia/billing/BillingService;->a:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->remove()Ljava/lang/Object;

    invoke-virtual {v0}, Lnet/robotmedia/billing/d;->g()I

    move-result v2

    if-ge v1, v2, :cond_0

    invoke-virtual {v0}, Lnet/robotmedia/billing/d;->g()I

    move-result v0

    move v1, v0

    goto :goto_0

    :cond_3
    invoke-direct {p0}, Lnet/robotmedia/billing/BillingService;->b()V

    goto :goto_1
.end method

.method private c(Landroid/content/Intent;I)V
    .locals 2

    invoke-direct {p0, p1}, Lnet/robotmedia/billing/BillingService;->a(Landroid/content/Intent;)Lnet/robotmedia/billing/m;

    move-result-object v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Lnet/robotmedia/billing/BillingService;->a()[I

    move-result-object v1

    invoke-virtual {v0}, Lnet/robotmedia/billing/m;->ordinal()I

    move-result v0

    aget v0, v1, v0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-direct {p0, p2}, Lnet/robotmedia/billing/BillingService;->a(I)V

    goto :goto_0

    :pswitch_1
    invoke-direct {p0, p2}, Lnet/robotmedia/billing/BillingService;->b(I)V

    goto :goto_0

    :pswitch_2
    invoke-direct {p0, p1, p2}, Lnet/robotmedia/billing/BillingService;->d(Landroid/content/Intent;I)V

    goto :goto_0

    :pswitch_3
    invoke-direct {p0, p1, p2}, Lnet/robotmedia/billing/BillingService;->e(Landroid/content/Intent;I)V

    goto :goto_0

    :pswitch_4
    invoke-direct {p0, p1, p2}, Lnet/robotmedia/billing/BillingService;->b(Landroid/content/Intent;I)V

    goto :goto_0

    :pswitch_5
    invoke-direct {p0, p1, p2}, Lnet/robotmedia/billing/BillingService;->a(Landroid/content/Intent;I)V

    goto :goto_0

    :pswitch_6
    invoke-direct {p0, p1, p2}, Lnet/robotmedia/billing/BillingService;->f(Landroid/content/Intent;I)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_5
        :pswitch_4
        :pswitch_2
        :pswitch_3
        :pswitch_6
    .end packed-switch
.end method

.method private d(Landroid/content/Intent;I)V
    .locals 4

    invoke-virtual {p0}, Lnet/robotmedia/billing/BillingService;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ITEM_ID"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "DEVELOPER_PAYLOAD"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lnet/robotmedia/billing/i;

    invoke-direct {v3, v0, p2, v1, v2}, Lnet/robotmedia/billing/i;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lnet/robotmedia/billing/BillingService;->b(Lnet/robotmedia/billing/d;)V

    return-void
.end method

.method private e(Landroid/content/Intent;I)V
    .locals 4

    invoke-virtual {p0}, Lnet/robotmedia/billing/BillingService;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ITEM_ID"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "DEVELOPER_PAYLOAD"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lnet/robotmedia/billing/j;

    invoke-direct {v3, v0, p2, v1, v2}, Lnet/robotmedia/billing/j;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lnet/robotmedia/billing/BillingService;->b(Lnet/robotmedia/billing/d;)V

    return-void
.end method

.method private f(Landroid/content/Intent;I)V
    .locals 4

    invoke-virtual {p0}, Lnet/robotmedia/billing/BillingService;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EXTRA_NONCE"

    const-wide/16 v2, 0x0

    invoke-virtual {p1, v1, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v1

    new-instance v3, Lnet/robotmedia/billing/l;

    invoke-direct {v3, v0, p2}, Lnet/robotmedia/billing/l;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v3, v1, v2}, Lnet/robotmedia/billing/l;->a(J)V

    invoke-direct {p0, v3}, Lnet/robotmedia/billing/BillingService;->b(Lnet/robotmedia/billing/d;)V

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public onDestroy()V
    .locals 1

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    sget-object v0, Lnet/robotmedia/billing/BillingService;->b:Lcom/a/a/a/a;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {p0, p0}, Lnet/robotmedia/billing/BillingService;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    invoke-static {p2}, Lcom/a/a/a/b;->a(Landroid/os/IBinder;)Lcom/a/a/a/a;

    move-result-object v0

    sput-object v0, Lnet/robotmedia/billing/BillingService;->b:Lcom/a/a/a/a;

    invoke-direct {p0}, Lnet/robotmedia/billing/BillingService;->c()V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lnet/robotmedia/billing/BillingService;->b:Lcom/a/a/a/a;

    return-void
.end method

.method public onStart(Landroid/content/Intent;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lnet/robotmedia/billing/BillingService;->c(Landroid/content/Intent;I)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 1

    invoke-direct {p0, p1, p3}, Lnet/robotmedia/billing/BillingService;->c(Landroid/content/Intent;I)V

    sget v0, Lnet/robotmedia/billing/c/e;->a:I

    return v0
.end method
