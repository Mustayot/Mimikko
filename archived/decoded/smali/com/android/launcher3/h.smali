.class public Lcom/android/launcher3/h;
.super Ljava/lang/Object;
.source "CheckLongPressHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/h$a;
    }
.end annotation


# static fields
.field public static final uA:I = 0x12c


# instance fields
.field private mLongPressTimeout:I

.field mView:Landroid/view/View;

.field uB:Landroid/view/View$OnLongClickListener;

.field uC:Z

.field private uD:Lcom/android/launcher3/h$a;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x12c

    .line 30
    iput v0, p0, Lcom/android/launcher3/h;->mLongPressTimeout:I

    .line 52
    iput-object p1, p0, Lcom/android/launcher3/h;->mView:Landroid/view/View;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;Landroid/view/View$OnLongClickListener;)V
    .locals 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x12c

    .line 30
    iput v0, p0, Lcom/android/launcher3/h;->mLongPressTimeout:I

    .line 56
    iput-object p1, p0, Lcom/android/launcher3/h;->mView:Landroid/view/View;

    .line 57
    iput-object p2, p0, Lcom/android/launcher3/h;->uB:Landroid/view/View$OnLongClickListener;

    return-void
.end method


# virtual methods
.method public cancelLongPress()V
    .locals 2

    const/4 v0, 0x0

    .line 77
    iput-boolean v0, p0, Lcom/android/launcher3/h;->uC:Z

    .line 78
    iget-object v0, p0, Lcom/android/launcher3/h;->uD:Lcom/android/launcher3/h$a;

    if-eqz v0, :cond_0

    .line 79
    iget-object v0, p0, Lcom/android/launcher3/h;->mView:Landroid/view/View;

    iget-object v1, p0, Lcom/android/launcher3/h;->uD:Lcom/android/launcher3/h$a;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    .line 80
    iput-object v0, p0, Lcom/android/launcher3/h;->uD:Lcom/android/launcher3/h$a;

    :cond_0
    return-void
.end method

.method public hO()V
    .locals 4

    const/4 v0, 0x0

    .line 68
    iput-boolean v0, p0, Lcom/android/launcher3/h;->uC:Z

    .line 70
    iget-object v0, p0, Lcom/android/launcher3/h;->uD:Lcom/android/launcher3/h$a;

    if-nez v0, :cond_0

    .line 71
    new-instance v0, Lcom/android/launcher3/h$a;

    invoke-direct {v0, p0}, Lcom/android/launcher3/h$a;-><init>(Lcom/android/launcher3/h;)V

    iput-object v0, p0, Lcom/android/launcher3/h;->uD:Lcom/android/launcher3/h$a;

    .line 73
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/h;->mView:Landroid/view/View;

    iget-object v1, p0, Lcom/android/launcher3/h;->uD:Lcom/android/launcher3/h$a;

    iget v2, p0, Lcom/android/launcher3/h;->mLongPressTimeout:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public hP()Z
    .locals 1

    .line 85
    iget-boolean v0, p0, Lcom/android/launcher3/h;->uC:Z

    return v0
.end method

.method public setLongPressTimeout(I)V
    .locals 0

    .line 64
    iput p1, p0, Lcom/android/launcher3/h;->mLongPressTimeout:I

    return-void
.end method
