.class abstract Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;
.super Lcom/flurry/org/codehaus/jackson/map/MapperConfig;


# instance fields
.field protected _featureFlags:I


# direct methods
.method protected constructor <init>(Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector;Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;Lcom/flurry/org/codehaus/jackson/map/jsontype/SubtypeResolver;Lcom/flurry/org/codehaus/jackson/map/PropertyNamingStrategy;Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;Lcom/flurry/org/codehaus/jackson/map/HandlerInstantiator;I)V
    .locals 0

    invoke-direct/range {p0 .. p7}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector;Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;Lcom/flurry/org/codehaus/jackson/map/jsontype/SubtypeResolver;Lcom/flurry/org/codehaus/jackson/map/PropertyNamingStrategy;Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;Lcom/flurry/org/codehaus/jackson/map/HandlerInstantiator;)V

    iput p8, p0, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;->_featureFlags:I

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;)V

    iget v0, p1, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;->_featureFlags:I

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;->_featureFlags:I

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;)V

    iput p2, p0, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;->_featureFlags:I

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;Lcom/flurry/org/codehaus/jackson/map/jsontype/SubtypeResolver;)V
    .locals 1

    invoke-direct {p0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;Lcom/flurry/org/codehaus/jackson/map/jsontype/SubtypeResolver;)V

    iget v0, p1, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;->_featureFlags:I

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;->_featureFlags:I

    return-void
.end method

.method static collectFeatureDefaults(Ljava/lang/Class;)I
    .locals 6

    const/4 v1, 0x0

    invoke-virtual {p0}, Ljava/lang/Class;->getEnumConstants()[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Enum;

    array-length v5, v0

    move v4, v1

    move v3, v1

    :goto_0
    if-ge v4, v5, :cond_0

    aget-object v2, v0, v4

    move-object v1, v2

    check-cast v1, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;

    invoke-interface {v1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;->enabledByDefault()Z

    move-result v1

    if-eqz v1, :cond_1

    check-cast v2, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;

    invoke-interface {v2}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;->getMask()I

    move-result v1

    or-int/2addr v1, v3

    :goto_1
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    move v3, v1

    goto :goto_0

    :cond_0
    return v3

    :cond_1
    move v1, v3

    goto :goto_1
.end method


# virtual methods
.method public disable(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;->_featureFlags:I

    invoke-interface {p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;->getMask()I

    move-result v1

    xor-int/lit8 v1, v1, -0x1

    and-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;->_featureFlags:I

    return-void
.end method

.method public enable(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;->_featureFlags:I

    invoke-interface {p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;->getMask()I

    move-result v1

    or-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;->_featureFlags:I

    return-void
.end method

.method public isEnabled(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;)Z
    .locals 2

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;->_featureFlags:I

    invoke-interface {p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;->getMask()I

    move-result v1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public set(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-eqz p2, :cond_0

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;->enable(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;)V

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;->disable(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;)V

    goto :goto_0
.end method

.method public varargs abstract with([Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;
.end method

.method public varargs abstract without([Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;
.end method
