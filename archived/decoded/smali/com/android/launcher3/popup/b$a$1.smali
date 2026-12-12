.class Lcom/android/launcher3/popup/b$a$1;
.super Ljava/lang/Object;
.source "SystemShortcut.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/popup/b$a;->b(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;)Landroid/view/View$OnClickListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Jg:Lcom/android/launcher3/Launcher;

.field final synthetic aiu:Lcom/android/launcher3/aa;

.field final synthetic aiv:Lcom/android/launcher3/popup/b$a;


# direct methods
.method constructor <init>(Lcom/android/launcher3/popup/b$a;Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/android/launcher3/popup/b$a$1;->aiv:Lcom/android/launcher3/popup/b$a;

    iput-object p2, p0, Lcom/android/launcher3/popup/b$a$1;->Jg:Lcom/android/launcher3/Launcher;

    iput-object p3, p0, Lcom/android/launcher3/popup/b$a$1;->aiu:Lcom/android/launcher3/aa;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 96
    iget-object v0, p0, Lcom/android/launcher3/popup/b$a$1;->Jg:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Launcher;->j(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v0

    .line 97
    iget-object v1, p0, Lcom/android/launcher3/popup/b$a$1;->Jg:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1, p1}, Lcom/android/launcher3/Launcher;->i(Landroid/view/View;)Landroid/os/Bundle;

    move-result-object v1

    .line 98
    iget-object v2, p0, Lcom/android/launcher3/popup/b$a$1;->aiu:Lcom/android/launcher3/aa;

    iget-object v3, p0, Lcom/android/launcher3/popup/b$a$1;->Jg:Lcom/android/launcher3/Launcher;

    const/4 v4, 0x0

    invoke-static {v2, v3, v4, v0, v1}, Lcom/android/launcher3/InfoDropTarget;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/Launcher;Lcom/android/launcher3/UninstallDropTarget$a;Landroid/graphics/Rect;Landroid/os/Bundle;)Z

    .line 99
    iget-object v0, p0, Lcom/android/launcher3/popup/b$a$1;->Jg:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x7

    invoke-virtual {v0, v1, v2, p1}, Ldef/he;->a(IILandroid/view/View;)V

    .line 101
    invoke-static {}, Ldef/azl;->amw()V

    return-void
.end method
