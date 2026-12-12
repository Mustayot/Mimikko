.class public Ldef/biv;
.super Ldef/bit;
.source "SeekBarPreferenceItem.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/biv$a;
    }
.end annotation


# instance fields
.field private cXo:I

.field private cXp:I

.field private cXq:Ldef/biv$a;

.field private mProgress:I


# direct methods
.method public constructor <init>(IIILdef/biv$a;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ldef/bit;-><init>()V

    .line 30
    iput p1, p0, Ldef/biv;->mProgress:I

    .line 31
    iput p3, p0, Ldef/biv;->cXp:I

    .line 32
    iput p2, p0, Ldef/biv;->cXo:I

    .line 33
    iput-object p4, p0, Ldef/biv;->cXq:Ldef/biv$a;

    return-void
.end method

.method static synthetic a(Ldef/biv;I)I
    .locals 0

    .line 16
    iput p1, p0, Ldef/biv;->mProgress:I

    return p1
.end method

.method private b(Landroid/widget/SeekBar;I)V
    .locals 3

    .line 77
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, p2, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 78
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, p2, v1}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    return-void
.end method

.method static synthetic d(Ldef/biv;)I
    .locals 0

    .line 16
    iget p0, p0, Ldef/biv;->cXo:I

    return p0
.end method

.method static synthetic e(Ldef/biv;)Ldef/biv$a;
    .locals 0

    .line 16
    iget-object p0, p0, Ldef/biv;->cXq:Ldef/biv$a;

    return-object p0
.end method


# virtual methods
.method public a(Ldef/biu;)V
    .locals 3

    .line 38
    invoke-super {p0, p1}, Ldef/bit;->a(Ldef/biu;)V

    .line 39
    sget v0, Ldef/bic$i;->seek_bar:I

    invoke-virtual {p1, v0}, Ldef/biu;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 40
    iget v1, p0, Ldef/biv;->cXf:I

    if-eqz v1, :cond_0

    .line 41
    iget v1, p0, Ldef/biv;->cXf:I

    invoke-direct {p0, v0, v1}, Ldef/biv;->b(Landroid/widget/SeekBar;I)V

    .line 43
    :cond_0
    iget-object v1, p1, Ldef/biu;->cXm:Landroid/widget/TextView;

    invoke-virtual {p0, v1}, Ldef/biv;->r(Landroid/widget/TextView;)V

    .line 44
    iget v1, p0, Ldef/biv;->cXp:I

    iget v2, p0, Ldef/biv;->cXo:I

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 45
    iget v1, p0, Ldef/biv;->mProgress:I

    iget v2, p0, Ldef/biv;->cXo:I

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 46
    new-instance v1, Ldef/biv$1;

    invoke-direct {v1, p0, p1}, Ldef/biv$1;-><init>(Ldef/biv;Ldef/biu;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method public getProgress()I
    .locals 1

    .line 69
    iget v0, p0, Ldef/biv;->mProgress:I

    return v0
.end method

.method public r(Landroid/widget/TextView;)V
    .locals 1

    .line 73
    iget-object v0, p0, Ldef/biv;->summary:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Ldef/biv;->mProgress:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/biv;->summary:Ljava/lang/String;

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
