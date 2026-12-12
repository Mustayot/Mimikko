.class public Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;
.super Landroid/app/Activity;
.source "ResolverEmuiActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static b:I = 0x1

.field private static bTv:Landroid/view/ViewGroup; = null

.field public static bTw:I = 0x0

.field public static c:I = 0x2

.field public static d:I = 0x3

.field public static e:I = 0x4

.field public static f:I = 0x5

.field public static g:I = 0x6

.field public static h:I = 0x7

.field public static i:I = 0x8


# instance fields
.field private final TAG:Ljava/lang/String;

.field bTA:Landroid/view/View;

.field bTB:Landroid/view/View;

.field bTC:Landroid/view/View;

.field bTD:Landroid/widget/TextView;

.field bTE:Landroid/widget/TextView;

.field bTF:Landroid/widget/TextView;

.field bTG:Landroid/widget/TextView;

.field bTH:Landroid/widget/LinearLayout;

.field bTI:Landroid/view/View;

.field bTJ:Landroid/view/View;

.field bTK:Landroid/view/ViewGroup;

.field bTL:Ldef/avk;

.field bTM:Landroid/widget/LinearLayout;

.field bTN:Landroid/widget/LinearLayout;

.field bTO:Ljava/lang/Runnable;

.field bTP:Landroid/view/ViewPropertyAnimator;

.field bTQ:Landroid/view/WindowManager;

.field bTx:Landroid/view/ViewPropertyAnimator;

.field private bTy:Landroid/widget/FrameLayout;

.field private bTz:I

