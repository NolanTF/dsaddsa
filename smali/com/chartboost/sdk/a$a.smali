.class public final Lcom/chartboost/sdk/a$a;
.super Ljava/lang/Object;


# instance fields
.field protected a:Z

.field protected b:Lcom/chartboost/sdk/impl/a;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/a;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/a$a;->a:Z

    iput-object p1, p0, Lcom/chartboost/sdk/a$a;->b:Lcom/chartboost/sdk/impl/a;

    return-void
.end method

.method protected constructor <init>(ZLcom/chartboost/sdk/impl/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/chartboost/sdk/a$a;->a:Z

    iput-object p2, p0, Lcom/chartboost/sdk/a$a;->b:Lcom/chartboost/sdk/impl/a;

    return-void
.end method
