.class Lcom/android/launcher3/DropTargetBar$1;
.super Ljava/lang/Object;
.source "DropTargetBar.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/DropTargetBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic wz:Lcom/android/launcher3/DropTargetBar;


# direct methods
.method constructor <init>(Lcom/android/launcher3/DropTargetBar;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/android/launcher3/DropTargetBar$1;->wz:Lcom/android/launcher3/DropTargetBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 45
    iget-object v0, p0, Lcom/android/launcher3/DropTargetBar$1;->wz:Lcom/android/launcher3/DropTargetBar;

    .line 46
    invoke-virtual {v0}, Lcom/android/launcher3/DropTargetBar;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "accessibility"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityManager;

    .line 47
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v0

    .line 48
    iget-object v1, p0, Lcom/android/launcher3/DropTargetBar$1;->wz:Lcom/android/launcher3/DropTargetBar;

    invoke-static {v1, v0}, Lcom/android/launcher3/c;->a(Landroid/view/View;Z)V

    return-void
.end method
