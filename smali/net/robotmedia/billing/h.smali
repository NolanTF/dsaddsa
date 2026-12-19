.class public Lnet/robotmedia/billing/h;
.super Lnet/robotmedia/billing/d;


# instance fields
.field private a:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;I[Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lnet/robotmedia/billing/d;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lnet/robotmedia/billing/h;->a:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected a(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "NOTIFY_IDS"

    iget-object v1, p0, Lnet/robotmedia/billing/h;->a:[Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public c()Ljava/lang/String;
    .locals 1

    const-string v0, "GET_PURCHASE_INFORMATION"

    return-object v0
.end method

.method public d()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
