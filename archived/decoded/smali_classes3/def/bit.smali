.class public Ldef/bit;
.super Ljava/lang/Object;
.source "PreferenceItem.java"


# static fields
.field public static final cXc:I = 0x0

.field public static final cXd:I = 0x1


# instance fields
.field private aGi:Z

.field public cWW:I
    .annotation build Landroid/support/annotation/LayoutRes;
    .end annotation
.end field

.field public cXe:Ljava/lang/String;

.field protected cXf:I
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation
.end field

.field public cXg:Z

.field public cXh:Z

.field private cXi:Z

.field public cXj:I
    .annotation build Landroid/support/annotation/LayoutRes;
    .end annotation
.end field

.field public cXk:I
    .annotation build Landroid/support/annotation/IdRes;
    .end annotation
.end field

.field private cXl:Ljava/lang/Object;

.field protected enable:Z

.field public iconResId:I
    .annotation build Landroid/support/annotation/DrawableRes;
    .end annotation
.end field

.field public intent:Landroid/content/Intent;

.field public summary:Ljava/lang/String;

.field public title:Ljava/lang/String;

.field public ze:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 40
    iput-boolean v0, p0, Ldef/bit;->cXi:Z

    .line 52
    iput-boolean v0, p0, Ldef/bit;->aGi:Z

    return-void
.end method

.method public static a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;
    .locals 6
    .param p0    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    const/4 v4, 0x0

    const/4 v5, 0x0

    move v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 292
    invoke-static/range {v0 .. v5}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/String;)Ldef/bip;

    move-result-object p0

    return-object p0
.end method

.method public static a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIILandroid/content/Intent;Ljava/lang/String;)Ldef/bip;
    .locals 1
    .param p0    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .param p4    # I
        .annotation build Landroid/support/annotation/LayoutRes;
        .end annotation
    .end param
    .param p5    # I
        .annotation build Landroid/support/annotation/LayoutRes;
        .end annotation
    .end param
    .param p6    # I
        .annotation build Landroid/support/annotation/IdRes;
        .end annotation
    .end param

    .line 258
    new-instance v0, Ldef/bip;

    invoke-direct {v0}, Ldef/bip;-><init>()V

    .line 259
    invoke-static {v0, p0, p1, p2, p7}, Ldef/bit;->a(Ldef/bit;ILjava/lang/String;Ljava/lang/String;Landroid/content/Intent;)Ldef/bit;

    move-result-object p0

    check-cast p0, Ldef/bip;

    .line 260
    iput p4, p0, Ldef/bip;->cXj:I

    .line 261
    iput-object p8, p0, Ldef/bip;->cXe:Ljava/lang/String;

    .line 262
    iput p5, p0, Ldef/bip;->cWW:I

    .line 263
    iput p6, p0, Ldef/bip;->cXk:I

    .line 264
    invoke-virtual {p0, p3}, Ldef/bip;->setValue(Ljava/lang/String;)V

    return-object p0
.end method

.method public static a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)Ldef/bip;
    .locals 6
    .param p0    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    const/4 v5, 0x0

    move v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 282
    invoke-static/range {v0 .. v5}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/String;)Ldef/bip;

    move-result-object p0

    return-object p0
.end method

.method public static a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/String;)Ldef/bip;
    .locals 9
    .param p0    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 276
    sget v4, Ldef/bic$l;->preference_item:I

    sget v5, Ldef/bic$l;->preference_item_horizontal_widget:I

    sget v6, Ldef/bic$i;->value:I

    move v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v7, p4

    move-object v8, p5

    invoke-static/range {v0 .. v8}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIILandroid/content/Intent;Ljava/lang/String;)Ldef/bip;

    move-result-object p0

    return-object p0
.end method

.method public static a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;
    .locals 6
    .param p0    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    const/4 v4, 0x0

    move v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    .line 287
    invoke-static/range {v0 .. v5}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/String;)Ldef/bip;

    move-result-object p0

    return-object p0
