.class public Ldef/axj;
.super Ldef/bis;
.source "QuickMenuSettingFragment.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "QuickMenuSettingFragment"


# instance fields
.field private cdL:Ldef/bit;

.field private cdM:Ldef/bit;

.field private cdN:Ldef/biw;

.field private cdO:Landroid/widget/FrameLayout;

.field private cdP:Landroid/view/View;

.field private cdQ:Lcom/mimikko/mimikkoui/providers/IQuickMenuProvider;

.field private cdR:Ldef/bin;

.field private cdS:[Ljava/lang/String;

.field private cdT:[I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ldef/bis;-><init>()V

    return-void
.end method

.method private synthetic a(I[Ljava/lang/String;[ILandroid/content/DialogInterface;I)V
    .locals 0

    if-eq p1, p5, :cond_1

    if-ltz p5, :cond_1

    .line 175
    array-length p1, p2

    if-lt p5, p1, :cond_0

    goto :goto_0

    .line 178
    :cond_0
    aget p1, p3, p5

    invoke-direct {p0, p1}, Ldef/axj;->kE(I)V

    .line 179
    iget-object p1, p0, Ldef/axj;->cdM:Ldef/bit;

    aget-object p2, p2, p5

    invoke-virtual {p1, p2}, Ldef/bit;->setSummary(Ljava/lang/String;)V

    .line 180
    iget-object p1, p0, Ldef/axj;->cdM:Ldef/bit;

    invoke-virtual {p0, p1}, Ldef/axj;->c(Ldef/bit;)V

    .line 181
    invoke-interface {p4}, Landroid/content/DialogInterface;->dismiss()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private afK()V
    .locals 4

    const/4 v0, 0x2

    .line 117
    new-array v0, v0, [Ljava/lang/String;

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_item_quick_menu_version_old:I

    invoke-virtual {p0, v1}, Ldef/axj;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_item_quick_menu_version_new:I

    .line 118
    invoke-virtual {p0, v1}, Ldef/axj;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 119
    invoke-direct {p0}, Ldef/axj;->afR()Z

    move-result v1

    .line 120
    new-instance v2, Ldef/bfz$a;

    iget-object v3, p0, Ldef/axj;->mContext:Landroid/content/Context;

    invoke-direct {v2, v3}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_item_quick_menu_version:I

    .line 121
    invoke-virtual {v2, v3}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v2

    new-instance v3, Ldef/-$$Lambda$axj$FQ3cL7gpOdE0a9uND96bR9b2NT8;

    invoke-direct {v3, p0, v1}, Ldef/-$$Lambda$axj$FQ3cL7gpOdE0a9uND96bR9b2NT8;-><init>(Ldef/axj;I)V

    .line 122
    invoke-virtual {v2, v0, v1, v3}, Ldef/bfz$a;->a([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 145
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 146
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    return-void
.end method

.method private afL()V
    .locals 4

    .line 151
    iget-object v0, p0, Ldef/axj;->cWY:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Ldef/bio;

    invoke-virtual {p0}, Ldef/axj;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$g;->preference_header_item_space:I

    .line 152
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    invoke-direct {v1, v2}, Ldef/bio;-><init>(I)V

    .line 151
    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    return-void
.end method

.method private afM()V
    .locals 3

    .line 156
    new-instance v0, Ldef/bin;

    invoke-direct {v0}, Ldef/bin;-><init>()V

    iput-object v0, p0, Ldef/axj;->cdR:Ldef/bin;

    .line 157
    iget-object v0, p0, Ldef/axj;->cdR:Ldef/bin;

    invoke-virtual {p0}, Ldef/axj;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->preference_divider:I

    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bin;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 158
    iget-object v0, p0, Ldef/axj;->cWY:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Ldef/axj;->cdR:Ldef/bin;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    return-void
.end method

.method private afN()V
    .locals 2

    .line 162
    iget-object v0, p0, Ldef/axj;->cdR:Ldef/bin;

    if-eqz v0, :cond_0

    .line 163
    iget-object v0, p0, Ldef/axj;->cWY:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Ldef/axj;->cdR:Ldef/bin;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->removeItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    :cond_0
    return-void
.end method

.method private afO()V
    .locals 5

    .line 168
    iget-object v0, p0, Ldef/axj;->cdS:[Ljava/lang/String;

    .line 169
    iget-object v1, p0, Ldef/axj;->cdT:[I

    .line 170
    invoke-direct {p0}, Ldef/axj;->afP()I

    move-result v2

    .line 171
    new-instance v3, Ldef/bfz$a;

    iget-object v4, p0, Ldef/axj;->mContext:Landroid/content/Context;

    invoke-direct {v3, v4}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v4, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_item_quick_menu_animation_velocity:I

    .line 172
    invoke-virtual {v3, v4}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v3

    new-instance v4, Ldef/-$$Lambda$axj$C4BUPGBGPdZgRZdRZBTqaS_JCFc;

    invoke-direct {v4, p0, v2, v0, v1}, Ldef/-$$Lambda$axj$C4BUPGBGPdZgRZdRZBTqaS_JCFc;-><init>(Ldef/axj;I[Ljava/lang/String;[I)V

    .line 173
    invoke-virtual {v3, v0, v2, v4}, Ldef/bfz$a;->a([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 183
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 184
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    return-void
.end method

.method private afP()I
    .locals 3

    .line 217
    iget-object v0, p0, Ldef/axj;->mContext:Landroid/content/Context;

    const-string v1, "settings_key_new_quick_menu_velocity"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/mimikko/common/utils/h;->d(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private afQ()I
    .locals 3

    .line 226
    iget-object v0, p0, Ldef/axj;->mContext:Landroid/content/Context;

    const-string v1, "settings_key_quick_menu_type"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/mimikko/common/utils/h;->d(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private afR()Z
    .locals 2

    .line 236
    invoke-direct {p0}, Ldef/axj;->afQ()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private afS()Z
    .locals 3

    .line 240
    iget-object v0, p0, Ldef/axj;->mContext:Landroid/content/Context;

    const-string v1, "settings_key_quick_menu_show_label"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/mimikko/common/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private synthetic b(ILandroid/content/DialogInterface;I)V
    .locals 1

    if-ne p1, p3, :cond_0

    .line 125
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    return-void

    :cond_0
    if-nez p3, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    .line 130
    :goto_0
    invoke-direct {p0, p1}, Ldef/axj;->kF(I)V

    .line 131
    iget-object p3, p0, Ldef/axj;->cdL:Ldef/bit;

    invoke-direct {p0, p1}, Ldef/axj;->kC(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ldef/bit;->setSummary(Ljava/lang/String;)V

    .line 132
    iget-object p3, p0, Ldef/axj;->cdN:Ldef/biw;

    invoke-direct {p0}, Ldef/axj;->afR()Z

    move-result v0

    invoke-virtual {p3, v0}, Ldef/biw;->setVisible(Z)V

    .line 133
    iget-object p3, p0, Ldef/axj;->cdM:Ldef/bit;

    invoke-direct {p0}, Ldef/axj;->afR()Z

    move-result v0

    invoke-virtual {p3, v0}, Ldef/bit;->setVisible(Z)V

    .line 134
    iget-object p3, p0, Ldef/axj;->cdL:Ldef/bit;

    invoke-virtual {p0, p3}, Ldef/axj;->c(Ldef/bit;)V

    .line 135
    iget-object p3, p0, Ldef/axj;->cdN:Ldef/biw;

    invoke-virtual {p0, p3}, Ldef/axj;->c(Ldef/bit;)V

    .line 136
    iget-object p3, p0, Ldef/axj;->cdM:Ldef/bit;

    invoke-virtual {p0, p3}, Ldef/axj;->c(Ldef/bit;)V

    .line 137
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    .line 138
    invoke-direct {p0, p1}, Ldef/axj;->kB(I)V

    .line 139
    invoke-direct {p0}, Ldef/axj;->afR()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 140
    invoke-direct {p0}, Ldef/axj;->afM()V

    goto :goto_1

    .line 142
    :cond_2
    invoke-direct {p0}, Ldef/axj;->afN()V

    :goto_1
    return-void
.end method

.method private di(Z)V
    .locals 2

    .line 244
    iget-object v0, p0, Ldef/axj;->mContext:Landroid/content/Context;

    const-string v1, "settings_key_quick_menu_show_label"

    invoke-static {v0, v1, p1}, Lcom/mimikko/common/utils/h;->b(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method private kB(I)V
    .locals 2

    .line 188
    iget-object v0, p0, Ldef/axj;->cdQ:Lcom/mimikko/mimikkoui/providers/IQuickMenuProvider;

    if-nez v0, :cond_0

    const-string p1, "QuickMenuSettingFragment"

    const-string v0, "changePreviewView: not has mQuickMenuProvider"

    .line 189
    invoke-static {p1, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "changePreviewView"

    .line 192
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 193
    iget-object v0, p0, Ldef/axj;->cdQ:Lcom/mimikko/mimikkoui/providers/IQuickMenuProvider;

    iget-object v1, p0, Ldef/axj;->cdO:Landroid/widget/FrameLayout;

    invoke-interface {v0, v1, p1}, Lcom/mimikko/mimikkoui/providers/IQuickMenuProvider;->i(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    .line 194
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 195
    iget-object v0, p0, Ldef/axj;->cdO:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 196
    iget-object v0, p0, Ldef/axj;->cdO:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 197
    iput-object p1, p0, Ldef/axj;->cdP:Landroid/view/View;

    const-string p1, "changePreviewView"

    .line 198
    invoke-static {p1}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-void
.end method

.method private kC(I)Ljava/lang/String;
    .locals 0

    if-nez p1, :cond_0

    .line 203
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_item_quick_menu_version_old:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_item_quick_menu_version_new:I

    :goto_0
    invoke-virtual {p0, p1}, Ldef/axj;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private kD(I)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    .line 208
    :goto_0
    iget-object v1, p0, Ldef/axj;->cdT:[I

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 209
    iget-object v1, p0, Ldef/axj;->cdT:[I

    aget v1, v1, v0

    if-ne p1, v1, :cond_0

    .line 210
    iget-object p1, p0, Ldef/axj;->cdS:[Ljava/lang/String;

    aget-object p1, p1, v0

    return-object p1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const-string p1, ""

    return-object p1
.end method

.method private kE(I)V
    .locals 2

    .line 222
    iget-object v0, p0, Ldef/axj;->mContext:Landroid/content/Context;

    const-string v1, "settings_key_new_quick_menu_velocity"

    invoke-static {v0, v1, p1}, Lcom/mimikko/common/utils/h;->e(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method

.method private kF(I)V
    .locals 2

    .line 231
    iget-object v0, p0, Ldef/axj;->mContext:Landroid/content/Context;

    const-string v1, "settings_key_quick_menu_type"

    invoke-static {v0, v1, p1}, Lcom/mimikko/common/utils/h;->e(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic lambda$C4BUPGBGPdZgRZdRZBTqaS_JCFc(Ldef/axj;I[Ljava/lang/String;[ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Ldef/axj;->a(I[Ljava/lang/String;[ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$FQ3cL7gpOdE0a9uND96bR9b2NT8(Ldef/axj;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Ldef/axj;->b(ILandroid/content/DialogInterface;I)V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Ldef/bit;I)Z
    .locals 2
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/bit;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 97
    iget-object v0, p0, Ldef/axj;->cdL:Ldef/bit;

    const/4 v1, 0x1

    if-ne p2, v0, :cond_0

    .line 98
    invoke-direct {p0}, Ldef/axj;->afK()V

    return v1

    .line 100
    :cond_0
    iget-object v0, p0, Ldef/axj;->cdM:Ldef/bit;

    if-ne p2, v0, :cond_1

    .line 101
    invoke-direct {p0}, Ldef/axj;->afO()V

    return v1

    .line 103
    :cond_1
    iget-object v0, p0, Ldef/axj;->cdN:Ldef/biw;

    if-ne p2, v0, :cond_3

    .line 104
    iget-object p1, p0, Ldef/axj;->cdN:Ldef/biw;

    iget-boolean p1, p1, Ldef/biw;->checked:Z

    xor-int/2addr p1, v1

    .line 105
    iget-object p3, p0, Ldef/axj;->cdN:Ldef/biw;

    invoke-virtual {p3, p1}, Ldef/biw;->setChecked(Z)V

    .line 106
    invoke-direct {p0, p1}, Ldef/axj;->di(Z)V

    .line 107
    invoke-virtual {p0, p2}, Ldef/axj;->c(Ldef/bit;)V

    .line 108
    iget-object p2, p0, Ldef/axj;->cdQ:Lcom/mimikko/mimikkoui/providers/IQuickMenuProvider;

    if-eqz p2, :cond_2

    .line 109
    iget-object p2, p0, Ldef/axj;->cdQ:Lcom/mimikko/mimikkoui/providers/IQuickMenuProvider;

    iget-object p3, p0, Ldef/axj;->cdP:Landroid/view/View;

    invoke-interface {p2, p3, p1}, Lcom/mimikko/mimikkoui/providers/IQuickMenuProvider;->c(Landroid/view/View;Z)V

    :cond_2
    return v1

    .line 113
    :cond_3
    invoke-super {p0, p1, p2, p3}, Ldef/bis;->a(Landroid/view/View;Ldef/bit;I)Z

    move-result p1

    return p1
.end method

.method protected abU()V
    .locals 4

    .line 79
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_item_quick_menu_version:I

    invoke-virtual {p0, v0}, Ldef/axj;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 80
    invoke-direct {p0}, Ldef/axj;->afQ()I

    move-result v1

    invoke-direct {p0, v1}, Ldef/axj;->kC(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 79
    invoke-static {v2, v0, v1}, Ldef/bit;->c(ILjava/lang/String;Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    iput-object v0, p0, Ldef/axj;->cdL:Ldef/bit;

    .line 81
    iget-object v0, p0, Ldef/axj;->cdL:Ldef/bit;

    invoke-virtual {p0, v0}, Ldef/axj;->b(Ldef/bit;)V

    .line 82
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_item_quick_menu_animation_velocity:I

    invoke-virtual {p0, v0}, Ldef/axj;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 83
    invoke-direct {p0}, Ldef/axj;->afP()I

    move-result v1

    invoke-direct {p0, v1}, Ldef/axj;->kD(I)Ljava/lang/String;

    move-result-object v1

    .line 82
    invoke-static {v2, v0, v1}, Ldef/bit;->c(ILjava/lang/String;Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    iput-object v0, p0, Ldef/axj;->cdM:Ldef/bit;

    .line 84
    iget-object v0, p0, Ldef/axj;->cdM:Ldef/bit;

    invoke-direct {p0}, Ldef/axj;->afR()Z

    move-result v1

    invoke-virtual {v0, v1}, Ldef/bit;->setVisible(Z)V

    .line 85
    iget-object v0, p0, Ldef/axj;->cdM:Ldef/bit;

    invoke-virtual {p0, v0}, Ldef/axj;->b(Ldef/bit;)V

    .line 86
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_item_quick_menu_app_label:I

    .line 87
    invoke-virtual {p0, v0}, Ldef/axj;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Ldef/axj;->afS()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 86
    invoke-static {v0, v1, v2, v3}, Ldef/bit;->a(Ljava/lang/String;ZZLjava/lang/Object;)Ldef/biw;

    move-result-object v0

    iput-object v0, p0, Ldef/axj;->cdN:Ldef/biw;

    .line 88
    iget-object v0, p0, Ldef/axj;->cdN:Ldef/biw;

    invoke-direct {p0}, Ldef/axj;->afR()Z

    move-result v1

    invoke-virtual {v0, v1}, Ldef/biw;->setVisible(Z)V

    .line 89
    iget-object v0, p0, Ldef/axj;->cdN:Ldef/biw;

    invoke-virtual {p0, v0}, Ldef/axj;->b(Ldef/bit;)V

    .line 90
    invoke-direct {p0}, Ldef/axj;->afR()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 91
    invoke-direct {p0}, Ldef/axj;->afM()V

    :cond_0
    return-void
.end method

.method protected h(Landroid/view/ViewGroup;)V
    .locals 3

    .line 67
    invoke-super {p0, p1}, Ldef/bis;->h(Landroid/view/ViewGroup;)V

    .line 68
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1, v1, v0}, Landroid/view/ViewGroup;->setPadding(IIII)V

    const/4 p1, 0x3

    .line 69
    new-array v0, p1, [Ljava/lang/String;

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_item_quick_menu_animation_velocity_0:I

    invoke-virtual {p0, v2}, Ldef/axj;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_item_quick_menu_animation_velocity_1:I

    .line 70
    invoke-virtual {p0, v1}, Ldef/axj;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_item_quick_menu_animation_velocity_2:I

    .line 71
    invoke-virtual {p0, v1}, Ldef/axj;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iput-object v0, p0, Ldef/axj;->cdS:[Ljava/lang/String;

    .line 72
    new-array p1, p1, [I

    fill-array-data p1, :array_0

    iput-object p1, p0, Ldef/axj;->cdT:[I

    return-void

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
    .end array-data
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 3

    const/4 v0, 0x0

    .line 49
    invoke-virtual {p0, v0}, Ldef/axj;->eO(Z)V

    .line 50
    invoke-super {p0, p1, p2}, Ldef/bis;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 51
    new-instance p1, Landroid/widget/FrameLayout;

    iget-object p2, p0, Ldef/axj;->mContext:Landroid/content/Context;

    invoke-direct {p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ldef/axj;->cdO:Landroid/widget/FrameLayout;

    .line 52
    iget-object p1, p0, Ldef/axj;->cdO:Landroid/widget/FrameLayout;

    new-instance p2, Landroid/view/ViewGroup$LayoutParams;

    iget-object v1, p0, Ldef/axj;->mContext:Landroid/content/Context;

    const/high16 v2, 0x43c80000    # 400.0f

    .line 53
    invoke-static {v1, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {p2, v2, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 52
    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 54
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->avd()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 55
    iget-object p1, p0, Ldef/axj;->cdO:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    goto :goto_0

    .line 57
    :cond_0
    iget-object p1, p0, Ldef/axj;->cdO:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Ldef/axj;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$f;->quick_menu_preview_bg_color:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 59
    :goto_0
    iget-object p1, p0, Ldef/axj;->cdO:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Ldef/axj;->ce(Landroid/view/View;)V

    .line 60
    const-class p1, Lcom/mimikko/mimikkoui/providers/IQuickMenuProvider;

    invoke-static {p1}, Ldef/ec;->k(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/providers/IQuickMenuProvider;

    iput-object p1, p0, Ldef/axj;->cdQ:Lcom/mimikko/mimikkoui/providers/IQuickMenuProvider;

    .line 61
    invoke-direct {p0}, Ldef/axj;->afQ()I

    move-result p1

    invoke-direct {p0, p1}, Ldef/axj;->kB(I)V

    .line 62
    invoke-direct {p0}, Ldef/axj;->afL()V

    return-void
.end method
