.class Lcom/chartboost/sdk/a$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/a;

.field private b:Lcom/chartboost/sdk/impl/a;

.field private c:Z


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/a;Lcom/chartboost/sdk/impl/a;Z)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/a$b;->a:Lcom/chartboost/sdk/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/chartboost/sdk/a$b;->b:Lcom/chartboost/sdk/impl/a;

    iput-boolean p3, p0, Lcom/chartboost/sdk/a$b;->c:Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/chartboost/sdk/a$b;->b:Lcom/chartboost/sdk/impl/a;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/a;->c:Lcom/chartboost/sdk/impl/a$b;

    sget-object v1, Lcom/chartboost/sdk/impl/a$b;->d:Lcom/chartboost/sdk/impl/a$b;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/a$b;->b:Lcom/chartboost/sdk/impl/a;

    sget-object v1, Lcom/chartboost/sdk/impl/a$b;->a:Lcom/chartboost/sdk/impl/a$b;

    iput-object v1, v0, Lcom/chartboost/sdk/impl/a;->c:Lcom/chartboost/sdk/impl/a$b;

    iget-object v0, p0, Lcom/chartboost/sdk/a$b;->a:Lcom/chartboost/sdk/a;

    iget-object v1, p0, Lcom/chartboost/sdk/a$b;->b:Lcom/chartboost/sdk/impl/a;

    iget-boolean v2, p0, Lcom/chartboost/sdk/a$b;->c:Z

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/a;->b(Lcom/chartboost/sdk/impl/a;Z)V

    :cond_0
    return-void
.end method
