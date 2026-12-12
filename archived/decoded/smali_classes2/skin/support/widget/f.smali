.class public Lskin/support/widget/f;
.super Lskin/support/widget/e;
.source "SkinCompatSeekBarHelper.java"


# instance fields
.field private ein:I

.field private final mView:Landroid/widget/SeekBar;


# direct methods
.method public constructor <init>(Landroid/widget/SeekBar;)V
    .locals 1

    .line 19
    invoke-direct {p0, p1}, Lskin/support/widget/e;-><init>(Landroid/widget/ProgressBar;)V

    const/4 v0, 0x0

    .line 16
    iput v0, p0, Lskin/support/widget/f;->ein:I

    .line 20
    iput-object p1, p0, Lskin/support/widget/f;->mView:Landroid/widget/SeekBar;

    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 3

    .line 57
    invoke-super {p0}, Lskin/support/widget/e;->aeq()V

    .line 58
    iget v0, p0, Lskin/support/widget/f;->ein:I

    invoke-static {v0}, Lskin/support/widget/f;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/widget/f;->ein:I

    .line 59
    iget v0, p0, Lskin/support/widget/f;->ein:I

    if-eqz v0, :cond_0

    .line 60
    iget-object v0, p0, Lskin/support/widget/f;->mView:Landroid/widget/SeekBar;

    iget-object v1, p0, Lskin/support/widget/f;->mView:Landroid/widget/SeekBar;

    invoke-virtual {v1}, Landroid/widget/SeekBar;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lskin/support/widget/f;->ein:I

    invoke-static {v1, v2}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method loadFromAttributes(Landroid/util/AttributeSet;I)V
    .locals 3

    .line 25
    invoke-super {p0, p1, p2}, Lskin/support/widget/e;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    .line 27
    iget-object v0, p0, Lskin/support/widget/f;->mView:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Ldef/clm$l;->AppCompatSeekBar:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, p2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 28
    sget p2, Ldef/clm$l;->AppCompatSeekBar_android_thumb:I

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lskin/support/widget/f;->ein:I

    .line 49
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 52
    invoke-virtual {p0}, Lskin/support/widget/f;->aeq()V

    return-void
.end method
