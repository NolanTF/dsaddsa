.class public final enum Lnet/robotmedia/billing/b;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lnet/robotmedia/billing/b;

.field public static final enum b:Lnet/robotmedia/billing/b;

.field public static final enum c:Lnet/robotmedia/billing/b;

.field private static final synthetic d:[Lnet/robotmedia/billing/b;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Lnet/robotmedia/billing/b;

    const-string v1, "UNKNOWN"

    invoke-direct {v0, v1, v2}, Lnet/robotmedia/billing/b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/b;->a:Lnet/robotmedia/billing/b;

    new-instance v0, Lnet/robotmedia/billing/b;

    const-string v1, "SUPPORTED"

    invoke-direct {v0, v1, v3}, Lnet/robotmedia/billing/b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/b;->b:Lnet/robotmedia/billing/b;

    new-instance v0, Lnet/robotmedia/billing/b;

    const-string v1, "UNSUPPORTED"

    invoke-direct {v0, v1, v4}, Lnet/robotmedia/billing/b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/b;->c:Lnet/robotmedia/billing/b;

    const/4 v0, 0x3

    new-array v0, v0, [Lnet/robotmedia/billing/b;

    sget-object v1, Lnet/robotmedia/billing/b;->a:Lnet/robotmedia/billing/b;

    aput-object v1, v0, v2

    sget-object v1, Lnet/robotmedia/billing/b;->b:Lnet/robotmedia/billing/b;

    aput-object v1, v0, v3

    sget-object v1, Lnet/robotmedia/billing/b;->c:Lnet/robotmedia/billing/b;

    aput-object v1, v0, v4

    sput-object v0, Lnet/robotmedia/billing/b;->d:[Lnet/robotmedia/billing/b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lnet/robotmedia/billing/b;
    .locals 1

    const-class v0, Lnet/robotmedia/billing/b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lnet/robotmedia/billing/b;

    return-object v0
.end method

.method public static values()[Lnet/robotmedia/billing/b;
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lnet/robotmedia/billing/b;->d:[Lnet/robotmedia/billing/b;

    array-length v1, v0

    new-array v2, v1, [Lnet/robotmedia/billing/b;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
