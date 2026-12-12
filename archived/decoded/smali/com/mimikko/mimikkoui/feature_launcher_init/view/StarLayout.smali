.class public Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;
.super Landroid/widget/FrameLayout;
.source "StarLayout.java"


# instance fields
.field private bZA:Landroid/widget/ImageView;

.field private bZB:Landroid/widget/ImageView;

.field private bZC:Landroid/widget/ImageView;

.field private bZD:Landroid/widget/ImageView;

.field private bZE:Landroid/widget/ImageView;

.field private bZF:Landroid/widget/ImageView;

.field private bZG:Landroid/widget/ImageView;

.field private bZH:Landroid/widget/ImageView;

.field private bZI:Landroid/widget/ImageView;

.field private bZJ:Landroid/widget/ImageView;

.field private bZK:Landroid/widget/ImageView;

.field private bZL:Landroid/widget/ImageView;

.field private bZM:Landroid/widget/ImageView;

.field private bZN:Landroid/widget/ImageView;

.field private bZO:Landroid/widget/FrameLayout;

.field private final bZP:F

.field private final bZQ:F

.field private final bZR:F

.field private final bZS:F

.field private final bZT:F

.field private final bZU:F

.field private final bZV:F

.field private final bZW:F

.field private final bZX:F

.field private final bZY:F

.field private final bZZ:F

.field private final caa:F

.field private final cab:F

.field private final cac:F

.field private final cad:F

.field private final cae:F

.field private final caf:F

.field private final cag:J

.field private final cah:J

.field private final cai:J

.field private final caj:J


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 40
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 44
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 48
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const p1, 0x454cd000    # 3277.0f

    .line 29
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZP:F

    const p1, 0x45a20800    # 5185.0f

    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZQ:F

    const p1, 0x4567c800    # 3708.5f

    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZR:F

    const p1, 0x4570a800    # 3850.5f

    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZS:F

    const p1, 0x457fe800    # 4094.5f

    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZT:F

    const p1, 0x45893400    # 4390.5f

    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZU:F

    const p1, 0x458ad800    # 4443.0f

    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZV:F

    const p1, 0x458f1000    # 4578.0f

    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZW:F

    const p1, 0x4596cc00    # 4825.5f

    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZX:F

    const p1, 0x459b7400    # 4974.5f

    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZY:F

    const p1, 0x45a1d000    # 5178.0f

    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZZ:F

    const p1, 0x45a45000    # 5258.0f

    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->caa:F

    const p1, 0x45a5bc00    # 5303.5f

    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->cab:F

    const p1, 0x45ab4000    # 5480.0f

    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->cac:F

    const p1, 0x45b1b800    # 5687.0f

    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->cad:F

    const/high16 p1, 0x43960000    # 300.0f

    .line 34
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->cae:F

    const/high16 p1, 0x43b40000    # 360.0f

    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->caf:F

    const-wide/16 p1, 0x1f40

    .line 36
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->cag:J

    const-wide/16 p1, 0x2710

    iput-wide p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->cah:J

    const-wide/16 p1, 0x2ee0

    iput-wide p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->cai:J

    const-wide/16 p1, 0x36b0

    iput-wide p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->caj:J

    .line 50
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->Qz()V

    return-void
.end method

.method private Qz()V
    .locals 3

    .line 54
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Ldef/awf$l;->layout_star:I

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 55
    sget v1, Ldef/awf$i;->layout_star_trails:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZO:Landroid/widget/FrameLayout;

    .line 56
    sget v1, Ldef/awf$i;->iv_bg:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZA:Landroid/widget/ImageView;

    .line 57
    sget v1, Ldef/awf$i;->image1:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZB:Landroid/widget/ImageView;

    .line 58
    sget v1, Ldef/awf$i;->image2:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZC:Landroid/widget/ImageView;

    .line 59
    sget v1, Ldef/awf$i;->image3:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZD:Landroid/widget/ImageView;

    .line 60
    sget v1, Ldef/awf$i;->image4:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZE:Landroid/widget/ImageView;

    .line 61
    sget v1, Ldef/awf$i;->image5:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZF:Landroid/widget/ImageView;

    .line 62
    sget v1, Ldef/awf$i;->image6:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZG:Landroid/widget/ImageView;

    .line 63
    sget v1, Ldef/awf$i;->image7:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZH:Landroid/widget/ImageView;

    .line 64
    sget v1, Ldef/awf$i;->image8:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZI:Landroid/widget/ImageView;

    .line 65
    sget v1, Ldef/awf$i;->image9:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZJ:Landroid/widget/ImageView;

    .line 66
    sget v1, Ldef/awf$i;->image10:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZK:Landroid/widget/ImageView;

    .line 67
    sget v1, Ldef/awf$i;->image11:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZL:Landroid/widget/ImageView;

    .line 68
    sget v1, Ldef/awf$i;->image12:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZM:Landroid/widget/ImageView;

    .line 69
    sget v1, Ldef/awf$i;->image13:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZN:Landroid/widget/ImageView;

    .line 70
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->adO()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;)Landroid/widget/ImageView;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZB:Landroid/widget/ImageView;

    return-object p0
