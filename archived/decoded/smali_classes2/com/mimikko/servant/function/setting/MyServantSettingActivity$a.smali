.class public Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;
.super Ldef/bis;
.source "MyServantSettingActivity.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/function/setting/MyServantSettingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private dhL:Lcom/mimikko/servant/utils/f;

.field private mDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 65
    invoke-direct {p0}, Ldef/bis;-><init>()V

    .line 67
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->dhL:Lcom/mimikko/servant/utils/f;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;)Lcom/mimikko/servant/utils/f;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->dhL:Lcom/mimikko/servant/utils/f;

    return-object p0
.end method

.method private a(Landroid/widget/TextView;F)V
    .locals 3

    .line 219
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v1, "0.00"

    invoke-direct {v0, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    float-to-double v1, p2

    invoke-virtual {v0, v1, v2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;Landroid/widget/TextView;F)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->a(Landroid/widget/TextView;F)V

    return-void
.end method

.method private a(Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;)Z
    .locals 1

    .line 145
    iget-object p1, p1, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->key:Ljava/lang/String;

    const-string v0, "key_servant_mute"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    return p1
.end method

.method private ayn()V
    .locals 3

    const-string v0, "MyServantSettingActivit"

    const-string v1, "resetServantPos: "

    .line 175
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    iget-object v0, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/servant/utils/g;->he(Landroid/content/Context;)V

    .line 178
    new-instance v0, Ldef/bfz$a;

    iget-object v1, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/mimikko/servant/b$n;->msg_servant_pos_reset:I

    invoke-virtual {v0, v1}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$h;->ic_prompt_success_100dp:I

    .line 179
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$n;->know:I

    const/4 v2, 0x0

    .line 180
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/setting/-$$Lambda$MyServantSettingActivity$a$y6bfbpQVWGLq63NFaESOaKh4UzI;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/setting/-$$Lambda$MyServantSettingActivity$a$y6bfbpQVWGLq63NFaESOaKh4UzI;-><init>(Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;)V

    .line 181
    invoke-virtual {v0, v1}, Ldef/bfz$a;->a(Landroid/content/DialogInterface$OnDismissListener;)Ldef/bfz$a;

    move-result-object v0

    .line 182
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private cB(Landroid/view/View;)V
    .locals 2

    .line 190
    sget v0, Lcom/mimikko/servant/b$i;->layout_shake:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 191
    sget-boolean v1, Ldef/bgp;->cSU:Z

    if-nez v1, :cond_0

    const/16 p1, 0x8

    .line 192
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 196
    :cond_0
    sget v0, Lcom/mimikko/servant/b$i;->sb_shake:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 197
    sget v1, Lcom/mimikko/servant/b$i;->tv_shake:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 198
    new-instance v1, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a$1;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a$1;-><init>(Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 214
    iget-object p1, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->dhL:Lcom/mimikko/servant/utils/f;

    invoke-virtual {p1}, Lcom/mimikko/servant/utils/f;->azh()F

    move-result p1

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float p1, p1, v1

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 215
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->getSkinThemeColor()I

    move-result p1

    invoke-static {v0, p1}, Ldef/bhs;->a(Landroid/widget/SeekBar;I)V

    return-void
.end method

.method private synthetic cC(Landroid/view/View;)V
    .locals 0

    .line 82
    invoke-direct {p0}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->ayn()V

    return-void
.end method

.method private synthetic k(Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p1, 0x0

    .line 181
    iput-object p1, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public static synthetic lambda$iUjTIPB3_s-O-tJii_o4E529ncY(Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->cC(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$y6bfbpQVWGLq63NFaESOaKh4UzI(Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->k(Landroid/content/DialogInterface;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Ldef/bit;I)Z
    .locals 5
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/bit;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "MyServantSettingActivit"

    .line 151
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPreferenceClick: value="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ldef/bit;->auT()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    invoke-virtual {p2}, Ldef/bit;->auT()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;

    if-eqz v0, :cond_1

    .line 153
    invoke-virtual {p2}, Ldef/bit;->auT()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;

    iget-boolean v0, v0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->dhR:Z

    if-eqz v0, :cond_1

    .line 154
    move-object v0, p2

    check-cast v0, Ldef/biw;

    .line 155
    iget-boolean v1, v0, Ldef/biw;->checked:Z

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    .line 156
    invoke-virtual {v0, p1, v1}, Ldef/biw;->j(Landroid/view/View;Z)V

    .line 157
    invoke-virtual {p2}, Ldef/bit;->auT()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;

    .line 159
    invoke-direct {p0, v0}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->a(Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;)Z

    move-result v3

    if-eq v3, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const-string v1, "MyServantSettingActivit"

    .line 160
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onPreferenceClick: key="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->key:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", value="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    iget-object v1, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v0, v0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->key:Ljava/lang/String;

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 162
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    .line 163
    :cond_1
    iget-object v0, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v1, Lcom/mimikko/servant/b$n;->text_notice_random_switch:I

    invoke-virtual {p0, v1}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 164
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/servant/setting/random_notice"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->mContext:Landroid/content/Context;

    .line 165
    invoke-virtual {v0, v1}, Ldef/att;->cn(Landroid/content/Context;)V

    .line 168
    :cond_2
    :goto_1
    invoke-super {p0, p1, p2, p3}, Ldef/bis;->a(Landroid/view/View;Ldef/bit;I)Z

    move-result p1

    return p1
.end method

.method protected abU()V
    .locals 13

    .line 89
    iget-object v0, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->dhL:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->isMute()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    .line 90
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 91
    new-instance v3, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;

    sget v4, Lcom/mimikko/servant/b$n;->text_notice_remind_switch:I

    sget v5, Lcom/mimikko/servant/b$n;->text_notice_remind_switch_desc:I

    const-string v6, "key_servant_mute"

    invoke-direct {v3, v4, v5, v6, v1}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;-><init>(IILjava/lang/String;I)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 93
    new-instance v3, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;

    sget v4, Lcom/mimikko/servant/b$n;->text_notice_dressup_switch:I

    sget v5, Lcom/mimikko/servant/b$n;->text_notice_dressup_switch_desc:I

    const-string v6, "key_servant_dressup_notice"

    invoke-direct {v3, v4, v5, v6, v1}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;-><init>(IILjava/lang/String;I)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 95
    new-instance v3, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;

    sget v4, Lcom/mimikko/servant/b$n;->text_notice_gravity_switch:I

    sget v5, Lcom/mimikko/servant/b$n;->text_notice_gravity_switch_desc:I

    const-string v6, "key_servant_gravity_notice"

    invoke-direct {v3, v4, v5, v6, v1}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;-><init>(IILjava/lang/String;I)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 97
    new-instance v3, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;

    sget v4, Lcom/mimikko/servant/b$n;->text_notice_mutual_switch:I

    sget v5, Lcom/mimikko/servant/b$n;->text_notice_mutual_switch_desc:I

    const-string v6, "key_servant_mutual_notice"

    invoke-direct {v3, v4, v5, v6, v1}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;-><init>(IILjava/lang/String;I)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 99
    new-instance v3, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;

    sget v4, Lcom/mimikko/servant/b$n;->text_notice_battery_switch:I

    sget v5, Lcom/mimikko/servant/b$n;->text_notice_battery_switch_desc:I

    const-string v6, "key_servant_battery_notice"

    invoke-direct {v3, v4, v5, v6, v1}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;-><init>(IILjava/lang/String;I)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    new-instance v3, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;

    sget v4, Lcom/mimikko/servant/b$n;->text_notice_network_switch:I

    sget v5, Lcom/mimikko/servant/b$n;->text_notice_network_switch_desc:I

    const-string v6, "key_servant_network_notice"

    invoke-direct {v3, v4, v5, v6, v1}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;-><init>(IILjava/lang/String;I)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 103
    new-instance v3, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;

    sget v4, Lcom/mimikko/servant/b$n;->text_notice_app_switch:I

    sget v5, Lcom/mimikko/servant/b$n;->text_notice_app_switch_desc:I

    const-string v6, "key_servant_app_notice"

    invoke-direct {v3, v4, v5, v6, v1}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;-><init>(IILjava/lang/String;I)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    new-instance v3, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;

    sget v8, Lcom/mimikko/servant/b$n;->text_notice_random_switch:I

    sget v9, Lcom/mimikko/servant/b$n;->text_notice_random_switch_desc:I

    const-string v10, "key_servant_random_notice"

    const/4 v11, 0x1

    const/4 v12, 0x0

    move-object v7, v3

    invoke-direct/range {v7 .. v12}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;-><init>(IILjava/lang/String;IZ)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 109
    new-instance v3, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;

    sget v4, Lcom/mimikko/servant/b$n;->text_servant_enable:I

    sget v5, Lcom/mimikko/servant/b$n;->text_servant_enable_desc:I

    const-string v6, "key_servant_enable"

    const/4 v7, 0x2

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;-><init>(IILjava/lang/String;I)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 111
    new-instance v3, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;

    sget v4, Lcom/mimikko/servant/b$n;->text_servant_touchable:I

    sget v5, Lcom/mimikko/servant/b$n;->text_servant_touchable_desc:I

    const-string v6, "key_servant_touchable"

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;-><init>(IILjava/lang/String;I)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 113
    new-instance v3, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;

    sget v4, Lcom/mimikko/servant/b$n;->text_servant_locked:I

    sget v5, Lcom/mimikko/servant/b$n;->text_servant_locked_desc:I

    const-string v6, "key_servant_locked"

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;-><init>(IILjava/lang/String;I)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 116
    new-instance v3, Landroid/util/SparseIntArray;

    invoke-direct {v3}, Landroid/util/SparseIntArray;-><init>()V

    .line 117
    sget v4, Lcom/mimikko/servant/b$n;->text_servant_setting_notice:I

    invoke-virtual {v3, v1, v4}, Landroid/util/SparseIntArray;->put(II)V

    .line 118
    sget v4, Lcom/mimikko/servant/b$n;->text_servant_other_setting:I

    invoke-virtual {v3, v7, v4}, Landroid/util/SparseIntArray;->put(II)V

    .line 119
    iget-object v4, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->mContext:Landroid/content/Context;

    invoke-static {v4}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 121
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v5, 0x0

    move-object v6, v5

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;

    if-eqz v6, :cond_0

    .line 122
    invoke-virtual {v6}, Ldef/bit;->auT()Ljava/lang/Object;

    move-result-object v8

    iget v9, v7, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->cate:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    if-eq v8, v9, :cond_1

    .line 123
    :cond_0
    iget v6, v7, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->cate:I

    invoke-virtual {v3, v6}, Landroid/util/SparseIntArray;->get(I)I

    move-result v6

    invoke-virtual {p0, v6}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ldef/bit;->iz(Ljava/lang/String;)Ldef/bit;

    move-result-object v6

    .line 124
    iget v8, v7, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->cate:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v8}, Ldef/bit;->aQ(Ljava/lang/Object;)V

    .line 125
    invoke-virtual {p0, v6}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->b(Ldef/bit;)V

    .line 127
    :cond_1
    iget-boolean v8, v7, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->dhR:Z

    const/4 v9, 0x0

    if-eqz v8, :cond_5

    .line 128
    iget-object v8, v7, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->key:Ljava/lang/String;

    iget-object v10, v7, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->key:Ljava/lang/String;

    .line 129
    invoke-static {v10}, Lcom/mimikko/servant/utils/f;->jS(Ljava/lang/String;)Z

    move-result v10

    .line 128
    invoke-interface {v4, v8, v10}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    .line 130
    invoke-direct {p0, v7}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->a(Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;)Z

    move-result v10

    if-eq v10, v8, :cond_2

    const/4 v8, 0x1

    goto :goto_1

    :cond_2
    const/4 v8, 0x0

    .line 131
    :goto_1
    iget v10, v7, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->cate:I

    if-ne v10, v1, :cond_3

    .line 132
    invoke-direct {p0, v7}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->a(Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;)Z

    move-result v10

    if-nez v10, :cond_3

    if-eqz v0, :cond_4

    :cond_3
    const/4 v9, 0x1

    .line 133
    :cond_4
    iget v10, v7, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->bVH:I

    invoke-virtual {p0, v10}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->getString(I)Ljava/lang/String;

    move-result-object v10

    iget v11, v7, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->dhQ:I

    .line 134
    invoke-virtual {p0, v11}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 133
    invoke-static {v10, v11, v8, v9, v7}, Ldef/bit;->a(Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/Object;)Ldef/biw;

    move-result-object v7

    invoke-virtual {p0, v7}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->b(Ldef/bit;)V

    goto :goto_0

    .line 136
    :cond_5
    iget v8, v7, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->bVH:I

    invoke-virtual {p0, v8}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->getString(I)Ljava/lang/String;

    move-result-object v8

    iget v10, v7, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->dhQ:I

    .line 137
    invoke-virtual {p0, v10}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 136
    invoke-static {v9, v8, v10, v5}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v8

    .line 138
    invoke-virtual {v8, v7}, Ldef/bit;->aQ(Ljava/lang/Object;)V

    .line 139
    invoke-virtual {p0, v8}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->b(Ldef/bit;)V

    goto/16 :goto_0

    :cond_6
    return-void
.end method

.method protected h(Landroid/view/ViewGroup;)V
    .locals 3

    .line 80
    iget-object v0, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$l;->item_footer_servant_setting:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 82
    sget v0, Lcom/mimikko/servant/b$i;->ll_reset_servant:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/setting/-$$Lambda$MyServantSettingActivity$a$iUjTIPB3_s-O-tJii_o4E529ncY;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/setting/-$$Lambda$MyServantSettingActivity$a$iUjTIPB3_s-O-tJii_o4E529ncY;-><init>(Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 83
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->cB(Landroid/view/View;)V

    .line 84
    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->cf(Landroid/view/View;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 73
    invoke-super {p0, p1}, Ldef/bis;->onCreate(Landroid/os/Bundle;)V

    .line 74
    iget-object p1, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 75
    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 224
    iget-object v0, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 225
    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 226
    iget-object v0, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 227
    iget-object v0, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 228
    iput-object v0, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->mDialog:Landroid/app/Dialog;

    .line 230
    :cond_0
    invoke-super {p0}, Ldef/bis;->onDestroy()V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 4

    const-string p1, "key_servant_mute"

    .line 236
    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 237
    iget-object p1, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->dhL:Lcom/mimikko/servant/utils/f;

    invoke-virtual {p1}, Lcom/mimikko/servant/utils/f;->isMute()Z

    move-result p1

    const-string p2, "MyServantSettingActivit"

    .line 238
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSharedPreferenceChanged isMute="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 239
    invoke-virtual {p0}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->auR()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bit;

    .line 240
    invoke-virtual {v0}, Ldef/bit;->auT()Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;

    if-nez v1, :cond_1

    goto :goto_0

    .line 243
    :cond_1
    invoke-virtual {v0}, Ldef/bit;->auT()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;

    .line 244
    iget v2, v1, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->cate:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    .line 245
    invoke-direct {p0, v1}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->a(Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 246
    move-object v1, v0

    check-cast v1, Ldef/biw;

    .line 247
    iget-boolean v2, v1, Ldef/biw;->checked:Z

    if-ne v2, p1, :cond_0

    xor-int/lit8 v2, p1, 0x1

    .line 248
    invoke-virtual {v1, v2}, Ldef/biw;->setChecked(Z)V

    .line 249
    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->c(Ldef/bit;)V

    goto :goto_0

    :cond_2
    xor-int/lit8 v1, p1, 0x1

    .line 252
    invoke-virtual {v0, v1}, Ldef/bit;->setEnable(Z)V

    .line 253
    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->c(Ldef/bit;)V

    goto :goto_0

    :cond_3
    return-void
.end method
