.class public Lcom/chartboost/sdk/impl/f;
.super Landroid/widget/Button;


# instance fields
.field private a:Landroid/graphics/Path;

.field private b:Landroid/graphics/Path;

.field private c:Landroid/graphics/Path;

.field private d:Landroid/graphics/RectF;

.field private e:Landroid/graphics/Paint;

.field private f:Landroid/graphics/Paint;

.field private g:Landroid/graphics/Shader;

.field private h:Landroid/graphics/Shader;

.field private i:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/f;->a(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/f;)Landroid/graphics/Path;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/f;->a:Landroid/graphics/Path;

    return-object v0
.end method

.method private a()V
    .locals 9

    const/4 v6, 0x0

    const/4 v8, 0x3

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/f;->getHeight()I

    move-result v0

    iget v2, p0, Lcom/chartboost/sdk/impl/f;->i:I

    if-ne v0, v2, :cond_0

    :goto_0
    return-void

    :cond_0
    iput v0, p0, Lcom/chartboost/sdk/impl/f;->i:I

    new-array v5, v8, [I

    fill-array-data v5, :array_0

    new-instance v0, Landroid/graphics/LinearGradient;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/f;->getHeight()I

    move-result v2

    int-to-float v4, v2

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v2, v1

    move v3, v1

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/f;->g:Landroid/graphics/Shader;

    new-array v5, v8, [I

    fill-array-data v5, :array_1

    new-instance v0, Landroid/graphics/LinearGradient;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/f;->getHeight()I

    move-result v2

    int-to-float v4, v2

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v2, v1

    move v3, v1

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/f;->h:Landroid/graphics/Shader;

    goto :goto_0

    nop

    :array_0
    .array-data 4
        -0x13dd6
        -0x15e00
        -0x17c00
    .end array-data

    :array_1
    .array-data 4
        -0x17c00
        -0x15e00
        -0x13dd6
    .end array-data
.end method

.method private a(Landroid/content/Context;)V
    .locals 9

    const/4 v8, -0x1

    const/high16 v7, 0x41400000    # 12.0f

    const/high16 v6, 0x40a00000    # 5.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v5, 0x1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x2

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {p0, v1, v2}, Lcom/chartboost/sdk/impl/f;->setTextSize(IF)V

    mul-float v1, v3, v0

    mul-float v2, v3, v0

    mul-float/2addr v3, v0

    const v4, -0xffb48d

    invoke-virtual {p0, v1, v2, v3, v4}, Lcom/chartboost/sdk/impl/f;->setShadowLayer(FFFI)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v5}, Lcom/chartboost/sdk/impl/f;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {p0, v8}, Lcom/chartboost/sdk/impl/f;->setTextColor(I)V

    invoke-virtual {p0, v5}, Lcom/chartboost/sdk/impl/f;->setClickable(Z)V

    const/16 v1, 0x11

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/impl/f;->setGravity(I)V

    mul-float v1, v7, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    mul-float v2, v6, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    mul-float v3, v7, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    mul-float/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {p0, v1, v2, v3, v0}, Lcom/chartboost/sdk/impl/f;->setPadding(IIII)V

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/f;->a:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/f;->b:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/f;->c:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/f;->d:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/f;->e:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/f;->e:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/f;->e:Landroid/graphics/Paint;

    const v1, -0x449c00

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/f;->e:Landroid/graphics/Paint;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iput v8, p0, Lcom/chartboost/sdk/impl/f;->i:I

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/f;->f:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/f;->f:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/f;->f:Landroid/graphics/Paint;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    new-instance v0, Lcom/chartboost/sdk/impl/f$1;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/f$1;-><init>(Lcom/chartboost/sdk/impl/f;)V

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/f;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/f;)Landroid/graphics/RectF;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/f;->d:Landroid/graphics/RectF;

    return-object v0
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/f;)V
    .locals 0

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/f;->a()V

    return-void
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/f;)Landroid/graphics/Paint;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/f;->f:Landroid/graphics/Paint;

    return-object v0
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/f;)Landroid/graphics/Shader;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/f;->h:Landroid/graphics/Shader;

    return-object v0
.end method

.method static synthetic f(Lcom/chartboost/sdk/impl/f;)Landroid/graphics/Shader;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/f;->g:Landroid/graphics/Shader;

    return-object v0
.end method

.method static synthetic g(Lcom/chartboost/sdk/impl/f;)Landroid/graphics/Path;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/f;->b:Landroid/graphics/Path;

    return-object v0
.end method

.method static synthetic h(Lcom/chartboost/sdk/impl/f;)Landroid/graphics/Path;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/f;->c:Landroid/graphics/Path;

    return-object v0
.end method

.method static synthetic i(Lcom/chartboost/sdk/impl/f;)Landroid/graphics/Paint;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/f;->e:Landroid/graphics/Paint;

    return-object v0
.end method
