.class public Lskin/support/design/widget/SkinMaterialTabLayout;
.super Landroid/support/design/widget/TabLayout;
.source "SkinMaterialTabLayout.java"

# interfaces
.implements Lskin/support/widget/g;


# instance fields
.field private ehB:I

.field private ehC:I

.field private ehD:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 25
    invoke-direct {p0, p1, v0}, Lskin/support/design/widget/SkinMaterialTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 29
    invoke-direct {p0, p1, p2, v0}, Lskin/support/design/widget/SkinMaterialTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 33
    invoke-direct {p0, p1, p2, p3}, Landroid/support/design/widget/TabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Lskin/support/design/widget/SkinMaterialTabLayout;->ehB:I

    .line 21
    iput v0, p0, Lskin/support/design/widget/SkinMaterialTabLayout;->ehC:I

    .line 22
    iput v0, p0, Lskin/support/design/widget/SkinMaterialTabLayout;->ehD:I

    .line 34
    sget-object v1, Ldef/cma$m;->TabLayout:[I

    invoke-virtual {p1, p2, v1, p3, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 37
    sget p3, Ldef/cma$m;->TabLayout_tabIndicatorColor:I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    iput p3, p0, Lskin/support/design/widget/SkinMaterialTabLayout;->ehB:I

    .line 39
    sget p3, Ldef/cma$m;->TabLayout_tabTextAppearance:I

    sget v1, Ldef/cma$l;->TextAppearance_Design_Tab:I

    invoke-virtual {p2, p3, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    .line 42
    sget-object v1, Ldef/cma$m;->SkinTextAppearance:[I

    invoke-virtual {p1, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 44
    :try_start_0
    sget p3, Ldef/cma$m;->SkinTextAppearance_android_textColor:I

    invoke-virtual {p1, p3, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    iput p3, p0, Lskin/support/design/widget/SkinMaterialTabLayout;->ehC:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 46
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 49
    sget p1, Ldef/cma$m;->TabLayout_tabTextColor:I

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 51
    sget p1, Ldef/cma$m;->TabLayout_tabTextColor:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    iput p1, p0, Lskin/support/design/widget/SkinMaterialTabLayout;->ehC:I

    .line 54
    :cond_0
    sget p1, Ldef/cma$m;->TabLayout_tabSelectedTextColor:I

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 58
    sget p1, Ldef/cma$m;->TabLayout_tabSelectedTextColor:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    iput p1, p0, Lskin/support/design/widget/SkinMaterialTabLayout;->ehD:I

    .line 60
    :cond_1
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 61
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialTabLayout;->aeq()V

    return-void

    :catchall_0
    move-exception p2

    .line 46
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw p2
.end method


# virtual methods
.method public aeq()V
    .locals 2

    .line 66
    iget v0, p0, Lskin/support/design/widget/SkinMaterialTabLayout;->ehB:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/design/widget/SkinMaterialTabLayout;->ehB:I

    .line 67
    iget v0, p0, Lskin/support/design/widget/SkinMaterialTabLayout;->ehB:I

    if-eqz v0, :cond_0

    .line 68
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialTabLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/design/widget/SkinMaterialTabLayout;->ehB:I

    invoke-static {v0, v1}, Ldef/clw;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lskin/support/design/widget/SkinMaterialTabLayout;->setSelectedTabIndicatorColor(I)V

    .line 70
    :cond_0
    iget v0, p0, Lskin/support/design/widget/SkinMaterialTabLayout;->ehC:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/design/widget/SkinMaterialTabLayout;->ehC:I

    .line 71
    iget v0, p0, Lskin/support/design/widget/SkinMaterialTabLayout;->ehC:I

    if-eqz v0, :cond_1

    .line 72
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialTabLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/design/widget/SkinMaterialTabLayout;->ehC:I

    invoke-static {v0, v1}, Ldef/clw;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p0, v0}, Lskin/support/design/widget/SkinMaterialTabLayout;->setTabTextColors(Landroid/content/res/ColorStateList;)V

    .line 74
    :cond_1
    iget v0, p0, Lskin/support/design/widget/SkinMaterialTabLayout;->ehD:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/design/widget/SkinMaterialTabLayout;->ehD:I

    .line 75
    iget v0, p0, Lskin/support/design/widget/SkinMaterialTabLayout;->ehD:I

    if-eqz v0, :cond_2

    .line 76
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialTabLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/design/widget/SkinMaterialTabLayout;->ehD:I

    invoke-static {v0, v1}, Ldef/clw;->getColor(Landroid/content/Context;I)I

    move-result v0

    .line 77
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialTabLayout;->getTabTextColors()Landroid/content/res/ColorStateList;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 78
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialTabLayout;->getTabTextColors()Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v1

    invoke-virtual {p0, v1, v0}, Lskin/support/design/widget/SkinMaterialTabLayout;->setTabTextColors(II)V

    :cond_2
    return-void
.end method
