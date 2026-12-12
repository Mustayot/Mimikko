.class public Lskin/support/design/widget/SkinMaterialNavigationView;
.super Landroid/support/design/widget/NavigationView;
.source "SkinMaterialNavigationView.java"

# interfaces
.implements Lskin/support/widget/g;


# static fields
.field private static final CHECKED_STATE_SET:[I

.field private static final DISABLED_STATE_SET:[I


# instance fields
.field private cnK:Lskin/support/widget/a;

.field private ehA:I

.field private ehs:I

.field private eht:I

.field private ehu:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x1

    .line 27
    new-array v1, v0, [I

    const/4 v2, 0x0

    const v3, 0x10100a0

    aput v3, v1, v2

    sput-object v1, Lskin/support/design/widget/SkinMaterialNavigationView;->CHECKED_STATE_SET:[I

    .line 28
    new-array v0, v0, [I

    const v1, -0x101009e

    aput v1, v0, v2

    sput-object v0, Lskin/support/design/widget/SkinMaterialNavigationView;->DISABLED_STATE_SET:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 36
    invoke-direct {p0, p1, v0}, Lskin/support/design/widget/SkinMaterialNavigationView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 40
    invoke-direct {p0, p1, p2, v0}, Lskin/support/design/widget/SkinMaterialNavigationView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    .line 44
    invoke-direct {p0, p1, p2, p3}, Landroid/support/design/widget/NavigationView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 29
    iput v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehA:I

    .line 30
    iput v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehs:I

    .line 31
    iput v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehu:I

    .line 32
    iput v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->eht:I

    .line 45
    new-instance v1, Lskin/support/widget/a;

    invoke-direct {v1, p0}, Lskin/support/widget/a;-><init>(Landroid/view/View;)V

    iput-object v1, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->cnK:Lskin/support/widget/a;

    .line 46
    iget-object v1, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->cnK:Lskin/support/widget/a;

    invoke-virtual {v1, p2, v0}, Lskin/support/widget/a;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    .line 48
    sget-object v1, Ldef/cma$m;->NavigationView:[I

    sget v2, Ldef/cma$l;->Widget_Design_NavigationView:I

    invoke-virtual {p1, p2, v1, p3, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 50
    sget p3, Ldef/cma$m;->NavigationView_itemIconTint:I

    invoke-virtual {p2, p3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 51
    sget p3, Ldef/cma$m;->NavigationView_itemIconTint:I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    iput p3, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->eht:I

    goto :goto_0

    .line 53
    :cond_0
    invoke-static {p1}, Ldef/clx;->hU(Landroid/content/Context;)I

    move-result p3

    iput p3, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehu:I

    .line 55
    :goto_0
    sget p3, Ldef/cma$m;->NavigationView_itemTextAppearance:I

    invoke-virtual {p2, p3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 56
    sget p3, Ldef/cma$m;->NavigationView_itemTextAppearance:I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    if-eqz p3, :cond_2

    .line 58
    sget-object v1, Ldef/cma$m;->SkinTextAppearance:[I

    invoke-virtual {p1, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p3

    .line 59
    sget v1, Ldef/cma$m;->SkinTextAppearance_android_textColor:I

    invoke-virtual {p3, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 60
    sget v1, Ldef/cma$m;->SkinTextAppearance_android_textColor:I

    invoke-virtual {p3, v1, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v1

    iput v1, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehs:I

    .line 62
    :cond_1
    invoke-virtual {p3}, Landroid/content/res/TypedArray;->recycle()V

    .line 65
    :cond_2
    sget p3, Ldef/cma$m;->NavigationView_itemTextColor:I

    invoke-virtual {p2, p3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 66
    sget p3, Ldef/cma$m;->NavigationView_itemTextColor:I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    iput p3, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehs:I

    goto :goto_1

    .line 68
    :cond_3
    invoke-static {p1}, Ldef/clx;->hU(Landroid/content/Context;)I

    move-result p3

    iput p3, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehu:I

    .line 70
    :goto_1
    iget p3, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehs:I

    if-nez p3, :cond_4

    .line 71
    invoke-static {p1}, Ldef/clx;->hX(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehs:I

    .line 73
    :cond_4
    sget p1, Ldef/cma$m;->NavigationView_itemBackground:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    iput p1, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehA:I

    .line 74
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 75
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialNavigationView;->bbY()V

    .line 76
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialNavigationView;->bbX()V

    .line 77
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialNavigationView;->bce()V

    return-void
.end method

.method private bbX()V
    .locals 2

    .line 112
    iget v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehs:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehs:I

    .line 113
    iget v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehs:I

    if-eqz v0, :cond_0

    .line 114
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialNavigationView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehs:I

    invoke-static {v0, v1}, Ldef/clw;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p0, v0}, Lskin/support/design/widget/SkinMaterialNavigationView;->setItemTextColor(Landroid/content/res/ColorStateList;)V

    goto :goto_0

    .line 116
    :cond_0
    iget v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehu:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehu:I

    .line 117
    iget v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehu:I

    if-eqz v0, :cond_1

    const v0, 0x1010036

    .line 118
    invoke-direct {p0, v0}, Lskin/support/design/widget/SkinMaterialNavigationView;->createDefaultColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p0, v0}, Lskin/support/design/widget/SkinMaterialNavigationView;->setItemTextColor(Landroid/content/res/ColorStateList;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private bbY()V
    .locals 2

    .line 124
    iget v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->eht:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->eht:I

    .line 125
    iget v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->eht:I

    if-eqz v0, :cond_0

    .line 126
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialNavigationView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->eht:I

    invoke-static {v0, v1}, Ldef/clw;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p0, v0}, Lskin/support/design/widget/SkinMaterialNavigationView;->setItemIconTintList(Landroid/content/res/ColorStateList;)V

    goto :goto_0

    .line 128
    :cond_0
    iget v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehu:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehu:I

    .line 129
    iget v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehu:I

    if-eqz v0, :cond_1

    const v0, 0x1010038

    .line 130
    invoke-direct {p0, v0}, Lskin/support/design/widget/SkinMaterialNavigationView;->createDefaultColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p0, v0}, Lskin/support/design/widget/SkinMaterialNavigationView;->setItemIconTintList(Landroid/content/res/ColorStateList;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private bce()V
    .locals 2

    .line 88
    iget v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehA:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehA:I

    .line 89
    iget v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehA:I

    if-nez v0, :cond_0

    return-void

    .line 92
    :cond_0
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialNavigationView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehA:I

    invoke-static {v0, v1}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 94
    invoke-virtual {p0, v0}, Lskin/support/design/widget/SkinMaterialNavigationView;->setItemBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    return-void
.end method

.method private createDefaultColorStateList(I)Landroid/content/res/ColorStateList;
    .locals 9

    .line 136
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 137
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialNavigationView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 140
    :cond_0
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialNavigationView;->getContext()Landroid/content/Context;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-static {p1, v0}, Ldef/clw;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object p1

    .line 142
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialNavigationView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehu:I

    invoke-static {v0, v1}, Ldef/clw;->getColor(Landroid/content/Context;I)I

    move-result v0

    .line 143
    invoke-virtual {p1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v1

    .line 144
    new-instance v3, Landroid/content/res/ColorStateList;

    const/4 v4, 0x3

    new-array v5, v4, [[I

    sget-object v6, Lskin/support/design/widget/SkinMaterialNavigationView;->DISABLED_STATE_SET:[I

    const/4 v7, 0x0

    aput-object v6, v5, v7

    sget-object v6, Lskin/support/design/widget/SkinMaterialNavigationView;->CHECKED_STATE_SET:[I

    aput-object v6, v5, v2

    sget-object v6, Lskin/support/design/widget/SkinMaterialNavigationView;->EMPTY_STATE_SET:[I

    const/4 v8, 0x2

    aput-object v6, v5, v8

    new-array v4, v4, [I

    sget-object v6, Lskin/support/design/widget/SkinMaterialNavigationView;->DISABLED_STATE_SET:[I

    .line 149
    invoke-virtual {p1, v6, v1}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result p1

    aput p1, v4, v7

    aput v0, v4, v2

    aput v1, v4, v8

    invoke-direct {v3, v5, v4}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    return-object v3
.end method


# virtual methods
.method public aeq()V
    .locals 1

    .line 157
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 158
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0}, Lskin/support/widget/a;->aeq()V

    .line 160
    :cond_0
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialNavigationView;->bbY()V

    .line 161
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialNavigationView;->bbX()V

    .line 162
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialNavigationView;->bce()V

    return-void
.end method

.method public setItemBackgroundResource(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 82
    invoke-super {p0, p1}, Landroid/support/design/widget/NavigationView;->setItemBackgroundResource(I)V

    .line 83
    iput p1, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehA:I

    .line 84
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialNavigationView;->bce()V

    return-void
.end method

.method public setItemTextAppearance(I)V
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/StyleRes;
        .end annotation
    .end param

    .line 100
    invoke-super {p0, p1}, Landroid/support/design/widget/NavigationView;->setItemTextAppearance(I)V

    if-eqz p1, :cond_1

    .line 102
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialNavigationView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Ldef/cma$m;->SkinTextAppearance:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 103
    sget v0, Ldef/cma$m;->SkinTextAppearance_android_textColor:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 104
    sget v0, Ldef/cma$m;->SkinTextAppearance_android_textColor:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lskin/support/design/widget/SkinMaterialNavigationView;->ehs:I

    .line 106
    :cond_0
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 107
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialNavigationView;->bbX()V

    :cond_1
    return-void
.end method
