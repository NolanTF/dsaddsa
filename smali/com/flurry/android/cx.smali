.class abstract Lcom/flurry/android/cx;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/flurry/android/AppCloudObserver;


# instance fields
.field protected mCollectionName:Ljava/lang/String;

.field protected mEmail:Ljava/lang/String;

.field protected mId:Ljava/lang/String;

.field protected mUsername:Ljava/lang/String;

.field protected paramMap:Ljava/util/HashMap;

.field protected password:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/flurry/android/cx;->mCollectionName:Ljava/lang/String;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/flurry/android/cx;->paramMap:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public containsObserver()Z
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    invoke-static {v0}, Lcom/flurry/android/r;->d(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method protected createObject(Lorg/json/JSONObject;)V
    .locals 4

    :try_start_0
    const-string v0, "_type"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "_type"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/android/cx;->mCollectionName:Ljava/lang/String;

    :cond_0
    const-string v0, "_id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "_id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-ge v0, v1, :cond_4

    invoke-virtual {p1}, Lorg/json/JSONObject;->names()Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "code"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "note"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    :cond_2
    iget-object v3, p0, Lcom/flurry/android/cx;->paramMap:Ljava/util/HashMap;

    invoke-virtual {v3, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_4
    return-void
.end method

.method protected createUser(Lorg/json/JSONObject;)V
    .locals 4

    :try_start_0
    const-string v0, "username"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "username"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/android/cx;->mUsername:Ljava/lang/String;

    :cond_0
    const-string v0, "email"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "email"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/android/cx;->mEmail:Ljava/lang/String;

    :cond_1
    const-string v0, "_id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "_id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    :cond_2
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-ge v0, v1, :cond_3

    invoke-virtual {p1}, Lorg/json/JSONObject;->names()Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/flurry/android/cx;->paramMap:Ljava/util/HashMap;

    invoke-virtual {v3, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_3
    return-void
.end method

.method protected decrement(Ljava/lang/String;Ljava/lang/String;Lcom/flurry/android/responses/AppCloudCommonOperationResponseHandler;)V
    .locals 3

    instance-of v0, p0, Lcom/flurry/android/AppCloudUser;

    if-eqz v0, :cond_0

    new-instance v0, Lcom/flurry/android/caching/ObjectOperationData;

    iget-object v1, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/flurry/android/caching/ObjectOperationData;-><init>(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {v0, p1, p2}, Lcom/flurry/android/caching/ObjectOperationData;->addKeyValue(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/flurry/android/FlurryAppCloud;->C()Lcom/flurry/android/caching/CachingManager;

    move-result-object v1

    new-instance v2, Lcom/flurry/android/fv;

    invoke-direct {v2, p0, p3}, Lcom/flurry/android/fv;-><init>(Lcom/flurry/android/cx;Lcom/flurry/android/responses/AppCloudCommonOperationResponseHandler;)V

    invoke-virtual {v1, v0, v2}, Lcom/flurry/android/caching/CachingManager;->decrementOperation(Lcom/flurry/android/caching/ObjectOperationData;Lcom/flurry/android/AppCloudResponseHandler;)V

    return-void

    :cond_0
    new-instance v0, Lcom/flurry/android/caching/ObjectOperationData;

    iget-object v1, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    iget-object v2, p0, Lcom/flurry/android/cx;->mCollectionName:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/flurry/android/caching/ObjectOperationData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method protected delete(Lcom/flurry/android/AppCloudResponseHandler;)V
    .locals 4

    instance-of v1, p0, Lcom/flurry/android/AppCloudUser;

    if-eqz v1, :cond_0

    new-instance v0, Lcom/flurry/android/caching/ObjectData;

    iget-object v2, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    invoke-direct {v0, v2}, Lcom/flurry/android/caching/ObjectData;-><init>(Ljava/lang/String;)V

    :goto_0
    invoke-static {}, Lcom/flurry/android/FlurryAppCloud;->E()Lcom/flurry/android/fk;

    move-result-object v2

    new-instance v3, Lcom/flurry/android/gb;

    invoke-direct {v3, p0, v1, p1}, Lcom/flurry/android/gb;-><init>(Lcom/flurry/android/cx;ZLcom/flurry/android/AppCloudResponseHandler;)V

    invoke-virtual {v2, v0, v3}, Lcom/flurry/android/fk;->c(Lcom/flurry/android/caching/ObjectData;Lcom/flurry/android/AppCloudResponseHandler;)V

    return-void

    :cond_0
    new-instance v0, Lcom/flurry/android/caching/ObjectData;

    iget-object v2, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    iget-object v3, p0, Lcom/flurry/android/cx;->mCollectionName:Ljava/lang/String;

    invoke-direct {v0, v2, v3}, Lcom/flurry/android/caching/ObjectData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public get(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v1, 0x0

    :try_start_0
    iget-object v0, p0, Lcom/flurry/android/cx;->paramMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/cx;->paramMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-object v0

    :cond_0
    move-object v0, v1

    goto :goto_0

    :catch_0
    move-exception v0

    move-object v0, v1

    goto :goto_0
.end method

.method public getFloat(Ljava/lang/String;)F
    .locals 2

    const/4 v1, 0x0

    :try_start_0
    iget-object v0, p0, Lcom/flurry/android/cx;->paramMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/cx;->paramMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0

    :catch_0
    move-exception v0

    move v0, v1

    goto :goto_0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    return-object v0
.end method

.method public getInt(Ljava/lang/String;)I
    .locals 2

    const/4 v1, 0x0

    :try_start_0
    iget-object v0, p0, Lcom/flurry/android/cx;->paramMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/cx;->paramMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0

    :catch_0
    move-exception v0

    move v0, v1

    goto :goto_0
.end method

.method public getKeyValues()Ljava/util/Vector;
    .locals 5

    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    iget-object v0, p0, Lcom/flurry/android/cx;->paramMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v4, "_"

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "username"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "email"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "code"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "note"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v4, Lorg/apache/http/message/BasicNameValuePair;

    invoke-direct {v4, v1, v0}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v2
.end method

.method protected getObjectOrUser(Lcom/flurry/android/AppCloudResponseHandler;)V
    .locals 4

    instance-of v1, p0, Lcom/flurry/android/AppCloudUser;

    if-eqz v1, :cond_0

    new-instance v0, Lcom/flurry/android/caching/ObjectData;

    iget-object v2, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    invoke-direct {v0, v2}, Lcom/flurry/android/caching/ObjectData;-><init>(Ljava/lang/String;)V

    :goto_0
    :try_start_0
    invoke-static {}, Lcom/flurry/android/FlurryAppCloud;->E()Lcom/flurry/android/fk;

    move-result-object v2

    new-instance v3, Lcom/flurry/android/fy;

    invoke-direct {v3, p0, p1, v1}, Lcom/flurry/android/fy;-><init>(Lcom/flurry/android/cx;Lcom/flurry/android/AppCloudResponseHandler;Z)V

    invoke-virtual {v2, v0, v3}, Lcom/flurry/android/fk;->d(Lcom/flurry/android/caching/ObjectData;Lcom/flurry/android/AppCloudResponseHandler;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    return-void

    :cond_0
    new-instance v0, Lcom/flurry/android/caching/ObjectData;

    iget-object v2, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    iget-object v3, p0, Lcom/flurry/android/cx;->mCollectionName:Ljava/lang/String;

    invoke-direct {v0, v2, v3}, Lcom/flurry/android/caching/ObjectData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1
.end method

.method protected increment(Ljava/lang/String;Ljava/lang/String;Lcom/flurry/android/responses/AppCloudCommonOperationResponseHandler;)V
    .locals 3

    instance-of v0, p0, Lcom/flurry/android/AppCloudUser;

    if-eqz v0, :cond_0

    new-instance v0, Lcom/flurry/android/caching/ObjectOperationData;

    iget-object v1, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/flurry/android/caching/ObjectOperationData;-><init>(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {v0, p1, p2}, Lcom/flurry/android/caching/ObjectOperationData;->addKeyValue(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/flurry/android/FlurryAppCloud;->C()Lcom/flurry/android/caching/CachingManager;

    move-result-object v1

    new-instance v2, Lcom/flurry/android/ga;

    invoke-direct {v2, p0, p3}, Lcom/flurry/android/ga;-><init>(Lcom/flurry/android/cx;Lcom/flurry/android/responses/AppCloudCommonOperationResponseHandler;)V

    invoke-virtual {v1, v0, v2}, Lcom/flurry/android/caching/CachingManager;->incrementOperation(Lcom/flurry/android/caching/ObjectOperationData;Lcom/flurry/android/AppCloudResponseHandler;)V

    return-void

    :cond_0
    new-instance v0, Lcom/flurry/android/caching/ObjectOperationData;

    iget-object v1, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    iget-object v2, p0, Lcom/flurry/android/cx;->mCollectionName:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/flurry/android/caching/ObjectOperationData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public isAutoSyncEnabled()Z
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    invoke-static {v0}, Lcom/flurry/android/r;->e(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method final q(Ljava/lang/String;)V
    .locals 6

    const/4 v3, 0x0

    const/4 v2, 0x0

    invoke-static {}, Lcom/flurry/android/FlurryAppCloud;->D()Lcom/flurry/android/CacheSyncManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/android/CacheSyncManager;->getPendingData()Lcom/flurry/android/at;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/flurry/android/at;->x(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {}, Lcom/flurry/android/FlurryAppCloud;->D()Lcom/flurry/android/CacheSyncManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/android/CacheSyncManager;->getPendingData()Lcom/flurry/android/at;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/flurry/android/at;->getObjectById(Ljava/lang/String;)Lcom/flurry/android/caching/ObjectData;

    move-result-object v0

    move-object v1, v0

    :goto_0
    invoke-static {}, Lcom/flurry/android/FlurryAppCloud;->D()Lcom/flurry/android/CacheSyncManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/android/CacheSyncManager;->getServerData()Lcom/flurry/android/az;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/flurry/android/az;->x(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Lcom/flurry/android/FlurryAppCloud;->D()Lcom/flurry/android/CacheSyncManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/android/CacheSyncManager;->getServerData()Lcom/flurry/android/az;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/flurry/android/az;->getObjectById(Ljava/lang/String;)Lcom/flurry/android/caching/ObjectData;

    move-result-object v0

    move-object v4, v0

    :goto_1
    if-nez v1, :cond_1

    if-nez v4, :cond_1

    :cond_0
    return-void

    :cond_1
    if-eqz v4, :cond_2

    invoke-virtual {v4}, Lcom/flurry/android/caching/ObjectData;->getCollectionName()Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/flurry/android/caching/ObjectData;->getCollectionName()Ljava/lang/String;

    :cond_3
    invoke-virtual {p0, p1}, Lcom/flurry/android/cx;->setId(Ljava/lang/String;)V

    if-eqz v4, :cond_4

    move v2, v3

    :goto_2
    invoke-virtual {v4}, Lcom/flurry/android/caching/ObjectData;->getKeyValues()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_4

    invoke-virtual {v4}, Lcom/flurry/android/caching/ObjectData;->getKeyValues()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/NameValuePair;

    invoke-interface {v0}, Lorg/apache/http/NameValuePair;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Lcom/flurry/android/caching/ObjectData;->getKeyValues()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/NameValuePair;

    invoke-interface {v0}, Lorg/apache/http/NameValuePair;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v5, v0}, Lcom/flurry/android/cx;->set(Ljava/lang/String;Ljava/lang/Object;)V

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_2

    :cond_4
    if-eqz v1, :cond_0

    :goto_3
    invoke-virtual {v1}, Lcom/flurry/android/caching/ObjectData;->getKeyValues()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_0

    invoke-virtual {v1}, Lcom/flurry/android/caching/ObjectData;->getKeyValues()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/NameValuePair;

    invoke-interface {v0}, Lorg/apache/http/NameValuePair;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/flurry/android/caching/ObjectData;->getKeyValues()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/NameValuePair;

    invoke-interface {v0}, Lorg/apache/http/NameValuePair;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Lcom/flurry/android/cx;->set(Ljava/lang/String;Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_5
    move-object v4, v2

    goto :goto_1

    :cond_6
    move-object v1, v2

    goto/16 :goto_0
.end method

.method public removeAllObservers()Z
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    invoke-static {v0}, Lcom/flurry/android/r;->a(Ljava/lang/String;)Z

    move-result v0

    goto :goto_0
.end method

.method public removeObserver(Lcom/flurry/android/AppCloudValueUpdateHandler;)Z
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/flurry/android/r;->a(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0
.end method

.method public removeObserverForKey(Ljava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/flurry/android/r;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    goto :goto_0
.end method

.method public saveOrCreateWithCompletionHandler(Lcom/flurry/android/responses/AppCloudApplyOperationResonseHandler;)V
    .locals 5

    instance-of v1, p0, Lcom/flurry/android/AppCloudUser;

    if-eqz v1, :cond_3

    new-instance v0, Lcom/flurry/android/caching/ObjectData;

    iget-object v2, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    invoke-direct {v0, v2}, Lcom/flurry/android/caching/ObjectData;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/flurry/android/cx;->getKeyValues()Ljava/util/Vector;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/flurry/android/caching/ObjectData;->setKeyValues(Ljava/util/Vector;)V

    iget-object v2, p0, Lcom/flurry/android/cx;->mUsername:Ljava/lang/String;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/flurry/android/cx;->mUsername:Ljava/lang/String;

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "username"

    iget-object v3, p0, Lcom/flurry/android/cx;->mUsername:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lcom/flurry/android/caching/ObjectData;->addKeyValue(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v2, p0, Lcom/flurry/android/cx;->password:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/flurry/android/cx;->password:Ljava/lang/String;

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "password"

    iget-object v3, p0, Lcom/flurry/android/cx;->password:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lcom/flurry/android/caching/ObjectData;->addKeyValue(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iget-object v2, p0, Lcom/flurry/android/cx;->mEmail:Ljava/lang/String;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/flurry/android/cx;->mEmail:Ljava/lang/String;

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "email"

    iget-object v3, p0, Lcom/flurry/android/cx;->mEmail:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lcom/flurry/android/caching/ObjectData;->addKeyValue(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    iget-object v2, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    if-eqz v1, :cond_5

    new-instance v2, Lcom/flurry/android/caching/ObjectOperationData;

    const/4 v1, 0x0

    invoke-direct {v2, v1}, Lcom/flurry/android/caching/ObjectOperationData;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/flurry/android/caching/ObjectData;->getKeyValues()Ljava/util/Vector;

    move-result-object v3

    const/4 v0, 0x0

    move v1, v0

    :goto_1
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_4

    invoke-virtual {v3, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/NameValuePair;

    invoke-interface {v0}, Lorg/apache/http/NameValuePair;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/NameValuePair;

    invoke-interface {v0}, Lorg/apache/http/NameValuePair;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v4, v0}, Lcom/flurry/android/caching/ObjectOperationData;->addKeyValue(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_3
    new-instance v0, Lcom/flurry/android/caching/ObjectData;

    iget-object v2, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    iget-object v3, p0, Lcom/flurry/android/cx;->mCollectionName:Ljava/lang/String;

    invoke-direct {v0, v2, v3}, Lcom/flurry/android/caching/ObjectData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/flurry/android/cx;->getKeyValues()Ljava/util/Vector;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/flurry/android/caching/ObjectData;->setKeyValues(Ljava/util/Vector;)V

    goto :goto_0

    :cond_4
    invoke-static {}, Lcom/flurry/android/FlurryAppCloud;->C()Lcom/flurry/android/caching/CachingManager;

    move-result-object v0

    new-instance v1, Lcom/flurry/android/ge;

    invoke-direct {v1, p0, p1}, Lcom/flurry/android/ge;-><init>(Lcom/flurry/android/cx;Lcom/flurry/android/responses/AppCloudApplyOperationResonseHandler;)V

    invoke-virtual {v0, v2, v1}, Lcom/flurry/android/caching/CachingManager;->saveOrCreateOperation(Lcom/flurry/android/caching/ObjectOperationData;Lcom/flurry/android/AppCloudResponseHandler;)V

    :goto_2
    return-void

    :cond_5
    invoke-static {}, Lcom/flurry/android/FlurryAppCloud;->E()Lcom/flurry/android/fk;

    move-result-object v1

    new-instance v2, Lcom/flurry/android/gd;

    invoke-direct {v2, p0, p1}, Lcom/flurry/android/gd;-><init>(Lcom/flurry/android/cx;Lcom/flurry/android/responses/AppCloudApplyOperationResonseHandler;)V

    invoke-virtual {v1, v0, v2}, Lcom/flurry/android/fk;->a(Lcom/flurry/android/caching/ObjectData;Lcom/flurry/android/AppCloudResponseHandler;)V

    goto :goto_2

    :cond_6
    invoke-static {}, Lcom/flurry/android/FlurryAppCloud;->E()Lcom/flurry/android/fk;

    move-result-object v1

    new-instance v2, Lcom/flurry/android/fz;

    invoke-direct {v2, p1}, Lcom/flurry/android/fz;-><init>(Lcom/flurry/android/responses/AppCloudApplyOperationResonseHandler;)V

    invoke-virtual {v1, v0, v2}, Lcom/flurry/android/fk;->b(Lcom/flurry/android/caching/ObjectData;Lcom/flurry/android/AppCloudResponseHandler;)V

    goto :goto_2
.end method

.method public saveToCache()V
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p0}, Lcom/flurry/android/cx;->getKeyValues()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    invoke-virtual {p0}, Lcom/flurry/android/cx;->getKeyValues()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/NameValuePair;

    invoke-interface {v0}, Lorg/apache/http/NameValuePair;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/flurry/android/cx;->getKeyValues()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/NameValuePair;

    invoke-interface {v0}, Lorg/apache/http/NameValuePair;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/flurry/android/FlurryAppCloud;->D()Lcom/flurry/android/CacheSyncManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/flurry/android/CacheSyncManager;->getServerData()Lcom/flurry/android/az;

    move-result-object v3

    iget-object v4, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    iget-object v5, p0, Lcom/flurry/android/cx;->mCollectionName:Ljava/lang/String;

    invoke-virtual {v3, v2, v0, v4, v5}, Lcom/flurry/android/az;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public set(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 2

    const-string v0, "code"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "note"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/flurry/android/cx;->paramMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/flurry/android/cx;->paramMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/flurry/android/cx;->paramMap:Ljava/util/HashMap;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/flurry/android/cx;->paramMap:Ljava/util/HashMap;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method public setAutoSyncEnabled(Z)Z
    .locals 1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    invoke-static {v0}, Lcom/flurry/android/r;->b(Ljava/lang/String;)Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    invoke-static {v0}, Lcom/flurry/android/r;->c(Ljava/lang/String;)Z

    move-result v0

    goto :goto_0
.end method

.method protected setId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    const-string v0, ""

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "id : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/android/cx;->mId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ; "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/flurry/android/cx;->getKeyValues()Ljava/util/Vector;

    move-result-object v3

    const/4 v0, 0x0

    move v4, v0

    move-object v0, v1

    move v1, v4

    :goto_0
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n( key : value ) = ( "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v3, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/NameValuePair;

    invoke-interface {v0}, Lorg/apache/http/NameValuePair;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v3, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/NameValuePair;

    invoke-interface {v0}, Lorg/apache/http/NameValuePair;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " )"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    move-object v0, v2

    goto :goto_0

    :cond_0
    return-object v0
.end method
