.class final Lcom/flurry/android/eb;
.super Ljava/lang/Object;


# instance fields
.field private fJ:Ljava/lang/String;

.field private fK:J

.field private fL:J

.field private fM:J

.field private fN:Ljava/lang/String;

.field private fO:Ljava/lang/String;

.field private fP:I

.field private fQ:Ljava/lang/String;

.field private fR:Landroid/location/Location;

.field private fS:I

.field private fT:B

.field private fU:Ljava/lang/Long;

.field private fV:Ljava/util/List;

.field private fW:I

.field private fX:Ljava/util/List;

.field private fY:Ljava/util/Map;

.field private fZ:Z


# direct methods
.method constructor <init>()V
    .locals 3

    const-wide/16 v1, -0x1

    const/4 v0, -0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide v1, p0, Lcom/flurry/android/eb;->fK:J

    iput-wide v1, p0, Lcom/flurry/android/eb;->fL:J

    iput-wide v1, p0, Lcom/flurry/android/eb;->fM:J

    iput v0, p0, Lcom/flurry/android/eb;->fP:I

    iput v0, p0, Lcom/flurry/android/eb;->fS:I

    iput-byte v0, p0, Lcom/flurry/android/eb;->fT:B

    iput v0, p0, Lcom/flurry/android/eb;->fW:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/flurry/android/eb;->fZ:Z

    return-void
.end method


# virtual methods
.method final a(Landroid/location/Location;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/eb;->fR:Landroid/location/Location;

    return-void
.end method

.method final a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/flurry/android/eb;->fZ:Z

    return-void
.end method

.method final aJ()J
    .locals 2

    iget-wide v0, p0, Lcom/flurry/android/eb;->fK:J

    return-wide v0
.end method

.method final aK()J
    .locals 2

    iget-wide v0, p0, Lcom/flurry/android/eb;->fL:J

    return-wide v0
.end method

.method final aL()J
    .locals 2

    iget-wide v0, p0, Lcom/flurry/android/eb;->fM:J

    return-wide v0
.end method

.method final aM()I
    .locals 1

    iget v0, p0, Lcom/flurry/android/eb;->fP:I

    return v0
.end method

.method final aN()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/eb;->fQ:Ljava/lang/String;

    return-object v0
.end method

.method final aO()I
    .locals 1

    iget v0, p0, Lcom/flurry/android/eb;->fS:I

    return v0
.end method

.method final aP()B
    .locals 1

    iget-byte v0, p0, Lcom/flurry/android/eb;->fT:B

    return v0
.end method

.method final aQ()Ljava/lang/Long;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/eb;->fU:Ljava/lang/Long;

    return-object v0
.end method

.method final aR()I
    .locals 1

    iget v0, p0, Lcom/flurry/android/eb;->fW:I

    return v0
.end method

.method final aS()Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/eb;->fV:Ljava/util/List;

    return-object v0
.end method

.method final aT()Ljava/util/Map;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/eb;->fY:Ljava/util/Map;

    return-object v0
.end method

.method final aU()Z
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/android/eb;->fZ:Z

    return v0
.end method

.method final b(I)V
    .locals 0

    iput p1, p0, Lcom/flurry/android/eb;->fP:I

    return-void
.end method

.method final b(Ljava/util/Map;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/eb;->fY:Ljava/util/Map;

    return-void
.end method

.method final c(I)V
    .locals 0

    iput p1, p0, Lcom/flurry/android/eb;->fS:I

    return-void
.end method

.method final c(Ljava/lang/Long;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/eb;->fU:Ljava/lang/Long;

    return-void
.end method

.method final d(I)V
    .locals 0

    iput p1, p0, Lcom/flurry/android/eb;->fW:I

    return-void
.end method

.method final d(J)V
    .locals 0

    iput-wide p1, p0, Lcom/flurry/android/eb;->fK:J

    return-void
.end method

.method final e(J)V
    .locals 0

    iput-wide p1, p0, Lcom/flurry/android/eb;->fL:J

    return-void
.end method

.method final e(Ljava/util/List;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/eb;->fV:Ljava/util/List;

    return-void
.end method

.method final f(J)V
    .locals 2

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/flurry/android/eb;->fM:J

    return-void
.end method

.method final f(Ljava/util/List;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/eb;->fX:Ljava/util/List;

    return-void
.end method

.method final getErrors()Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/eb;->fX:Ljava/util/List;

    return-object v0
.end method

.method final getLocale()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/eb;->fN:Ljava/lang/String;

    return-object v0
.end method

.method final getLocation()Landroid/location/Location;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/eb;->fR:Landroid/location/Location;

    return-object v0
.end method

.method final getTimeZone()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/eb;->fO:Ljava/lang/String;

    return-object v0
.end method

.method final getVersion()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/eb;->fJ:Ljava/lang/String;

    return-object v0
.end method

.method final setGender(B)V
    .locals 0

    iput-byte p1, p0, Lcom/flurry/android/eb;->fT:B

    return-void
.end method

.method final setTimeZone(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/eb;->fO:Ljava/lang/String;

    return-void
.end method

.method final setUserId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/eb;->fQ:Ljava/lang/String;

    return-void
.end method

.method final setVersion(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/eb;->fJ:Ljava/lang/String;

    return-void
.end method

.method final y(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/eb;->fN:Ljava/lang/String;

    return-void
.end method
