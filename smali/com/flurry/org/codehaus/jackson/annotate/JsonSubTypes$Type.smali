.class public interface abstract annotation Lcom/flurry/org/codehaus/jackson/annotate/JsonSubTypes$Type;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Lcom/flurry/org/codehaus/jackson/annotate/JsonSubTypes$Type;
        name = ""
    .end subannotation
.end annotation


# virtual methods
.method public abstract name()Ljava/lang/String;
.end method

.method public abstract value()Ljava/lang/Class;
.end method
