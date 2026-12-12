.class Lcom/android/launcher3/popup/b$b$1;
.super Ljava/lang/Object;
.source "SystemShortcut.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/popup/b$b;->b(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;)Landroid/view/View$OnClickListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Jg:Lcom/android/launcher3/Launcher;

.field final synthetic aiu:Lcom/android/launcher3/aa;

.field final synthetic aiw:Lcom/android/launcher3/popup/b$b;


# direct methods
.method constructor <init>(Lcom/android/launcher3/popup/b$b;Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/android/launcher3/popup/b$b$1;->aiw:Lcom/android/launcher3/popup/b$b;

    iput-object p2, p0, Lcom/android/launcher3/popup/b$b$1;->Jg:Lcom/android/launcher3/Launcher;

    iput-object p3, p0, Lcom/android/launcher3/popup/b$b$1;->aiu:Lcom/android/launcher3/aa;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 73
    iget-object v0, p0, Lcom/android/launcher3/popup/b$b$1;->Jg:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/AbstractFloatingView;->a(Lcom/android/launcher3/Launcher;)V

    .line 74
    iget-object v0, p0, Lcom/android/launcher3/popup/b$b$1;->Jg:Lcom/android/launcher3/Launcher;

    .line 75
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$m;->widgets_bottom_sheet:I

    iget-object v2, p0, Lcom/android/launcher3/popup/b$b$1;->Jg:Lcom/android/launcher3/Launcher;

    .line 76
    invoke-virtual {v2}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v2

    const/4 v3, 0x0

    .line 75
    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/widget/WidgetsBottomSheet;

    .line 77
    iget-object v1, p0, Lcom/android/launcher3/popup/b$b$1;->aiu:Lcom/android/launcher3/aa;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->w(Lcom/android/launcher3/aa;)V

    .line 78
    iget-object v0, p0, Lcom/android/launcher3/popup/b$b$1;->Jg:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v3, v1, p1}, Ldef/he;->a(IILandroid/view/View;)V

    return-void
.end method
