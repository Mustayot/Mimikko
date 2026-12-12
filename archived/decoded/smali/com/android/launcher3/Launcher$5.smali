.class Lcom/android/launcher3/Launcher$5;
.super Landroid/content/BroadcastReceiver;
.source "Launcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/Launcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;)V
    .locals 0

    .line 1694
    iput-object p1, p0, Lcom/android/launcher3/Launcher$5;->AK:Lcom/android/launcher3/Launcher;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 1697
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.intent.action.SCREEN_OFF"

    .line 1698
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    .line 1699
    iget-object p1, p0, Lcom/android/launcher3/Launcher$5;->AK:Lcom/android/launcher3/Launcher;

    iget-object p1, p1, Lcom/android/launcher3/Launcher;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/DragLayer;->pu()V

    .line 1703
    iget-object p1, p0, Lcom/android/launcher3/Launcher$5;->AK:Lcom/android/launcher3/Launcher;

    iget-object p1, p1, Lcom/android/launcher3/Launcher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/android/launcher3/Launcher$5;->AK:Lcom/android/launcher3/Launcher;

    iget-object p1, p1, Lcom/android/launcher3/Launcher;->Ad:Lcom/android/launcher3/widget/WidgetsContainerView;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/android/launcher3/Launcher$5;->AK:Lcom/android/launcher3/Launcher;

    iget-object p1, p1, Lcom/android/launcher3/Launcher;->AD:Lcom/android/launcher3/util/PendingRequestArgs;

    if-nez p1, :cond_0

    .line 1704
    iget-object p1, p0, Lcom/android/launcher3/Launcher$5;->AK:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/Launcher;->ac(Z)Z

    move-result p1

    if-nez p1, :cond_0

    .line 1706
    iget-object p1, p0, Lcom/android/launcher3/Launcher$5;->AK:Lcom/android/launcher3/Launcher;

    iget-object p1, p1, Lcom/android/launcher3/Launcher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->reset()V

    .line 1709
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/Launcher$5;->AK:Lcom/android/launcher3/Launcher;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/android/launcher3/Launcher;->c(Lcom/android/launcher3/Launcher;Z)Z

    goto :goto_0

    :cond_1
    const-string p2, "android.intent.action.USER_PRESENT"

    .line 1710
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1713
    iget-object p1, p0, Lcom/android/launcher3/Launcher$5;->AK:Lcom/android/launcher3/Launcher;

    invoke-static {p1, v0}, Lcom/android/launcher3/Launcher;->c(Lcom/android/launcher3/Launcher;Z)Z

    :cond_2
    :goto_0
    return-void
.end method
