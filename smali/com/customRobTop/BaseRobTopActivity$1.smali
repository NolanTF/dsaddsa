.class Lcom/customRobTop/BaseRobTopActivity$1;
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

    sget-boolean v0, Lcom/customRobTop/BaseRobTopActivity;->keyboardActive_:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lorg/cocos2dx/lib/Cocos2dxGLSurfaceView;->openIMEKeyboard()V

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Lorg/cocos2dx/lib/Cocos2dxGLSurfaceView;->closeIMEKeyboard()V

    goto :goto_0
.end method
