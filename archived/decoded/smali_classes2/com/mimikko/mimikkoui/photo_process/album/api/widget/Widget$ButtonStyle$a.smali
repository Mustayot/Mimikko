.class public Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;
.super Ljava/lang/Object;
.source "Widget.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private cEw:I

.field private cEx:Landroid/content/res/ColorStateList;

.field private mContext:Landroid/content/Context;


# direct methods
.method private constructor <init>(Landroid/content/Context;I)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 346
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 347
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;->mContext:Landroid/content/Context;

    .line 348
    iput p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;->cEw:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;ILcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$1;)V
    .locals 0

    .line 340
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;)Landroid/content/Context;
    .locals 0

    .line 340
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;)I
    .locals 0

    .line 340
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;->cEw:I

    return p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;)Landroid/content/res/ColorStateList;
    .locals 0

    .line 340
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;->cEx:Landroid/content/res/ColorStateList;

    return-object p0
.end method


# virtual methods
.method public aqx()Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;
    .locals 2

    .line 357
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$1;)V

    return-object v0
.end method

.method public bE(II)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 352
    invoke-static {p1, p2}, Ldef/bcv;->bG(II)Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;->cEx:Landroid/content/res/ColorStateList;

    return-object p0
.end method
