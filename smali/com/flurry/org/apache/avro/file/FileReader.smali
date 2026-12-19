.class public interface abstract Lcom/flurry/org/apache/avro/file/FileReader;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;
.implements Ljava/lang/Iterable;
.implements Ljava/util/Iterator;


# virtual methods
.method public abstract getSchema()Lcom/flurry/org/apache/avro/Schema;
.end method

.method public abstract next(Ljava/lang/Object;)Ljava/lang/Object;
.end method

.method public abstract pastSync(J)Z
.end method

.method public abstract sync(J)V
.end method

.method public abstract tell()J
.end method
