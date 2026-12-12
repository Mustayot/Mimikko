.class public Lskin/support/widget/d;
.super Lskin/support/widget/c;
.source "SkinCompatImageHelper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "d"


# instance fields
.field private eig:I

.field private eih:I

.field private final mView:Landroid/widget/ImageView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/widget/ImageView;)V
    .locals 1

    .line 20
    invoke-direct {p0}, Lskin/support/widget/c;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput v0, p0, Lskin/support/widget/d;->eig:I

    .line 18
    iput v0, p0, Lskin/support/widget/d;->eih:I

    .line 21
    iput-object p1, p0, Lskin/support/widget/d;->mView:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 2

    .line 44
    iget v0, p0, Lskin/support/widget/d;->eih:I

    invoke-static {v0}, Lskin/support/widget/d;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/widget/d;->eih:I

    .line 45
    iget v0, p0, Lskin/support/widget/d;->eih:I

    if-eqz v0, :cond_0

    .line 46
    iget-object v0, p0, Lskin/support/widget/d;->mView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/widget/d;->eih:I

    invoke-static {v0, v1}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 48
    iget-object v1, p0, Lskin/support/widget/d;->mView:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 51
    :cond_0
    iget v0, p0, Lskin/support/widget/d;->eig:I

    invoke-static {v0}, Lskin/support/widget/d;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/widget/d;->eig:I

    .line 52
    iget v0, p0, Lskin/support/widget/d;->eig:I

    if-nez v0, :cond_1

    return-void

    .line 55
    :cond_1
    iget-object v0, p0, Lskin/support/widget/d;->mView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/widget/d;->eig:I

    invoke-static {v0, v1}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 57
    iget-object v1, p0, Lskin/support/widget/d;->mView:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public loadFromAttributes(Landroid/util/AttributeSet;I)V
    .locals 4

    const/4 v0, 0x0

    .line 27
    :try_start_0
    iget-object v1, p0, Lskin/support/widget/d;->mView:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Ldef/clm$l;->SkinCompatImageView:[I

    const/4 v3, 0x0

    invoke-virtual {v1, p1, v2, p2, v3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 28
    :try_start_1
    sget p2, Ldef/clm$l;->SkinCompatImageView_android_src:I

    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lskin/support/widget/d;->eig:I

    .line 29
    sget p2, Ldef/clm$l;->SkinCompatImageView_srcCompat:I

    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lskin/support/widget/d;->eih:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_0

    .line 32
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 35
    :cond_0
    invoke-virtual {p0}, Lskin/support/widget/d;->aeq()V

    return-void

    :catchall_0
    move-exception p2

    goto :goto_0

    :catchall_1
    move-exception p2

    move-object p1, v0

    :goto_0
    if-eqz p1, :cond_1

    .line 32
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    :cond_1
    throw p2
.end method

.method public setImageResource(I)V
    .locals 0

    .line 39
    iput p1, p0, Lskin/support/widget/d;->eig:I

    .line 40
    invoke-virtual {p0}, Lskin/support/widget/d;->aeq()V

    return-void
.end method
