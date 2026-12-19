.class Lcom/chartboost/sdk/impl/b$a$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/b$a;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/b$a;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/b$a$2;->a:Lcom/chartboost/sdk/impl/b$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/b$a$2;->a:Lcom/chartboost/sdk/impl/b$a;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/b$a;->a(Lcom/chartboost/sdk/impl/b$a;)Lcom/chartboost/sdk/impl/b;

    move-result-object v0

    iget-object v0, v0, Lcom/chartboost/sdk/impl/b;->b:Lcom/chartboost/sdk/b$c;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/b$a$2;->a:Lcom/chartboost/sdk/impl/b$a;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/b$a;->a(Lcom/chartboost/sdk/impl/b$a;)Lcom/chartboost/sdk/impl/b;

    move-result-object v0

    iget-object v0, v0, Lcom/chartboost/sdk/impl/b;->b:Lcom/chartboost/sdk/b$c;

    invoke-interface {v0, v1, v1}, Lcom/chartboost/sdk/b$c;->a(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method
