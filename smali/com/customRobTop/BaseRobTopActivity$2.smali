.class Lcom/customRobTop/BaseRobTopActivity$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    invoke-static {}, Lcom/customRobTop/BaseRobTopActivity;->access$0()Lcom/customRobTop/BaseRobTopActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/customRobTop/AppRater;->dontShowAgain(Landroid/content/Context;)V

    invoke-static {}, Lcom/customRobTop/BaseRobTopActivity;->access$0()Lcom/customRobTop/BaseRobTopActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/customRobTop/AppRater;->openRate(Landroid/content/Context;)V

    return-void
.end method
