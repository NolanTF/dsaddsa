.class public Lcom/chartboost/sdk/impl/e;
.super Lcom/chartboost/sdk/impl/c;

# interfaces
.implements Lcom/chartboost/sdk/impl/h$b;


# static fields
.field private static c:I

.field private static d:I


# instance fields
.field public b:Lcom/chartboost/sdk/impl/f;

.field private e:Lcom/chartboost/sdk/impl/g;

.field private f:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x32

    sput v0, Lcom/chartboost/sdk/impl/e;->c:I

    const/16 v0, 0xa

    sput v0, Lcom/chartboost/sdk/impl/e;->d:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    const/4 v4, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/c;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/chartboost/sdk/impl/g;

    invoke-direct {v0, p1}, Lcom/chartboost/sdk/impl/g;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/e;->e:Lcom/chartboost/sdk/impl/g;

    new-instance v0, Lcom/chartboost/sdk/impl/f;

    invoke-direct {v0, p1}, Lcom/chartboost/sdk/impl/f;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/e;->b:Lcom/chartboost/sdk/impl/f;

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/e;->f:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/e;->f:Landroid/widget/TextView;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/e;->f:Landroid/widget/TextView;

    const/4 v1, 0x2

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/e;->f:Landroid/widget/TextView;

    const/4 v1, -0x1

    invoke-virtual {v0, v3, v3, v3, v1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/e;->f:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/e;->f:Landroid/widget/TextView;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/e;->f:Landroid/widget/TextView;

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const v0, -0x333334

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/e;->setBackgroundColor(I)V

    invoke-virtual {p0, v4}, Lcom/chartboost/sdk/impl/e;->setFocusable(Z)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/e;->e:Lcom/chartboost/sdk/impl/g;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/e;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/e;->f:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/e;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/e;->b:Lcom/chartboost/sdk/impl/f;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/e;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public a()I
    .locals 2

    sget v0, Lcom/chartboost/sdk/impl/e;->c:I

    sget v1, Lcom/chartboost/sdk/impl/e;->d:I

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/e;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/d;->a(ILandroid/content/Context;)I

    move-result v0

    return v0
.end method

.method public a(Lorg/json/JSONObject;I)V
    .locals 6

    iget-object v0, p0, Lcom/chartboost/sdk/impl/e;->f:Landroid/widget/TextView;

    const-string v1, "name"

    const-string v2, "Unknown App"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "deep-text"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/chartboost/sdk/impl/e;->b:Lcom/chartboost/sdk/impl/f;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/f;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    const-string v0, "assets"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "icon"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    const-string v0, "index"

    invoke-virtual {v5, v0, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-static {}, Lcom/chartboost/sdk/Libraries/e;->a()Lcom/chartboost/sdk/Libraries/e;

    move-result-object v0

    const-string v1, "url"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "checksum"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/chartboost/sdk/impl/e;->e:Lcom/chartboost/sdk/impl/g;

    invoke-virtual/range {v0 .. v5}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$b;Landroid/widget/ImageView;Landroid/os/Bundle;)V

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/e;->b()V

    return-void

    :cond_1
    const-string v0, "text"

    const-string v1, "VIEW"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/e;->b:Lcom/chartboost/sdk/impl/f;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/f;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method protected b()V
    .locals 6

    const/16 v5, 0x10

    const/4 v3, -0x2

    sget v0, Lcom/chartboost/sdk/impl/e;->c:I

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/e;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/d;->a(ILandroid/content/Context;)I

    move-result v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    sget v3, Lcom/chartboost/sdk/impl/e;->d:I

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/e;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chartboost/sdk/Libraries/d;->a(ILandroid/content/Context;)I

    move-result v3

    invoke-virtual {v1, v3, v3, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, v3, v3, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    iget-object v3, p0, Lcom/chartboost/sdk/impl/e;->f:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    iget-object v3, p0, Lcom/chartboost/sdk/impl/e;->e:Lcom/chartboost/sdk/impl/g;

    invoke-virtual {v3, v1}, Lcom/chartboost/sdk/impl/g;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/e;->e:Lcom/chartboost/sdk/impl/g;

    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v3}, Lcom/chartboost/sdk/impl/g;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/e;->f:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/e;->b:Lcom/chartboost/sdk/impl/f;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/f;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
