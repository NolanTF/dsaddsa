.class public Lcom/flurry/android/CacheSyncManager;
.super Ljava/lang/Object;


# static fields
.field private static i:Ljava/util/HashMap;


# instance fields
.field private f:Lcom/flurry/android/az;

.field private g:Lcom/flurry/android/at;

.field private h:Lcom/flurry/android/dc;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/flurry/android/CacheSyncManager;->i:Ljava/util/HashMap;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/flurry/android/CacheSyncManager;->f:Lcom/flurry/android/az;

    iput-object v0, p0, Lcom/flurry/android/CacheSyncManager;->g:Lcom/flurry/android/at;

    iput-object v0, p0, Lcom/flurry/android/CacheSyncManager;->h:Lcom/flurry/android/dc;

    sget-object v0, Lcom/flurry/android/gn;->iI:Lcom/flurry/android/gn;

    invoke-static {v0}, Lcom/flurry/android/FlurryAppCloud;->a(Lcom/flurry/android/gn;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/at;

    iput-object v0, p0, Lcom/flurry/android/CacheSyncManager;->g:Lcom/flurry/android/at;

    sget-object v0, Lcom/flurry/android/gn;->iJ:Lcom/flurry/android/gn;

    invoke-static {v0}, Lcom/flurry/android/FlurryAppCloud;->a(Lcom/flurry/android/gn;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/az;

    iput-object v0, p0, Lcom/flurry/android/CacheSyncManager;->f:Lcom/flurry/android/az;

    sget-object v0, Lcom/flurry/android/gn;->iK:Lcom/flurry/android/gn;

    invoke-static {v0}, Lcom/flurry/android/FlurryAppCloud;->a(Lcom/flurry/android/gn;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/dc;

    iput-object v0, p0, Lcom/flurry/android/CacheSyncManager;->h:Lcom/flurry/android/dc;

    return-void
.end method

.method static synthetic a(Lcom/flurry/android/CacheSyncManager;)Lcom/flurry/android/at;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/CacheSyncManager;->g:Lcom/flurry/android/at;

    return-object v0
.end method

.method static synthetic b(Lcom/flurry/android/CacheSyncManager;)Lcom/flurry/android/az;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/CacheSyncManager;->f:Lcom/flurry/android/az;

    return-object v0
.end method

.method static synthetic b()Ljava/util/HashMap;
    .locals 1

    sget-object v0, Lcom/flurry/android/CacheSyncManager;->i:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic c(Lcom/flurry/android/CacheSyncManager;)Lcom/flurry/android/dc;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/CacheSyncManager;->h:Lcom/flurry/android/dc;

    return-object v0
.end method


# virtual methods
.method final a()V
    .locals 1

    sget-object v0, Lcom/flurry/android/gn;->iI:Lcom/flurry/android/gn;

    invoke-static {v0}, Lcom/flurry/android/FlurryAppCloud;->a(Lcom/flurry/android/gn;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/at;

    iput-object v0, p0, Lcom/flurry/android/CacheSyncManager;->g:Lcom/flurry/android/at;

    sget-object v0, Lcom/flurry/android/gn;->iJ:Lcom/flurry/android/gn;

    invoke-static {v0}, Lcom/flurry/android/FlurryAppCloud;->a(Lcom/flurry/android/gn;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/az;

    iput-object v0, p0, Lcom/flurry/android/CacheSyncManager;->f:Lcom/flurry/android/az;

    sget-object v0, Lcom/flurry/android/gn;->iK:Lcom/flurry/android/gn;

    invoke-static {v0}, Lcom/flurry/android/FlurryAppCloud;->a(Lcom/flurry/android/gn;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/dc;

    iput-object v0, p0, Lcom/flurry/android/CacheSyncManager;->h:Lcom/flurry/android/dc;

    return-void
.end method

.method public checkIfDeleted(Ljava/lang/String;)Z
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/CacheSyncManager;->h:Lcom/flurry/android/dc;

    invoke-virtual {v0, p1}, Lcom/flurry/android/dc;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/CacheSyncManager;->h:Lcom/flurry/android/dc;

    invoke-virtual {v0, p1}, Lcom/flurry/android/dc;->r(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getPendingData()Lcom/flurry/android/at;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/CacheSyncManager;->g:Lcom/flurry/android/at;

    return-object v0
.end method

.method public getServerData()Lcom/flurry/android/az;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/CacheSyncManager;->f:Lcom/flurry/android/az;

    return-object v0
.end method

.method public hasRegisteredObjects()Z
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/CacheSyncManager;->h:Lcom/flurry/android/dc;

    invoke-virtual {v0}, Lcom/flurry/android/dc;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public registerDirtyObject(Ljava/lang/String;Lcom/flurry/android/AppCloudResponseHandler;I)V
    .locals 6

    const/4 v0, 0x1

    packed-switch p3, :pswitch_data_0

    :pswitch_0
    const-string v0, "CacheSyncManager"

    const-string v1, "Register Object - STATE_UP_TO_DATE or default"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    :pswitch_1
    if-eqz p2, :cond_1

    sget-object v0, Lcom/flurry/android/CacheSyncManager;->i:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    iget-object v0, p0, Lcom/flurry/android/CacheSyncManager;->h:Lcom/flurry/android/dc;

    const-string v1, "CacheDirtyOperationsDB"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "--- Insert in "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/flurry/android/dc;->cE:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " : ---"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0, p1}, Lcom/flurry/android/dc;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0, p1}, Lcom/flurry/android/dc;->s(Ljava/lang/String;)V

    :cond_2
    iget-object v1, v0, Lcom/flurry/android/dc;->cD:Lcom/flurry/android/av;

    invoke-virtual {v1}, Lcom/flurry/android/av;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    const-string v3, "objectsId"

    invoke-virtual {v2, v3, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v3, "value"

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    iget-object v0, v0, Lcom/flurry/android/dc;->cE:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3, v2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    invoke-virtual {p0}, Lcom/flurry/android/CacheSyncManager;->synchronize()V

    :goto_1
    return-void

    :pswitch_2
    iget-object v1, p0, Lcom/flurry/android/CacheSyncManager;->h:Lcom/flurry/android/dc;

    invoke-virtual {v1, p1}, Lcom/flurry/android/dc;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/flurry/android/CacheSyncManager;->h:Lcom/flurry/android/dc;

    invoke-virtual {v1, p1}, Lcom/flurry/android/dc;->r(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_3

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    const-string v1, "{code:\"400\",note:\"Object is already deleted, new one has to be created.\"}"

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcom/flurry/android/AppCloudResponse;

    invoke-direct {v1, v0}, Lcom/flurry/android/AppCloudResponse;-><init>(Lorg/json/JSONObject;)V

    invoke-interface {p2, v1}, Lcom/flurry/android/AppCloudResponseHandler;->handleResponse(Lcom/flurry/android/AppCloudResponse;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_1

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    :cond_3
    if-ne v1, v0, :cond_0

    move p3, v0

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public synchronize()V
    .locals 10

    const/4 v8, 0x0

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/flurry/android/CacheSyncManager;->h:Lcom/flurry/android/dc;

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/flurry/android/CacheSyncManager;->h:Lcom/flurry/android/dc;

    invoke-virtual {v0}, Lcom/flurry/android/dc;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v1, p0, Lcom/flurry/android/CacheSyncManager;->h:Lcom/flurry/android/dc;

    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    iget-object v0, v1, Lcom/flurry/android/dc;->cD:Lcom/flurry/android/av;

    invoke-virtual {v0}, Lcom/flurry/android/av;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iget-object v1, v1, Lcom/flurry/android/dc;->cE:Ljava/lang/String;

    move-object v3, v2

    move-object v4, v2

    move-object v5, v2

    move-object v6, v2

    move-object v7, v2

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "objectsId"

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    const-string v3, "value"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    :cond_2
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v9, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-nez v4, :cond_2

    :cond_3
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v9}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    const-string v0, "CacheSyncManager"

    const-string v1, "ERROR - STATE_UP_TO_DATE or default"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :pswitch_1
    iget-object v1, p0, Lcom/flurry/android/CacheSyncManager;->g:Lcom/flurry/android/at;

    invoke-virtual {v1, v0}, Lcom/flurry/android/at;->isUserObject(Ljava/lang/String;)Z

    move-result v6

    iget-object v1, p0, Lcom/flurry/android/CacheSyncManager;->g:Lcom/flurry/android/at;

    invoke-virtual {v1, v0}, Lcom/flurry/android/at;->getObjectById(Ljava/lang/String;)Lcom/flurry/android/caching/ObjectData;

    move-result-object v3

    if-nez v6, :cond_4

    if-nez v3, :cond_5

    :cond_4
    const-string v1, "CacheSyncManager"

    const-string v4, "create user"

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Lcom/flurry/android/caching/ObjectOperationData;

    invoke-direct {v1, v2}, Lcom/flurry/android/caching/ObjectOperationData;-><init>(Ljava/lang/String;)V

    move-object v4, v1

    :goto_1
    if-eqz v3, :cond_6

    invoke-virtual {v3}, Lcom/flurry/android/caching/ObjectData;->getKeyValues()Ljava/util/Vector;

    move-result-object v7

    move v3, v8

    :goto_2
    invoke-virtual {v7}, Ljava/util/Vector;->size()I

    move-result v1

    if-ge v3, v1, :cond_6

    invoke-virtual {v7, v3}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/http/NameValuePair;

    invoke-interface {v1}, Lorg/apache/http/NameValuePair;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v3}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/http/NameValuePair;

    invoke-interface {v1}, Lorg/apache/http/NameValuePair;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v9, v1}, Lcom/flurry/android/caching/ObjectOperationData;->addKeyValue(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v1, v3, 0x1

    move v3, v1

    goto :goto_2

    :cond_5
    const-string v1, "CacheSyncManager"

    const-string v4, "create object"

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v3}, Lcom/flurry/android/caching/ObjectData;->getCollectionName()Ljava/lang/String;

    move-result-object v4

    new-instance v1, Lcom/flurry/android/caching/ObjectOperationData;

    invoke-direct {v1, v2, v4}, Lcom/flurry/android/caching/ObjectOperationData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v4, v1

    goto :goto_1

    :cond_6
    invoke-static {}, Lcom/flurry/android/FlurryAppCloud;->C()Lcom/flurry/android/caching/CachingManager;

    move-result-object v1

    new-instance v3, Lcom/flurry/android/bc;

    invoke-direct {v3, p0, v0, v6}, Lcom/flurry/android/bc;-><init>(Lcom/flurry/android/CacheSyncManager;Ljava/lang/String;Z)V

    invoke-virtual {v1, v4, v3}, Lcom/flurry/android/caching/CachingManager;->saveOrCreateOperation(Lcom/flurry/android/caching/ObjectOperationData;Lcom/flurry/android/AppCloudResponseHandler;)V

    goto/16 :goto_0

    :pswitch_2
    iget-object v1, p0, Lcom/flurry/android/CacheSyncManager;->g:Lcom/flurry/android/at;

    invoke-virtual {v1, v0}, Lcom/flurry/android/at;->isUserObject(Ljava/lang/String;)Z

    move-result v1

    iget-object v3, p0, Lcom/flurry/android/CacheSyncManager;->g:Lcom/flurry/android/at;

    invoke-virtual {v3, v0}, Lcom/flurry/android/at;->getObjectById(Ljava/lang/String;)Lcom/flurry/android/caching/ObjectData;

    move-result-object v3

    invoke-virtual {v3}, Lcom/flurry/android/caching/ObjectData;->getId()Ljava/lang/String;

    move-result-object v4

    if-eqz v1, :cond_7

    new-instance v0, Lcom/flurry/android/caching/ObjectOperationData;

    invoke-direct {v0, v4}, Lcom/flurry/android/caching/ObjectOperationData;-><init>(Ljava/lang/String;)V

    move-object v1, v0

    :goto_3
    invoke-virtual {v3}, Lcom/flurry/android/caching/ObjectData;->getKeyValues()Ljava/util/Vector;

    move-result-object v6

    move v3, v8

    :goto_4
    invoke-virtual {v6}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_8

    invoke-virtual {v6, v3}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/NameValuePair;

    invoke-interface {v0}, Lorg/apache/http/NameValuePair;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v3}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/NameValuePair;

    invoke-interface {v0}, Lorg/apache/http/NameValuePair;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v7, v0}, Lcom/flurry/android/caching/ObjectOperationData;->addKeyValue(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_4

    :cond_7
    new-instance v0, Lcom/flurry/android/caching/ObjectOperationData;

    invoke-virtual {v3}, Lcom/flurry/android/caching/ObjectData;->getCollectionName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v4, v1}, Lcom/flurry/android/caching/ObjectOperationData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, v0

    goto :goto_3

    :cond_8
    invoke-static {}, Lcom/flurry/android/FlurryAppCloud;->C()Lcom/flurry/android/caching/CachingManager;

    move-result-object v0

    new-instance v3, Lcom/flurry/android/be;

    invoke-direct {v3, p0, v4, v6}, Lcom/flurry/android/be;-><init>(Lcom/flurry/android/CacheSyncManager;Ljava/lang/String;Ljava/util/Vector;)V

    invoke-virtual {v0, v1, v3}, Lcom/flurry/android/caching/CachingManager;->saveOrCreateOperation(Lcom/flurry/android/caching/ObjectOperationData;Lcom/flurry/android/AppCloudResponseHandler;)V

    goto/16 :goto_0

    :pswitch_3
    const-string v1, "CacheSyncManager"

    const-string v3, "STATE_DELETED"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/flurry/android/CacheSyncManager;->g:Lcom/flurry/android/at;

    invoke-virtual {v1, v0}, Lcom/flurry/android/at;->getObjectById(Ljava/lang/String;)Lcom/flurry/android/caching/ObjectData;

    move-result-object v1

    if-nez v1, :cond_9

    iget-object v1, p0, Lcom/flurry/android/CacheSyncManager;->f:Lcom/flurry/android/az;

    invoke-virtual {v1, v0}, Lcom/flurry/android/az;->getObjectById(Ljava/lang/String;)Lcom/flurry/android/caching/ObjectData;

    move-result-object v1

    if-nez v1, :cond_9

    const-string v3, "CacheSyncManager"

    const-string v4, "ERROR! on delete.., no data for ID"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    move-object v3, v1

    if-eqz v3, :cond_a

    invoke-virtual {v3}, Lcom/flurry/android/caching/ObjectData;->isObject()Z

    move-result v1

    if-eqz v1, :cond_a

    new-instance v1, Lcom/flurry/android/caching/ObjectOperationData;

    invoke-virtual {v3}, Lcom/flurry/android/caching/ObjectData;->getCollectionName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v0, v3}, Lcom/flurry/android/caching/ObjectOperationData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :goto_5
    invoke-static {}, Lcom/flurry/android/FlurryAppCloud;->C()Lcom/flurry/android/caching/CachingManager;

    move-result-object v3

    new-instance v4, Lcom/flurry/android/bg;

    invoke-direct {v4, p0, v0}, Lcom/flurry/android/bg;-><init>(Lcom/flurry/android/CacheSyncManager;Ljava/lang/String;)V

    invoke-virtual {v3, v1, v4}, Lcom/flurry/android/caching/CachingManager;->deleteOperation(Lcom/flurry/android/caching/ObjectOperationData;Lcom/flurry/android/AppCloudResponseHandler;)V

    goto/16 :goto_0

    :cond_a
    new-instance v1, Lcom/flurry/android/caching/ObjectOperationData;

    invoke-direct {v1, v0}, Lcom/flurry/android/caching/ObjectOperationData;-><init>(Ljava/lang/String;)V

    goto :goto_5

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_3
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public toStringAndPrint()V
    .locals 2

    const-string v0, "CacheSyncManager"

    const-string v1, "============PENDING DATA=================="

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/flurry/android/CacheSyncManager;->g:Lcom/flurry/android/at;

    invoke-virtual {v0}, Lcom/flurry/android/at;->aI()Ljava/lang/String;

    const-string v0, "CacheSyncManager"

    const-string v1, "============SERVER DATA=================="

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/flurry/android/CacheSyncManager;->f:Lcom/flurry/android/az;

    invoke-virtual {v0}, Lcom/flurry/android/az;->aI()Ljava/lang/String;

    const-string v0, "CacheSyncManager"

    const-string v1, "============Registered Dirty Objects=================="

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/flurry/android/CacheSyncManager;->h:Lcom/flurry/android/dc;

    invoke-virtual {v0}, Lcom/flurry/android/dc;->readAll()V

    return-void
.end method
