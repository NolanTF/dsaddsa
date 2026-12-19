.class public abstract Lcom/flurry/org/codehaus/jackson/map/BeanDescription;
.super Ljava/lang/Object;


# instance fields
.field protected final _type:Lcom/flurry/org/codehaus/jackson/type/JavaType;


# direct methods
.method protected constructor <init>(Lcom/flurry/org/codehaus/jackson/type/JavaType;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/map/BeanDescription;->_type:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    return-void
.end method


# virtual methods
.method public abstract bindingsForBeanType()Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;
.end method

.method public abstract findAnyGetter()Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedMethod;
.end method

.method public abstract findAnySetter()Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedMethod;
.end method

.method public abstract findDefaultConstructor()Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedConstructor;
.end method

.method public abstract findDeserializableFields(Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;Ljava/util/Collection;)Ljava/util/LinkedHashMap;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract findGetters(Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;Ljava/util/Collection;)Ljava/util/LinkedHashMap;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract findInjectables()Ljava/util/Map;
.end method

.method public abstract findJsonValueMethod()Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedMethod;
.end method

.method public abstract findProperties()Ljava/util/List;
.end method

.method public abstract findSerializableFields(Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;Ljava/util/Collection;)Ljava/util/Map;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract findSetters(Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;)Ljava/util/LinkedHashMap;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public getBeanClass()Ljava/lang/Class;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/BeanDescription;->_type:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->getRawClass()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public abstract getClassAnnotations()Lcom/flurry/org/codehaus/jackson/map/util/Annotations;
.end method

.method public abstract getClassInfo()Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;
.end method

.method public abstract getIgnoredPropertyNames()Ljava/util/Set;
.end method

.method public getType()Lcom/flurry/org/codehaus/jackson/type/JavaType;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/BeanDescription;->_type:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    return-object v0
.end method

.method public abstract hasKnownClassAnnotations()Z
.end method

.method public abstract resolveType(Ljava/lang/reflect/Type;)Lcom/flurry/org/codehaus/jackson/type/JavaType;
.end method
