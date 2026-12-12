.class public Lcom/android/launcher3/DropTargetBar;
.super Landroid/widget/LinearLayout;
.source "DropTargetBar.java"

# interfaces
.implements Lcom/android/launcher3/dragndrop/b$a;


# static fields
.field protected static final wt:I = 0xaf

.field protected static final wu:Landroid/animation/TimeInterpolator;


# instance fields
.field private final wv:Ljava/lang/Runnable;

.field protected ww:Z
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field protected wx:Z
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private wy:Landroid/view/ViewPropertyAnimator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 39
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    sput-object v0, Lcom/android/launcher3/DropTargetBar;->wu:Landroid/animation/TimeInterpolator;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 41
    new-instance p1, Lcom/android/launcher3/DropTargetBar$1;

    invoke-direct {p1, p0}, Lcom/android/launcher3/DropTargetBar$1;-><init>(Lcom/android/launcher3/DropTargetBar;)V

    iput-object p1, p0, Lcom/android/launcher3/DropTargetBar;->wv:Ljava/lang/Runnable;

    const/4 p1, 0x0

    .line 55
    iput-boolean p1, p0, Lcom/android/launcher3/DropTargetBar;->wx:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 41
    new-instance p1, Lcom/android/launcher3/DropTargetBar$1;

    invoke-direct {p1, p0}, Lcom/android/launcher3/DropTargetBar$1;-><init>(Lcom/android/launcher3/DropTargetBar;)V

    iput-object p1, p0, Lcom/android/launcher3/DropTargetBar;->wv:Ljava/lang/Runnable;

    const/4 p1, 0x0

    .line 55
    iput-boolean p1, p0, Lcom/android/launcher3/DropTargetBar;->wx:Z

    return-void
.end method

