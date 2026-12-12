.class public Ldef/axc$a;
.super Ljava/lang/Object;
.source "SimpleDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/axc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private bUh:Landroid/view/LayoutInflater;

.field private cco:Landroid/view/View;

.field private ccq:I

.field private ccr:F

.field private ccs:Ldef/axc$b;

.field private ccv:Z

.field private ccw:F

.field private context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 169
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x11

    .line 159
    iput v0, p0, Ldef/axc$a;->ccq:I

    const v0, 0x3f4ccccd    # 0.8f

    .line 161
    iput v0, p0, Ldef/axc$a;->ccr:F

    const/4 v0, 0x1

    .line 165
    iput-boolean v0, p0, Ldef/axc$a;->ccv:Z

    const/4 v0, 0x0

    .line 167
    iput v0, p0, Ldef/axc$a;->ccw:F

    .line 170
    iput-object p1, p0, Ldef/axc$a;->context:Landroid/content/Context;

    .line 171
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Ldef/axc$a;->bUh:Landroid/view/LayoutInflater;

    return-void
.end method

.method static synthetic b(Ldef/axc$a;)Landroid/view/View;
    .locals 0

    .line 151
    iget-object p0, p0, Ldef/axc$a;->cco:Landroid/view/View;

    return-object p0
.end method

.method static synthetic c(Ldef/axc$a;)Landroid/content/Context;
    .locals 0

    .line 151
    iget-object p0, p0, Ldef/axc$a;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic d(Ldef/axc$a;)I
    .locals 0

    .line 151
    iget p0, p0, Ldef/axc$a;->ccq:I

    return p0
.end method

.method static synthetic e(Ldef/axc$a;)F
    .locals 0

    .line 151
    iget p0, p0, Ldef/axc$a;->ccr:F

    return p0
.end method

.method static synthetic f(Ldef/axc$a;)Ldef/axc$b;
    .locals 0

    .line 151
    iget-object p0, p0, Ldef/axc$a;->ccs:Ldef/axc$b;

    return-object p0
.end method

.method static synthetic g(Ldef/axc$a;)Z
    .locals 0

    .line 151
    iget-boolean p0, p0, Ldef/axc$a;->ccv:Z

    return p0
.end method

.method static synthetic h(Ldef/axc$a;)F
    .locals 0

    .line 151
    iget p0, p0, Ldef/axc$a;->ccw:F

    return p0
.end method


# virtual methods
.method public aX(F)Ldef/axc$a;
    .locals 0

    .line 190
    iput p1, p0, Ldef/axc$a;->ccw:F

    return-object p0
.end method

.method public aY(F)Ldef/axc$a;
    .locals 0

    .line 195
    iput p1, p0, Ldef/axc$a;->ccr:F

    return-object p0
.end method

.method public afb()Ldef/axc;
    .locals 3

    .line 220
    new-instance v0, Ldef/axc;

    iget-object v1, p0, Ldef/axc$a;->context:Landroid/content/Context;

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$n;->DialogSimple:I

    invoke-direct {v0, v1, v2, p0}, Ldef/axc;-><init>(Landroid/content/Context;ILdef/axc$a;)V

    return-object v0
.end method

.method public bd(Landroid/view/View;)Ldef/axc$a;
    .locals 0

    .line 175
    iput-object p1, p0, Ldef/axc$a;->cco:Landroid/view/View;

    return-object p0
.end method

.method public d(Ldef/axc$b;)Ldef/axc$a;
    .locals 0

    .line 200
    iput-object p1, p0, Ldef/axc$a;->ccs:Ldef/axc$b;

    return-object p0
.end method

.method public df(Z)Ldef/axc$a;
    .locals 0

    .line 215
    iput-boolean p1, p0, Ldef/axc$a;->ccv:Z

    return-object p0
.end method

.method public e(Ldef/axc$b;)Ldef/axc$a;
    .locals 0

    .line 205
    iput-object p1, p0, Ldef/axc$a;->ccs:Ldef/axc$b;

    return-object p0
.end method

.method public f(Ldef/axc$b;)Ldef/axc$a;
    .locals 0

    .line 210
    iput-object p1, p0, Ldef/axc$a;->ccs:Ldef/axc$b;

    return-object p0
.end method

.method public kv(I)Ldef/axc$a;
    .locals 3

    .line 180
    iget-object v0, p0, Ldef/axc$a;->bUh:Landroid/view/LayoutInflater;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Ldef/axc$a;->cco:Landroid/view/View;

    return-object p0
.end method

.method public kw(I)Ldef/axc$a;
    .locals 0

    .line 185
    iput p1, p0, Ldef/axc$a;->ccq:I

    return-object p0
.end method
