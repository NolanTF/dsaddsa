.class public Lcom/customRobTop/BaseRobTopActivity$receiverScreen;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic this$0:Lcom/customRobTop/BaseRobTopActivity;


# direct methods
.method public constructor <init>(Lcom/customRobTop/BaseRobTopActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/customRobTop/BaseRobTopActivity$receiverScreen;->this$0:Lcom/customRobTop/BaseRobTopActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    const/4 v2, 0x1

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "TAG"

    const-string v1, "ACTION_SCREEN_ON"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/customRobTop/BaseRobTopActivity$receiverScreen;->this$0:Lcom/customRobTop/BaseRobTopActivity;

    const-string v1, "keyguard"

    invoke-virtual {v0, v1}, Lcom/customRobTop/BaseRobTopActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->inKeyguardRestrictedInputMode()Z

    move-result v0

    if-nez v0, :cond_0

    sput-boolean v2, Lcom/customRobTop/BaseRobTopActivity;->shouldResumeSound_:Z

    :cond_0
    sget-boolean v0, Lcom/customRobTop/BaseRobTopActivity;->isPaused_:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/customRobTop/BaseRobTopActivity;->shouldResumeSound_:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/customRobTop/JniToCpp;->resumeSound()V

    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    sput-boolean v0, Lcom/customRobTop/BaseRobTopActivity;->shouldResumeSound_:Z

    :cond_2
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    sput-boolean v2, Lcom/customRobTop/BaseRobTopActivity;->shouldResumeSound_:Z

    sget-boolean v0, Lcom/customRobTop/BaseRobTopActivity;->isPaused_:Z

    if-nez v0, :cond_3

    invoke-static {}, Lcom/customRobTop/JniToCpp;->resumeSound()V

    :cond_3
    return-void
.end method
