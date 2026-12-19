.class final Lcom/flurry/android/bl;
.super Ljava/lang/Object;


# instance fields
.field private dA:I

.field private dB:I

.field private dv:Ljava/lang/String;

.field private dw:J

.field private dx:J

.field private dy:I

.field private dz:I


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method constructor <init>(Ljava/io/DataInput;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-interface {p1}, Ljava/io/DataInput;->readUTF()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/android/bl;->dv:Ljava/lang/String;

    invoke-interface {p1}, Ljava/io/DataInput;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/flurry/android/bl;->dw:J

    invoke-interface {p1}, Ljava/io/DataInput;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/flurry/android/bl;->dx:J

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result v0

    iput v0, p0, Lcom/flurry/android/bl;->dy:I

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result v0

    iput v0, p0, Lcom/flurry/android/bl;->dz:I

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result v0

    iput v0, p0, Lcom/flurry/android/bl;->dA:I

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result v0

    iput v0, p0, Lcom/flurry/android/bl;->dB:I

    return-void
.end method

.method constructor <init>(Ljava/lang/String;JJIII)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flurry/android/bl;->dv:Ljava/lang/String;

    iput-wide p2, p0, Lcom/flurry/android/bl;->dw:J

    iput-wide p4, p0, Lcom/flurry/android/bl;->dx:J

    iput p6, p0, Lcom/flurry/android/bl;->dz:I

    iput p7, p0, Lcom/flurry/android/bl;->dA:I

    iput p8, p0, Lcom/flurry/android/bl;->dB:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/flurry/android/bl;->dy:I

    return-void
.end method


# virtual methods
.method final a(Ljava/io/DataOutput;)V
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/bl;->dv:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeUTF(Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/flurry/android/bl;->dw:J

    invoke-interface {p1, v0, v1}, Ljava/io/DataOutput;->writeLong(J)V

    iget-wide v0, p0, Lcom/flurry/android/bl;->dx:J

    invoke-interface {p1, v0, v1}, Ljava/io/DataOutput;->writeLong(J)V

    iget v0, p0, Lcom/flurry/android/bl;->dy:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    iget v0, p0, Lcom/flurry/android/bl;->dz:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    iget v0, p0, Lcom/flurry/android/bl;->dA:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    iget v0, p0, Lcom/flurry/android/bl;->dB:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    return-void
.end method

.method public final aa()Lcom/flurry/android/bl;
    .locals 9

    new-instance v0, Lcom/flurry/android/bl;

    iget-object v1, p0, Lcom/flurry/android/bl;->dv:Ljava/lang/String;

    iget-wide v2, p0, Lcom/flurry/android/bl;->dw:J

    iget-wide v4, p0, Lcom/flurry/android/bl;->dx:J

    iget v6, p0, Lcom/flurry/android/bl;->dz:I

    iget v7, p0, Lcom/flurry/android/bl;->dA:I

    iget v8, p0, Lcom/flurry/android/bl;->dB:I

    invoke-direct/range {v0 .. v8}, Lcom/flurry/android/bl;-><init>(Ljava/lang/String;JJIII)V

    iget v1, p0, Lcom/flurry/android/bl;->dy:I

    iput v1, v0, Lcom/flurry/android/bl;->dy:I

    return-object v0
.end method

.method public final ab()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/bl;->dv:Ljava/lang/String;

    return-object v0
.end method

.method public final ac()I
    .locals 1

    iget v0, p0, Lcom/flurry/android/bl;->dy:I

    return v0
.end method

.method public final ad()V
    .locals 1

    iget v0, p0, Lcom/flurry/android/bl;->dy:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/flurry/android/bl;->dy:I

    return-void
.end method

.method public final ae()I
    .locals 1

    iget v0, p0, Lcom/flurry/android/bl;->dz:I

    return v0
.end method

.method public final af()I
    .locals 1

    iget v0, p0, Lcom/flurry/android/bl;->dA:I

    return v0
.end method

.method public final ag()I
    .locals 1

    iget v0, p0, Lcom/flurry/android/bl;->dB:I

    return v0
.end method

.method public final ah()J
    .locals 2

    iget-wide v0, p0, Lcom/flurry/android/bl;->dx:J

    return-wide v0
.end method

.method public final ai()J
    .locals 2

    iget-wide v0, p0, Lcom/flurry/android/bl;->dw:J

    return-wide v0
.end method
