.class final Lcom/flurry/android/cw;
.super Ljava/lang/Object;


# static fields
.field private static eV:I


# instance fields
.field private final eW:I

.field private final eX:J

.field private final eY:Ljava/lang/String;

.field private eZ:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x1

    sput v0, Lcom/flurry/android/cw;->eV:I

    return-void
.end method

.method constructor <init>(JLjava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Lcom/flurry/android/cw;->eV:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/flurry/android/cw;->eV:I

    iput v0, p0, Lcom/flurry/android/cw;->eW:I

    iput-wide p1, p0, Lcom/flurry/android/cw;->eX:J

    iput-object p3, p0, Lcom/flurry/android/cw;->eY:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/flurry/android/cw;->eZ:Ljava/util/List;

    return-void
.end method

.method constructor <init>(Ljava/io/DataInput;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result v0

    iput v0, p0, Lcom/flurry/android/cw;->eW:I

    invoke-interface {p1}, Ljava/io/DataInput;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/flurry/android/cw;->eX:J

    invoke-interface {p1}, Ljava/io/DataInput;->readUTF()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    :cond_0
    iput-object v0, p0, Lcom/flurry/android/cw;->eY:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/flurry/android/cw;->eZ:Ljava/util/List;

    invoke-interface {p1}, Ljava/io/DataInput;->readShort()S

    move-result v1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_1

    iget-object v2, p0, Lcom/flurry/android/cw;->eZ:Ljava/util/List;

    new-instance v3, Lcom/flurry/android/gc;

    invoke-direct {v3, p1}, Lcom/flurry/android/gc;-><init>(Ljava/io/DataInput;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method final a(Lcom/flurry/android/gc;)V
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/cw;->eZ:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method final a(Ljava/io/DataOutput;)V
    .locals 2

    iget v0, p0, Lcom/flurry/android/cw;->eW:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    iget-wide v0, p0, Lcom/flurry/android/cw;->eX:J

    invoke-interface {p1, v0, v1}, Ljava/io/DataOutput;->writeLong(J)V

    iget-object v0, p0, Lcom/flurry/android/cw;->eY:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    :goto_0
    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeUTF(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/flurry/android/cw;->eZ:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeShort(I)V

    iget-object v0, p0, Lcom/flurry/android/cw;->eZ:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/gc;

    invoke-virtual {v0, p1}, Lcom/flurry/android/gc;->a(Ljava/io/DataOutput;)V

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/flurry/android/cw;->eY:Ljava/lang/String;

    goto :goto_0

    :cond_1
    return-void
.end method

.method final aA()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/cw;->eY:Ljava/lang/String;

    return-object v0
.end method

.method final aB()J
    .locals 2

    iget-wide v0, p0, Lcom/flurry/android/cw;->eX:J

    return-wide v0
.end method

.method final aC()Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/cw;->eZ:Ljava/util/List;

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p0, p1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    instance-of v2, p1, Lcom/flurry/android/cw;

    if-nez v2, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    check-cast p1, Lcom/flurry/android/cw;

    iget v2, p0, Lcom/flurry/android/cw;->eW:I

    iget v3, p1, Lcom/flurry/android/cw;->eW:I

    if-ne v2, v3, :cond_3

    iget-wide v2, p0, Lcom/flurry/android/cw;->eX:J

    iget-wide v4, p1, Lcom/flurry/android/cw;->eX:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_3

    iget-object v2, p0, Lcom/flurry/android/cw;->eY:Ljava/lang/String;

    iget-object v3, p1, Lcom/flurry/android/cw;->eY:Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/flurry/android/cw;->eZ:Ljava/util/List;

    iget-object v3, p1, Lcom/flurry/android/cw;->eZ:Ljava/util/List;

    if-eq v2, v3, :cond_0

    iget-object v2, p0, Lcom/flurry/android/cw;->eZ:Ljava/util/List;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/flurry/android/cw;->eZ:Ljava/util/List;

    iget-object v3, p1, Lcom/flurry/android/cw;->eZ:Ljava/util/List;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    :cond_3
    move v0, v1

    goto :goto_0
.end method

.method final getIndex()I
    .locals 1

    iget v0, p0, Lcom/flurry/android/cw;->eW:I

    return v0
.end method

.method public final hashCode()I
    .locals 4

    iget v0, p0, Lcom/flurry/android/cw;->eW:I

    or-int/lit8 v0, v0, 0x11

    int-to-long v0, v0

    iget-wide v2, p0, Lcom/flurry/android/cw;->eX:J

    or-long/2addr v0, v2

    long-to-int v0, v0

    iget-object v1, p0, Lcom/flurry/android/cw;->eY:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/flurry/android/cw;->eY:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    or-int/2addr v0, v1

    :cond_0
    iget-object v1, p0, Lcom/flurry/android/cw;->eZ:Ljava/util/List;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/flurry/android/cw;->eZ:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    or-int/2addr v0, v1

    :cond_1
    return v0
.end method
