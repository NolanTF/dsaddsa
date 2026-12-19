.class final Lcom/flurry/android/caching/b;
.super Ljava/lang/Object;


# instance fields
.field private dk:Lcom/flurry/android/caching/m;

.field private dl:Ljava/lang/String;

.field private dm:Ljava/lang/Object;


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/flurry/android/caching/b;->dm:Ljava/lang/Object;

    return-void
.end method

.method static synthetic a(Lcom/flurry/android/caching/b;)Lcom/flurry/android/caching/m;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/caching/b;->dk:Lcom/flurry/android/caching/m;

    return-object v0
.end method

.method static synthetic a(Lcom/flurry/android/caching/b;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/caching/b;->dl:Ljava/lang/String;

    return-object p1
.end method

.method private b(Lcom/flurry/android/caching/ObjectOperationData;)Lcom/flurry/android/caching/m;
    .locals 5

    new-instance v0, Lcom/flurry/android/caching/m;

    invoke-direct {v0}, Lcom/flurry/android/caching/m;-><init>()V

    iput-object v0, p0, Lcom/flurry/android/caching/b;->dk:Lcom/flurry/android/caching/m;

    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getKeyValues()Ljava/util/Vector;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/android/caching/b;->dl:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getCollectionName()Ljava/lang/String;

    move-result-object v2

    const-string v0, "v1/"

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getExecutorType()Lcom/flurry/android/caching/ObjectData$ExecutorType;

    move-result-object v3

    sget-object v4, Lcom/flurry/android/caching/ObjectData$ExecutorType;->USER:Lcom/flurry/android/caching/ObjectData$ExecutorType;

    if-ne v3, v4, :cond_1

    const/4 v2, 0x1

    sput-boolean v2, Lcom/flurry/android/FlurryAppCloudRequestManager;->fInternalApi:Z

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "user"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    :goto_0
    iget-object v2, p0, Lcom/flurry/android/caching/b;->dl:Ljava/lang/String;

    if-nez v2, :cond_2

    new-instance v2, Lcom/flurry/android/caching/k;

    invoke-direct {v2, p0}, Lcom/flurry/android/caching/k;-><init>(Lcom/flurry/android/caching/b;)V

    invoke-static {v0, v1, v2}, Lcom/flurry/android/FlurryAppCloudRequestManager;->Post(Ljava/lang/String;Ljava/util/List;Lcom/flurry/android/AppCloudResponseHandler;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    :try_start_1
    iget-object v1, p0, Lcom/flurry/android/caching/b;->dm:Ljava/lang/Object;

    monitor-enter v1
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    iget-object v0, p0, Lcom/flurry/android/caching/b;->dm:Ljava/lang/Object;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v2, v3}, Ljava/lang/Object;->wait(J)V

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_2
    iget-object v0, p0, Lcom/flurry/android/caching/b;->dk:Lcom/flurry/android/caching/m;

    return-object v0

    :cond_1
    :try_start_3
    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getExecutorType()Lcom/flurry/android/caching/ObjectData$ExecutorType;

    move-result-object v3

    sget-object v4, Lcom/flurry/android/caching/ObjectData$ExecutorType;->OBJECT:Lcom/flurry/android/caching/ObjectData$ExecutorType;

    if-ne v3, v4, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "object/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/flurry/android/caching/b;->dl:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/flurry/android/caching/h;

    invoke-direct {v2, p0}, Lcom/flurry/android/caching/h;-><init>(Lcom/flurry/android/caching/b;)V

    invoke-static {v0, v1, v2}, Lcom/flurry/android/FlurryAppCloudRequestManager;->Put(Ljava/lang/String;Ljava/util/List;Lcom/flurry/android/AppCloudResponseHandler;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw v0
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_1

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_2
.end method

.method static synthetic b(Lcom/flurry/android/caching/b;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/caching/b;->dm:Ljava/lang/Object;

    return-object v0
.end method

.method private c(Lcom/flurry/android/caching/ObjectOperationData;)Lcom/flurry/android/caching/m;
    .locals 4

    new-instance v0, Lcom/flurry/android/caching/m;

    invoke-direct {v0}, Lcom/flurry/android/caching/m;-><init>()V

    iput-object v0, p0, Lcom/flurry/android/caching/b;->dk:Lcom/flurry/android/caching/m;

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/android/caching/b;->dl:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getCollectionName()Ljava/lang/String;

    move-result-object v1

    const-string v0, "v1/"

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getExecutorType()Lcom/flurry/android/caching/ObjectData$ExecutorType;

    move-result-object v2

    sget-object v3, Lcom/flurry/android/caching/ObjectData$ExecutorType;->USER:Lcom/flurry/android/caching/ObjectData$ExecutorType;

    if-ne v2, v3, :cond_1

    const/4 v1, 0x1

    sput-boolean v1, Lcom/flurry/android/FlurryAppCloudRequestManager;->fInternalApi:Z

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "user"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    :goto_0
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/android/caching/b;->dl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/flurry/android/caching/g;

    invoke-direct {v1, p0}, Lcom/flurry/android/caching/g;-><init>(Lcom/flurry/android/caching/b;)V

    invoke-static {v0, v1}, Lcom/flurry/android/FlurryAppCloudRequestManager;->Delete(Ljava/lang/String;Lcom/flurry/android/AppCloudResponseHandler;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    :try_start_1
    iget-object v1, p0, Lcom/flurry/android/caching/b;->dm:Ljava/lang/Object;

    monitor-enter v1
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    iget-object v0, p0, Lcom/flurry/android/caching/b;->dm:Ljava/lang/Object;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v2, v3}, Ljava/lang/Object;->wait(J)V

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_2
    iget-object v0, p0, Lcom/flurry/android/caching/b;->dk:Lcom/flurry/android/caching/m;

    return-object v0

    :cond_1
    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getExecutorType()Lcom/flurry/android/caching/ObjectData$ExecutorType;

    move-result-object v2

    sget-object v3, Lcom/flurry/android/caching/ObjectData$ExecutorType;->OBJECT:Lcom/flurry/android/caching/ObjectData$ExecutorType;

    if-ne v2, v3, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "object/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_2
.end method

.method private d(Lcom/flurry/android/caching/ObjectOperationData;)Lcom/flurry/android/caching/m;
    .locals 4

    new-instance v0, Lcom/flurry/android/caching/m;

    invoke-direct {v0}, Lcom/flurry/android/caching/m;-><init>()V

    iput-object v0, p0, Lcom/flurry/android/caching/b;->dk:Lcom/flurry/android/caching/m;

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/android/caching/b;->dl:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getCollectionName()Ljava/lang/String;

    move-result-object v1

    const-string v0, "v1/"

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getExecutorType()Lcom/flurry/android/caching/ObjectData$ExecutorType;

    move-result-object v2

    sget-object v3, Lcom/flurry/android/caching/ObjectData$ExecutorType;->USER:Lcom/flurry/android/caching/ObjectData$ExecutorType;

    if-ne v2, v3, :cond_1

    const/4 v1, 0x1

    sput-boolean v1, Lcom/flurry/android/FlurryAppCloudRequestManager;->fInternalApi:Z

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "user"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    :goto_0
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/android/caching/b;->dl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-instance v2, Lcom/flurry/android/caching/j;

    invoke-direct {v2, p0}, Lcom/flurry/android/caching/j;-><init>(Lcom/flurry/android/caching/b;)V

    invoke-static {v0, v1, v2}, Lcom/flurry/android/FlurryAppCloudRequestManager;->Get(Ljava/lang/String;Ljava/util/List;Lcom/flurry/android/AppCloudResponseHandler;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    :try_start_1
    iget-object v1, p0, Lcom/flurry/android/caching/b;->dm:Ljava/lang/Object;

    monitor-enter v1
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    iget-object v0, p0, Lcom/flurry/android/caching/b;->dm:Ljava/lang/Object;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v2, v3}, Ljava/lang/Object;->wait(J)V

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_2
    iget-object v0, p0, Lcom/flurry/android/caching/b;->dk:Lcom/flurry/android/caching/m;

    return-object v0

    :cond_1
    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getExecutorType()Lcom/flurry/android/caching/ObjectData$ExecutorType;

    move-result-object v2

    sget-object v3, Lcom/flurry/android/caching/ObjectData$ExecutorType;->OBJECT:Lcom/flurry/android/caching/ObjectData$ExecutorType;

    if-ne v2, v3, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "object/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_2
.end method

.method private e(Lcom/flurry/android/caching/ObjectOperationData;)Lcom/flurry/android/caching/m;
    .locals 7

    const/4 v2, 0x0

    new-instance v0, Lcom/flurry/android/caching/m;

    invoke-direct {v0}, Lcom/flurry/android/caching/m;-><init>()V

    iput-object v0, p0, Lcom/flurry/android/caching/b;->dk:Lcom/flurry/android/caching/m;

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getKeyValues()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/NameValuePair;

    invoke-interface {v0}, Lorg/apache/http/NameValuePair;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getKeyValues()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/NameValuePair;

    invoke-interface {v0}, Lorg/apache/http/NameValuePair;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getId()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/flurry/android/caching/b;->dl:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getCollectionName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    if-eqz v1, :cond_0

    const-string v4, ""

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    new-instance v4, Lorg/apache/http/message/BasicNameValuePair;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "increment:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v1, v0}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const-string v0, ""

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getExecutorType()Lcom/flurry/android/caching/ObjectData$ExecutorType;

    move-result-object v1

    sget-object v4, Lcom/flurry/android/caching/ObjectData$ExecutorType;->USER:Lcom/flurry/android/caching/ObjectData$ExecutorType;

    if-ne v1, v4, :cond_2

    const/4 v1, 0x1

    sput-boolean v1, Lcom/flurry/android/FlurryAppCloudRequestManager;->fInternalApi:Z

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "user"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    :goto_0
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/android/caching/b;->dl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/flurry/android/caching/i;

    invoke-direct {v1, p0}, Lcom/flurry/android/caching/i;-><init>(Lcom/flurry/android/caching/b;)V

    invoke-static {v0, v3, v1}, Lcom/flurry/android/FlurryAppCloudRequestManager;->Put(Ljava/lang/String;Ljava/util/List;Lcom/flurry/android/AppCloudResponseHandler;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    :try_start_1
    iget-object v1, p0, Lcom/flurry/android/caching/b;->dm:Ljava/lang/Object;

    monitor-enter v1
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    iget-object v0, p0, Lcom/flurry/android/caching/b;->dm:Ljava/lang/Object;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v2, v3}, Ljava/lang/Object;->wait(J)V

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_2
    iget-object v0, p0, Lcom/flurry/android/caching/b;->dk:Lcom/flurry/android/caching/m;

    return-object v0

    :cond_2
    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getExecutorType()Lcom/flurry/android/caching/ObjectData$ExecutorType;

    move-result-object v1

    sget-object v4, Lcom/flurry/android/caching/ObjectData$ExecutorType;->OBJECT:Lcom/flurry/android/caching/ObjectData$ExecutorType;

    if-ne v1, v4, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "object/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_2
.end method

.method private f(Lcom/flurry/android/caching/ObjectOperationData;)Lcom/flurry/android/caching/m;
    .locals 7

    const/4 v2, 0x0

    new-instance v0, Lcom/flurry/android/caching/m;

    invoke-direct {v0}, Lcom/flurry/android/caching/m;-><init>()V

    iput-object v0, p0, Lcom/flurry/android/caching/b;->dk:Lcom/flurry/android/caching/m;

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getKeyValues()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/NameValuePair;

    invoke-interface {v0}, Lorg/apache/http/NameValuePair;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getKeyValues()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/NameValuePair;

    invoke-interface {v0}, Lorg/apache/http/NameValuePair;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getId()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/flurry/android/caching/b;->dl:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getCollectionName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    if-eqz v1, :cond_0

    const-string v4, ""

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    new-instance v4, Lorg/apache/http/message/BasicNameValuePair;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "decrement:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v1, v0}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const-string v0, ""

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getExecutorType()Lcom/flurry/android/caching/ObjectData$ExecutorType;

    move-result-object v1

    sget-object v4, Lcom/flurry/android/caching/ObjectData$ExecutorType;->USER:Lcom/flurry/android/caching/ObjectData$ExecutorType;

    if-ne v1, v4, :cond_2

    const/4 v1, 0x1

    sput-boolean v1, Lcom/flurry/android/FlurryAppCloudRequestManager;->fInternalApi:Z

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "user"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    :goto_0
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/android/caching/b;->dl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/flurry/android/caching/f;

    invoke-direct {v1, p0}, Lcom/flurry/android/caching/f;-><init>(Lcom/flurry/android/caching/b;)V

    invoke-static {v0, v3, v1}, Lcom/flurry/android/FlurryAppCloudRequestManager;->Put(Ljava/lang/String;Ljava/util/List;Lcom/flurry/android/AppCloudResponseHandler;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    :try_start_1
    iget-object v1, p0, Lcom/flurry/android/caching/b;->dm:Ljava/lang/Object;

    monitor-enter v1
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    iget-object v0, p0, Lcom/flurry/android/caching/b;->dm:Ljava/lang/Object;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v2, v3}, Ljava/lang/Object;->wait(J)V

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_2
    iget-object v0, p0, Lcom/flurry/android/caching/b;->dk:Lcom/flurry/android/caching/m;

    return-object v0

    :cond_2
    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getExecutorType()Lcom/flurry/android/caching/ObjectData$ExecutorType;

    move-result-object v1

    sget-object v4, Lcom/flurry/android/caching/ObjectData$ExecutorType;->OBJECT:Lcom/flurry/android/caching/ObjectData$ExecutorType;

    if-ne v1, v4, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "object/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_2
.end method

.method private g(Lcom/flurry/android/caching/ObjectOperationData;)Lcom/flurry/android/caching/m;
    .locals 4

    new-instance v0, Lcom/flurry/android/caching/m;

    invoke-direct {v0}, Lcom/flurry/android/caching/m;-><init>()V

    iput-object v0, p0, Lcom/flurry/android/caching/b;->dk:Lcom/flurry/android/caching/m;

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getSearchURL()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Trestle"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Search url "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Lcom/flurry/android/caching/e;

    invoke-direct {v2, p0}, Lcom/flurry/android/caching/e;-><init>(Lcom/flurry/android/caching/b;)V

    invoke-static {v0, v1, v2}, Lcom/flurry/android/FlurryAppCloudRequestManager;->Get(Ljava/lang/String;Ljava/util/List;Lcom/flurry/android/AppCloudResponseHandler;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    :try_start_1
    iget-object v1, p0, Lcom/flurry/android/caching/b;->dm:Ljava/lang/Object;

    monitor-enter v1
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    iget-object v0, p0, Lcom/flurry/android/caching/b;->dm:Ljava/lang/Object;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v2, v3}, Ljava/lang/Object;->wait(J)V

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_1
    iget-object v0, p0, Lcom/flurry/android/caching/b;->dk:Lcom/flurry/android/caching/m;

    return-object v0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_1
.end method


# virtual methods
.method public final a(Lcom/flurry/android/caching/ObjectOperationData;)Lcom/flurry/android/caching/m;
    .locals 1

    invoke-virtual {p1}, Lcom/flurry/android/caching/ObjectOperationData;->getOperationType()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :sswitch_0
    invoke-direct {p0, p1}, Lcom/flurry/android/caching/b;->b(Lcom/flurry/android/caching/ObjectOperationData;)Lcom/flurry/android/caching/m;

    move-result-object v0

    goto :goto_0

    :sswitch_1
    invoke-direct {p0, p1}, Lcom/flurry/android/caching/b;->d(Lcom/flurry/android/caching/ObjectOperationData;)Lcom/flurry/android/caching/m;

    move-result-object v0

    goto :goto_0

    :sswitch_2
    invoke-direct {p0, p1}, Lcom/flurry/android/caching/b;->c(Lcom/flurry/android/caching/ObjectOperationData;)Lcom/flurry/android/caching/m;

    move-result-object v0

    goto :goto_0

    :sswitch_3
    invoke-direct {p0, p1}, Lcom/flurry/android/caching/b;->g(Lcom/flurry/android/caching/ObjectOperationData;)Lcom/flurry/android/caching/m;

    move-result-object v0

    goto :goto_0

    :sswitch_4
    invoke-direct {p0, p1}, Lcom/flurry/android/caching/b;->e(Lcom/flurry/android/caching/ObjectOperationData;)Lcom/flurry/android/caching/m;

    move-result-object v0

    goto :goto_0

    :sswitch_5
    invoke-direct {p0, p1}, Lcom/flurry/android/caching/b;->f(Lcom/flurry/android/caching/ObjectOperationData;)Lcom/flurry/android/caching/m;

    move-result-object v0

    goto :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_0
        0x2 -> :sswitch_1
        0x4 -> :sswitch_2
        0x8 -> :sswitch_3
        0x10 -> :sswitch_4
        0x20 -> :sswitch_5
    .end sparse-switch
.end method
