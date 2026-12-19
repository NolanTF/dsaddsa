.class final enum Lnet/robotmedia/billing/m;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lnet/robotmedia/billing/m;

.field public static final enum b:Lnet/robotmedia/billing/m;

.field public static final enum c:Lnet/robotmedia/billing/m;

.field public static final enum d:Lnet/robotmedia/billing/m;

.field public static final enum e:Lnet/robotmedia/billing/m;

.field public static final enum f:Lnet/robotmedia/billing/m;

.field public static final enum g:Lnet/robotmedia/billing/m;

.field private static final synthetic h:[Lnet/robotmedia/billing/m;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    new-instance v0, Lnet/robotmedia/billing/m;

    const-string v1, "CHECK_BILLING_SUPPORTED"

    invoke-direct {v0, v1, v3}, Lnet/robotmedia/billing/m;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/m;->a:Lnet/robotmedia/billing/m;

    new-instance v0, Lnet/robotmedia/billing/m;

    const-string v1, "CHECK_SUBSCRIPTION_SUPPORTED"

    invoke-direct {v0, v1, v4}, Lnet/robotmedia/billing/m;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/m;->b:Lnet/robotmedia/billing/m;

    new-instance v0, Lnet/robotmedia/billing/m;

    const-string v1, "CONFIRM_NOTIFICATIONS"

    invoke-direct {v0, v1, v5}, Lnet/robotmedia/billing/m;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/m;->c:Lnet/robotmedia/billing/m;

    new-instance v0, Lnet/robotmedia/billing/m;

    const-string v1, "GET_PURCHASE_INFORMATION"

    invoke-direct {v0, v1, v6}, Lnet/robotmedia/billing/m;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/m;->d:Lnet/robotmedia/billing/m;

    new-instance v0, Lnet/robotmedia/billing/m;

    const-string v1, "REQUEST_PURCHASE"

    invoke-direct {v0, v1, v7}, Lnet/robotmedia/billing/m;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/m;->e:Lnet/robotmedia/billing/m;

    new-instance v0, Lnet/robotmedia/billing/m;

    const-string v1, "REQUEST_SUBSCRIPTION"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lnet/robotmedia/billing/m;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/m;->f:Lnet/robotmedia/billing/m;

    new-instance v0, Lnet/robotmedia/billing/m;

    const-string v1, "RESTORE_TRANSACTIONS"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lnet/robotmedia/billing/m;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/robotmedia/billing/m;->g:Lnet/robotmedia/billing/m;

    const/4 v0, 0x7

    new-array v0, v0, [Lnet/robotmedia/billing/m;

    sget-object v1, Lnet/robotmedia/billing/m;->a:Lnet/robotmedia/billing/m;

    aput-object v1, v0, v3

    sget-object v1, Lnet/robotmedia/billing/m;->b:Lnet/robotmedia/billing/m;

    aput-object v1, v0, v4

    sget-object v1, Lnet/robotmedia/billing/m;->c:Lnet/robotmedia/billing/m;

    aput-object v1, v0, v5

    sget-object v1, Lnet/robotmedia/billing/m;->d:Lnet/robotmedia/billing/m;

    aput-object v1, v0, v6

    sget-object v1, Lnet/robotmedia/billing/m;->e:Lnet/robotmedia/billing/m;

    aput-object v1, v0, v7

    const/4 v1, 0x5

    sget-object v2, Lnet/robotmedia/billing/m;->f:Lnet/robotmedia/billing/m;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lnet/robotmedia/billing/m;->g:Lnet/robotmedia/billing/m;

    aput-object v2, v0, v1

    sput-object v0, Lnet/robotmedia/billing/m;->h:[Lnet/robotmedia/billing/m;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lnet/robotmedia/billing/m;
    .locals 1

    const-class v0, Lnet/robotmedia/billing/m;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lnet/robotmedia/billing/m;

    return-object v0
.end method

.method public static values()[Lnet/robotmedia/billing/m;
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lnet/robotmedia/billing/m;->h:[Lnet/robotmedia/billing/m;

    array-length v1, v0

    new-array v2, v1, [Lnet/robotmedia/billing/m;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
