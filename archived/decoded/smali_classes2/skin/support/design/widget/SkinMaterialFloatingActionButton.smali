.class public Lskin/support/design/widget/SkinMaterialFloatingActionButton;
.super Landroid/support/design/widget/FloatingActionButton;
.source "SkinMaterialFloatingActionButton.java"

# interfaces
.implements Lskin/support/widget/g;


# instance fields
.field private ehx:I

.field private ehy:I

.field private ehz:Lskin/support/widget/d;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, p1, v0}, Lskin/support/design/widget/SkinMaterialFloatingActionButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, p1, p2, v0}, Lskin/support/design/widget/SkinMaterialFloatingActionButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    .line 35
    invoke-direct {p0, p1, p2, p3}, Landroid/support/design/widget/FloatingActionButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 21
    iput v0, p0, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->ehx:I

    .line 22
    iput v0, p0, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->ehy:I

    .line 36
    sget-object v1, Ldef/cma$m;->FloatingActionButton:[I

    sget v2, Ldef/cma$l;->Widget_Design_FloatingActionButton:I

    invoke-virtual {p1, p2, v1, p3, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 39
    sget v1, Ldef/cma$m;->FloatingActionButton_backgroundTint:I

    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v1

    iput v1, p0, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->ehy:I

    .line 40
    sget v1, Ldef/cma$m;->FloatingActionButton_rippleColor:I

    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->ehx:I

    .line 41
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 42
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->bcc()V

    .line 43
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->bcd()V

    .line 45
    new-instance p1, Lskin/support/widget/d;

    invoke-direct {p1, p0}, Lskin/support/widget/d;-><init>(Landroid/widget/ImageView;)V

    iput-object p1, p0, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->ehz:Lskin/support/widget/d;

    .line 46
    iget-object p1, p0, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->ehz:Lskin/support/widget/d;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/d;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private bcc()V
    .locals 2

    .line 50
    iget v0, p0, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->ehy:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->ehy:I

    .line 51
    iget v0, p0, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->ehy:I

    if-eqz v0, :cond_0

    .line 52
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->ehy:I

    invoke-static {v0, v1}, Ldef/clw;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p0, v0}, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    :cond_0
    return-void
.end method

.method private bcd()V
    .locals 2

    .line 57
    iget v0, p0, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->ehx:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->ehx:I

    .line 58
    iget v0, p0, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->ehx:I

    if-eqz v0, :cond_0

    .line 59
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->ehx:I

    invoke-static {v0, v1}, Ldef/clw;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->setRippleColor(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 1

    .line 65
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->bcc()V

    .line 66
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->bcd()V

    .line 67
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->ehz:Lskin/support/widget/d;

    if-eqz v0, :cond_0

    .line 68
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialFloatingActionButton;->ehz:Lskin/support/widget/d;

    invoke-virtual {v0}, Lskin/support/widget/d;->aeq()V

    :cond_0
    return-void
.end method
