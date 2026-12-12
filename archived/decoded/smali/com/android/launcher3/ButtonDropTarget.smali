.class public abstract Lcom/android/launcher3/ButtonDropTarget;
.super Landroid/support/v7/widget/AppCompatTextView;
.source "ButtonDropTarget.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/android/launcher3/dragndrop/b$a;
.implements Lcom/android/launcher3/m;


# static fields
.field private static final rR:I = 0x11d


# instance fields
.field protected bI:Z

.field protected mDrawable:Landroid/graphics/drawable/Drawable;

.field protected mText:Ljava/lang/CharSequence;

.field protected final pD:Lcom/android/launcher3/Launcher;

.field private final rS:Z

.field private rT:I

.field protected rU:Lcom/android/launcher3/DropTargetBar;

.field private rV:Z

.field private final rW:I

.field protected rX:I

.field protected rY:Landroid/content/res/ColorStateList;

.field private rZ:Landroid/animation/AnimatorSet;

.field sb:Landroid/graphics/ColorMatrix;

.field sc:Landroid/graphics/ColorMatrix;

.field se:Landroid/graphics/ColorMatrix;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 85
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/ButtonDropTarget;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    .line 89
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 75
    iput v0, p0, Lcom/android/launcher3/ButtonDropTarget;->rX:I

    .line 90
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v1

    iput-object v1, p0, Lcom/android/launcher3/ButtonDropTarget;->pD:Lcom/android/launcher3/Launcher;

    .line 92
    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 93
    sget v2, Lcom/android/launcher3/ba$g;->drop_target_drag_padding:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/ButtonDropTarget;->rT:I

    .line 95
    sget-object v2, Lcom/android/launcher3/ba$s;->ButtonDropTarget:[I

    invoke-virtual {p1, p2, v2, p3, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 97
    sget p2, Lcom/android/launcher3/ba$s;->ButtonDropTarget_hideParentOnDisable:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/android/launcher3/ButtonDropTarget;->rS:Z

    .line 98
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 99
    sget p1, Lcom/android/launcher3/ba$g;->drag_distanceThreshold:I

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/ButtonDropTarget;->rW:I

    return-void
.end method

.method private O(I)V
    .locals 5
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    .line 156
    iget-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->rZ:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    .line 157
    iget-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->rZ:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    .line 160
    :cond_0
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->rZ:Landroid/animation/AnimatorSet;

    .line 161
    iget-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->rZ:Landroid/animation/AnimatorSet;

    const-wide/16 v1, 0x78

    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 163
    iget-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->sb:Landroid/graphics/ColorMatrix;

    if-nez v0, :cond_1

    .line 164
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->sb:Landroid/graphics/ColorMatrix;

    .line 165
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->sc:Landroid/graphics/ColorMatrix;

    .line 166
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->se:Landroid/graphics/ColorMatrix;

    .line 169
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->getTextColor()I

    move-result v0

    iget-object v1, p0, Lcom/android/launcher3/ButtonDropTarget;->sb:Landroid/graphics/ColorMatrix;

    invoke-static {v0, v1}, Lcom/android/launcher3/util/ac;->a(ILandroid/graphics/ColorMatrix;)V

    .line 170
    iget-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->sc:Landroid/graphics/ColorMatrix;

    invoke-static {p1, v0}, Lcom/android/launcher3/util/ac;->a(ILandroid/graphics/ColorMatrix;)V

    .line 171
    new-instance v0, Landroid/animation/FloatArrayEvaluator;

    iget-object v1, p0, Lcom/android/launcher3/ButtonDropTarget;->se:Landroid/graphics/ColorMatrix;

    .line 172
    invoke-virtual {v1}, Landroid/graphics/ColorMatrix;->getArray()[F

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/animation/FloatArrayEvaluator;-><init>([F)V

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/android/launcher3/ButtonDropTarget;->sb:Landroid/graphics/ColorMatrix;

    .line 173
    invoke-virtual {v2}, Landroid/graphics/ColorMatrix;->getArray()[F

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/android/launcher3/ButtonDropTarget;->sc:Landroid/graphics/ColorMatrix;

    invoke-virtual {v2}, Landroid/graphics/ColorMatrix;->getArray()[F

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    .line 171
    invoke-static {v0, v1}, Landroid/animation/ValueAnimator;->ofObject(Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 174
    new-instance v1, Lcom/android/launcher3/ButtonDropTarget$1;

    invoke-direct {v1, p0}, Lcom/android/launcher3/ButtonDropTarget$1;-><init>(Lcom/android/launcher3/ButtonDropTarget;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 183
    iget-object v1, p0, Lcom/android/launcher3/ButtonDropTarget;->rZ:Landroid/animation/AnimatorSet;

    invoke-virtual {v1, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 184
    iget-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->rZ:Landroid/animation/AnimatorSet;

    const-string v1, "textColor"

    new-array v2, v4, [I

    aput p1, v2, v3

    invoke-static {p0, v1, v2}, Landroid/animation/ObjectAnimator;->ofArgb(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 185
    iget-object p1, p0, Lcom/android/launcher3/ButtonDropTarget;->rZ:Landroid/animation/AnimatorSet;

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method


# virtual methods
.method public T(Z)Z
    .locals 2

    if-eqz p1, :cond_0

    .line 332
    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    if-nez p1, :cond_2

    iget-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->mText:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 p1, 0x0

    return p1

    :cond_2
    if-eqz p1, :cond_3

    const-string p1, ""

    goto :goto_0

    .line 336
    :cond_3
    iget-object p1, p0, Lcom/android/launcher3/ButtonDropTarget;->mText:Ljava/lang/CharSequence;

    :goto_0
    invoke-virtual {p0, p1}, Lcom/android/launcher3/ButtonDropTarget;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    return p1
.end method

.method public final a(Lcom/android/launcher3/m$a;)V
    .locals 3

    .line 123
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    iget v1, p0, Lcom/android/launcher3/ButtonDropTarget;->rX:I

    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/DragView;->setColor(I)V

    .line 124
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_0

    .line 125
    iget v0, p0, Lcom/android/launcher3/ButtonDropTarget;->rX:I

    invoke-direct {p0, v0}, Lcom/android/launcher3/ButtonDropTarget;->O(I)V

    goto :goto_0

    .line 127
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->se:Landroid/graphics/ColorMatrix;

    if-nez v0, :cond_1

    .line 128
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->se:Landroid/graphics/ColorMatrix;

    .line 130
    :cond_1
    iget v0, p0, Lcom/android/launcher3/ButtonDropTarget;->rX:I

    iget-object v1, p0, Lcom/android/launcher3/ButtonDropTarget;->se:Landroid/graphics/ColorMatrix;

    invoke-static {v0, v1}, Lcom/android/launcher3/dragndrop/DragView;->setColorScale(ILandroid/graphics/ColorMatrix;)V

    .line 131
    iget-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->mDrawable:Landroid/graphics/drawable/Drawable;

    new-instance v1, Landroid/graphics/ColorMatrixColorFilter;

    iget-object v2, p0, Lcom/android/launcher3/ButtonDropTarget;->se:Landroid/graphics/ColorMatrix;

    invoke-direct {v1, v2}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 132
    iget v0, p0, Lcom/android/launcher3/ButtonDropTarget;->rX:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/ButtonDropTarget;->setTextColor(I)V

    .line 134
    :goto_0
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wr:Lcom/android/launcher3/accessibility/c;

    if-eqz v0, :cond_2

    .line 135
    iget-object p1, p1, Lcom/android/launcher3/m$a;->wr:Lcom/android/launcher3/accessibility/c;

    invoke-virtual {p1}, Lcom/android/launcher3/accessibility/c;->cancel()V

    :cond_2
    const/4 p1, 0x4

    .line 137
    invoke-virtual {p0, p1}, Lcom/android/launcher3/ButtonDropTarget;->sendAccessibilityEvent(I)V

    return-void
.end method

.method public a(Lcom/android/launcher3/m$a;Lcom/android/launcher3/dragndrop/d;)V
    .locals 2

    .line 202
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    iget-object p1, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    invoke-virtual {p0, v0, p1}, Lcom/android/launcher3/ButtonDropTarget;->a(Lcom/android/launcher3/l;Lcom/android/launcher3/aa;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/launcher3/ButtonDropTarget;->bI:Z

    .line 203
    iget-object p1, p0, Lcom/android/launcher3/ButtonDropTarget;->mDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 204
    iget-object p1, p0, Lcom/android/launcher3/ButtonDropTarget;->rZ:Landroid/animation/AnimatorSet;

    if-eqz p1, :cond_0

    .line 205
    iget-object p1, p0, Lcom/android/launcher3/ButtonDropTarget;->rZ:Landroid/animation/AnimatorSet;

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->cancel()V

    .line 206
    iput-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->rZ:Landroid/animation/AnimatorSet;

    .line 208
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/ButtonDropTarget;->rY:Landroid/content/res/ColorStateList;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/ButtonDropTarget;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 209
    iget-boolean p1, p0, Lcom/android/launcher3/ButtonDropTarget;->rS:Z

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_1
    move-object p1, p0

    :goto_0
    iget-boolean v1, p0, Lcom/android/launcher3/ButtonDropTarget;->bI:Z

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    const/16 v1, 0x8

    .line 210
    :goto_1
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 212
    iget-boolean p1, p2, Lcom/android/launcher3/dragndrop/d;->VL:Z

    iput-boolean p1, p0, Lcom/android/launcher3/ButtonDropTarget;->rV:Z

    .line 213
    iget-boolean p1, p0, Lcom/android/launcher3/ButtonDropTarget;->rV:Z

    if-eqz p1, :cond_3

    move-object v0, p0

    :cond_3
    invoke-virtual {p0, v0}, Lcom/android/launcher3/ButtonDropTarget;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected abstract a(Lcom/android/launcher3/l;Lcom/android/launcher3/aa;)Z
.end method

.method public b(Lcom/android/launcher3/m$a;)V
    .locals 0

    return-void
.end method

.method public c(Landroid/graphics/Rect;)V
    .locals 3

    .line 270
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatTextView;->getHitRect(Landroid/graphics/Rect;)V

    .line 271
    iget v0, p1, Landroid/graphics/Rect;->bottom:I

    iget v1, p0, Lcom/android/launcher3/ButtonDropTarget;->rT:I

    add-int/2addr v0, v1

    iput v0, p1, Landroid/graphics/Rect;->bottom:I

    const/4 v0, 0x2

    .line 273
    new-array v0, v0, [I

    .line 274
    iget-object v1, p0, Lcom/android/launcher3/ButtonDropTarget;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v1

    invoke-virtual {v1, p0, v0}, Lcom/android/launcher3/dragndrop/DragLayer;->b(Landroid/view/View;[I)F

    const/4 v1, 0x0

    .line 275
    aget v1, v0, v1

    const/4 v2, 0x1

    aget v0, v0, v2

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Rect;->offsetTo(II)V

    return-void
.end method

.method public final c(Lcom/android/launcher3/m$a;)V
    .locals 1

    .line 191
    iget-boolean v0, p1, Lcom/android/launcher3/m$a;->wj:Z

    if-nez v0, :cond_0

    .line 192
    iget-object p1, p1, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/dragndrop/DragView;->setColor(I)V

    .line 193
    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->hi()V

    goto :goto_0

    .line 196
    :cond_0
    iget-object p1, p1, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    iget v0, p0, Lcom/android/launcher3/ButtonDropTarget;->rX:I

    invoke-virtual {p1, v0}, Lcom/android/launcher3/dragndrop/DragView;->setColor(I)V

    :goto_0
    return-void
.end method

.method public final d(Lcom/android/launcher3/m$a;)Z
    .locals 1

    .line 218
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    iget-object p1, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    invoke-virtual {p0, v0, p1}, Lcom/android/launcher3/ButtonDropTarget;->a(Lcom/android/launcher3/l;Lcom/android/launcher3/aa;)Z

    move-result p1

    return p1
.end method

.method public e(Lcom/android/launcher3/m$a;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 240
    iget-object v2, v0, Lcom/android/launcher3/ButtonDropTarget;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v2}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v3

    .line 241
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    .line 242
    iget-object v2, v1, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v3, v2, v5}, Lcom/android/launcher3/dragndrop/DragLayer;->b(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 244
    invoke-virtual/range {p0 .. p1}, Lcom/android/launcher3/ButtonDropTarget;->g(Lcom/android/launcher3/m$a;)Landroid/graphics/Rect;

    move-result-object v6

    .line 245
    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-float v4, v4

    div-float v7, v2, v4

    .line 246
    iget-object v2, v0, Lcom/android/launcher3/ButtonDropTarget;->rU:Lcom/android/launcher3/DropTargetBar;

    invoke-virtual {v2}, Lcom/android/launcher3/DropTargetBar;->ir()V

    .line 248
    new-instance v15, Lcom/android/launcher3/ButtonDropTarget$2;

    invoke-direct {v15, v0, v1}, Lcom/android/launcher3/ButtonDropTarget$2;-><init>(Lcom/android/launcher3/ButtonDropTarget;Lcom/android/launcher3/m$a;)V

    .line 256
    iget-object v4, v1, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    new-instance v13, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v13, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    new-instance v14, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v14}, Landroid/view/animation/LinearInterpolator;-><init>()V

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const v10, 0x3dcccccd    # 0.1f

    const v11, 0x3dcccccd    # 0.1f

    const/16 v12, 0x11d

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-virtual/range {v3 .. v17}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Lcom/android/launcher3/dragndrop/DragView;Landroid/graphics/Rect;Landroid/graphics/Rect;FFFFFILandroid/view/animation/Interpolator;Landroid/view/animation/Interpolator;Ljava/lang/Runnable;ILandroid/view/View;)V

    return-void
.end method

.method public abstract f(Lcom/android/launcher3/m$a;)V
.end method

.method public g(Lcom/android/launcher3/m$a;)Landroid/graphics/Rect;
    .locals 8

    .line 279
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredWidth()I

    move-result v0

    .line 280
    iget-object p1, p1, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredHeight()I

    move-result p1

    .line 281
    iget-object v1, p0, Lcom/android/launcher3/ButtonDropTarget;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    .line 282
    iget-object v2, p0, Lcom/android/launcher3/ButtonDropTarget;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    .line 283
    iget-object v3, p0, Lcom/android/launcher3/ButtonDropTarget;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v3}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v3

    .line 286
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    .line 287
    invoke-virtual {v3, p0, v4}, Lcom/android/launcher3/dragndrop/DragLayer;->b(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 295
    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-static {v3}, Lcom/android/launcher3/bf;->b(Landroid/content/res/Resources;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 296
    iget v3, v4, Landroid/graphics/Rect;->right:I

    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->getPaddingRight()I

    move-result v5

    sub-int/2addr v3, v5

    sub-int v5, v3, v1

    goto :goto_0

    .line 299
    :cond_0
    iget v3, v4, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->getPaddingLeft()I

    move-result v5

    add-int/2addr v5, v3

    add-int v3, v5, v1

    .line 303
    :goto_0
    iget v6, v4, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->getMeasuredHeight()I

    move-result v7

    sub-int/2addr v7, v2

    div-int/lit8 v7, v7, 0x2

    add-int/2addr v6, v7

    add-int v7, v6, v2

    .line 306
    invoke-virtual {v4, v5, v6, v3, v7}, Landroid/graphics/Rect;->set(IIII)V

    sub-int/2addr v0, v1

    neg-int v0, v0

    .line 309
    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p1, v2

    neg-int p1, p1

    .line 310
    div-int/lit8 p1, p1, 0x2

    .line 311
    invoke-virtual {v4, v0, p1}, Landroid/graphics/Rect;->offset(II)V

    return-object v4
.end method

.method public getTextColor()I
    .locals 1

    .line 325
    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v0

    return v0
.end method

.method protected hi()V
    .locals 2

    .line 146
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_0

    .line 147
    iget-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->rY:Landroid/content/res/ColorStateList;

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/launcher3/ButtonDropTarget;->O(I)V

    goto :goto_0

    .line 149
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->mDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 150
    iget-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->rY:Landroid/content/res/ColorStateList;

    invoke-virtual {p0, v0}, Lcom/android/launcher3/ButtonDropTarget;->setTextColor(Landroid/content/res/ColorStateList;)V

    :goto_0
    return-void
.end method

.method public hj()Z
    .locals 2

    .line 225
    iget-boolean v0, p0, Lcom/android/launcher3/ButtonDropTarget;->bI:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/android/launcher3/ButtonDropTarget;->rV:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->pD:Lcom/android/launcher3/Launcher;

    .line 226
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/b;->pr()F

    move-result v0

    iget v1, p0, Lcom/android/launcher3/ButtonDropTarget;->rW:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hk()V
    .locals 1

    const/4 v0, 0x0

    .line 231
    iput-boolean v0, p0, Lcom/android/launcher3/ButtonDropTarget;->bI:Z

    const/4 v0, 0x0

    .line 232
    invoke-virtual {p0, v0}, Lcom/android/launcher3/ButtonDropTarget;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public hl()V
    .locals 0

    return-void
.end method

.method public hm()Z
    .locals 4

    .line 341
    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->getMeasuredWidth()I

    move-result v0

    .line 342
    iget-boolean v1, p0, Lcom/android/launcher3/ButtonDropTarget;->rS:Z

    if-eqz v1, :cond_0

    .line 343
    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 344
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getMeasuredWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    .line 345
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v0

    sub-int v0, v1, v0

    .line 347
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->getPaddingRight()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/android/launcher3/ButtonDropTarget;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    add-int/2addr v1, v2

    .line 348
    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->getCompoundDrawablePadding()I

    move-result v2

    add-int/2addr v1, v2

    sub-int/2addr v0, v1

    .line 349
    iget-object v1, p0, Lcom/android/launcher3/ButtonDropTarget;->mText:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    int-to-float v0, v0

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v1, v2, v0, v3}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 351
    iget-object v1, p0, Lcom/android/launcher3/ButtonDropTarget;->mText:Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 318
    iget-object p1, p0, Lcom/android/launcher3/ButtonDropTarget;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->getAccessibilityDelegate()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 321
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/ButtonDropTarget;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->getAccessibilityDelegate()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0, v0}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->a(Landroid/view/View;Landroid/graphics/Rect;Ljava/lang/String;)V

    return-void
.end method

.method protected onFinishInflate()V
    .locals 1

    .line 104
    invoke-super {p0}, Landroid/support/v7/widget/AppCompatTextView;->onFinishInflate()V

    .line 105
    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->mText:Ljava/lang/CharSequence;

    .line 106
    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/ButtonDropTarget;->rY:Landroid/content/res/ColorStateList;

    return-void
.end method

.method protected setDrawable(I)V
    .locals 1

    .line 112
    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/support/v7/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/4 v0, 0x0

    .line 113
    invoke-virtual {p0, p1, v0, v0, v0}, Lcom/android/launcher3/ButtonDropTarget;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 114
    invoke-virtual {p0}, Lcom/android/launcher3/ButtonDropTarget;->getCompoundDrawablesRelative()[Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/4 v0, 0x0

    aget-object p1, p1, v0

    iput-object p1, p0, Lcom/android/launcher3/ButtonDropTarget;->mDrawable:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setDropTargetBar(Lcom/android/launcher3/DropTargetBar;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lcom/android/launcher3/ButtonDropTarget;->rU:Lcom/android/launcher3/DropTargetBar;

    return-void
.end method
