.class public Lcom/android/launcher3/popup/b$b;
.super Lcom/android/launcher3/popup/b;
.source "SystemShortcut.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/popup/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 59
    sget v0, Lcom/android/launcher3/ba$h;->ic_widget:I

    sget v1, Lcom/android/launcher3/ba$q;->widget_button_text:I

    invoke-direct {p0, v0, v1}, Lcom/android/launcher3/popup/b;-><init>(II)V

    return-void
.end method


# virtual methods
.method public b(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;)Landroid/view/View$OnClickListener;
    .locals 3

    .line 65
    new-instance v0, Lcom/android/launcher3/util/u;

    .line 66
    invoke-virtual {p2}, Lcom/android/launcher3/aa;->iQ()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p2, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/util/u;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 65
    invoke-virtual {p1, v0}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/util/u;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 70
    :cond_0
    new-instance v0, Lcom/android/launcher3/popup/b$b$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/launcher3/popup/b$b$1;-><init>(Lcom/android/launcher3/popup/b$b;Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;)V

    return-object v0
.end method
