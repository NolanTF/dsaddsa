.class public Lcom/chartboost/sdk/impl/h;
.super Lcom/chartboost/sdk/b;


# static fields
.field private static h:I

.field private static i:I

.field private static j:I


# instance fields
.field private k:Ljava/util/List;

.field private l:Lcom/chartboost/sdk/Libraries/a$a;

.field private m:Lcom/chartboost/sdk/Libraries/a$a;

.field private n:Lcom/chartboost/sdk/Libraries/a$a;

.field private o:Landroid/util/SparseArray;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x32

    sput v0, Lcom/chartboost/sdk/impl/h;->h:I

    sput v0, Lcom/chartboost/sdk/impl/h;->i:I

    const/16 v0, 0x1e

    sput v0, Lcom/chartboost/sdk/impl/h;->j:I

    return-void
.end method

.method public constructor <init>(Lcom/chartboost/sdk/impl/a;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/b;-><init>(Lcom/chartboost/sdk/impl/a;)V

    const/4 v0, 0x3

    iput v0, p0, Lcom/chartboost/sdk/impl/h;->e:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/h;->k:Ljava/util/List;

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/h;)Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/h;->k:Ljava/util/List;

    return-object v0
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/h;Lcom/chartboost/sdk/Libraries/a$a;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/h;->a(Lcom/chartboost/sdk/Libraries/a$a;)V

    return-void
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/h;)Lcom/chartboost/sdk/Libraries/a$a;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/h;->n:Lcom/chartboost/sdk/Libraries/a$a;

    return-object v0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/h;Lcom/chartboost/sdk/Libraries/a$a;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/h;->l:Lcom/chartboost/sdk/Libraries/a$a;

    return-void
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/h;)Lcom/chartboost/sdk/Libraries/a$a;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/h;->m:Lcom/chartboost/sdk/Libraries/a$a;

    return-object v0
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/h;Lcom/chartboost/sdk/Libraries/a$a;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/h;->m:Lcom/chartboost/sdk/Libraries/a$a;

    return-void
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/h;)Lcom/chartboost/sdk/Libraries/a$a;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/h;->l:Lcom/chartboost/sdk/Libraries/a$a;

    return-object v0
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/h;Lcom/chartboost/sdk/Libraries/a$a;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/h;->n:Lcom/chartboost/sdk/Libraries/a$a;

    return-void
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/h;)Landroid/util/SparseArray;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/h;->o:Landroid/util/SparseArray;

    return-object v0
.end method

.method static synthetic f()I
    .locals 1

    sget v0, Lcom/chartboost/sdk/impl/h;->h:I

    return v0
.end method

.method static synthetic g()I
    .locals 1

    sget v0, Lcom/chartboost/sdk/impl/h;->j:I

    return v0
.end method

.method static synthetic h()I
    .locals 1

    sget v0, Lcom/chartboost/sdk/impl/h;->i:I

    return v0
.end method


# virtual methods
.method protected a(Landroid/content/Context;)Lcom/chartboost/sdk/b$b;
    .locals 2

    new-instance v0, Lcom/chartboost/sdk/impl/h$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/chartboost/sdk/impl/h$a;-><init>(Lcom/chartboost/sdk/impl/h;Landroid/content/Context;Lcom/chartboost/sdk/impl/h$a;)V

    return-object v0
.end method

.method public a(Lorg/json/JSONObject;)V
    .locals 6

    invoke-super {p0, p1}, Lcom/chartboost/sdk/b;->a(Lorg/json/JSONObject;)V

    const-string v0, "cells"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-nez v1, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/h;->d:Lcom/chartboost/sdk/b$a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/h;->d:Lcom/chartboost/sdk/b$a;

    invoke-interface {v0}, Lcom/chartboost/sdk/b$a;->a()V

    :cond_0
    :goto_0
    return-void

    :cond_1
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/h;->o:Landroid/util/SparseArray;

    new-instance v2, Lcom/chartboost/sdk/impl/h$1;

    invoke-direct {v2, p0}, Lcom/chartboost/sdk/impl/h$1;-><init>(Lcom/chartboost/sdk/impl/h;)V

    const/4 v0, 0x0

    :goto_1
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lt v0, v3, :cond_2

    new-instance v0, Lcom/chartboost/sdk/impl/h$2;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/h$2;-><init>(Lcom/chartboost/sdk/impl/h;)V

    new-instance v1, Lcom/chartboost/sdk/impl/h$3;

    invoke-direct {v1, p0}, Lcom/chartboost/sdk/impl/h$3;-><init>(Lcom/chartboost/sdk/impl/h;)V

    new-instance v2, Lcom/chartboost/sdk/impl/h$4;

    invoke-direct {v2, p0}, Lcom/chartboost/sdk/impl/h$4;-><init>(Lcom/chartboost/sdk/impl/h;)V

    const-string v3, "close"

    invoke-virtual {p0, v3, v0}, Lcom/chartboost/sdk/impl/h;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$b;)V

    const-string v0, "header-center"

    invoke-virtual {p0, v0, v1}, Lcom/chartboost/sdk/impl/h;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$b;)V

    const-string v0, "header-tile"

    invoke-virtual {p0, v0, v2}, Lcom/chartboost/sdk/impl/h;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$b;)V

    goto :goto_0

    :cond_2
    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    iget-object v4, p0, Lcom/chartboost/sdk/impl/h;->k:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v4, "type"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "regular"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const-string v4, "assets"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_3

    iget v4, p0, Lcom/chartboost/sdk/impl/h;->e:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lcom/chartboost/sdk/impl/h;->e:I

    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    const-string v5, "index"

    invoke-virtual {v4, v5, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v5, "icon"

    invoke-virtual {p0, v3, v5, v2, v4}, Lcom/chartboost/sdk/impl/h;->a(Lorg/json/JSONObject;Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$b;Landroid/os/Bundle;)V

    :cond_3
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    const-string v5, "featured"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    const-string v4, "assets"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_3

    iget v4, p0, Lcom/chartboost/sdk/impl/h;->e:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lcom/chartboost/sdk/impl/h;->e:I

    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    const-string v5, "index"

    invoke-virtual {v4, v5, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v5, "portrait"

    invoke-virtual {p0, v3, v5, v2, v4}, Lcom/chartboost/sdk/impl/h;->a(Lorg/json/JSONObject;Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$b;Landroid/os/Bundle;)V

    iget v4, p0, Lcom/chartboost/sdk/impl/h;->e:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lcom/chartboost/sdk/impl/h;->e:I

    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    const-string v5, "index"

    invoke-virtual {v4, v5, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v5, "landscape"

    invoke-virtual {p0, v3, v5, v2, v4}, Lcom/chartboost/sdk/impl/h;->a(Lorg/json/JSONObject;Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$b;Landroid/os/Bundle;)V

    goto :goto_2

    :cond_5
    const-string v3, "webview"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    goto :goto_2
.end method

.method public c()V
    .locals 1

    const/4 v0, 0x0

    invoke-super {p0}, Lcom/chartboost/sdk/b;->c()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/h;->k:Ljava/util/List;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/h;->l:Lcom/chartboost/sdk/Libraries/a$a;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/h;->n:Lcom/chartboost/sdk/Libraries/a$a;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/h;->m:Lcom/chartboost/sdk/Libraries/a$a;

    return-void
.end method
