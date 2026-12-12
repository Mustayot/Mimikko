.class public Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;
.super Ljava/lang/Object;
.source "Widget.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private cDJ:Ljava/lang/String;

.field private cEq:I
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation
.end field

.field private cEr:I
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation
.end field

.field private cEs:I
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation
.end field

.field private cEt:Landroid/content/res/ColorStateList;

.field private cEu:Landroid/content/res/ColorStateList;

.field private cEv:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;

.field private mContext:Landroid/content/Context;

.field private mStyle:I


# direct methods
.method private constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 197
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->mContext:Landroid/content/Context;

    .line 198
    iput p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->mStyle:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;ILcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$1;)V
    .locals 0

    .line 180
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)Landroid/content/Context;
    .locals 0

    .line 180
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)I
    .locals 0

    .line 180
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->mStyle:I

    return p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)I
    .locals 0

    .line 180
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->cEq:I

    return p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)I
    .locals 0

    .line 180
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->cEr:I

    return p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)I
    .locals 0

    .line 180
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->cEs:I

    return p0
.end method

.method static synthetic f(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)Ljava/lang/String;
    .locals 0

    .line 180
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->cDJ:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic g(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)Landroid/content/res/ColorStateList;
    .locals 0

    .line 180
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->cEt:Landroid/content/res/ColorStateList;

    return-object p0
.end method

.method static synthetic h(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)Landroid/content/res/ColorStateList;
    .locals 0

    .line 180
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->cEu:Landroid/content/res/ColorStateList;

    return-object p0
.end method

.method static synthetic i(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;
    .locals 0

    .line 180
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->cEv:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;

    return-object p0
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;
    .locals 0
    .param p1    # Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 260
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->cEv:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;

    return-object p0
.end method

.method public aqu()Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;
    .locals 2

    .line 268
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$1;)V

    return-object v0
.end method

.method public bC(II)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 244
    invoke-static {p1, p2}, Ldef/bcv;->bG(II)Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->cEt:Landroid/content/res/ColorStateList;

    return-object p0
.end method

.method public bD(II)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 252
    invoke-static {p1, p2}, Ldef/bcv;->bG(II)Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->cEu:Landroid/content/res/ColorStateList;

    return-object p0
.end method

.method public hs(Ljava/lang/String;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;
    .locals 0

    .line 236
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->cDJ:Ljava/lang/String;

    return-object p0
.end method

.method public mJ(I)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 205
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->cEq:I

    return-object p0
.end method

.method public mK(I)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 213
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->cEr:I

    return-object p0
.end method

.method public mL(I)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 221
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->cEs:I

    return-object p0
.end method

.method public mM(I)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 229
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->hs(Ljava/lang/String;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;

    move-result-object p1

    return-object p1
.end method