.method private W(Z)V
    .locals 2

    .line 148
    iget-boolean v0, p0, Lcom/android/launcher3/DropTargetBar;->wx:Z

    if-eq v0, p1, :cond_2

    .line 149
    iput-boolean p1, p0, Lcom/android/launcher3/DropTargetBar;->wx:Z

    .line 152
    iget-object p1, p0, Lcom/android/launcher3/DropTargetBar;->wy:Landroid/view/ViewPropertyAnimator;

    if-eqz p1, :cond_0

    .line 153
    iget-object p1, p0, Lcom/android/launcher3/DropTargetBar;->wy:Landroid/view/ViewPropertyAnimator;

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/4 p1, 0x0

    .line 154
    iput-object p1, p0, Lcom/android/launcher3/DropTargetBar;->wy:Landroid/view/ViewPropertyAnimator;

    .line 157
    :cond_0
    iget-boolean p1, p0, Lcom/android/launcher3/DropTargetBar;->wx:Z

    if-eqz p1, :cond_1

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 158
    :goto_0
    invoke-virtual {p0}, Lcom/android/launcher3/DropTargetBar;->getAlpha()F

    move-result v0

    invoke-static {v0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 159
    invoke-virtual {p0, v0}, Lcom/android/launcher3/DropTargetBar;->setVisibility(I)V

    .line 160
    invoke-virtual {p0}, Lcom/android/launcher3/DropTargetBar;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object v0, Lcom/android/launcher3/DropTargetBar;->wu:Landroid/animation/TimeInterpolator;

    .line 161
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xaf

    .line 162
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iget-object v0, p0, Lcom/android/launcher3/DropTargetBar;->wv:Ljava/lang/Runnable;

    .line 163
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/DropTargetBar;->wy:Landroid/view/ViewPropertyAnimator;

    :cond_2
    return-void
.end method

.method private a(Landroid/view/View;Lcom/android/launcher3/dragndrop/b;)V
    .locals 2

    .line 134
    instance-of v0, p1, Lcom/android/launcher3/ButtonDropTarget;

    if-eqz v0, :cond_0

    .line 135
    check-cast p1, Lcom/android/launcher3/ButtonDropTarget;

    .line 136
    invoke-virtual {p1, p0}, Lcom/android/launcher3/ButtonDropTarget;->setDropTargetBar(Lcom/android/launcher3/DropTargetBar;)V

    .line 137
    invoke-virtual {p2, p1}, Lcom/android/launcher3/dragndrop/b;->a(Lcom/android/launcher3/dragndrop/b$a;)V

    .line 138
    invoke-virtual {p2, p1}, Lcom/android/launcher3/dragndrop/b;->b(Lcom/android/launcher3/m;)V

    goto :goto_1

    .line 139
    :cond_0
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 140
    check-cast p1, Landroid/view/ViewGroup;

    .line 141
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    .line 142
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v1, p2}, Lcom/android/launcher3/DropTargetBar;->a(Landroid/view/View;Lcom/android/launcher3/dragndrop/b;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method private c(ZZ)Z
    .locals 6

    .line 108
    invoke-virtual {p0}, Lcom/android/launcher3/DropTargetBar;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ltz v0, :cond_3

    .line 109
    invoke-virtual {p0, v0}, Lcom/android/launcher3/DropTargetBar;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    instance-of v4, v4, Lcom/android/launcher3/ButtonDropTarget;

    if-eqz v4, :cond_0

    .line 110
    invoke-virtual {p0, v0}, Lcom/android/launcher3/DropTargetBar;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/ButtonDropTarget;

    move-object v5, v4

    goto :goto_1

    .line 111
    :cond_0
    invoke-virtual {p0, v0}, Lcom/android/launcher3/DropTargetBar;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    instance-of v4, v4, Landroid/view/ViewGroup;

    if-eqz v4, :cond_2

    .line 113
    invoke-virtual {p0, v0}, Lcom/android/launcher3/DropTargetBar;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 114
    move-object v5, v4

    check-cast v5, Landroid/view/ViewGroup;

    invoke-virtual {v5, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/ButtonDropTarget;

    .line 120
    :goto_1
    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_2

    if-eqz p1, :cond_1

    .line 122
    invoke-virtual {v5, p2}, Lcom/android/launcher3/ButtonDropTarget;->T(Z)Z

    move-result v4

    or-int/2addr v3, v4

    goto :goto_2

    .line 123
    :cond_1
    invoke-virtual {v5}, Lcom/android/launcher3/ButtonDropTarget;->hm()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_3

    :cond_2
    :goto_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_3
    move v1, v3

    :goto_3
    return v1
.end method


# virtual methods
.method public a(Lcom/android/launcher3/m$a;Lcom/android/launcher3/dragndrop/d;)V
    .locals 0

    const/4 p1, 0x1

    .line 174
    invoke-direct {p0, p1}, Lcom/android/launcher3/DropTargetBar;->W(Z)V

    return-void
.end method

.method public hk()V
    .locals 2

    .line 187
    iget-boolean v0, p0, Lcom/android/launcher3/DropTargetBar;->ww:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 188
    invoke-direct {p0, v1}, Lcom/android/launcher3/DropTargetBar;->W(Z)V

    goto :goto_0

    .line 190
    :cond_0
    iput-boolean v1, p0, Lcom/android/launcher3/DropTargetBar;->ww:Z

    :goto_0
    return-void
.end method

.method protected ir()V
    .locals 1

    const/4 v0, 0x1

    .line 182
    iput-boolean v0, p0, Lcom/android/launcher3/DropTargetBar;->ww:Z

    return-void
.end method

.method protected onFinishInflate()V
    .locals 1

    .line 70
    invoke-super {p0}, Landroid/widget/LinearLayout;->onFinishInflate()V

    const/4 v0, 0x0

    .line 73
    invoke-virtual {p0, v0}, Lcom/android/launcher3/DropTargetBar;->setAlpha(F)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 83
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    const/4 v0, 0x0

    .line 85
    invoke-direct {p0, v0, v0}, Lcom/android/launcher3/DropTargetBar;->c(ZZ)Z

    move-result v0

    const/4 v1, 0x1

    .line 86
    invoke-direct {p0, v1, v0}, Lcom/android/launcher3/DropTargetBar;->c(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 88
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    :cond_0
    return-void
.end method

.method public setup(Lcom/android/launcher3/dragndrop/b;)V
    .locals 0

    .line 77
    invoke-virtual {p1, p0}, Lcom/android/launcher3/dragndrop/b;->a(Lcom/android/launcher3/dragndrop/b$a;)V

    .line 78
    invoke-direct {p0, p0, p1}, Lcom/android/launcher3/DropTargetBar;->a(Landroid/view/View;Lcom/android/launcher3/dragndrop/b;)V

    return-void
.end method