.end method

.method public static a(ILjava/lang/String;Landroid/util/SparseArray;ILdef/biq$a;)Ldef/biq;
    .locals 2
    .param p0    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .param p2    # Landroid/util/SparseArray;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Ldef/biq$a;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;I",
            "Ldef/biq$a;",
            ")",
            "Ldef/biq;"
        }
    .end annotation

    .line 143
    new-instance v0, Ldef/biq;

    invoke-direct {v0}, Ldef/biq;-><init>()V

    const/4 v1, 0x0

    .line 144
    invoke-static {v0, p0, p1, v1, v1}, Ldef/bit;->a(Ldef/bit;ILjava/lang/String;Ljava/lang/String;Landroid/content/Intent;)Ldef/bit;

    move-result-object p0

    check-cast p0, Ldef/biq;

    .line 145
    sget p1, Ldef/bic$l;->preference_item:I

    iput p1, p0, Ldef/biq;->cXj:I

    .line 146
    invoke-virtual {p0, p2}, Ldef/biq;->c(Landroid/util/SparseArray;)V

    .line 147
    invoke-virtual {p0, p3}, Ldef/biq;->setValue(I)V

    .line 148
    invoke-virtual {p0, p4}, Ldef/biq;->a(Ldef/biq$a;)V

    return-object p0
.end method

