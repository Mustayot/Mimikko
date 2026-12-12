.class public interface abstract Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;
.super Ljava/lang/Object;
.source "IMimikkoWorkspace.java"


# virtual methods
.method public abstract a(JZI)Lcom/android/launcher3/CellLayout;
.end method

.method public abstract a(Landroid/view/View;JJIIII)V
.end method

.method public abstract a(Ldef/azc;)V
.end method

.method public abstract b(ILandroid/view/View;Z)V
.end method

.method public abstract c(Lcom/android/launcher3/CellLayout;)J
.end method

.method public abstract getChildCount()I
.end method

.method public abstract getCurrentPage()I
.end method

.method public abstract getLauncher()Lcom/android/launcher3/Launcher;
.end method

.method public abstract getNextPage()I
.end method

.method public abstract getOnLongClickListener()Landroid/view/View$OnLongClickListener;
.end method

.method public abstract getPageCount()I
.end method

.method public abstract getScreenOrder()Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getScrollX()I
.end method

.method public abstract getWorkspacePresenter()Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;
.end method

.method public abstract getWorkspaceScreens()Lcom/android/launcher3/util/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/android/launcher3/util/n<",
            "Lcom/android/launcher3/CellLayout;",
            ">;"
        }
    .end annotation
.end method

.method public abstract indexOfChild(Landroid/view/View;)I
.end method

.method public abstract isRtl()Z
.end method

.method public abstract lQ(I)Lcom/android/launcher3/CellLayout;
.end method

.method public abstract removeView(Landroid/view/View;)V
.end method

.method public abstract setNeedFreeTouch(Z)V
.end method

.method public abstract u(J)Lcom/android/launcher3/CellLayout;
.end method
