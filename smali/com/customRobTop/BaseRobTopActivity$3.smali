.class Lcom/customRobTop/BaseRobTopActivity$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic val$appName:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/customRobTop/BaseRobTopActivity$3;->val$appName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Lcom/customRobTop/BaseRobTopActivity;->access$0()Lcom/customRobTop/BaseRobTopActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/customRobTop/BaseRobTopActivity$3;->val$appName:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/customRobTop/AppRater;->tryShowRateDialog(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
