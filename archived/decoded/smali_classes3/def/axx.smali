.class public Ldef/axx;
.super Ljava/lang/Object;
.source "CheckLongPressHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/axx$a;
    }
.end annotation


# static fields
.field public static final uA:I = 0x12c


# instance fields
.field private chJ:Ldef/axx$a;

.field private mLongPressTimeout:I

.field private mView:Landroid/view/View;

.field private uB:Landroid/view/View$OnLongClickListener;

.field private uC:Z


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x12c

    .line 28
    iput v0, p0, Ldef/axx;->mLongPressTimeout:I

    .line 49
    iput-object p1, p0, Ldef/axx;->mView:Landroid/view/View;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;Landroid/view/View$OnLongClickListener;)V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x12c

    .line 28
    iput v0, p0, Ldef/axx;->mLongPressTimeout:I

    .line 53
    iput-object p1, p0, Ldef/axx;->mView:Landroid/view/View;

    .line 54
    iput-object p2, p0, Ldef/axx;->uB:Landroid/view/View$OnLongClickListener;

    return-void
.end method

.method static synthetic a(Ldef/axx;)Landroid/view/View;
    .locals 0

    .line 21
    iget-object p0, p0, Ldef/axx;->mView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic a(Ldef/axx;Z)Z
    .locals 0

    .line 21
    iput-boolean p1, p0, Ldef/axx;->uC:Z

    return p1
.end method

.method static synthetic b(Ldef/axx;)Z
    .locals 0

    .line 21
    iget-boolean p0, p0, Ldef/axx;->uC:Z

    return p0
.end method

.method static synthetic c(Ldef/axx;)Landroid/view/View$OnLongClickListener;
    .locals 0

    .line 21
    iget-object p0, p0, Ldef/axx;->uB:Landroid/view/View$OnLongClickListener;

    return-object p0
.end method


# virtual methods
.method public cancelLongPress()V
    .locals 2

    const/4 v0, 0x0

    .line 74
    iput-boolean v0, p0, Ldef/axx;->uC:Z

    .line 75
    iget-object v0, p0, Ldef/axx;->chJ:Ldef/axx$a;

    if-eqz v0, :cond_0

    .line 76
    iget-object v0, p0, Ldef/axx;->mView:Landroid/view/View;

    iget-object v1, p0, Ldef/axx;->chJ:Ldef/axx$a;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    .line 77
    iput-object v0, p0, Ldef/axx;->chJ:Ldef/axx$a;

    :cond_0
    return-void
.end method

.method public hO()V
    .locals 4

    const/4 v0, 0x0

    .line 65
    iput-boolean v0, p0, Ldef/axx;->uC:Z

    .line 67
    iget-object v0, p0, Ldef/axx;->chJ:Ldef/axx$a;

    if-nez v0, :cond_0

    .line 68
    new-instance v0, Ldef/axx$a;

    invoke-direct {v0, p0}, Ldef/axx$a;-><init>(Ldef/axx;)V

    iput-object v0, p0, Ldef/axx;->chJ:Ldef/axx$a;

    .line 70
    :cond_0
    iget-object v0, p0, Ldef/axx;->mView:Landroid/view/View;

    iget-object v1, p0, Ldef/axx;->chJ:Ldef/axx$a;

    iget v2, p0, Ldef/axx;->mLongPressTimeout:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public hP()Z
    .locals 1

    .line 82
    iget-boolean v0, p0, Ldef/axx;->uC:Z

    return v0
.end method

.method public setLongPressTimeout(I)V
    .locals 0

    .line 61
    iput p1, p0, Ldef/axx;->mLongPressTimeout:I

    return-void
.end method
