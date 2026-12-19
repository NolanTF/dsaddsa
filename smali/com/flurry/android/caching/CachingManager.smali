.class public Lcom/flurry/android/caching/CachingManager;
.super Ljava/lang/Object;


# instance fields
.field private eD:Ljava/util/concurrent/ExecutorService;

.field private gs:Lcom/flurry/android/caching/n;

.field private gt:Lcom/flurry/android/caching/l;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/flurry/android/caching/n;

    invoke-direct {v0}, Lcom/flurry/android/caching/n;-><init>()V

    iput-object v0, p0, Lcom/flurry/android/caching/CachingManager;->gs:Lcom/flurry/android/caching/n;

    new-instance v0, Lcom/flurry/android/caching/l;

    invoke-direct {v0, p1}, Lcom/flurry/android/caching/l;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/flurry/android/caching/CachingManager;->gt:Lcom/flurry/android/caching/l;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/android/caching/CachingManager;->eD:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method static synthetic a(Lcom/flurry/android/caching/CachingManager;)Lcom/flurry/android/caching/n;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/caching/CachingManager;->gs:Lcom/flurry/android/caching/n;

    return-object v0
.end method

.method static synthetic b(Lcom/flurry/android/caching/CachingManager;)Lcom/flurry/android/caching/l;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/caching/CachingManager;->gt:Lcom/flurry/android/caching/l;

    return-object v0
.end method


# virtual methods
.method public decrementOperation(Lcom/flurry/android/caching/ObjectOperationData;Lcom/flurry/android/AppCloudResponseHandler;)V
    .locals 2

    const/16 v0, 0x20

    invoke-virtual {p1, v0}, Lcom/flurry/android/caching/ObjectOperationData;->setOperationType(I)V

    iget-object v0, p0, Lcom/flurry/android/caching/CachingManager;->gs:Lcom/flurry/android/caching/n;

    invoke-virtual {v0, p1}, Lcom/flurry/android/caching/n;->j(Lcom/flurry/android/caching/ObjectOperationData;)V

    iget-object v0, p0, Lcom/flurry/android/caching/CachingManager;->eD:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/flurry/android/caching/a;

    invoke-direct {v1, p0, p2}, Lcom/flurry/android/caching/a;-><init>(Lcom/flurry/android/caching/CachingManager;Lcom/flurry/android/AppCloudResponseHandler;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public deleteOperation(Lcom/flurry/android/caching/ObjectOperationData;Lcom/flurry/android/AppCloudResponseHandler;)V
    .locals 2

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/flurry/android/caching/ObjectOperationData;->setOperationType(I)V

    iget-object v0, p0, Lcom/flurry/android/caching/CachingManager;->gs:Lcom/flurry/android/caching/n;

    invoke-virtual {v0, p1}, Lcom/flurry/android/caching/n;->j(Lcom/flurry/android/caching/ObjectOperationData;)V

    iget-object v0, p0, Lcom/flurry/android/caching/CachingManager;->eD:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/flurry/android/caching/a;

    invoke-direct {v1, p0, p2}, Lcom/flurry/android/caching/a;-><init>(Lcom/flurry/android/caching/CachingManager;Lcom/flurry/android/AppCloudResponseHandler;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public getOperation(Lcom/flurry/android/caching/ObjectOperationData;Lcom/flurry/android/AppCloudResponseHandler;)V
    .locals 2

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lcom/flurry/android/caching/ObjectOperationData;->setOperationType(I)V

    iget-object v0, p0, Lcom/flurry/android/caching/CachingManager;->gs:Lcom/flurry/android/caching/n;

    invoke-virtual {v0, p1}, Lcom/flurry/android/caching/n;->j(Lcom/flurry/android/caching/ObjectOperationData;)V

    iget-object v0, p0, Lcom/flurry/android/caching/CachingManager;->eD:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/flurry/android/caching/a;

    invoke-direct {v1, p0, p2}, Lcom/flurry/android/caching/a;-><init>(Lcom/flurry/android/caching/CachingManager;Lcom/flurry/android/AppCloudResponseHandler;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public incrementOperation(Lcom/flurry/android/caching/ObjectOperationData;Lcom/flurry/android/AppCloudResponseHandler;)V
    .locals 2

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Lcom/flurry/android/caching/ObjectOperationData;->setOperationType(I)V

    iget-object v0, p0, Lcom/flurry/android/caching/CachingManager;->gs:Lcom/flurry/android/caching/n;

    invoke-virtual {v0, p1}, Lcom/flurry/android/caching/n;->j(Lcom/flurry/android/caching/ObjectOperationData;)V

    iget-object v0, p0, Lcom/flurry/android/caching/CachingManager;->eD:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/flurry/android/caching/a;

    invoke-direct {v1, p0, p2}, Lcom/flurry/android/caching/a;-><init>(Lcom/flurry/android/caching/CachingManager;Lcom/flurry/android/AppCloudResponseHandler;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public saveOrCreateOperation(Lcom/flurry/android/caching/ObjectOperationData;Lcom/flurry/android/AppCloudResponseHandler;)V
    .locals 2

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/flurry/android/caching/ObjectOperationData;->setOperationType(I)V

    iget-object v0, p0, Lcom/flurry/android/caching/CachingManager;->gs:Lcom/flurry/android/caching/n;

    invoke-virtual {v0, p1}, Lcom/flurry/android/caching/n;->j(Lcom/flurry/android/caching/ObjectOperationData;)V

    iget-object v0, p0, Lcom/flurry/android/caching/CachingManager;->eD:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/flurry/android/caching/a;

    invoke-direct {v1, p0, p2}, Lcom/flurry/android/caching/a;-><init>(Lcom/flurry/android/caching/CachingManager;Lcom/flurry/android/AppCloudResponseHandler;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public searchOperation(Lcom/flurry/android/caching/ObjectOperationData;Lcom/flurry/android/AppCloudResponseHandler;)V
    .locals 2

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/flurry/android/caching/ObjectOperationData;->setOperationType(I)V

    iget-object v0, p0, Lcom/flurry/android/caching/CachingManager;->gs:Lcom/flurry/android/caching/n;

    invoke-virtual {v0, p1}, Lcom/flurry/android/caching/n;->j(Lcom/flurry/android/caching/ObjectOperationData;)V

    iget-object v0, p0, Lcom/flurry/android/caching/CachingManager;->eD:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/flurry/android/caching/a;

    invoke-direct {v1, p0, p2}, Lcom/flurry/android/caching/a;-><init>(Lcom/flurry/android/caching/CachingManager;Lcom/flurry/android/AppCloudResponseHandler;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method
