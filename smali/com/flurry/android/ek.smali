.class final Lcom/flurry/android/ek;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/flurry/android/AppCloudResponseRequestManagerHandler;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final handleResponse(Lcom/flurry/android/AppCloudResponse;Lcom/flurry/android/AppCloudResponseHandler;Lcom/flurry/android/gq;Ljava/util/HashMap;)V
    .locals 0

    invoke-static {p1, p2, p3, p4}, Lcom/flurry/android/FlurryAppCloudRequestManager;->a(Lcom/flurry/android/AppCloudResponse;Lcom/flurry/android/AppCloudResponseHandler;Lcom/flurry/android/gq;Ljava/util/HashMap;)V

    return-void
.end method
