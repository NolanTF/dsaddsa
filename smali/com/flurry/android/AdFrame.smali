.class Lcom/flurry/android/AdFrame;
.super Lcom/flurry/org/apache/avro/specific/SpecificRecordBase;

# interfaces
.implements Lcom/flurry/org/apache/avro/specific/SpecificRecord;


# static fields
.field public static final SCHEMA$:Lcom/flurry/org/apache/avro/Schema;


# instance fields
.field public I:I

.field public J:Ljava/lang/CharSequence;

.field public K:Ljava/lang/CharSequence;

.field public L:Lcom/flurry/android/AdSpaceLayout;

.field public M:Ljava/lang/CharSequence;

.field public callbacks:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/flurry/org/apache/avro/Schema$Parser;

    invoke-direct {v0}, Lcom/flurry/org/apache/avro/Schema$Parser;-><init>()V

    const-string v1, "{\"type\":\"record\",\"name\":\"AdFrame\",\"namespace\":\"com.flurry.android\",\"fields\":[{\"name\":\"binding\",\"type\":\"int\"},{\"name\":\"display\",\"type\":\"string\"},{\"name\":\"content\",\"type\":\"string\"},{\"name\":\"adSpaceLayout\",\"type\":{\"type\":\"record\",\"name\":\"AdSpaceLayout\",\"fields\":[{\"name\":\"adWidth\",\"type\":\"int\"},{\"name\":\"adHeight\",\"type\":\"int\"},{\"name\":\"fix\",\"type\":\"string\"},{\"name\":\"format\",\"type\":\"string\"},{\"name\":\"alignment\",\"type\":\"string\"}]}},{\"name\":\"callbacks\",\"type\":{\"type\":\"array\",\"items\":{\"type\":\"record\",\"name\":\"Callback\",\"fields\":[{\"name\":\"event\",\"type\":\"string\"},{\"name\":\"actions\",\"type\":{\"type\":\"array\",\"items\":\"string\"}}]}}},{\"name\":\"adGuid\",\"type\":\"string\"}]}"

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/Schema$Parser;->parse(Ljava/lang/String;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    sput-object v0, Lcom/flurry/android/AdFrame;->SCHEMA$:Lcom/flurry/org/apache/avro/Schema;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/specific/SpecificRecordBase;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)Ljava/lang/Object;
    .locals 2

    packed-switch p1, :pswitch_data_0

    new-instance v0, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    const-string v1, "Bad index"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    iget v0, p0, Lcom/flurry/android/AdFrame;->I:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :goto_0
    return-object v0

    :pswitch_1
    iget-object v0, p0, Lcom/flurry/android/AdFrame;->J:Ljava/lang/CharSequence;

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/flurry/android/AdFrame;->K:Ljava/lang/CharSequence;

    goto :goto_0

    :pswitch_3
    iget-object v0, p0, Lcom/flurry/android/AdFrame;->L:Lcom/flurry/android/AdSpaceLayout;

    goto :goto_0

    :pswitch_4
    iget-object v0, p0, Lcom/flurry/android/AdFrame;->callbacks:Ljava/util/List;

    goto :goto_0

    :pswitch_5
    iget-object v0, p0, Lcom/flurry/android/AdFrame;->M:Ljava/lang/CharSequence;

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method public final getAdGuid()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdFrame;->M:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public final getAdSpaceLayout()Lcom/flurry/android/AdSpaceLayout;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdFrame;->L:Lcom/flurry/android/AdSpaceLayout;

    return-object v0
.end method

.method public final getBinding()Ljava/lang/Integer;
    .locals 1

    iget v0, p0, Lcom/flurry/android/AdFrame;->I:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public final getCallbacks()Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdFrame;->callbacks:Ljava/util/List;

    return-object v0
.end method

.method public final getContent()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdFrame;->K:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public final getDisplay()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdFrame;->J:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getSchema()Lcom/flurry/org/apache/avro/Schema;
    .locals 1

    sget-object v0, Lcom/flurry/android/AdFrame;->SCHEMA$:Lcom/flurry/org/apache/avro/Schema;

    return-object v0
.end method

.method public put(ILjava/lang/Object;)V
    .locals 2

    packed-switch p1, :pswitch_data_0

    new-instance v0, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    const-string v1, "Bad index"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/flurry/android/AdFrame;->I:I

    :goto_0
    return-void

    :pswitch_1
    check-cast p2, Ljava/lang/CharSequence;

    iput-object p2, p0, Lcom/flurry/android/AdFrame;->J:Ljava/lang/CharSequence;

    goto :goto_0

    :pswitch_2
    check-cast p2, Ljava/lang/CharSequence;

    iput-object p2, p0, Lcom/flurry/android/AdFrame;->K:Ljava/lang/CharSequence;

    goto :goto_0

    :pswitch_3
    check-cast p2, Lcom/flurry/android/AdSpaceLayout;

    iput-object p2, p0, Lcom/flurry/android/AdFrame;->L:Lcom/flurry/android/AdSpaceLayout;

    goto :goto_0

    :pswitch_4
    check-cast p2, Ljava/util/List;

    iput-object p2, p0, Lcom/flurry/android/AdFrame;->callbacks:Ljava/util/List;

    goto :goto_0

    :pswitch_5
    check-cast p2, Ljava/lang/CharSequence;

    iput-object p2, p0, Lcom/flurry/android/AdFrame;->M:Ljava/lang/CharSequence;

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method
