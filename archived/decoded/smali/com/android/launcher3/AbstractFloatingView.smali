.class public abstract Lcom/android/launcher3/AbstractFloatingView;
.super Landroid/widget/LinearLayout;
.source "AbstractFloatingView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/AbstractFloatingView$a;
    }
.end annotation


# static fields
.field public static final oX:I = 0x1

.field public static final oY:I = 0x2

.field public static final oZ:I = 0x4


# instance fields
.field protected pa:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 55
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method protected static a(Lcom/android/launcher3/Launcher;I)Lcom/android/launcher3/AbstractFloatingView;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/android/launcher3/AbstractFloatingView;",
            ">(",
            "Lcom/android/launcher3/Launcher;",
            "I)TT;"
        }
    .end annotation

    .line 102
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 108
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_2

    .line 109
    invoke-virtual {p0, v1}, Lcom/android/launcher3/dragndrop/DragLayer;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 110
    instance-of v3, v2, Lcom/android/launcher3/AbstractFloatingView;

    if-eqz v3, :cond_1

    .line 111
    check-cast v2, Lcom/android/launcher3/AbstractFloatingView;

    .line 112
    invoke-virtual {v2, p1}, Lcom/android/launcher3/AbstractFloatingView;->J(I)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lcom/android/launcher3/AbstractFloatingView;->isOpen()Z

    move-result v3

    if-eqz v3, :cond_1

    return-object v2

    :cond_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static a(Lcom/android/launcher3/Launcher;)V
    .locals 1

    const/4 v0, 0x1

    .line 143
    invoke-static {p0, v0}, Lcom/android/launcher3/AbstractFloatingView;->a(Lcom/android/launcher3/Launcher;Z)V

    return-void
.end method

.method public static a(Lcom/android/launcher3/Launcher;Z)V
    .locals 3

    .line 128
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 134
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_2

    .line 135
    invoke-virtual {p0, v0}, Lcom/android/launcher3/dragndrop/DragLayer;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 136
    instance-of v2, v1, Lcom/android/launcher3/AbstractFloatingView;

    if-eqz v2, :cond_1

    .line 137
    check-cast v1, Lcom/android/launcher3/AbstractFloatingView;

    invoke-virtual {v1, p1}, Lcom/android/launcher3/AbstractFloatingView;->close(Z)V

    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public static b(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/AbstractFloatingView;
    .locals 1

    const/4 v0, 0x7

    .line 147
    invoke-static {p0, v0}, Lcom/android/launcher3/AbstractFloatingView;->a(Lcom/android/launcher3/Launcher;I)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object p0

    return-object p0
.end method

.method public static b(Lcom/android/launcher3/Launcher;I)V
    .locals 0

    .line 121
    invoke-static {p0, p1}, Lcom/android/launcher3/AbstractFloatingView;->a(Lcom/android/launcher3/Launcher;I)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p1, 0x1

    .line 123
    invoke-virtual {p0, p1}, Lcom/android/launcher3/AbstractFloatingView;->close(Z)V

    :cond_0
    return-void
.end method

.method public static c(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/AbstractFloatingView;
    .locals 1

    const/4 v0, 0x1

    .line 152
    invoke-static {p0, v0}, Lcom/android/launcher3/AbstractFloatingView;->a(Lcom/android/launcher3/Launcher;I)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected abstract J(I)Z
.end method

.method protected abstract M(Z)V
.end method

.method public final close(Z)V
    .locals 1

    .line 68
    invoke-virtual {p0}, Lcom/android/launcher3/AbstractFloatingView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/bf;->ag(Landroid/content/Context;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    and-int/2addr p1, v0

    .line 69
    invoke-virtual {p0, p1}, Lcom/android/launcher3/AbstractFloatingView;->M(Z)V

    .line 70
    invoke-virtual {p0}, Lcom/android/launcher3/AbstractFloatingView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object p1

    invoke-virtual {p1}, Ldef/he;->rg()V

    return-void
.end method

.method protected gE()V
    .locals 0

    return-void
.end method

.method public getActiveTextView()Lcom/android/launcher3/ExtendedEditText;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getExtendedTouchView()Landroid/view/View;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract getLogContainerType()I
.end method

.method public final isOpen()Z
    .locals 1

    .line 92
    iget-boolean v0, p0, Lcom/android/launcher3/AbstractFloatingView;->pa:Z

    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClickableViewAccessibility"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method
