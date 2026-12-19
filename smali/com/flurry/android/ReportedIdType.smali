.class public final enum Lcom/flurry/android/ReportedIdType;
.super Ljava/lang/Enum;


# static fields
.field public static final enum PhoneId:Lcom/flurry/android/ReportedIdType;

.field public static final enum Sha1Imei:Lcom/flurry/android/ReportedIdType;

.field private static final synthetic eU:[Lcom/flurry/android/ReportedIdType;


# instance fields
.field final eS:I

.field final eT:Z


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v4, 0x0

    const/4 v3, 0x1

    new-instance v0, Lcom/flurry/android/ReportedIdType;

    const-string v1, "PhoneId"

    invoke-direct {v0, v1, v4, v3, v3}, Lcom/flurry/android/ReportedIdType;-><init>(Ljava/lang/String;IIZ)V

    sput-object v0, Lcom/flurry/android/ReportedIdType;->PhoneId:Lcom/flurry/android/ReportedIdType;

    new-instance v0, Lcom/flurry/android/ReportedIdType;

    const-string v1, "Sha1Imei"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v3, v2, v4}, Lcom/flurry/android/ReportedIdType;-><init>(Ljava/lang/String;IIZ)V

    sput-object v0, Lcom/flurry/android/ReportedIdType;->Sha1Imei:Lcom/flurry/android/ReportedIdType;

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/flurry/android/ReportedIdType;

    sget-object v1, Lcom/flurry/android/ReportedIdType;->PhoneId:Lcom/flurry/android/ReportedIdType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/flurry/android/ReportedIdType;->Sha1Imei:Lcom/flurry/android/ReportedIdType;

    aput-object v1, v0, v3

    sput-object v0, Lcom/flurry/android/ReportedIdType;->eU:[Lcom/flurry/android/ReportedIdType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/flurry/android/ReportedIdType;->eS:I

    iput-boolean p4, p0, Lcom/flurry/android/ReportedIdType;->eT:Z

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/flurry/android/ReportedIdType;
    .locals 1

    const-class v0, Lcom/flurry/android/ReportedIdType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/ReportedIdType;

    return-object v0
.end method

.method public static values()[Lcom/flurry/android/ReportedIdType;
    .locals 1

    sget-object v0, Lcom/flurry/android/ReportedIdType;->eU:[Lcom/flurry/android/ReportedIdType;

    invoke-virtual {v0}, [Lcom/flurry/android/ReportedIdType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/flurry/android/ReportedIdType;

    return-object v0
.end method
