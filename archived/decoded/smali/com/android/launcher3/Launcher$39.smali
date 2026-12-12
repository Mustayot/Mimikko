.class Lcom/android/launcher3/Launcher$39;
.super Lcom/android/launcher3/ar;
.source "Launcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->jn()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;I)V
    .locals 0

    .line 1480
    iput-object p1, p0, Lcom/android/launcher3/Launcher$39;->AK:Lcom/android/launcher3/Launcher;

    invoke-direct {p0, p2}, Lcom/android/launcher3/ar;-><init>(I)V

    return-void
.end method


# virtual methods
.method public l(Landroid/view/View;)V
    .locals 1

    .line 1483
    iget-object v0, p0, Lcom/android/launcher3/Launcher$39;->AK:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Launcher;->onClickAddWidgetButton(Landroid/view/View;)V

    return-void
.end method
