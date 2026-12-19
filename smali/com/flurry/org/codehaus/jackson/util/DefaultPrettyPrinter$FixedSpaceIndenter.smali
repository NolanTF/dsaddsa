.class public Lcom/flurry/org/codehaus/jackson/util/DefaultPrettyPrinter$FixedSpaceIndenter;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/flurry/org/codehaus/jackson/impl/Indenter;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isInline()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public writeIndentation(Lcom/flurry/org/codehaus/jackson/JsonGenerator;I)V
    .locals 1

    const/16 v0, 0x20

    invoke-virtual {p1, v0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeRaw(C)V

    return-void
.end method
