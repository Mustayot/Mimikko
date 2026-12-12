.class public Lcom/mimikko/mimikkoui/photo_process/album/ui/a;
.super Landroid/support/design/widget/BottomSheetDialog;
.source "AlbumFolderDialog.java"


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private cFw:Ldef/bcs;

.field private cFx:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;",
            ">;"
        }
    .end annotation
.end field

.field private cFy:Landroid/support/design/widget/BottomSheetBehavior;

.field private cFz:Ldef/bcf;

.field private mCurrentPosition:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;Ljava/util/List;Ldef/bcf;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/util/List;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p4    # Ldef/bcf;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;",
            ">;",
            "Ldef/bcf;",
            ")V"
        }
    .end annotation

    .line 56
    sget v0, Ldef/bbg$o;->album_DialogStyle_Folder:I

    invoke-direct {p0, p1, v0}, Landroid/support/design/widget/BottomSheetDialog;-><init>(Landroid/content/Context;I)V

    const/4 v0, 0x0

    .line 48
    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->mCurrentPosition:I

    .line 57
    sget v0, Ldef/bbg$k;->album_dialog_floder:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->setContentView(I)V

    .line 59
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->getStatusBarColor()I

    move-result v0

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->getNavigationBarColor()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->bF(II)V

    .line 60
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->aqP()V

    .line 62
    iput-object p3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->cFx:Ljava/util/List;

    .line 63
    iput-object p4, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->cFz:Ldef/bcf;

    .line 65
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->getDelegate()Landroid/support/v7/app/AppCompatDelegate;

    move-result-object p3

    sget p4, Ldef/bbg$h;->rv_content_list:I

    invoke-virtual {p3, p4}, Landroid/support/v7/app/AppCompatDelegate;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/support/v7/widget/RecyclerView;

    .line 67
    new-instance p4, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p4, v0}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3, p4}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 69
    new-instance p4, Ldef/bcs;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->cFx:Ljava/util/List;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->aqs()Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-direct {p4, p1, v0, p2}, Ldef/bcs;-><init>(Landroid/content/Context;Ljava/util/List;Landroid/content/res/ColorStateList;)V

    iput-object p4, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->cFw:Ldef/bcs;

    .line 70
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->cFw:Ldef/bcs;

    new-instance p2, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$1;

    invoke-direct {p2, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$1;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)V

    invoke-virtual {p1, p2}, Ldef/bcs;->b(Ldef/bcf;)V

    .line 88
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->cFw:Ldef/bcs;

    invoke-virtual {p3, p1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)I
    .locals 0

    .line 43
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->mCurrentPosition:I

    return p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;I)I
    .locals 0

    .line 43
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->mCurrentPosition:I

    return p1
.end method

.method private aqP()V
    .locals 2

    .line 112
    sget v0, Landroid/support/design/R$id;->design_bottom_sheet:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 114
    :cond_0
    invoke-static {v0}, Landroid/support/design/widget/BottomSheetBehavior;->from(Landroid/view/View;)Landroid/support/design/widget/BottomSheetBehavior;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->cFy:Landroid/support/design/widget/BottomSheetBehavior;

    .line 115
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->cFy:Landroid/support/design/widget/BottomSheetBehavior;

    new-instance v1, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$2;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$2;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)V

    invoke-virtual {v0, v1}, Landroid/support/design/widget/BottomSheetBehavior;->setBottomSheetCallback(Landroid/support/design/widget/BottomSheetBehavior$BottomSheetCallback;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)Ljava/util/List;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->cFx:Ljava/util/List;

    return-object p0
.end method

.method private bF(II)V
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 98
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 99
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    const/high16 v1, -0x80000000

    .line 101
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 102
    invoke-virtual {v0, p1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 103
    invoke-virtual {v0, p2}, Landroid/view/Window;->setNavigationBarColor(I)V

    :cond_0
    return-void
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)Ldef/bcs;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->cFw:Ldef/bcs;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)Ldef/bcf;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->cFz:Ldef/bcf;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)Landroid/support/design/widget/BottomSheetBehavior;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->cFy:Landroid/support/design/widget/BottomSheetBehavior;

    return-object p0
.end method


# virtual methods
.method public aqQ()V
    .locals 2

    .line 135
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->cFy:Landroid/support/design/widget/BottomSheetBehavior;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/support/design/widget/BottomSheetBehavior;->setState(I)V

    return-void
.end method
