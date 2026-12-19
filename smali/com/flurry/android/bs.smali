.class final Lcom/flurry/android/bs;
.super Lcom/flurry/android/fm;


# instance fields
.field private final dL:Lcom/flurry/android/ae;


# direct methods
.method public constructor <init>(Lcom/flurry/android/ae;Lcom/flurry/android/AdUnit;)V
    .locals 0

    invoke-direct {p0, p2}, Lcom/flurry/android/fm;-><init>(Lcom/flurry/android/AdUnit;)V

    iput-object p1, p0, Lcom/flurry/android/bs;->dL:Lcom/flurry/android/ae;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/bs;->dL:Lcom/flurry/android/ae;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/bs;->dL:Lcom/flurry/android/ae;

    invoke-virtual {v0}, Lcom/flurry/android/ae;->M()V

    :cond_0
    return-void
.end method
