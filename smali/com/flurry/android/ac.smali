.class final Lcom/flurry/android/ac;
.super Ljava/lang/Object;


# instance fields
.field G:I

.field bS:Ljava/util/Timer;

.field bT:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/util/List;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/flurry/android/ac;->bS:Ljava/util/Timer;

    iput-object v0, p0, Lcom/flurry/android/ac;->bT:Ljava/util/List;

    const/4 v0, 0x0

    iput v0, p0, Lcom/flurry/android/ac;->G:I

    iput-object p1, p0, Lcom/flurry/android/ac;->bT:Ljava/util/List;

    return-void
.end method