.method public static a(ILjava/lang/String;[Ljava/lang/String;ILdef/biq$a;)Ldef/biq;
    .locals 2
    .param p0    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .param p4    # Ldef/biq$a;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 131
    new-instance v0, Ldef/biq;

    invoke-direct {v0}, Ldef/biq;-><init>()V

    const/4 v1, 0x0

    .line 132
    invoke-static {v0, p0, p1, v1, v1}, Ldef/bit;->a(Ldef/bit;ILjava/lang/String;Ljava/lang/String;Landroid/content/Intent;)Ldef/bit;

    move-result-object p0

    check-cast p0, Ldef/biq;

    .line 133
    sget p1, Ldef/bic$l;->preference_item:I

    iput p1, p0, Ldef/biq;->cXj:I

    .line 134
    invoke-virtual {p0, p2}, Ldef/biq;->l([Ljava/lang/String;)V

    .line 135
    invoke-virtual {p0, p3}, Ldef/biq;->setValue(I)V

    .line 136
    invoke-virtual {p0, p4}, Ldef/biq;->a(Ldef/biq$a;)V

    return-object p0
.end method

.method public static a(ILjava/lang/String;Ljava/lang/String;Landroid/content/Intent;)Ldef/bit;
    .locals 1
    .param p0    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 82
    invoke-static {v0, p0, p1, p2, p3}, Ldef/bit;->a(Ldef/bit;ILjava/lang/String;Ljava/lang/String;Landroid/content/Intent;)Ldef/bit;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/bit;I)Ldef/bit;
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/LayoutRes;
        .end annotation
    .end param

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 86
    invoke-static {p0, v1, v0, v0, v0}, Ldef/bit;->a(Ldef/bit;ILjava/lang/String;Ljava/lang/String;Landroid/content/Intent;)Ldef/bit;

    move-result-object p0

    .line 87
    iput p1, p0, Ldef/bit;->cXj:I

    .line 88
    iput v1, p0, Ldef/bit;->ze:I

    .line 89
    iput-boolean v1, p0, Ldef/bit;->cXh:Z

    return-object p0
.end method

.method public static a(Ldef/bit;ILjava/lang/String;Ljava/lang/String;Landroid/content/Intent;)Ldef/bit;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    if-nez p0, :cond_0

    .line 66
    new-instance p0, Ldef/bit;

    invoke-direct {p0}, Ldef/bit;-><init>()V

    .line 68
    :cond_0
    sget v0, Ldef/bic$l;->preference_item:I

    iput v0, p0, Ldef/bit;->cXj:I

    const/4 v0, 0x0

    .line 69
    iput v0, p0, Ldef/bit;->ze:I

    .line 70
    iput-boolean v0, p0, Ldef/bit;->cXh:Z

    .line 71
    iput p1, p0, Ldef/bit;->iconResId:I

    .line 72
    iput-object p2, p0, Ldef/bit;->title:Ljava/lang/String;

    .line 73
    iput-object p3, p0, Ldef/bit;->summary:Ljava/lang/String;

    const/4 p1, 0x1

    .line 74
    iput-boolean p1, p0, Ldef/bit;->cXg:Z

    .line 75
    iput-boolean p1, p0, Ldef/bit;->enable:Z

    .line 76
    iput-object p4, p0, Ldef/bit;->intent:Landroid/content/Intent;

    return-object p0
.end method

.method public static a(Ljava/lang/String;ZI)Ldef/bit;
    .locals 2
    .param p2    # I
        .annotation build Landroid/support/annotation/LayoutRes;
        .end annotation
    .end param

    .line 240
    new-instance v0, Ldef/bil;

    invoke-direct {v0}, Ldef/bil;-><init>()V

    const/4 v1, 0x1

    .line 241
    iput v1, v0, Ldef/bit;->ze:I

    .line 242
    iput-boolean v1, v0, Ldef/bit;->cXh:Z

    .line 243
    iput-object p0, v0, Ldef/bit;->title:Ljava/lang/String;

    .line 244
    iput-boolean p1, v0, Ldef/bit;->cXg:Z

    .line 245
    iput p2, v0, Ldef/bit;->cXj:I

    return-object v0
.end method

.method public static a(ILjava/lang/String;IIILdef/biv$a;)Ldef/biv;
    .locals 1
    .param p0    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 155
    new-instance v0, Ldef/biv;

    invoke-direct {v0, p2, p3, p4, p5}, Ldef/biv;-><init>(IIILdef/biv$a;)V

    const/4 p2, 0x0

    .line 156
    invoke-static {v0, p0, p1, p2, p2}, Ldef/bit;->a(Ldef/bit;ILjava/lang/String;Ljava/lang/String;Landroid/content/Intent;)Ldef/bit;

    move-result-object p0

    check-cast p0, Ldef/biv;

    const/4 p1, 0x0

    .line 158
    iput-boolean p1, p0, Ldef/biv;->cXg:Z

    .line 159
    sget p1, Ldef/bic$l;->preference_item_seekbar:I

    iput p1, p0, Ldef/biv;->cXj:I

    return-object p0
.end method

.method public static a(ILjava/lang/String;Ljava/lang/String;II)Ldef/biw;
    .locals 2
    .param p0    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .param p3    # I
        .annotation build Landroid/support/annotation/LayoutRes;
        .end annotation
    .end param
    .param p4    # I
        .annotation build Landroid/support/annotation/IdRes;
        .end annotation
    .end param

    .line 96
    new-instance v0, Ldef/biw;

    invoke-direct {v0}, Ldef/biw;-><init>()V

    const/4 v1, 0x0

    .line 97
    invoke-static {v0, p0, p1, p2, v1}, Ldef/bit;->a(Ldef/bit;ILjava/lang/String;Ljava/lang/String;Landroid/content/Intent;)Ldef/bit;

    move-result-object p0

    check-cast p0, Ldef/biw;

    .line 98
    sget p1, Ldef/bic$l;->preference_item:I

    iput p1, p0, Ldef/biw;->cXj:I

    .line 99
    iput p3, p0, Ldef/biw;->cWW:I

    .line 100
    iput p4, p0, Ldef/biw;->cXk:I

    return-object p0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/Object;)Ldef/biw;
    .locals 1

    const/4 v0, 0x0

    .line 116
    invoke-static {v0, p0, p1}, Ldef/bit;->b(ILjava/lang/String;Ljava/lang/String;)Ldef/biw;

    move-result-object p0

    .line 117
    invoke-virtual {p0, p2}, Ldef/biw;->setChecked(Z)V

    .line 118
    invoke-virtual {p0, p3}, Ldef/biw;->setEnable(Z)V

    .line 119
    invoke-virtual {p0, p4}, Ldef/biw;->aQ(Ljava/lang/Object;)V

    return-object p0