.end method

.method private adO()V
    .locals 2

    .line 172
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZO:Landroid/widget/FrameLayout;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 173
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZB:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 174
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZC:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 175
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZD:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 176
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZE:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 177
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZF:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 178
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZG:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 179
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZH:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 180
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZI:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 181
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZJ:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 182
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZK:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 183
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZL:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 184
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZM:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 185
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZN:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;)Landroid/widget/ImageView;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZD:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;)Landroid/widget/ImageView;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZF:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;)Landroid/widget/ImageView;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZH:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;)Landroid/widget/ImageView;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZK:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic f(Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;)Landroid/widget/ImageView;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZL:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic g(Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;)Landroid/widget/ImageView;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZN:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic h(Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;)Landroid/widget/ImageView;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZC:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic i(Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;)Landroid/widget/ImageView;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZE:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic j(Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;)Landroid/widget/ImageView;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZG:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic k(Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;)Landroid/widget/ImageView;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZI:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic l(Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;)Landroid/widget/ImageView;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZJ:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic m(Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;)Landroid/widget/ImageView;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZM:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic n(Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->adO()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/animation/Animation$AnimationListener;)V
    .locals 2

    .line 132
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Ldef/awf$a;->fade_in_guide:I

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    .line 133
    invoke-virtual {v0, p1}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 134
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZA:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public a(Landroid/widget/ImageView;FJ)V
    .locals 4

    const/4 v0, 0x0

    .line 158
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 159
    invoke-virtual {p1}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    const v1, 0x454cd000    # 3277.0f

    sub-float v0, v1, v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setX(F)V

    const v0, 0x45a20800    # 5185.0f

    sub-float p2, v0, p2

    .line 160
    invoke-virtual {p1}, Landroid/widget/ImageView;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    sub-float/2addr p2, v2

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setY(F)V

    .line 161
    new-instance p2, Landroid/view/animation/RotateAnimation;

    const/high16 v2, 0x43960000    # 300.0f

    const/high16 v3, 0x43b40000    # 360.0f

    invoke-direct {p2, v2, v3, v1, v0}, Landroid/view/animation/RotateAnimation;-><init>(FFFF)V

    .line 162
    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    .line 163
    invoke-virtual {p2, v0}, Landroid/view/animation/RotateAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    const/4 v0, 0x1

    .line 164
    invoke-virtual {p2, v0}, Landroid/view/animation/RotateAnimation;->setFillAfter(Z)V

    const/4 v0, -0x1

    .line 165
    invoke-virtual {p2, v0}, Landroid/view/animation/RotateAnimation;->setRepeatCount(I)V

    .line 166
    invoke-virtual {p2, p3, p4}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    .line 167
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public adJ()V
    .locals 2

    .line 75
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZO:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 76
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Ldef/awf$a;->fade_in_guide:I

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    .line 77
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZO:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 78
    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout$1;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout$1;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;)V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public adK()V
    .locals 2

    .line 111
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Ldef/awf$a;->fade_out_guide:I

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    .line 112
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZO:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 113
    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout$2;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout$2;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;)V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public adL()V
    .locals 2

    .line 139
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Ldef/awf$a;->fade_in_guide:I

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    .line 140
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZA:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public adM()V
    .locals 2

    .line 145
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Ldef/awf$a;->zoom_in_guide:I

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    .line 146
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZA:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public adN()V
    .locals 2

    .line 151
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Ldef/awf$a;->zoom_out_guide:I

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    .line 153
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/StarLayout;->bZA:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method
