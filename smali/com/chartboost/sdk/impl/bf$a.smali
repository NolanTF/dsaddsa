.class public Lcom/chartboost/sdk/impl/bf$a;
.super Ljava/lang/Object;


# instance fields
.field private a:Lcom/chartboost/sdk/impl/ba$h$a;

.field private final b:Ljava/util/Map;


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/chartboost/sdk/impl/ba$h$a;->a:Lcom/chartboost/sdk/impl/ba$h$a;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bf$a;->a:Lcom/chartboost/sdk/impl/ba$h$a;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bf$a;->b:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public a()Lcom/chartboost/sdk/impl/bf;
    .locals 3

    new-instance v0, Lcom/chartboost/sdk/impl/bf$b;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bf$a;->b:Ljava/util/Map;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bf$a;->a:Lcom/chartboost/sdk/impl/ba$h$a;

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/impl/bf$b;-><init>(Ljava/util/Map;Lcom/chartboost/sdk/impl/ba$h$a;)V

    return-object v0
.end method
