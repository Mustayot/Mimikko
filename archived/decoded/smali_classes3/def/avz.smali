.class public Ldef/avz;
.super Ljava/lang/Object;
.source "WindowManagerUtil.java"


# static fields
.field public static a:Z = false

.field private static bUP:Ldef/avz; = null

.field private static bUQ:Ldef/avz; = null

.field private static final r:Ljava/lang/String; = "def.avz"


# instance fields
.field private E:I

.field private F:I

.field private G:I

.field private I:I

.field private J:Ljava/lang/String;

.field private K:Ljava/lang/String;

.field private T:I

.field private V:I

.field private bDG:I

.field private bFi:I

.field private bFo:I

.field public bTQ:Landroid/view/WindowManager;

.field private bUR:Landroid/widget/TextView;

.field private bUS:[I

.field private bUT:[I

.field private bUU:I

.field private bUV:I

.field private bUW:I

.field private bUX:F

.field public bUY:Landroid/view/ViewGroup;

.field private bUZ:Landroid/widget/ImageView;

.field private bVa:Landroid/widget/ImageView;

.field private bVb:Landroid/widget/ImageView;

.field private bVc:Landroid/widget/ImageView;

.field private bVd:Landroid/widget/TextView;

.field private context:Landroid/content/Context;

.field public final e:Ljava/lang/String;

.field private handler:Landroid/os/Handler;

.field public layoutInflater:Landroid/view/LayoutInflater;

.field private runnable:Ljava/lang/Runnable;

.field private final t:I

.field private final u:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 34
    new-array v1, v0, [I

    iput-object v1, p0, Ldef/avz;->bUS:[I

    .line 35
    new-array v1, v0, [I

    iput-object v1, p0, Ldef/avz;->bUT:[I

    .line 52
    iput v0, p0, Ldef/avz;->V:I

    const-string v1, "com.amigo.internal.app.AmigoResolverActivity"

    .line 56
    iput-object v1, p0, Ldef/avz;->e:Ljava/lang/String;

    const/4 v1, 0x1

    .line 72
    iput v1, p0, Ldef/avz;->t:I

    .line 73
    iput v0, p0, Ldef/avz;->u:I

    .line 261
    new-instance v0, Ldef/avz$2;

    invoke-direct {v0, p0}, Ldef/avz$2;-><init>(Ldef/avz;)V

    iput-object v0, p0, Ldef/avz;->runnable:Ljava/lang/Runnable;

    .line 81
    iput-object p1, p0, Ldef/avz;->context:Landroid/content/Context;

    .line 82
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Ldef/avz;->layoutInflater:Landroid/view/LayoutInflater;

    return-void
.end method

.method private aao()V
    .locals 4

    .line 191
    iget-object v0, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 192
    iget-object v0, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x3e8

    invoke-static {v0, v1}, Ldef/avm;->n(Landroid/view/View;I)V

    .line 193
    iget-object v0, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    new-instance v1, Ldef/avz$1;

    invoke-direct {v1, p0}, Ldef/avz$1;-><init>(Ldef/avz;)V

    const-wide/16 v2, 0x1770

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/ViewGroup;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private abM()V
    .locals 4

    .line 235
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    .line 236
    move-object v1, v0

    check-cast v1, Landroid/view/WindowManager$LayoutParams;

    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v2, v2, 0x10

    or-int/lit8 v2, v2, 0x8

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/4 v2, -0x1

    .line 237
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 238
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    const/4 v2, -0x3

    .line 239
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->format:I

    const/16 v2, 0x7d5

    .line 240
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 241
    iget-object v1, p0, Ldef/avz;->layoutInflater:Landroid/view/LayoutInflater;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$d;->mimikkoui_resolver_launcher_window:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    .line 242
    iget-object v1, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    check-cast v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 243
    iget-object v0, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->launcher_select_top:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ldef/avz;->bUZ:Landroid/widget/ImageView;

    .line 244
    iget-object v0, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->launcher_select_bottom:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ldef/avz;->bVa:Landroid/widget/ImageView;

    .line 245
    iget-object v0, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->guide_step_first:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ldef/avz;->bVb:Landroid/widget/ImageView;

    .line 246
    iget-object v0, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->guide_step_second:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ldef/avz;->bVc:Landroid/widget/ImageView;

    .line 247
    iget-object v0, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->step_first_text:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/avz;->bVd:Landroid/widget/TextView;

    .line 248
    iget-object v0, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->step_second_text:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/avz;->bUR:Landroid/widget/TextView;

    .line 249
    iget-object v0, p0, Ldef/avz;->bTQ:Landroid/view/WindowManager;

    iget-object v1, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    iget-object v2, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 250
    iget-object v0, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-static {v0}, Ldef/avp;->cY(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 251
    iget-object v0, p0, Ldef/avz;->bUZ:Landroid/widget/ImageView;

    iget-object v1, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_lollipop_guide_bg:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 253
    :cond_0
    iget-object v0, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_bg:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 254
    iget-object v1, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_first:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 255
    iget-object v2, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_second:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 256
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    iput v0, p0, Ldef/avz;->bUU:I

    .line 257
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    iput v0, p0, Ldef/avz;->bUV:I

    .line 258
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    iput v0, p0, Ldef/avz;->bUW:I

    return-void
.end method

.method public static dw(Landroid/content/Context;)Ldef/avz;
    .locals 1

    .line 86
    sget-object v0, Ldef/avz;->bUP:Ldef/avz;

    if-nez v0, :cond_0

    .line 87
    new-instance v0, Ldef/avz;

    invoke-direct {v0, p0}, Ldef/avz;-><init>(Landroid/content/Context;)V

    sput-object v0, Ldef/avz;->bUP:Ldef/avz;

    .line 89
    :cond_0
    sget-object p0, Ldef/avz;->bUP:Ldef/avz;

    return-object p0
.end method


# virtual methods
.method public aap()V
    .locals 3

    .line 219
    :try_start_0
    iget-object v0, p0, Ldef/avz;->bTQ:Landroid/view/WindowManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 220
    iget-object v0, p0, Ldef/avz;->bTQ:Landroid/view/WindowManager;

    iget-object v2, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    invoke-interface {v0, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 221
    iput-object v1, p0, Ldef/avz;->bTQ:Landroid/view/WindowManager;

    .line 223
    :cond_0
    iput-object v1, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    .line 224
    iget-object v0, p0, Ldef/avz;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_1

    .line 225
    iget-object v0, p0, Ldef/avz;->handler:Landroid/os/Handler;

    iget-object v2, p0, Ldef/avz;->runnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 226
    iput-object v1, p0, Ldef/avz;->handler:Landroid/os/Handler;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    return-void
.end method

.method public jU(I)V
    .locals 10

    const-string v0, "HongLi"

    const-string v1, "in addNotFoundWindow"

    .line 94
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    :try_start_0
    invoke-virtual {p0}, Ldef/avz;->aap()V

    .line 98
    iget-object v0, p0, Ldef/avz;->context:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Ldef/avz;->bTQ:Landroid/view/WindowManager;

    .line 99
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    const/4 v1, 0x3

    const/4 v2, 0x4

    if-eq p1, v1, :cond_0

    if-ne p1, v2, :cond_1

    :cond_0
    const-string v3, "HongLi"

    const-string v4, "type == HUAWEI_EMUI_M_NOTFOUND || type == YULONG_Qiku_M_NOTFOUND"

    .line 101
    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const/16 v3, 0x50

    .line 104
    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/4 v4, 0x0

    .line 106
    iput v4, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 107
    iget-object v4, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/mimikko/mimikkoui/desktopresolver/d$a;->mimikkoui_resolver_emui_notfound_window_height:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    float-to-int v4, v4

    iput v4, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 108
    iget v4, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v4, v4, 0x10

    or-int/lit16 v4, v4, 0x108

    iput v4, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/4 v4, -0x3

    .line 109
    iput v4, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    const/16 v4, 0x7d5

    .line 110
    iput v4, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    if-ne p1, v2, :cond_2

    .line 113
    iget-object v5, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcom/mimikko/mimikkoui/desktopresolver/d$a;->mimikkoui_resolver_qiku_notfound_window_width:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    float-to-int v5, v5

    iput v5, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 114
    iget-object v5, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcom/mimikko/mimikkoui/desktopresolver/d$a;->mimikkoui_resolver_qiku_notfound_window_height:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    float-to-int v5, v5

    iput v5, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 116
    :cond_2
    invoke-static {}, Ldef/avp;->aby()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 117
    iput v4, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 120
    :cond_3
    invoke-static {}, Ldef/avp;->abq()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 121
    iput v4, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    :cond_4
    const/4 v5, -0x1

    const/4 v6, 0x0

    if-eq p1, v5, :cond_5

    .line 125
    iget-object v5, p0, Ldef/avz;->layoutInflater:Landroid/view/LayoutInflater;

    sget v7, Lcom/mimikko/mimikkoui/desktopresolver/d$d;->mimikkoui_resolver_notfound_window:I

    invoke-virtual {v5, v7, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup;

    iput-object v5, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    :cond_5
    const/4 v5, 0x2

    const/16 v7, 0x8

    if-ne p1, v5, :cond_8

    .line 129
    invoke-static {}, Ldef/avp;->abe()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 130
    iget-object v5, p0, Ldef/avz;->layoutInflater:Landroid/view/LayoutInflater;

    sget v8, Lcom/mimikko/mimikkoui/desktopresolver/d$d;->mimikkoui_lge_lollipop_resolver_notfound_window:I

    invoke-virtual {v5, v8, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup;

    iput-object v5, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    goto :goto_0

    .line 132
    :cond_6
    iget-object v5, p0, Ldef/avz;->layoutInflater:Landroid/view/LayoutInflater;

    sget v8, Lcom/mimikko/mimikkoui/desktopresolver/d$d;->mimikkoui_resolver_launcher_notfound_window:I

    invoke-virtual {v5, v8, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup;

    iput-object v5, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    .line 134
    :goto_0
    invoke-static {}, Ldef/avp;->aaZ()Z

    move-result v5

    if-eqz v5, :cond_7

    .line 135
    iget-object v5, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v8, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->first_toast_front_text:I

    invoke-virtual {v5, v8}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iget-object v8, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    sget v9, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->select:I

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 136
    iget-object v5, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v8, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->first_toast_back_text:I

    invoke-virtual {v5, v8}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iget-object v8, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    sget v9, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->sumsung_launcher_notification:I

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 137
    iget-object v5, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v8, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->second_toast_front_text:I

    invoke-virtual {v5, v8}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iget-object v8, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    sget v9, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->set_laucher:I

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 138
    iget-object v5, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v8, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->second_toast_back_text:I

    invoke-virtual {v5, v8}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 140
    :cond_7
    invoke-static {}, Ldef/avo;->aaK()Z

    move-result v5

    if-eqz v5, :cond_8

    .line 141
    iget-object v5, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v8, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->first_toast_front_text:I

    invoke-virtual {v5, v8}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iget-object v8, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    sget v9, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->mimikko_resolver_meizu_first_toast_front_click:I

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 142
    iget-object v5, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v8, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->first_toast_back_text:I

    invoke-virtual {v5, v8}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iget-object v8, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    sget v9, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->default_open_method:I

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 143
    iget-object v5, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v8, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->first_toast_back_text:I

    invoke-virtual {v5, v8}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    invoke-virtual {v5, v6, v6, v6, v6}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 144
    iget-object v5, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v8, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->second_toast_front_text:I

    invoke-virtual {v5, v8}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iget-object v8, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    sget v9, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->mimikko_resolver_meizu_second_toast_front_click:I

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 145
    iget-object v5, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v8, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->second_toast_back_text:I

    invoke-virtual {v5, v8}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iget-object v8, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    sget v9, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->sumsung_launcher_notification:I

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_8
    if-ne p1, v1, :cond_9

    .line 149
    iget-object v1, p0, Ldef/avz;->layoutInflater:Landroid/view/LayoutInflater;

    sget v5, Lcom/mimikko/mimikkoui/desktopresolver/d$d;->mimikkoui_resolver_emui_m_notfound_window:I

    invoke-virtual {v1, v5, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    .line 150
    iget-object v1, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v5, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->default_clearn_words1_tv:I

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 151
    iget-object v5, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v8, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->mimikko_resolver_emui_guide_step_third:I

    invoke-virtual {v5, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 152
    iget-object v5, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v8, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->default_clearn_words2_tv:I

    invoke-virtual {v5, v8}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    const/high16 v8, 0x41600000    # 14.0f

    .line 153
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 154
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 155
    iget-object v1, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v8, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->mimikko_resolver_emui5_guide_step_fourth:I

    invoke-virtual {v1, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_9
    if-ne p1, v2, :cond_a

    .line 158
    iget-object p1, p0, Ldef/avz;->layoutInflater:Landroid/view/LayoutInflater;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$d;->mimikkoui_resolver_qiku_m_notfound_window:I

    invoke-virtual {p1, v1, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    .line 159
    iget-object p1, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->default_clearn_words1_tv:I

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object v1, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->mimikko_resolver_qiku_guide_step_first:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 160
    iget-object p1, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->default_clearn_words2_tv:I

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object v1, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->mimikko_resolver_qiku_guide_step_second:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 161
    iget-object p1, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->default_clearn_words3_tv:I

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object v1, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->mimikko_resolver_qiku_guide_step_third:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 164
    :cond_a
    iget-object p1, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-static {p1}, Ldef/avp;->cT(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 165
    iget-object p1, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->first_toast_back_text:I

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object v1, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->mimikko_resolver_notfound_nomore_ask:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 166
    iget-object p1, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->second_toast_front_text:I

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object v1, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->mimikko_resolver_notfound_second_toast_front_click:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 167
    iget-object p1, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->mimikkoui_resolver_notfound_layout:I

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    .line 168
    iget-object v1, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    invoke-virtual {p1, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 172
    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/16 p1, 0x7da

    .line 173
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 174
    iget-object p1, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-static {p1}, Ldef/avp;->cS(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 175
    iput v4, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 179
    :cond_b
    invoke-static {}, Ldef/avp;->abv()Z

    move-result p1

    if-eqz p1, :cond_c

    .line 180
    iget-object p1, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->first_toast_back_text:I

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object v1, p0, Ldef/avz;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->mimikko_resolver_notfound_lenovo:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 183
    :cond_c
    iget-object p1, p0, Ldef/avz;->bTQ:Landroid/view/WindowManager;

    iget-object v1, p0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    invoke-interface {p1, v1, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    invoke-direct {p0}, Ldef/avz;->aao()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 186
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method