.end method

.method public static a(Ljava/lang/String;ZZLjava/lang/Object;)Ldef/biw;
    .locals 1

    const/4 v0, 0x0

    .line 125
    invoke-static {p0, v0, p1, p2, p3}, Ldef/bit;->a(Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/Object;)Ldef/biw;

    move-result-object p0

    return-object p0
.end method

.method private a(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 186
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 187
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method public static auS()Ldef/bit;
    .locals 2

    const-string v0, ""

    const/4 v1, 0x0

    .line 59
    invoke-static {v0, v1, v1}, Ldef/bit;->a(Ljava/lang/String;ZI)Ldef/bit;

    move-result-object v0

    return-object v0
.end method

.method public static b(ILjava/lang/String;Ljava/lang/String;)Ldef/biw;
    .locals 2
    .param p0    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 106
    new-instance v0, Ldef/biw;

    invoke-direct {v0}, Ldef/biw;-><init>()V

    const/4 v1, 0x0

    .line 107
    invoke-static {v0, p0, p1, p2, v1}, Ldef/bit;->a(Ldef/bit;ILjava/lang/String;Ljava/lang/String;Landroid/content/Intent;)Ldef/bit;

    move-result-object p0

    check-cast p0, Ldef/biw;

    .line 108
    sget p1, Ldef/bic$l;->preference_item:I

    iput p1, p0, Ldef/biw;->cXj:I

    .line 109
    sget p1, Ldef/bic$l;->preference_item_widget_switch:I

    iput p1, p0, Ldef/biw;->cWW:I

    .line 110
    sget p1, Ldef/bic$i;->switch_button:I

    iput p1, p0, Ldef/biw;->cXk:I

    return-object p0
.end method

.method private b(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 193
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public static c(ILjava/lang/String;Ljava/lang/String;)Ldef/bit;
    .locals 9
    .param p0    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 269
    sget v4, Ldef/bic$l;->preference_item_horizontal:I

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-static/range {v0 .. v8}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIILandroid/content/Intent;Ljava/lang/String;)Ldef/bip;

    move-result-object p0

    return-object p0
.end method

.method private i(Landroid/view/View;Z)V
    .locals 2

    .line 199
    invoke-virtual {p1, p2}, Landroid/view/View;->setEnabled(Z)V

    .line 200
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 201
    check-cast p1, Landroid/view/ViewGroup;

    .line 202
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    .line 203
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v1, p2}, Ldef/bit;->i(Landroid/view/View;Z)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static iy(Ljava/lang/String;)Ldef/bit;
    .locals 2

    .line 55
    sget v0, Ldef/bic$l;->preference_category:I

    const/4 v1, 0x0

    invoke-static {p0, v1, v0}, Ldef/bit;->a(Ljava/lang/String;ZI)Ldef/bit;

    move-result-object p0

    return-object p0
.end method

