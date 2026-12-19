.class public abstract Lnet/robotmedia/billing/helper/b;
.super Ljava/lang/Object;

# interfaces
.implements Lnet/robotmedia/billing/n;


# instance fields
.field protected b:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/robotmedia/billing/helper/b;->b:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 3

    iget-object v0, p0, Lnet/robotmedia/billing/helper/b;->b:Landroid/app/Activity;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "net.robotmedia.billing.transactionsRestored"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public a(Ljava/lang/String;Landroid/app/PendingIntent;)V
    .locals 2

    iget-object v0, p0, Lnet/robotmedia/billing/helper/b;->b:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-static {v0, p2, v1}, Lnet/robotmedia/billing/a;->a(Landroid/app/Activity;Landroid/app/PendingIntent;Landroid/content/Intent;)V

    return-void
.end method
