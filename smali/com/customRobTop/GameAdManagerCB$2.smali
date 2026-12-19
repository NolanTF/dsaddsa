.class Lcom/customRobTop/GameAdManagerCB$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcom/customRobTop/GameAdManagerCB;

.field private final synthetic val$str:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/customRobTop/GameAdManagerCB;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/customRobTop/GameAdManagerCB$2;->this$0:Lcom/customRobTop/GameAdManagerCB;

    iput-object p2, p0, Lcom/customRobTop/GameAdManagerCB$2;->val$str:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/customRobTop/GameAdManagerCB$2;->this$0:Lcom/customRobTop/GameAdManagerCB;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/customRobTop/GameAdManagerCB;->access$0(Lcom/customRobTop/GameAdManagerCB;Z)V

    iget-object v0, p0, Lcom/customRobTop/GameAdManagerCB$2;->this$0:Lcom/customRobTop/GameAdManagerCB;

    iget-object v0, v0, Lcom/customRobTop/GameAdManagerCB;->me_:Lcom/customRobTop/GameAdManagerCB;

    invoke-static {v0}, Lcom/customRobTop/GameAdManagerCB;->access$1(Lcom/customRobTop/GameAdManagerCB;)Lcom/chartboost/sdk/Chartboost;

    move-result-object v0

    iget-object v1, p0, Lcom/customRobTop/GameAdManagerCB$2;->val$str:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Chartboost;->showInterstitial(Ljava/lang/String;)V

    return-void
.end method
