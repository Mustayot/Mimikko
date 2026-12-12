.class Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b$a;
.super Ldef/bit;
.source "EyeShieldSettingActivity.java"

# interfaces
.implements Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field bVD:Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;

.field final synthetic bVE:Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;Landroid/content/Context;)V
    .locals 4

    .line 240
    iput-object p1, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b$a;->bVE:Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;

    invoke-direct {p0}, Ldef/bit;-><init>()V

    .line 241
    new-instance p1, Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;

    invoke-direct {p1, p2}, Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b$a;->bVD:Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;

    .line 242
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 243
    sget v0, Lcom/mimikko/mimikkoui/eyeshield/d$m;->eyes_shield_temp_mode_0:I

    sget v1, Lcom/mimikko/mimikkoui/eyeshield/d$h;->eye_shield_temp_mode_0:I

    sget v2, Lcom/mimikko/mimikkoui/eyeshield/d$f;->eyes_shield_temp_bg_color_0:I

    const/4 v3, 0x0

    invoke-static {v3, v0, v1, v2}, Lcom/mimikko/mimikkoui/eyeshield/setting/a;->n(IIII)Lcom/mimikko/mimikkoui/eyeshield/setting/a;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 245
    sget v0, Lcom/mimikko/mimikkoui/eyeshield/d$m;->eyes_shield_temp_mode_1:I

    sget v1, Lcom/mimikko/mimikkoui/eyeshield/d$h;->eye_shield_temp_mode_1:I

    sget v2, Lcom/mimikko/mimikkoui/eyeshield/d$f;->eyes_shield_temp_bg_color_1:I

    const/4 v3, 0x1

    invoke-static {v3, v0, v1, v2}, Lcom/mimikko/mimikkoui/eyeshield/setting/a;->n(IIII)Lcom/mimikko/mimikkoui/eyeshield/setting/a;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 247
    sget v0, Lcom/mimikko/mimikkoui/eyeshield/d$m;->eyes_shield_temp_mode_2:I

    sget v1, Lcom/mimikko/mimikkoui/eyeshield/d$h;->eye_shield_temp_mode_2:I

    sget v2, Lcom/mimikko/mimikkoui/eyeshield/d$f;->eyes_shield_temp_bg_color_2:I

    const/4 v3, 0x2

    invoke-static {v3, v0, v1, v2}, Lcom/mimikko/mimikkoui/eyeshield/setting/a;->n(IIII)Lcom/mimikko/mimikkoui/eyeshield/setting/a;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 249
    sget v0, Lcom/mimikko/mimikkoui/eyeshield/d$m;->eyes_shield_temp_mode_3:I

    sget v1, Lcom/mimikko/mimikkoui/eyeshield/d$h;->eye_shield_temp_mode_3:I

    sget v2, Lcom/mimikko/mimikkoui/eyeshield/d$f;->eyes_shield_temp_bg_color_3:I

    const/4 v3, 0x3

    invoke-static {v3, v0, v1, v2}, Lcom/mimikko/mimikkoui/eyeshield/setting/a;->n(IIII)Lcom/mimikko/mimikkoui/eyeshield/setting/a;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 251
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b$a;->bVD:Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;

    invoke-static {}, Lcom/mimikko/mimikkoui/eyeshield/c;->abP()Lcom/mimikko/mimikkoui/eyeshield/c;

    move-result-object v1

    invoke-virtual {v1, p2}, Lcom/mimikko/mimikkoui/eyeshield/c;->dB(Landroid/content/Context;)I

    move-result p2

    invoke-virtual {v0, p2}, Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;->jW(I)V

    .line 252
    iget-object p2, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b$a;->bVD:Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;

    invoke-virtual {p2, p0}, Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 253
    iget-object p2, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b$a;->bVD:Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;->addAll(Ljava/util/Collection;)V

    return-void
.end method


# virtual methods
.method public a(Ldef/biu;)V
    .locals 3

    .line 258
    invoke-super {p0, p1}, Ldef/bit;->a(Ldef/biu;)V

    .line 259
    sget v0, Lcom/mimikko/mimikkoui/eyeshield/d$i;->custom_recycler_view:I

    invoke-virtual {p1, v0}, Ldef/biu;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/RecyclerView;

    .line 260
    new-instance v0, Landroid/support/v7/widget/GridLayoutManager;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b$a;->bVE:Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->a(Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;)Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Landroid/support/v7/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 261
    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getAdapter()Landroid/support/v7/widget/RecyclerView$Adapter;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b$a;->bVD:Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;

    if-eq v0, v1, :cond_0

    .line 262
    new-instance v0, Ldef/bgm;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b$a;->bVE:Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->b(Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;)Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v1, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v0, v1}, Ldef/bgm;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 263
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b$a;->bVD:Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    :cond_0
    return-void
.end method

.method public onItemClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 1

    .line 269
    invoke-virtual {p1, p3}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/eyeshield/setting/a;

    if-nez p1, :cond_0

    return-void

    .line 273
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/eyeshield/c;->abP()Lcom/mimikko/mimikkoui/eyeshield/c;

    move-result-object p2

    iget-object p3, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b$a;->bVE:Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;

    invoke-static {p3}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->c(Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;)Landroid/content/Context;

    move-result-object p3

    iget v0, p1, Lcom/mimikko/mimikkoui/eyeshield/setting/a;->bVG:I

    invoke-virtual {p2, p3, v0}, Lcom/mimikko/mimikkoui/eyeshield/c;->q(Landroid/content/Context;I)V

    .line 274
    iget-object p2, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b$a;->bVD:Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;

    iget p1, p1, Lcom/mimikko/mimikkoui/eyeshield/setting/a;->bVG:I

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;->jW(I)V

    .line 275
    iget-object p1, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b$a;->bVD:Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;->notifyDataSetChanged()V

    return-void
.end method
