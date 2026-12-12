.class Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView$a;
.super Landroid/content/BroadcastReceiver;
.source "FloatMenuView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic chH:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;)V
    .locals 0

    .line 300
    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView$a;->chH:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 304
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    .line 305
    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 306
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView$a;->chH:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " HomeBack "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "reason"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->gd(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
