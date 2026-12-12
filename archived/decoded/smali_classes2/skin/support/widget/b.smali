.class public Lskin/support/widget/b;
.super Lskin/support/widget/c;
.source "SkinCompatCompoundButtonHelper.java"


# instance fields
.field private eid:I

.field private eie:I

.field private final mView:Landroid/widget/CompoundButton;


# direct methods
.method public constructor <init>(Landroid/widget/CompoundButton;)V
    .locals 1

    .line 19
    invoke-direct {p0}, Lskin/support/widget/c;-><init>()V

    const/4 v0, 0x0

    .line 16
    iput v0, p0, Lskin/support/widget/b;->eid:I

    .line 17
    iput v0, p0, Lskin/support/widget/b;->eie:I

    .line 20
    iput-object p1, p0, Lskin/support/widget/b;->mView:Landroid/widget/CompoundButton;

    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 3

    .line 58
    iget v0, p0, Lskin/support/widget/b;->eid:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/widget/b;->eid:I

    .line 59
    iget v0, p0, Lskin/support/widget/b;->eid:I

    if-eqz v0, :cond_0

    .line 60
    iget-object v0, p0, Lskin/support/widget/b;->mView:Landroid/widget/CompoundButton;

    iget-object v1, p0, Lskin/support/widget/b;->mView:Landroid/widget/CompoundButton;

    invoke-virtual {v1}, Landroid/widget/CompoundButton;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lskin/support/widget/b;->eid:I

    invoke-static {v1, v2}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 62
    :cond_0
    iget v0, p0, Lskin/support/widget/b;->eie:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/widget/b;->eie:I

    .line 63
    iget v0, p0, Lskin/support/widget/b;->eie:I

    if-eqz v0, :cond_1

    .line 64
    iget-object v0, p0, Lskin/support/widget/b;->mView:Landroid/widget/CompoundButton;

    iget-object v1, p0, Lskin/support/widget/b;->mView:Landroid/widget/CompoundButton;

    invoke-virtual {v1}, Landroid/widget/CompoundButton;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lskin/support/widget/b;->eie:I

    invoke-static {v1, v2}, Ldef/clw;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/support/v4/widget/CompoundButtonCompat;->setButtonTintList(Landroid/widget/CompoundButton;Landroid/content/res/ColorStateList;)V

    :cond_1
    return-void
.end method

.method loadFromAttributes(Landroid/util/AttributeSet;I)V
    .locals 3

    .line 24
    iget-object v0, p0, Lskin/support/widget/b;->mView:Landroid/widget/CompoundButton;

    invoke-virtual {v0}, Landroid/widget/CompoundButton;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Ldef/clm$l;->CompoundButton:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, p2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 27
    :try_start_0
    sget p2, Ldef/clm$l;->CompoundButton_android_button:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 28
    sget p2, Ldef/clm$l;->CompoundButton_android_button:I

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lskin/support/widget/b;->eid:I

    .line 36
    :cond_0
    sget p2, Ldef/clm$l;->CompoundButton_buttonTint:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 37
    sget p2, Ldef/clm$l;->CompoundButton_buttonTint:I

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lskin/support/widget/b;->eie:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 46
    :cond_1
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 48
    invoke-virtual {p0}, Lskin/support/widget/b;->aeq()V

    return-void

    :catchall_0
    move-exception p2

    .line 46
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw p2
.end method

.method public setButtonDrawable(I)V
    .locals 0

    .line 52
    iput p1, p0, Lskin/support/widget/b;->eid:I

    .line 53
    invoke-virtual {p0}, Lskin/support/widget/b;->aeq()V

    return-void
.end method
