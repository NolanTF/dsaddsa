.class public Lcom/chartboost/sdk/impl/u;
.super Landroid/view/View;


# instance fields
.field private a:Landroid/os/Handler;

.field private b:F

.field private c:J

.field private d:Landroid/graphics/Paint;

.field private e:Landroid/graphics/Paint;

.field private f:Landroid/graphics/Path;

.field private g:Landroid/graphics/Path;

.field private h:Landroid/graphics/RectF;

.field private i:Landroid/graphics/RectF;

.field private j:Landroid/graphics/Bitmap;

.field private k:Landroid/graphics/Canvas;

.field private l:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/u;->j:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/u;->k:Landroid/graphics/Canvas;

    new-instance v0, Lcom/chartboost/sdk/impl/u$1;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/u$1;-><init>(Lcom/chartboost/sdk/impl/u;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/u;->l:Ljava/lang/Runnable;

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/u;->a(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/u;)F
    .locals 1

    iget v0, p0, Lcom/chartboost/sdk/impl/u;->b:F

    return v0
.end method

.method private a(Landroid/content/Context;)V
    .locals 7

    const/4 v6, -0x1

    const/4 v5, 0x1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x0

    iput v1, p0, Lcom/chartboost/sdk/impl/u;->b:F

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, p0, Lcom/chartboost/sdk/impl/u;->a:Landroid/os/Handler;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    long-to-double v1, v1

    const-wide v3, 0x412e848000000000L    # 1000000.0

    div-double/2addr v1, v3

    double-to-long v1, v1

    iput-wide v1, p0, Lcom/chartboost/sdk/impl/u;->c:J

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/chartboost/sdk/impl/u;->d:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->d:Landroid/graphics/Paint;

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->d:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->d:Landroid/graphics/Paint;

    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v0, v2

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->d:Landroid/graphics/Paint;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/u;->e:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->e:Landroid/graphics/Paint;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->e:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->e:Landroid/graphics/Paint;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/u;->f:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/u;->g:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/u;->i:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/u;->h:Landroid/graphics/RectF;

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setLayerType"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-class v4, Landroid/graphics/Paint;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/u;F)V
    .locals 0

    iput p1, p0, Lcom/chartboost/sdk/impl/u;->b:F

    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->a:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->l:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->a:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->l:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->a:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->l:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->j:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->j:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->j:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/u;->j:Landroid/graphics/Bitmap;

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    const/high16 v9, 0x40400000    # 3.0f

    const/high16 v8, 0x3fc00000    # 1.5f

    const/high16 v7, 0x40000000    # 2.0f

    const/4 v6, 0x0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/u;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v1, v0, Landroid/util/DisplayMetrics;->density:F

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->j:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->j:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v2

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->j:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    if-eq v0, v2, :cond_2

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->j:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->j:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->j:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/u;->j:Landroid/graphics/Bitmap;

    new-instance v0, Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/u;->j:Landroid/graphics/Bitmap;

    invoke-direct {v0, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/u;->k:Landroid/graphics/Canvas;

    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->j:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/Bitmap;->eraseColor(I)V

    iget-object v3, p0, Lcom/chartboost/sdk/impl/u;->k:Landroid/graphics/Canvas;

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->getForcedOrientationDifference()Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    move-result-object v4

    invoke-virtual {v3}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v4}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isReverse()Z

    move-result v0

    if-eqz v0, :cond_3

    const/high16 v0, 0x43340000    # 180.0f

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/u;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v7

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/u;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v7

    invoke-virtual {v3, v0, v2, v5}, Landroid/graphics/Canvas;->rotate(FFF)V

    :cond_3
    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->h:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/u;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/u;->getHeight()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v0, v6, v6, v2, v5}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->h:Landroid/graphics/RectF;

    mul-float v2, v8, v1

    mul-float v5, v8, v1

    invoke-virtual {v0, v2, v5}, Landroid/graphics/RectF;->inset(FF)V

    invoke-virtual {v4}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/u;->getWidth()I

    move-result v0

    :goto_0
    int-to-float v0, v0

    div-float/2addr v0, v7

    iget-object v2, p0, Lcom/chartboost/sdk/impl/u;->h:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/u;->d:Landroid/graphics/Paint;

    invoke-virtual {v3, v2, v0, v0, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->i:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/u;->h:Landroid/graphics/RectF;

    invoke-virtual {v0, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->i:Landroid/graphics/RectF;

    mul-float v2, v9, v1

    mul-float/2addr v1, v9

    invoke-virtual {v0, v2, v1}, Landroid/graphics/RectF;->inset(FF)V

    invoke-virtual {v4}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->i:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    :goto_1
    div-float/2addr v0, v7

    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->f:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->f:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/u;->i:Landroid/graphics/RectF;

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v0, v0, v5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    invoke-virtual {v4}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->i:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    :goto_2
    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->g:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    invoke-virtual {v4}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->g:Landroid/graphics/Path;

    invoke-virtual {v1, v0, v6}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->g:Landroid/graphics/Path;

    invoke-virtual {v1, v0, v0}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->g:Landroid/graphics/Path;

    mul-float v2, v0, v7

    invoke-virtual {v1, v6, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->g:Landroid/graphics/Path;

    invoke-virtual {v1, v6, v0}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_3
    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->g:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    invoke-virtual {v3}, Landroid/graphics/Canvas;->save()I

    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->f:Landroid/graphics/Path;

    invoke-virtual {v3, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    neg-float v1, v0

    iget v2, p0, Lcom/chartboost/sdk/impl/u;->b:F

    add-float/2addr v1, v2

    :goto_4
    invoke-virtual {v4}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v2

    if-eqz v2, :cond_c

    iget-object v2, p0, Lcom/chartboost/sdk/impl/u;->i:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    :goto_5
    add-float/2addr v2, v0

    cmpg-float v2, v1, v2

    if-ltz v2, :cond_9

    invoke-virtual {v3}, Landroid/graphics/Canvas;->restore()V

    invoke-virtual {v3}, Landroid/graphics/Canvas;->restore()V

    if-eqz p1, :cond_4

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->j:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v6, v6, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_4
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    long-to-double v0, v0

    const-wide v2, 0x412e848000000000L    # 1000000.0

    div-double/2addr v0, v2

    double-to-long v0, v0

    iget-wide v2, p0, Lcom/chartboost/sdk/impl/u;->c:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x10

    sub-long v0, v4, v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iget-object v2, p0, Lcom/chartboost/sdk/impl/u;->a:Landroid/os/Handler;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/u;->l:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v2, p0, Lcom/chartboost/sdk/impl/u;->a:Landroid/os/Handler;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/u;->l:Ljava/lang/Runnable;

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_5
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/u;->getHeight()I

    move-result v0

    goto/16 :goto_0

    :cond_6
    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->i:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    goto/16 :goto_1

    :cond_7
    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->i:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    goto/16 :goto_2

    :cond_8
    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->g:Landroid/graphics/Path;

    invoke-virtual {v1, v6, v0}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->g:Landroid/graphics/Path;

    invoke-virtual {v1, v0, v0}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->g:Landroid/graphics/Path;

    mul-float v2, v0, v7

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->g:Landroid/graphics/Path;

    invoke-virtual {v1, v0, v6}, Landroid/graphics/Path;->lineTo(FF)V

    goto/16 :goto_3

    :cond_9
    invoke-virtual {v4}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v2

    if-eqz v2, :cond_a

    iget-object v2, p0, Lcom/chartboost/sdk/impl/u;->i:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    :goto_6
    add-float/2addr v2, v1

    invoke-virtual {v3}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v4}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v5

    if-eqz v5, :cond_b

    iget-object v5, p0, Lcom/chartboost/sdk/impl/u;->i:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    invoke-virtual {v3, v5, v2}, Landroid/graphics/Canvas;->translate(FF)V

    :goto_7
    iget-object v2, p0, Lcom/chartboost/sdk/impl/u;->g:Landroid/graphics/Path;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/u;->e:Landroid/graphics/Paint;

    invoke-virtual {v3, v2, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {v3}, Landroid/graphics/Canvas;->restore()V

    mul-float v2, v7, v0

    add-float/2addr v1, v2

    goto/16 :goto_4

    :cond_a
    iget-object v2, p0, Lcom/chartboost/sdk/impl/u;->i:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    goto :goto_6

    :cond_b
    iget-object v5, p0, Lcom/chartboost/sdk/impl/u;->i:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    invoke-virtual {v3, v2, v5}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_7

    :cond_c
    iget-object v2, p0, Lcom/chartboost/sdk/impl/u;->i:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    goto/16 :goto_5
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 2

    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->a:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->l:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-nez p1, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/u;->a:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/u;->l:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