.field handler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, "HongLi"

    .line 56
    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->TAG:Ljava/lang/String;

    .line 58
    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTw:I

    iput v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTz:I

    .line 73
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->handler:Landroid/os/Handler;

    .line 74
    new-instance v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$1;-><init>(Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTO:Ljava/lang/Runnable;

    return-void
.end method

.method public static aam()Landroid/view/View;
    .locals 1

    .line 86
    sget-object v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    return-object v0
.end method

.method private aan()V
    .locals 5

    const-string v0, "HongLi"

    const-string v1, "createFloatViewForOther()"

    .line 119
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    iget v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTz:I

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->i:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    .line 122
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$d;->reflect_toast:I

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTK:Landroid/view/ViewGroup;

    .line 123
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTK:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->toast_clearn_can:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTM:Landroid/widget/LinearLayout;

    .line 124
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTK:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->toast_clearn_words2:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTJ:Landroid/view/View;

    .line 125
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTK:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->toast_clean_step3_layout:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTN:Landroid/widget/LinearLayout;

    .line 126
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTM:Landroid/widget/LinearLayout;

    const/high16 v1, -0x3d420000    # -95.0f

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/b;->bTu:F

    mul-float v2, v2, v1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 127
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTJ:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 128
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTN:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 129
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTJ:Landroid/view/View;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/b;->bTu:F

    const/high16 v2, 0x41900000    # 18.0f

    mul-float v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 130
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTN:Landroid/widget/LinearLayout;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/b;->bTu:F

    mul-float v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 131
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTK:Landroid/view/ViewGroup;

    invoke-static {p0, v0, v3}, Ldef/avk;->a(Landroid/content/Context;Landroid/view/View;I)Ldef/avk;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTL:Ldef/avk;

    .line 132
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTL:Ldef/avk;

    invoke-virtual {v0}, Ldef/avk;->aaC()V

    .line 134
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTK:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2;-><init>(Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 157
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$3;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$3;-><init>(Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;)V

    const-wide/16 v2, 0xfa0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 177
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->finish()V

    return-void

    .line 180
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 181
    sget-object v1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    if-nez v1, :cond_1

    .line 182
    check-cast v0, Landroid/view/LayoutInflater;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$d;->default_home_clearn_other:I

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    sput-object v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    .line 184
    :cond_1
    sget-object v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->default_clearn_can:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTA:Landroid/view/View;

    .line 185
    sget-object v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->default_clearn_words1:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTB:Landroid/view/View;

    .line 186
    sget-object v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->default_clearn_words2:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTC:Landroid/view/View;

    .line 187
    sget-object v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->default_clearn_words1_tv:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTD:Landroid/widget/TextView;

    .line 188
    sget-object v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->default_clearn_words2_tv:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTE:Landroid/widget/TextView;

    .line 189
    sget-object v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->default_clearn_words2_button:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTI:Landroid/view/View;

    .line 190
    sget-object v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->default_clearn_words2_tv2:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTF:Landroid/widget/TextView;

    .line 191
    sget-object v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->default_clean_step3_layout:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTH:Landroid/widget/LinearLayout;

    .line 192
    sget-object v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->default_clearn_words3_tv:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTG:Landroid/widget/TextView;

    .line 193
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTQ:Landroid/view/WindowManager;

    .line 194
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    .line 195
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x10

    or-int/lit16 v1, v1, 0x108

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/4 v1, -0x3

    .line 196
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    const/4 v1, -0x1

    .line 197
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v1, -0x2

    .line 198
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 200
    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->d:I

    iget v2, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTz:I

    if-ne v1, v2, :cond_2

    .line 201
    iget-object v1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTA:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 202
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->getApplication()Landroid/app/Application;

    move-result-object v2

    const/high16 v3, 0x42f00000    # 120.0f

    invoke-static {v2, v3}, Ldef/avm;->d(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 203
    iget-object v2, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTA:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 205
    :cond_2
    iget-object v1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTA:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 206
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->getApplication()Landroid/app/Application;

    move-result-object v2

    const/high16 v3, 0x42a00000    # 80.0f

    invoke-static {v2, v3}, Ldef/avm;->d(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 207
    iget-object v2, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTA:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 210
    :goto_0
    iget v1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTz:I

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->g:I

    const/16 v3, 0x50

    const/16 v4, 0x7d5

    if-eq v1, v2, :cond_4

    iget v1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTz:I

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->d:I

    if-eq v1, v2, :cond_4

    iget v1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTz:I

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->e:I

    if-ne v1, v2, :cond_3

    goto :goto_1

    .line 220
    :cond_3
    iput v4, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    const/16 v1, 0x30

    .line 221
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    goto :goto_2

    .line 211
    :cond_4
    :goto_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Ldef/avp;->cX(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/16 v1, 0x7da

    .line 212
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 214
    iget v1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTz:I

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->e:I

    if-ne v1, v2, :cond_5

    const v1, 0x7f050025

    .line 215
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 216
    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 223
    :cond_5
    :goto_2
    iget v1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTz:I

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->h:I

    if-ne v1, v2, :cond_6

    .line 224
    iput v4, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_3

    .line 226
    :cond_6
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_8

    iget v1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTz:I

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTw:I

    if-eq v1, v2, :cond_7

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->c:I

    iget v2, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTz:I

    if-ne v1, v2, :cond_8

    .line 227
    :cond_7
    iput v4, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_3

    .line 230
    :cond_8
    iput v4, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 232
    :goto_3
    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 235
    :try_start_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTQ:Landroid/view/WindowManager;

    sget-object v2, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    invoke-interface {v1, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 236
    iget-object v1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTQ:Landroid/view/WindowManager;

    sget-object v2, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception v0

    .line 238
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 241
    :goto_4
    iget v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTz:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->a(I)V

    .line 242
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->aao()V

    .line 243
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->finish()V

    return-void
.end method

.method private aao()V
    .locals 4

    .line 247
    sget-object v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 248
    sget-object v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x3e8

    invoke-static {v0, v1}, Ldef/avm;->n(Landroid/view/View;I)V

    .line 249
    sget-object v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    new-instance v1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$4;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$4;-><init>(Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;)V

    const-wide/16 v2, 0x1770

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/ViewGroup;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static synthetic aaq()Landroid/view/ViewGroup;
    .locals 1

    .line 39
    sget-object v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    return-object v0
.end method

.method public static b()V
    .locals 1

    const/4 v0, 0x0

    .line 90
    sput-object v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    return-void
.end method

.method private i()V
    .locals 2

    .line 287
    :try_start_0
    invoke-static {}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->aam()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 288
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-static {}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->aam()Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 289
    invoke-static {}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->b()V

    .line 290
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTO:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 291
    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->handler:Landroid/os/Handler;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    return-void
.end method

.method private init()V
    .locals 1

    .line 112
    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->guide_root:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTy:Landroid/widget/FrameLayout;

    .line 113
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTy:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public a(I)V
    .locals 12

    .line 316
    :try_start_0
    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->b:I

    const/16 v1, 0x8

    if-ne p1, v0, :cond_0

    .line 317
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTD:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->default_clearn_words1_tv_s:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 318
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTE:Landroid/widget/TextView;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->default_clearn_words2_tv:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(I)V

    .line 319
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTH:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 321
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTA:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 322
    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->g:I

    if-eq p1, v0, :cond_1

    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->d:I

    if-eq p1, v0, :cond_1

    .line 323
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTA:Landroid/view/View;

    const/high16 v3, -0x3d420000    # -95.0f

    sget v4, Lcom/mimikko/mimikkoui/desktopresolver/b;->bTu:F

    mul-float v4, v4, v3

    invoke-virtual {v0, v4}, Landroid/view/View;->setTranslationY(F)V

    .line 325
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTB:Landroid/view/View;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/view/View;->setAlpha(F)V

    .line 326
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTC:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setAlpha(F)V

    .line 327
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTH:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 328
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTB:Landroid/view/View;

    sget v4, Lcom/mimikko/mimikkoui/desktopresolver/b;->bTu:F

    const/high16 v5, 0x41900000    # 18.0f

    mul-float v4, v4, v5

    invoke-virtual {v0, v4}, Landroid/view/View;->setTranslationY(F)V

    .line 329
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTC:Landroid/view/View;

    sget v4, Lcom/mimikko/mimikkoui/desktopresolver/b;->bTu:F

    mul-float v4, v4, v5

    invoke-virtual {v0, v4}, Landroid/view/View;->setTranslationY(F)V

    .line 330
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTH:Landroid/widget/LinearLayout;

    sget v4, Lcom/mimikko/mimikkoui/desktopresolver/b;->bTu:F

    mul-float v4, v4, v5

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 331
    sget-boolean v0, Ldef/avr;->Jy:Z

    if-eqz v0, :cond_2

    .line 332
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTA:Landroid/view/View;

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 334
    :cond_2
    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->d:I

    const-wide/16 v4, 0x14a

    const v6, 0x3f99999a    # 1.2f

    const-wide/16 v7, 0x1f4

    const/high16 v9, 0x3f800000    # 1.0f

    if-ne p1, v0, :cond_3

    .line 335
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTA:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v10, 0x3e8

    invoke-virtual {v0, v10, v11}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v10, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v10, v6}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v10}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 336
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTB:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 337
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTC:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v7, v8}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v10, 0x15e

    invoke-virtual {v0, v10, v11}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 338
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTH:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v10, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$5;

    invoke-direct {v10, p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$5;-><init>(Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;)V

    invoke-virtual {v0, v10}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 345
    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v7, v8}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v10, 0x384

    invoke-virtual {v0, v10, v11}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 348
    :cond_3
    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTw:I

    if-ne p1, v0, :cond_4

    .line 349
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTD:Landroid/widget/TextView;

    sget v10, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->default_clearn_words1_emui_tv:I

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setText(I)V

    .line 350
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTE:Landroid/widget/TextView;

    sget v10, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->default_clearn_words2_emui_tv:I

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setText(I)V

    .line 351
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTI:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 352
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTF:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 353
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTH:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto/16 :goto_0

    .line 354
    :cond_4
    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->c:I

    if-ne p1, v0, :cond_5

    .line 355
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTD:Landroid/widget/TextView;

    sget v10, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->default_clearn_words1_emui_tv:I

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setText(I)V

    .line 356
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTE:Landroid/widget/TextView;

    sget v10, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->default_clearn_words2_emui_tv:I

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setText(I)V

    .line 357
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTI:Landroid/view/View;

    sget v10, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->default_home_emui_replace_2_0:I

    invoke-virtual {v0, v10}, Landroid/view/View;->setBackgroundResource(I)V

    .line 358
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTI:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 359
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTF:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 360
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTH:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto/16 :goto_0

    .line 361
    :cond_5
    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->d:I

    if-ne p1, v0, :cond_6

    .line 362
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTD:Landroid/widget/TextView;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->first_click_set_launcher:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 363
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTE:Landroid/widget/TextView;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->second_click_mimikko_launcher:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 364
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTH:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto/16 :goto_0

    .line 365
    :cond_6
    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->g:I

    if-ne p1, v0, :cond_7

    .line 366
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTD:Landroid/widget/TextView;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->first_flyme_click_set_launcher:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(I)V

    .line 367
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTE:Landroid/widget/TextView;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->second_flyme_click_mimikko_launcher:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(I)V

    .line 368
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTH:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto/16 :goto_0

    .line 369
    :cond_7
    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->e:I

    if-eq p1, v0, :cond_8

    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->f:I

    if-eq p1, v0, :cond_8

    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->h:I

    if-ne p1, v0, :cond_9

    .line 370
    :cond_8
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTB:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 371
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTH:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 372
    sget-object v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->default_clearn_words2_iv:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 373
    sget-object v1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    sget v10, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->default_clearn_words3_iv:I

    invoke-virtual {v1, v10}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 374
    sget v10, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_first:I

    invoke-virtual {v0, v10}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 375
    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_second:I

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 376
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTI:Landroid/view/View;

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 377
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTI:Landroid/view/View;

    check-cast v0, Landroid/widget/ImageView;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->i_mimikkoui_push:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 378
    sget-object v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->default_clearn_words2_tv:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTE:Landroid/widget/TextView;

    .line 379
    sget-object v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->default_clearn_words2_tv2:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTF:Landroid/widget/TextView;

    .line 380
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTE:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 381
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTF:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 382
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTE:Landroid/widget/TextView;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->select:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 383
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTF:Landroid/widget/TextView;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->mimikko_default_set_select_imimikkoui:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 384
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTG:Landroid/widget/TextView;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->mimikko_default_set_select_back:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 386
    :cond_9
    :goto_0
    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->e:I

    const-wide/16 v1, 0x3b6

    const-wide/16 v10, 0x258

    if-eq p1, v0, :cond_b

    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->f:I

    if-eq p1, v0, :cond_b

    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->h:I

    if-ne p1, v0, :cond_a

    goto :goto_1

    .line 399
    :cond_a
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTA:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v10, v11}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0, v6}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 400
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTB:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v10, v11}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 401
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTC:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$7;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$7;-><init>(Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 408
    invoke-virtual {p1, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v7, v8}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1, v2}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_2

    .line 387
    :cond_b
    :goto_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTA:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v10, v11}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0, v6}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 388
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTC:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v10, v11}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 389
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTH:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$6;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$6;-><init>(Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 396
    invoke-virtual {p1, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v7, v8}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1, v2}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_0
    .catch Ljava/lang/NoSuchMethodError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 412
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_2

    :catch_1
    move-exception p1

    .line 410
    invoke-virtual {p1}, Ljava/lang/NoSuchMethodError;->printStackTrace()V

    :goto_2
    return-void
