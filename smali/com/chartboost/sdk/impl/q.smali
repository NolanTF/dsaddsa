.class public Lcom/chartboost/sdk/impl/q;
.super Ljava/lang/Object;


# instance fields
.field private a:Landroid/widget/ScrollView;

.field private b:Landroid/widget/HorizontalScrollView;

.field private c:Landroid/view/ViewGroup;

.field private d:Landroid/widget/LinearLayout;

.field private e:Landroid/widget/BaseAdapter;

.field private f:Ljava/util/List;

.field private g:Ljava/util/List;

.field private h:Ljava/util/List;

.field private i:I

.field private j:Landroid/database/DataSetObserver;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/chartboost/sdk/impl/q$1;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/q$1;-><init>(Lcom/chartboost/sdk/impl/q;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/q;->j:Landroid/database/DataSetObserver;

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/q;->d:Landroid/widget/LinearLayout;

    iput p2, p0, Lcom/chartboost/sdk/impl/q;->i:I

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    if-nez p2, :cond_0

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/q;->a(Landroid/content/Context;)Landroid/widget/HorizontalScrollView;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/q;->c:Landroid/view/ViewGroup;

    :goto_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->c:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/q;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/q;->f:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/q;->g:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/q;->h:Ljava/util/List;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->d:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/chartboost/sdk/impl/q$2;

    invoke-direct {v1, p0}, Lcom/chartboost/sdk/impl/q$2;-><init>(Lcom/chartboost/sdk/impl/q;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/q;->b(Landroid/content/Context;)Landroid/widget/ScrollView;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/q;->c:Landroid/view/ViewGroup;

    goto :goto_0
.end method

.method private a(Landroid/content/Context;)Landroid/widget/HorizontalScrollView;
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->b:Landroid/widget/HorizontalScrollView;

    if-nez v0, :cond_0

    new-instance v0, Landroid/widget/HorizontalScrollView;

    invoke-direct {v0, p1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/q;->b:Landroid/widget/HorizontalScrollView;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->b:Landroid/widget/HorizontalScrollView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setFillViewport(Z)V

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->b:Landroid/widget/HorizontalScrollView;

    return-object v0
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/q;)Landroid/widget/LinearLayout;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->d:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method private b(Landroid/content/Context;)Landroid/widget/ScrollView;
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->a:Landroid/widget/ScrollView;

    if-nez v0, :cond_0

    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/q;->a:Landroid/widget/ScrollView;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->a:Landroid/widget/ScrollView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->a:Landroid/widget/ScrollView;

    return-object v0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/q;)Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->g:Ljava/util/List;

    return-object v0
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/q;)Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->h:Ljava/util/List;

    return-object v0
.end method

.method private d()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/q;)Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->f:Ljava/util/List;

    return-object v0
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/q;)Landroid/widget/BaseAdapter;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->e:Landroid/widget/BaseAdapter;

    return-object v0
.end method

.method static synthetic f(Lcom/chartboost/sdk/impl/q;)I
    .locals 1

    iget v0, p0, Lcom/chartboost/sdk/impl/q;->i:I

    return v0
.end method


# virtual methods
.method public a()Landroid/view/ViewGroup;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->c:Landroid/view/ViewGroup;

    return-object v0
.end method

.method public a(I)V
    .locals 2

    iget v0, p0, Lcom/chartboost/sdk/impl/q;->i:I

    if-eq p1, v0, :cond_0

    iput p1, p0, Lcom/chartboost/sdk/impl/q;->i:I

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->c:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/q;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    if-nez p1, :cond_1

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/q;->d()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/q;->a(Landroid/content/Context;)Landroid/widget/HorizontalScrollView;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/q;->c:Landroid/view/ViewGroup;

    :goto_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->c:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/q;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_0
    return-void

    :cond_1
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/q;->d()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/q;->b(Landroid/content/Context;)Landroid/widget/ScrollView;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/q;->c:Landroid/view/ViewGroup;

    goto :goto_0
.end method

.method public a(Landroid/widget/BaseAdapter;)V
    .locals 3

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->e:Landroid/widget/BaseAdapter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->e:Landroid/widget/BaseAdapter;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/q;->j:Landroid/database/DataSetObserver;

    invoke-virtual {v0, v1}, Landroid/widget/BaseAdapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    :cond_0
    iput-object p1, p0, Lcom/chartboost/sdk/impl/q;->e:Landroid/widget/BaseAdapter;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->e:Landroid/widget/BaseAdapter;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/q;->j:Landroid/database/DataSetObserver;

    invoke-virtual {v0, v1}, Landroid/widget/BaseAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/q;->e:Landroid/widget/BaseAdapter;

    invoke-virtual {v1}, Landroid/widget/BaseAdapter;->getViewTypeCount()I

    move-result v1

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->e:Landroid/widget/BaseAdapter;

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void

    :cond_1
    iget-object v1, p0, Lcom/chartboost/sdk/impl/q;->f:Ljava/util/List;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/sdk/impl/q;->g:Ljava/util/List;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public b()Landroid/widget/LinearLayout;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->d:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public c()V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->c:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/q;->a:Landroid/widget/ScrollView;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->a:Landroid/widget/ScrollView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->a:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->c:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/q;->b:Landroid/widget/HorizontalScrollView;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->b:Landroid/widget/HorizontalScrollView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/q;->b:Landroid/widget/HorizontalScrollView;

    const/16 v1, 0x42

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->fullScroll(I)Z

    goto :goto_0
.end method
