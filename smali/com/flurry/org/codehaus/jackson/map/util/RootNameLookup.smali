.class public Lcom/flurry/org/codehaus/jackson/map/util/RootNameLookup;
.super Ljava/lang/Object;


# instance fields
.field protected _rootNames:Lcom/flurry/org/codehaus/jackson/map/util/LRUMap;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public findRootName(Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/MapperConfig;)Lcom/flurry/org/codehaus/jackson/io/SerializedString;
    .locals 1

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->getRawClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Lcom/flurry/org/codehaus/jackson/map/util/RootNameLookup;->findRootName(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/MapperConfig;)Lcom/flurry/org/codehaus/jackson/io/SerializedString;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized findRootName(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/MapperConfig;)Lcom/flurry/org/codehaus/jackson/io/SerializedString;
    .locals 4

    monitor-enter p0

    :try_start_0
    new-instance v2, Lcom/flurry/org/codehaus/jackson/map/type/ClassKey;

    invoke-direct {v2, p1}, Lcom/flurry/org/codehaus/jackson/map/type/ClassKey;-><init>(Ljava/lang/Class;)V

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/util/RootNameLookup;->_rootNames:Lcom/flurry/org/codehaus/jackson/map/util/LRUMap;

    if-nez v0, :cond_1

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/util/LRUMap;

    const/16 v1, 0x14

    const/16 v3, 0xc8

    invoke-direct {v0, v1, v3}, Lcom/flurry/org/codehaus/jackson/map/util/LRUMap;-><init>(II)V

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/util/RootNameLookup;->_rootNames:Lcom/flurry/org/codehaus/jackson/map/util/LRUMap;

    :cond_0
    invoke-virtual {p2, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig;->introspectClassAnnotations(Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/map/BeanDescription;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig;->getAnnotationIntrospector()Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;

    move-result-object v1

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;->getClassInfo()Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;->findRootName(Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    :goto_0
    new-instance v0, Lcom/flurry/org/codehaus/jackson/io/SerializedString;

    invoke-direct {v0, v1}, Lcom/flurry/org/codehaus/jackson/io/SerializedString;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/util/RootNameLookup;->_rootNames:Lcom/flurry/org/codehaus/jackson/map/util/LRUMap;

    invoke-virtual {v1, v2, v0}, Lcom/flurry/org/codehaus/jackson/map/util/LRUMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    monitor-exit p0

    return-object v0

    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/util/RootNameLookup;->_rootNames:Lcom/flurry/org/codehaus/jackson/map/util/LRUMap;

    invoke-virtual {v0, v2}, Lcom/flurry/org/codehaus/jackson/map/util/LRUMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/codehaus/jackson/io/SerializedString;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_0

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_2
    move-object v1, v0

    goto :goto_0
.end method
