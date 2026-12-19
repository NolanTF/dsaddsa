.class public abstract enum Lcom/chartboost/sdk/impl/ba$h$a;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lcom/chartboost/sdk/impl/ba$h$a;

.field public static final enum b:Lcom/chartboost/sdk/impl/ba$h$a;

.field private static final synthetic c:[Lcom/chartboost/sdk/impl/ba$h$a;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Lcom/chartboost/sdk/impl/ba$h$a$1;

    const-string v1, "STABLE"

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/impl/ba$h$a$1;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/impl/ba$h$a;->a:Lcom/chartboost/sdk/impl/ba$h$a;

    new-instance v0, Lcom/chartboost/sdk/impl/ba$h$a$2;

    const-string v1, "LIVE"

    invoke-direct {v0, v1, v3}, Lcom/chartboost/sdk/impl/ba$h$a$2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/impl/ba$h$a;->b:Lcom/chartboost/sdk/impl/ba$h$a;

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/chartboost/sdk/impl/ba$h$a;

    sget-object v1, Lcom/chartboost/sdk/impl/ba$h$a;->a:Lcom/chartboost/sdk/impl/ba$h$a;

    aput-object v1, v0, v2

    sget-object v1, Lcom/chartboost/sdk/impl/ba$h$a;->b:Lcom/chartboost/sdk/impl/ba$h$a;

    aput-object v1, v0, v3

    sput-object v0, Lcom/chartboost/sdk/impl/ba$h$a;->c:[Lcom/chartboost/sdk/impl/ba$h$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILcom/chartboost/sdk/impl/ba$1;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/impl/ba$h$a;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chartboost/sdk/impl/ba$h$a;
    .locals 1

    const-class v0, Lcom/chartboost/sdk/impl/ba$h$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/ba$h$a;

    return-object v0
.end method

.method public static values()[Lcom/chartboost/sdk/impl/ba$h$a;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/ba$h$a;->c:[Lcom/chartboost/sdk/impl/ba$h$a;

    invoke-virtual {v0}, [Lcom/chartboost/sdk/impl/ba$h$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chartboost/sdk/impl/ba$h$a;

    return-object v0
.end method


# virtual methods
.method abstract a(Lcom/chartboost/sdk/impl/ba;)Lcom/chartboost/sdk/impl/ba$h;
.end method
