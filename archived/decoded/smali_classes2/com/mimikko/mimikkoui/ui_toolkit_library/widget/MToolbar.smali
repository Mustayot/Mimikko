.class public Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;
.super Landroid/support/v7/widget/Toolbar;
.source "MToolbar.java"

# interfaces
.implements Lskin/support/widget/g;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MToolbar"

.field public static final cZb:Z = false


# instance fields
.field protected bRZ:Landroid/widget/ImageView;

.field protected cZc:Landroid/widget/ImageView;

.field protected cZd:Landroid/widget/TextView;

.field protected cZe:Landroid/widget/TextView;

.field private cZf:Z

.field private cZg:Z

.field private cZh:Z

.field protected ciP:Landroid/widget/EditText;

.field private mStatusBarBackground:Landroid/graphics/drawable/Drawable;

.field protected mTitleTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 53
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 57
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 4

    .line 61
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/Toolbar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x1

    .line 62
    new-array v1, v0, [I

    const/4 v2, 0x0

    const v3, 0x10100d4

    aput v3, v1, v2

    invoke-virtual {p1, p2, v1, p3, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 64
    sget p3, Ldef/bic$o;->MToolbar_android_background:I

    invoke-virtual {p2, p3, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p3

    .line 65
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 66
    sget p2, Ldef/bic$f;->colorPrimary:I

    invoke-static {p1, p2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p2

    if-ne p3, p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 67
    :goto_0
    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZf:Z

    const/4 p2, -0x1

    if-ne p3, p2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 68
    :goto_1
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZg:Z

    .line 70
    instance-of p1, p1, Lskin/support/widget/g;

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZh:Z

    return-void
.end method

.method private synthetic a(Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar$a;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p2, 0x3

    if-ne p3, p2, :cond_0

    if-eqz p1, :cond_0

    .line 165
    iget-object p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->ciP:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar$a;->doSearch(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public static synthetic lambda$Rx1qiL-LPNyntNoMIngTUIn_gko(Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar$a;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar$a;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public aeq()V
    .locals 5

    .line 194
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZh:Z

    if-nez v0, :cond_0

    return-void

    .line 197
    :cond_0
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    .line 198
    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZf:Z

    if-eqz v1, :cond_2

    if-eqz v0, :cond_1

    .line 199
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Ldef/bic$f;->toolbarBackgroundCustom:I

    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    goto :goto_0

    .line 200
    :cond_1
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bja;->getSkinThemeColor()I

    move-result v1

    .line 199
    :goto_0
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setBackgroundColor(I)V

    goto :goto_2

    .line 201
    :cond_2
    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZg:Z

    if-eqz v1, :cond_4

    if-eqz v0, :cond_3

    .line 202
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Ldef/bic$f;->toolbarBackgroundCustom:I

    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    goto :goto_1

    :cond_3
    const/4 v1, -0x1

    :goto_1
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setBackgroundColor(I)V

    .line 205
    :cond_4
    :goto_2
    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZg:Z

    if-eqz v1, :cond_a

    .line 206
    iget-object v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->ciP:Landroid/widget/EditText;

    if-eqz v1, :cond_7

    .line 207
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bja;->getSkinThemeColor()I

    move-result v1

    .line 208
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getContext()Landroid/content/Context;

    move-result-object v2

    if-nez v0, :cond_5

    sget v3, Ldef/bic$f;->textColorGray:I

    goto :goto_3

    :cond_5
    const v3, 0x106000b

    :goto_3
    invoke-static {v2, v3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    .line 210
    iget-object v3, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->ciP:Landroid/widget/EditText;

    invoke-virtual {v3, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 211
    iget-object v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->ciP:Landroid/widget/EditText;

    invoke-static {v1, v2}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    .line 212
    iget-object v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->ciP:Landroid/widget/EditText;

    if-eqz v0, :cond_6

    sget v2, Ldef/bic$h;->search_layout_bg:I

    goto :goto_4

    :cond_6
    sget v2, Ldef/bic$h;->search_layout_bg_white:I

    :goto_4
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setBackgroundResource(I)V

    .line 215
    :cond_7
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v0, :cond_8

    sget v2, Ldef/bic$f;->toolbar_white_icon_color_tint_custom:I

    goto :goto_5

    :cond_8
    sget v2, Ldef/bic$f;->toolbar_white_icon_color_tint:I

    :goto_5
    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    .line 217
    iget-object v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->bRZ:Landroid/widget/ImageView;

    if-eqz v2, :cond_9

    .line 218
    iget-object v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->bRZ:Landroid/widget/ImageView;

    invoke-static {v2, v1}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 220
    :cond_9
    iget-object v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZc:Landroid/widget/ImageView;

    if-eqz v2, :cond_a

    .line 221
    iget-object v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZc:Landroid/widget/ImageView;

    invoke-static {v2, v1}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 225
    :cond_a
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZg:Z

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_b

    if-nez v0, :cond_b

    const/4 v2, 0x1

    goto :goto_6

    :cond_b
    const/4 v2, 0x0

    :goto_6
    invoke-static {v1, v2}, Ldef/bhm;->h(Landroid/app/Activity;Z)Z

    move-result v1

    if-nez v1, :cond_c

    .line 227
    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZg:Z

    if-eqz v1, :cond_c

    if-nez v0, :cond_c

    .line 228
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Ldef/bic$f;->toolbar_white_icon_status_bar_color_mask:I

    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;

    goto :goto_7

    :cond_c
    const/4 v0, 0x0

    .line 231
    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;

    .line 233
    :goto_7
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_d

    goto :goto_8

    :cond_d
    const/4 v3, 0x0

    :goto_8
    invoke-virtual {p0, v3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setWillNotDraw(Z)V

    return-void
.end method

.method public getCancelTextView()Landroid/widget/TextView;
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZe:Landroid/widget/TextView;

    return-object v0
.end method

.method public getHomeImageView()Landroid/widget/ImageView;
    .locals 1

    .line 173
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->bRZ:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getMenuImageView()Landroid/widget/ImageView;
    .locals 1

    .line 177
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZc:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getMenuTextView()Landroid/widget/TextView;
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZd:Landroid/widget/TextView;

    return-object v0
.end method

.method public getSearchEditText()Landroid/widget/EditText;
    .locals 1

    .line 185
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->ciP:Landroid/widget/EditText;

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 238
    invoke-super {p0, p1}, Landroid/support/v7/widget/Toolbar;->onDraw(Landroid/graphics/Canvas;)V

    .line 239
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 240
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getPaddingTop()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 241
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_0
    return-void
.end method

.method protected onFinishInflate()V
    .locals 1

    .line 76
    invoke-super {p0}, Landroid/support/v7/widget/Toolbar;->onFinishInflate()V

    .line 77
    sget v0, Ldef/bic$i;->title:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->mTitleTextView:Landroid/widget/TextView;

    .line 78
    sget v0, Ldef/bic$i;->home:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->bRZ:Landroid/widget/ImageView;

    .line 79
    sget v0, Ldef/bic$i;->menuText:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZd:Landroid/widget/TextView;

    .line 80
    sget v0, Ldef/bic$i;->right_picture:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZc:Landroid/widget/ImageView;

    .line 82
    sget v0, Ldef/bic$i;->search_editor:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->ciP:Landroid/widget/EditText;

    .line 83
    sget v0, Ldef/bic$i;->cancel:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZe:Landroid/widget/TextView;

    .line 85
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->aeq()V

    return-void
.end method

.method public setCancelOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZe:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 154
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZe:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public setMenuIcon(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    if-eqz p1, :cond_0

    .line 134
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setMenuIcon(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setMenuIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 1
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 138
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZc:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 139
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZc:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 140
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZc:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public setMenuOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZc:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZc:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZc:Landroid/widget/ImageView;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZd:Landroid/widget/TextView;

    :goto_0
    if-eqz v0, :cond_1

    .line 148
    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    return-void
.end method

.method public setMenuText(I)V
    .locals 1

    .line 123
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setMenuText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setMenuText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZd:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 128
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZd:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 129
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->cZd:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public setNavigationIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 1
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 99
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->bRZ:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 100
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->bRZ:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 101
    :goto_0
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setNavigationIconVisible(Z)V

    goto :goto_1

    .line 103
    :cond_1
    invoke-super {p0, p1}, Landroid/support/v7/widget/Toolbar;->setNavigationIcon(Landroid/graphics/drawable/Drawable;)V

    :goto_1
    return-void
.end method

.method public setNavigationIconVisible(Z)V
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->bRZ:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 118
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->bRZ:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public setNavigationOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->bRZ:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 110
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->bRZ:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 112
    :cond_0
    invoke-super {p0, p1}, Landroid/support/v7/widget/Toolbar;->setNavigationOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_0
    return-void
.end method

.method public setSearchActionListener(Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar$a;)V
    .locals 2

    .line 159
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->ciP:Landroid/widget/EditText;

    if-nez v0, :cond_0

    return-void

    .line 162
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->ciP:Landroid/widget/EditText;

    new-instance v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/-$$Lambda$MToolbar$Rx1qiL-LPNyntNoMIngTUIn_gko;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/-$$Lambda$MToolbar$Rx1qiL-LPNyntNoMIngTUIn_gko;-><init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar$a;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->mTitleTextView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 91
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->mTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 93
    :cond_0
    invoke-super {p0, p1}, Landroid/support/v7/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method
