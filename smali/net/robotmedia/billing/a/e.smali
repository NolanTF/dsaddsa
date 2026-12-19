.class public Lnet/robotmedia/billing/a/e;
.super Ljava/lang/Object;


# direct methods
.method public static declared-synchronized a(Landroid/content/Context;)Ljava/util/List;
    .locals 3

    const-class v1, Lnet/robotmedia/billing/a/e;

    monitor-enter v1

    :try_start_0
    new-instance v0, Lnet/robotmedia/billing/a/a;

    invoke-direct {v0, p0}, Lnet/robotmedia/billing/a/a;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lnet/robotmedia/billing/a/a;->b()Landroid/database/Cursor;

    move-result-object v2

    invoke-static {v2}, Lnet/robotmedia/billing/a/e;->a(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0}, Lnet/robotmedia/billing/a/a;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-object v2

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static a(Landroid/database/Cursor;)Ljava/util/List;
    .locals 2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_0

    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_0
    return-object v0

    :cond_1
    invoke-static {p0}, Lnet/robotmedia/billing/a/a;->a(Landroid/database/Cursor;)Lnet/robotmedia/billing/a/c;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public static declared-synchronized a(Landroid/content/Context;Lnet/robotmedia/billing/a/c;)V
    .locals 2

    const-class v1, Lnet/robotmedia/billing/a/e;

    monitor-enter v1

    :try_start_0
    new-instance v0, Lnet/robotmedia/billing/a/a;

    invoke-direct {v0, p0}, Lnet/robotmedia/billing/a/a;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Lnet/robotmedia/billing/a/a;->a(Lnet/robotmedia/billing/a/c;)V

    invoke-virtual {v0}, Lnet/robotmedia/billing/a/a;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static declared-synchronized b(Landroid/content/Context;Lnet/robotmedia/billing/a/c;)V
    .locals 2

    const-class v1, Lnet/robotmedia/billing/a/e;

    monitor-enter v1

    :try_start_0
    new-instance v0, Lnet/robotmedia/billing/a/a;

    invoke-direct {v0, p0}, Lnet/robotmedia/billing/a/a;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Lnet/robotmedia/billing/a/a;->b(Lnet/robotmedia/billing/a/c;)V

    invoke-virtual {v0}, Lnet/robotmedia/billing/a/a;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method
