.class public Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;
.super Ldef/bis;
.source "EyeShieldSettingActivity.java"

# interfaces
.implements Ldef/biv$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b$a;
    }
.end annotation


# instance fields
.field bVA:Ldef/biw;

.field bVB:Ldef/biv;

.field bVC:Ldef/biv;

.field private mDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 124
    invoke-direct {p0}, Ldef/bis;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;)Landroid/content/Context;
    .locals 0

    .line 124
    iget-object p0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private abQ()Z
    .locals 1

    .line 172
    invoke-static {}, Lcom/mimikko/mimikkoui/eyeshield/c;->abP()Lcom/mimikko/mimikkoui/eyeshield/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/eyeshield/c;->abQ()Z

    move-result v0

    return v0
.end method

.method private abV()Z
    .locals 3

    .line 176
    invoke-static {}, Ldef/ee;->ey()Ldef/ee;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Ldef/ee;->check(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 177
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->dismissDialog()V

    .line 178
    new-instance v0, Ldef/bfz$a;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    const-string v1, "\u63d0\u793a!"

    .line 179
    invoke-virtual {v0, v1}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    const-string v1, "\u60a8\u7684\u624b\u673a\u6ca1\u6709\u6388\u4e88\u60ac\u6d6e\u7a97\u6743\u9650\uff0c\u8bf7\u5f00\u542f\u540e\u518d\u8bd5"

    .line 180
    invoke-virtual {v0, v1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    const-string v1, "\u73b0\u5728\u53bb\u5f00\u542f"

    new-instance v2, Lcom/mimikko/mimikkoui/eyeshield/setting/-$$Lambda$EyeShieldSettingActivity$b$oHnJSMb_Ruzu4fyRw1LV_KO7XEM;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/eyeshield/setting/-$$Lambda$EyeShieldSettingActivity$b$oHnJSMb_Ruzu4fyRw1LV_KO7XEM;-><init>(Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;)V

    .line 181
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    const-string v1, "\u6682\u4e0d\u5f00\u542f"

    const/4 v2, 0x0

    .line 186
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->mDialog:Landroid/app/Dialog;

    const/4 v0, 0x0

    return v0

    .line 189
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 190
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->abQ()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 191
    invoke-static {}, Lcom/mimikko/mimikkoui/eyeshield/c;->abP()Lcom/mimikko/mimikkoui/eyeshield/c;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/eyeshield/c;->dz(Landroid/content/Context;)V

    goto :goto_0

    .line 193
    :cond_1
    invoke-static {}, Lcom/mimikko/mimikkoui/eyeshield/c;->abP()Lcom/mimikko/mimikkoui/eyeshield/c;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/eyeshield/c;->dy(Landroid/content/Context;)V

    .line 195
    :goto_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->abQ()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/eyeshield/e;->h(Landroid/content/Context;Z)V

    const/4 v0, 0x1

    return v0
.end method

.method private abW()V
    .locals 3

    .line 200
    new-instance v0, Ldef/bfz$a;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    const-string v1, "\u63d0\u793a!"

    .line 201
    invoke-virtual {v0, v1}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    const-string v1, "\u65e0\u6cd5\u81ea\u52a8\u8df3\u8f6c\u8bbe\u7f6e\u60ac\u6d6e\u7a97\u6743\u9650\u9875\u9762\uff0c\u8bf7\u81ea\u884c\u5230\u8bbe\u7f6e\u4e2d\u6253\u5f00\u517d\u8033\u684c\u9762\u60ac\u6d6e\u7a97\u6743\u9650\uff01"

    .line 202
    invoke-virtual {v0, v1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    const-string v1, "\u6211\u77e5\u9053\u4e86"

    const/4 v2, 0x0

    .line 203
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 204
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;)Landroid/content/Context;
    .locals 0

    .line 124
    iget-object p0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;)Landroid/content/Context;
    .locals 0

    .line 124
    iget-object p0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private synthetic c(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 182
    invoke-static {}, Ldef/ee;->ey()Ldef/ee;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->mContext:Landroid/content/Context;

    invoke-virtual {p1, p2}, Ldef/ee;->v(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 183
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->abW()V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$oHnJSMb_Ruzu4fyRw1LV_KO7XEM(Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->c(Landroid/content/DialogInterface;I)V

    return-void
.end method


# virtual methods
.method public a(Ldef/biv;)V
    .locals 3
    .param p1    # Ldef/biv;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 216
    invoke-virtual {p1}, Ldef/biv;->getProgress()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->jV(I)F

    move-result v0

    .line 217
    iget-object v1, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->bVB:Ldef/biv;

    if-ne p1, v1, :cond_0

    .line 218
    invoke-static {}, Lcom/mimikko/mimikkoui/eyeshield/c;->abP()Lcom/mimikko/mimikkoui/eyeshield/c;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2, v0}, Lcom/mimikko/mimikkoui/eyeshield/c;->e(Landroid/content/Context;F)V

    goto :goto_0

    .line 219
    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->bVC:Ldef/biv;

    if-ne p1, v1, :cond_1

    .line 220
    invoke-static {}, Lcom/mimikko/mimikkoui/eyeshield/c;->abP()Lcom/mimikko/mimikkoui/eyeshield/c;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2, v0}, Lcom/mimikko/mimikkoui/eyeshield/c;->c(Landroid/content/Context;F)V

    .line 222
    :cond_1
    :goto_0
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->b(Ldef/biv;)V

    return-void
.end method

.method public a(Landroid/view/View;Ldef/bit;I)Z
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/bit;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 160
    iget-object p1, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->bVA:Ldef/biw;

    if-ne p2, p1, :cond_1

    .line 161
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->abV()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "EyeShieldSettingActivit"

    .line 162
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, " onPreferenceClick isEyeShieldViewAdded = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->abQ()Z

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    iget-object p1, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->bVA:Ldef/biw;

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->abQ()Z

    move-result p2

    invoke-virtual {p1, p2}, Ldef/biw;->setChecked(Z)V

    .line 164
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->notifyDataSetChanged()V

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public aV(F)I
    .locals 1

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float p1, p1, v0

    float-to-int p1, p1

    return p1
.end method

.method protected abU()V
    .locals 7

    .line 133
    sget v0, Lcom/mimikko/mimikkoui/eyeshield/d$m;->eyes_shield_label:I

    .line 134
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->getString(I)Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/eyeshield/d$m;->eyes_shield_summary:I

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 135
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->abQ()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    .line 133
    invoke-static {v0, v1, v2, v4, v3}, Ldef/bit;->a(Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/Object;)Ldef/biw;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->bVA:Ldef/biw;

    .line 136
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->bVA:Ldef/biw;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->b(Ldef/bit;)V

    .line 138
    sget v0, Lcom/mimikko/mimikkoui/eyeshield/d$m;->eyes_shield_adjust_temp_label:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->getString(I)Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/eyeshield/d$m;->eyes_shield_adjust_temp_summary:I

    .line 139
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 138
    invoke-static {v2, v0, v1, v3}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Landroid/content/Intent;)Ldef/bit;

    move-result-object v0

    .line 140
    iput v4, v0, Ldef/bit;->ze:I

    .line 141
    iput-boolean v2, v0, Ldef/bit;->cXg:Z

    .line 142
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->b(Ldef/bit;)V

    .line 144
    new-instance v0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b$a;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->mContext:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b$a;-><init>(Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;Landroid/content/Context;)V

    sget v1, Lcom/mimikko/mimikkoui/eyeshield/d$l;->layout_color_temps:I

    invoke-static {v0, v1}, Ldef/bit;->a(Ldef/bit;I)Ldef/bit;

    move-result-object v0

    .line 145
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->b(Ldef/bit;)V

    .line 147
    sget v0, Lcom/mimikko/mimikkoui/eyeshield/d$m;->eyes_shield_adjust_strength:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 148
    invoke-static {}, Lcom/mimikko/mimikkoui/eyeshield/c;->abP()Lcom/mimikko/mimikkoui/eyeshield/c;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/eyeshield/c;->dC(Landroid/content/Context;)F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->aV(F)I

    move-result v3

    const/4 v1, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x64

    move-object v6, p0

    .line 147
    invoke-static/range {v1 .. v6}, Ldef/bit;->a(ILjava/lang/String;IIILdef/biv$a;)Ldef/biv;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->bVB:Ldef/biv;

    .line 149
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->bVB:Ldef/biv;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->b(Ldef/biv;)V

    .line 150
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->bVB:Ldef/biv;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->b(Ldef/bit;)V

    .line 152
    sget v0, Lcom/mimikko/mimikkoui/eyeshield/d$m;->eyes_shield_adjust_brightness:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 153
    invoke-static {}, Lcom/mimikko/mimikkoui/eyeshield/c;->abP()Lcom/mimikko/mimikkoui/eyeshield/c;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/eyeshield/c;->dD(Landroid/content/Context;)F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->aV(F)I

    move-result v3

    const/4 v1, 0x0

    .line 152
    invoke-static/range {v1 .. v6}, Ldef/bit;->a(ILjava/lang/String;IIILdef/biv$a;)Ldef/biv;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->bVC:Ldef/biv;

    .line 154
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->bVC:Ldef/biv;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->b(Ldef/biv;)V

    .line 155
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->bVC:Ldef/biv;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->b(Ldef/bit;)V

    return-void
.end method

.method public b(Ldef/biv;)V
    .locals 2

    .line 234
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ldef/biv;->getProgress()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Ldef/biv;->summary:Ljava/lang/String;

    return-void
.end method

.method public dismissDialog()V
    .locals 1

    .line 208
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 209
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    .line 211
    iput-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public jV(I)F
    .locals 1

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    return p1
.end method