.end method

.method public aap()V
    .locals 3

    .line 275
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTQ:Landroid/view/WindowManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 276
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTQ:Landroid/view/WindowManager;

    sget-object v2, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;

    invoke-interface {v0, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 277
    iput-object v1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTQ:Landroid/view/WindowManager;

    .line 279
    :cond_0
    sput-object v1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTv:Landroid/view/ViewGroup;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 281
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public c()V
    .locals 2

    .line 418
    :try_start_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getRunningTasks(I)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v0, v0, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "settings"

    .line 419
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "ResolverEmuiActivity"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 420
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->d()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    .line 424
    :catch_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->d()V

    return-void
.end method

.method public d()V
    .locals 2

    .line 429
    sget-boolean v0, Ldef/avu;->bUH:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 433
    sput-boolean v0, Ldef/avu;->bUH:Z

    .line 434
    iget v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTz:I

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->i:I

    if-ne v0, v1, :cond_0

    .line 435
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->f()V

    .line 440
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->e()V

    return-void

    :cond_1
    return-void
.end method

.method public e()V
    .locals 7

    .line 444
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTA:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 445
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTA:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTP:Landroid/view/ViewPropertyAnimator;

    .line 446
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTP:Landroid/view/ViewPropertyAnimator;

    new-instance v1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$8;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$8;-><init>(Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    .line 463
    :cond_0
    sget-boolean v0, Ldef/avr;->Jy:Z

    if-eqz v0, :cond_1

    .line 464
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTA:Landroid/view/View;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 466
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTP:Landroid/view/ViewPropertyAnimator;

    if-eqz v0, :cond_4

    .line 467
    iget v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTz:I

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->g:I

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x12c

    if-eq v0, v1, :cond_2

    iget v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTz:I

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->d:I

    if-ne v0, v1, :cond_3

    .line 468
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTP:Landroid/view/ViewPropertyAnimator;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 473
    :cond_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTP:Landroid/view/ViewPropertyAnimator;

    const/high16 v1, -0x3d420000    # -95.0f

    sget v6, Lcom/mimikko/mimikkoui/desktopresolver/b;->bTu:F

    mul-float v6, v6, v1

    invoke-virtual {v0, v6}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const v2, 0x3f99999a    # 1.2f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    :cond_4
    return-void
.end method

.method public f()V
    .locals 3

    .line 477
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTM:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 478
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTM:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTx:Landroid/view/ViewPropertyAnimator;

    .line 479
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTx:Landroid/view/ViewPropertyAnimator;

    new-instance v1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$9;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$9;-><init>(Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    .line 499
    :cond_0
    sget-boolean v0, Ldef/avr;->Jy:Z

    if-eqz v0, :cond_1

    .line 500
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTM:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->setLayerType(ILandroid/graphics/Paint;)V

    .line 502
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTx:Landroid/view/ViewPropertyAnimator;

    if-eqz v0, :cond_2

    .line 503
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTx:Landroid/view/ViewPropertyAnimator;

    const/high16 v1, -0x3d420000    # -95.0f

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/b;->bTu:F

    mul-float v2, v2, v1

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const v2, 0x3f99999a    # 1.2f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_2
    return-void
.end method

.method public onAttachedToWindow()V
    .locals 2

    .line 509
    invoke-super {p0}, Landroid/app/Activity;->onAttachedToWindow()V

    const-string v0, "HongLi"

    const-string v1, "onAttachedToWindow()"

    .line 510
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 511
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->aan()V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 516
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 517
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->aap()V

    .line 518
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->finish()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 530
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTy:Landroid/widget/FrameLayout;

    if-ne p1, v0, :cond_0

    .line 531
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->finish()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 96
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string p1, "HongLi"

    const-string v0, "onCreate()"

    .line 97
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    :try_start_0
    sget p1, Lcom/mimikko/mimikkoui/desktopresolver/d$f;->Theme:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->setTheme(I)V

    .line 101
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "showType"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTz:I

    .line 102
    sget p1, Lcom/mimikko/mimikkoui/desktopresolver/d$d;->default_home_emui:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->setContentView(I)V

    .line 103
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->init()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 107
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 105
    invoke-virtual {p1}, Ljava/lang/NullPointerException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method protected onPause()V
    .locals 0

    .line 523
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 524
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->aap()V

    .line 525
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->finish()V

    return-void
.end method
