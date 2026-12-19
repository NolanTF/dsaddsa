.class Lcom/chartboost/sdk/impl/h$a$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/h$a;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/h$a;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/h$a$1;->a:Lcom/chartboost/sdk/impl/h$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/h$a$1;->a:Lcom/chartboost/sdk/impl/h$a;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/h$a;->b(Lcom/chartboost/sdk/impl/h$a;)Lcom/chartboost/sdk/impl/h;

    move-result-object v0

    iget-object v0, v0, Lcom/chartboost/sdk/impl/h;->a:Lcom/chartboost/sdk/b$a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/h$a$1;->a:Lcom/chartboost/sdk/impl/h$a;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/h$a;->b(Lcom/chartboost/sdk/impl/h$a;)Lcom/chartboost/sdk/impl/h;

    move-result-object v0

    iget-object v0, v0, Lcom/chartboost/sdk/impl/h;->a:Lcom/chartboost/sdk/b$a;

    invoke-interface {v0}, Lcom/chartboost/sdk/b$a;->a()V

    :cond_0
    return-void
.end method
