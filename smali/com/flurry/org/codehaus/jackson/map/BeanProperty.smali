.class public interface abstract Lcom/flurry/org/codehaus/jackson/map/BeanProperty;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/flurry/org/codehaus/jackson/map/util/Named;


# virtual methods
.method public abstract getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;
.end method

.method public abstract getContextAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;
.end method

.method public abstract getMember()Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedMember;
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract getType()Lcom/flurry/org/codehaus/jackson/type/JavaType;
.end method
