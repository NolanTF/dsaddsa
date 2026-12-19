.class public Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;
.super Lcom/flurry/org/apache/avro/io/parsing/Symbol;


# instance fields
.field public final size:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    sget-object v0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;->EXPLICIT_ACTION:Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/io/parsing/Symbol;-><init>(Lcom/flurry/org/apache/avro/io/parsing/Symbol$Kind;)V

    iput p1, p0, Lcom/flurry/org/apache/avro/io/parsing/Symbol$IntCheckAction;->size:I

    return-void
.end method