.method public static iz(Ljava/lang/String;)Ldef/bit;
    .locals 2

    .line 251
    sget v0, Ldef/bic$l;->preference_category_no_icon:I

    const/4 v1, 0x0

    invoke-static {p0, v1, v0}, Ldef/bit;->a(Ljava/lang/String;ZI)Ldef/bit;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public a(Ldef/biu;)V
    .locals 4

    .line 209
    iget-object v0, p1, Ldef/biu;->itemView:Landroid/view/View;

    invoke-virtual {p0}, Ldef/bit;->isVisible()Z

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 210
    iget-boolean v0, p0, Ldef/bit;->cXh:Z

    iput-boolean v0, p1, Ldef/biu;->cXh:Z

    .line 211
    iget-object v0, p1, Ldef/biu;->itemView:Landroid/view/View;

    iget-boolean v1, p0, Ldef/bit;->cXg:Z

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    .line 212
    iget-object v0, p1, Ldef/biu;->icon:Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    iget-object v0, p1, Ldef/biu;->cXn:Landroid/view/View;

    if-eqz v0, :cond_2

    .line 213
    iget v0, p0, Ldef/bit;->iconResId:I

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Ldef/bit;->cXi:Z

    if-eqz v0, :cond_1

    .line 214
    iget-object v0, p1, Ldef/biu;->icon:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 215
    iget-object v0, p1, Ldef/biu;->cXn:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 216
    iget-object v0, p1, Ldef/biu;->icon:Landroid/widget/ImageView;

    iget v1, p0, Ldef/bit;->iconResId:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 217
    iget v0, p0, Ldef/bit;->cXf:I

    if-eqz v0, :cond_2

    .line 218
    iget-object v0, p1, Ldef/biu;->icon:Landroid/widget/ImageView;

    iget v1, p0, Ldef/bit;->cXf:I

    invoke-static {v0, v1}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    goto :goto_1

    .line 221
    :cond_1
    iget-object v0, p1, Ldef/biu;->icon:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 222
    iget-object v0, p1, Ldef/biu;->cXn:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 225
    :cond_2
    :goto_1
    iget-object v0, p1, Ldef/biu;->car:Landroid/widget/TextView;

    iget-object v1, p0, Ldef/bit;->title:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Ldef/bit;->b(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 226
    iget-object v0, p1, Ldef/biu;->cXm:Landroid/widget/TextView;

    iget-object v1, p0, Ldef/bit;->summary:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Ldef/bit;->a(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 227
    iget-object v0, p1, Ldef/biu;->car:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 228
    iget-object v0, p1, Ldef/biu;->car:Landroid/widget/TextView;

    iget-object v1, p0, Ldef/bit;->summary:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 230
    :cond_3
    iget-object p1, p1, Ldef/biu;->itemView:Landroid/view/View;

    invoke-virtual {p0}, Ldef/bit;->isEnable()Z

    move-result v0

    invoke-direct {p0, p1, v0}, Ldef/bit;->i(Landroid/view/View;Z)V

    return-void
.end method

.method public aQ(Ljava/lang/Object;)V
    .locals 0

    .line 300
    iput-object p1, p0, Ldef/bit;->cXl:Ljava/lang/Object;

    return-void
.end method

.method public auI()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public auT()Ljava/lang/Object;
    .locals 1

    .line 296
    iget-object v0, p0, Ldef/bit;->cXl:Ljava/lang/Object;

    return-object v0
.end method

.method public eN(Z)V
    .locals 0

    .line 176
    iput-boolean p1, p0, Ldef/bit;->cXi:Z

    return-void
.end method

.method public isEnable()Z
    .locals 1

    .line 168
    iget-boolean v0, p0, Ldef/bit;->enable:Z

    return v0
.end method

.method public isVisible()Z
    .locals 1

    .line 304
    iget-boolean v0, p0, Ldef/bit;->aGi:Z

    return v0
.end method

.method public setEnable(Z)V
    .locals 0

    .line 164
    iput-boolean p1, p0, Ldef/bit;->enable:Z

    return-void
.end method

.method public setSummary(Ljava/lang/String;)V
    .locals 0

    .line 180
    iput-object p1, p0, Ldef/bit;->summary:Ljava/lang/String;

    return-void
.end method

.method public setTintColor(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 172
    iput p1, p0, Ldef/bit;->cXf:I

    return-void
.end method

.method public setVisible(Z)V
    .locals 0

    .line 308
    iput-boolean p1, p0, Ldef/bit;->aGi:Z

    return-void
.end method
