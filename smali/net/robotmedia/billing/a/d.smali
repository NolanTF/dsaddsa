.class public final enum Lnet/robotmedia/billing/a/d;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lnet/robotmedia/billing/a/d;

.field public static final enum b:Lnet/robotmedia/billing/a/d;

.field public static final enum c:Lnet/robotmedia/billing/a/d;

.field public static final enum d:Lnet/robotmedia/billing/a/d;

.field private static final synthetic e:[Lnet/robotmedia/billing/a/d;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Lnet/robotmedia/billing/a/d;

    const-string v1, "PURCHASED"

    invoke-direct {v0, v1, v2}, Lnet/robotmedia/billing/a/d;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/a/d;->a:Lnet/robotmedia/billing/a/d;

    new-instance v0, Lnet/robotmedia/billing/a/d;

    const-string v1, "CANCELLED"

    invoke-direct {v0, v1, v3}, Lnet/robotmedia/billing/a/d;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/a/d;->b:Lnet/robotmedia/billing/a/d;

    new-instance v0, Lnet/robotmedia/billing/a/d;

    const-string v1, "REFUNDED"

    invoke-direct {v0, v1, v4}, Lnet/robotmedia/billing/a/d;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/a/d;->c:Lnet/robotmedia/billing/a/d;

    new-instance v0, Lnet/robotmedia/billing/a/d;

    const-string v1, "EXPIRED"

    invoke-direct {v0, v1, v5}, Lnet/robotmedia/billing/a/d;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/a/d;->d:Lnet/robotmedia/billing/a/d;

    const/4 v0, 0x4

    new-array v0, v0, [Lnet/robotmedia/billing/a/d;

    sget-object v1, Lnet/robotmedia/billing/a/d;->a:Lnet/robotmedia/billing/a/d;

    aput-object v1, v0, v2

    sget-object v1, Lnet/robotmedia/billing/a/d;->b:Lnet/robotmedia/billing/a/d;

    aput-object v1, v0, v3

    sget-object v1, Lnet/robotmedia/billing/a/d;->c:Lnet/robotmedia/billing/a/d;

    aput-object v1, v0, v4

    sget-object v1, Lnet/robotmedia/billing/a/d;->d:Lnet/robotmedia/billing/a/d;

    aput-object v1, v0, v5

    sput-object v0, Lnet/robotmedia/billing/a/d;->e:[Lnet/robotmedia/billing/a/d;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static a(I)Lnet/robotmedia/billing/a/d;
    .locals 2

    invoke-static {}, Lnet/robotmedia/billing/a/d;->values()[Lnet/robotmedia/billing/a/d;

    move-result-object v0

    if-ltz p0, :cond_0

    array-length v1, v0

    if-lt p0, v1, :cond_1

    :cond_0
    sget-object v0, Lnet/robotmedia/billing/a/d;->b:Lnet/robotmedia/billing/a/d;

    :goto_0
    return-object v0

    :cond_1
    aget-object v0, v0, p0

    goto :goto_0
.end method

.method public static valueOf(Ljava/lang/String;)Lnet/robotmedia/billing/a/d;
    .locals 1

    const-class v0, Lnet/robotmedia/billing/a/d;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lnet/robotmedia/billing/a/d;

    return-object v0
.end method

.method public static values()[Lnet/robotmedia/billing/a/d;
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lnet/robotmedia/billing/a/d;->e:[Lnet/robotmedia/billing/a/d;

    array-length v1, v0

    new-array v2, v1, [Lnet/robotmedia/billing/a/d;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
