.class Lcom/android/launcher3/Launcher$6;
.super Ljava/lang/Object;
.source "Launcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->c(Ljava/util/Set;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;

.field final synthetic AN:Ljava/util/Set;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;Ljava/util/Set;)V
    .locals 0

    .line 1719
    iput-object p1, p0, Lcom/android/launcher3/Launcher$6;->AK:Lcom/android/launcher3/Launcher;

    iput-object p2, p0, Lcom/android/launcher3/Launcher$6;->AN:Ljava/util/Set;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1722
    iget-object v0, p0, Lcom/android/launcher3/Launcher$6;->AK:Lcom/android/launcher3/Launcher;

    iget-object v0, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-object v1, p0, Lcom/android/launcher3/Launcher$6;->AN:Ljava/util/Set;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->c(Ljava/util/Set;)V

    .line 1723
    iget-object v0, p0, Lcom/android/launcher3/Launcher$6;->AK:Lcom/android/launcher3/Launcher;

    iget-object v0, v0, Lcom/android/launcher3/Launcher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    iget-object v1, p0, Lcom/android/launcher3/Launcher$6;->AN:Ljava/util/Set;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->c(Ljava/util/Set;)V

    .line 1725
    iget-object v0, p0, Lcom/android/launcher3/Launcher$6;->AK:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->h(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/popup/PopupContainerWithArrow;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1727
    iget-object v1, p0, Lcom/android/launcher3/Launcher$6;->AN:Ljava/util/Set;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->d(Ljava/util/Set;)V

    :cond_0
    return-void
.end method
