.class public final enum Lnet/robotmedia/billing/k;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lnet/robotmedia/billing/k;

.field public static final enum b:Lnet/robotmedia/billing/k;

.field public static final enum c:Lnet/robotmedia/billing/k;

.field public static final enum d:Lnet/robotmedia/billing/k;

.field public static final enum e:Lnet/robotmedia/billing/k;

.field public static final enum f:Lnet/robotmedia/billing/k;

.field public static final enum g:Lnet/robotmedia/billing/k;

.field private static final synthetic h:[Lnet/robotmedia/billing/k;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    new-instance v0, Lnet/robotmedia/billing/k;

    const-string v1, "RESULT_OK"

    invoke-direct {v0, v1, v3}, Lnet/robotmedia/billing/k;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/k;->a:Lnet/robotmedia/billing/k;

    new-instance v0, Lnet/robotmedia/billing/k;

    const-string v1, "RESULT_USER_CANCELED"

    invoke-direct {v0, v1, v4}, Lnet/robotmedia/billing/k;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/k;->b:Lnet/robotmedia/billing/k;

    new-instance v0, Lnet/robotmedia/billing/k;

    const-string v1, "RESULT_SERVICE_UNAVAILABLE"

    invoke-direct {v0, v1, v5}, Lnet/robotmedia/billing/k;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/k;->c:Lnet/robotmedia/billing/k;

    new-instance v0, Lnet/robotmedia/billing/k;

    const-string v1, "RESULT_BILLING_UNAVAILABLE"

    invoke-direct {v0, v1, v6}, Lnet/robotmedia/billing/k;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/k;->d:Lnet/robotmedia/billing/k;

    new-instance v0, Lnet/robotmedia/billing/k;

    const-string v1, "RESULT_ITEM_UNAVAILABLE"

    invoke-direct {v0, v1, v7}, Lnet/robotmedia/billing/k;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/k;->e:Lnet/robotmedia/billing/k;

    new-instance v0, Lnet/robotmedia/billing/k;

    const-string v1, "RESULT_DEVELOPER_ERROR"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lnet/robotmedia/billing/k;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/k;->f:Lnet/robotmedia/billing/k;

    new-instance v0, Lnet/robotmedia/billing/k;

    const-string v1, "RESULT_ERROR"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lnet/robotmedia/billing/k;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/k;->g:Lnet/robotmedia/billing/k;

    const/4 v0, 0x7

    new-array v0, v0, [Lnet/robotmedia/billing/k;

    sget-object v1, Lnet/robotmedia/billing/k;->a:Lnet/robotmedia/billing/k;

    aput-object v1, v0, v3

    sget-object v1, Lnet/robotmedia/billing/k;->b:Lnet/robotmedia/billing/k;

    aput-object v1, v0, v4

    sget-object v1, Lnet/robotmedia/billing/k;->c:Lnet/robotmedia/billing/k;

    aput-object v1, v0, v5

    sget-object v1, Lnet/robotmedia/billing/k;->d:Lnet/robotmedia/billing/k;

    aput-object v1, v0, v6

    sget-object v1, Lnet/robotmedia/billing/k;->e:Lnet/robotmedia/billing/k;

    aput-object v1, v0, v7

    const/4 v1, 0x5

    sget-object v2, Lnet/robotmedia/billing/k;->f:Lnet/robotmedia/billing/k;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lnet/robotmedia/billing/k;->g:Lnet/robotmedia/billing/k;

    aput-object v2, v0, v1

    sput-object v0, Lnet/robotmedia/billing/k;->h:[Lnet/robotmedia/billing/k;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static a(I)Z
    .locals 1

    sget-object v0, Lnet/robotmedia/billing/k;->a:Lnet/robotmedia/billing/k;

    invoke-virtual {v0}, Lnet/robotmedia/billing/k;->ordinal()I

    move-result v0

    if-ne v0, p0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static b(I)Lnet/robotmedia/billing/k;
    .locals 2

    invoke-static {}, Lnet/robotmedia/billing/k;->values()[Lnet/robotmedia/billing/k;

    move-result-object v0

    if-ltz p0, :cond_0

    array-length v1, v0

    if-lt p0, v1, :cond_1

    :cond_0
    sget-object v0, Lnet/robotmedia/billing/k;->g:Lnet/robotmedia/billing/k;

    :goto_0
    return-object v0

    :cond_1
    aget-object v0, v0, p0

    goto :goto_0
.end method

.method public static valueOf(Ljava/lang/String;)Lnet/robotmedia/billing/k;
    .locals 1

    const-class v0, Lnet/robotmedia/billing/k;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lnet/robotmedia/billing/k;

    return-object v0
.end method

.method public static values()[Lnet/robotmedia/billing/k;
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lnet/robotmedia/billing/k;->h:[Lnet/robotmedia/billing/k;

    array-length v1, v0

    new-array v2, v1, [Lnet/robotmedia/billing/k;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
