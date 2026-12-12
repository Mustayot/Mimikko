.class public Lcom/mimikko/mimikkoui/photo_process/album/ui/b;
.super Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;
.source "AlbumFragment.java"


# static fields
.field private static final cFB:I = 0x64

.field private static final cFC:I = 0x65

.field private static final cFD:I = 0x66

.field private static final cFE:I = 0x67


# instance fields
.field private cDX:I

.field private cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

.field private cEf:I
    .annotation build Landroid/support/annotation/IntRange;
        from = 0x0L
        to = 0x1L
    .end annotation
.end field

.field private cEg:J
    .annotation build Landroid/support/annotation/IntRange;
        from = 0x1L
        to = 0x7fffffffffffffffL
    .end annotation
.end field

.field private cEh:J
    .annotation build Landroid/support/annotation/IntRange;
        from = 0x1L
        to = 0x7fffffffffffffffL
    .end annotation
.end field

.field private cEi:Z

.field private cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private cEl:Z

.field private cFF:Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;

.field private cFG:Landroid/view/MenuItem;

.field private cFH:Landroid/widget/Button;

.field private cFI:Landroid/widget/Button;

.field private cFJ:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

.field private cFK:Landroid/support/v7/widget/RecyclerView;

.field private cFL:Landroid/support/v7/widget/GridLayoutManager;

.field private cFM:Ldef/bcq;

.field private cFN:I

.field private cFO:Landroid/support/v7/widget/PopupMenu;

.field private cFP:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;"
        }
    .end annotation
.end field

.field private cFQ:I

.field private cFR:Ldef/bcg;

.field private cFS:Ldef/bcd;

.field private cFT:Ldef/bcj$a;

.field private cFU:Landroid/view/View$OnClickListener;

.field private cFV:Ldef/bcf;

.field private cFW:Landroid/support/v7/widget/PopupMenu$OnMenuItemClickListener;

.field private cFX:Lcom/mimikko/mimikkoui/photo_process/album/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/a<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cFY:Ldef/bcn$a;

.field private cFZ:Ldef/bce;

.field private cFb:I

.field private cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cFx:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;",
            ">;"
        }
    .end annotation
.end field

.field private cGa:Landroid/view/View$OnClickListener;

.field private qZ:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 68
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;-><init>()V

    .line 92
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFP:Ljava/util/ArrayList;

    const/4 v0, 0x1

    .line 109
    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEf:I

    .line 267
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$1;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFT:Ldef/bcj$a;

    .line 334
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$2;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$2;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFU:Landroid/view/View$OnClickListener;

    .line 357
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFV:Ldef/bcf;

    .line 436
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$4;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$4;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFW:Landroid/support/v7/widget/PopupMenu$OnMenuItemClickListener;

    .line 457
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/-$$Lambda$b$QITqaCxgXyeAMEd88doyQTfE6AM;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/-$$Lambda$b$QITqaCxgXyeAMEd88doyQTfE6AM;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFX:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 471
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$5;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$5;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFY:Ldef/bcn$a;

    .line 536
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$6;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$6;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFZ:Ldef/bce;

    .line 601
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/-$$Lambda$b$TtKRnQIXRldp_Dwe-SYhv5o22yE;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/-$$Lambda$b$TtKRnQIXRldp_Dwe-SYhv5o22yE;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cGa:Landroid/view/View$OnClickListener;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;Landroid/support/v7/widget/PopupMenu;)Landroid/support/v7/widget/PopupMenu;
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFO:Landroid/support/v7/widget/PopupMenu;

    return-object p1
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)Lcom/mimikko/mimikkoui/photo_process/album/ui/a;
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFJ:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    return-object p1
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Ljava/util/List;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFx:Ljava/util/List;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFx:Ljava/util/List;

    return-object p1
.end method

.method private synthetic a(Landroid/os/Bundle;Landroid/view/View;I)V
    .locals 1

    .line 214
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFx:Ljava/util/List;

    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFN:I

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object p2

    .line 215
    const-class v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-virtual {p0, v0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->a(Ljava/lang/Class;Landroid/os/Bundle;)Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    .line 216
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFP:Ljava/util/ArrayList;

    invoke-virtual {p1, p2, v0, p3}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->a(Ljava/util/List;Ljava/util/List;I)V

    const/16 p2, 0x64

    .line 217
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->b(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;I)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;I)V
    .locals 0

    .line 68
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->mR(I)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V
    .locals 0

    .line 68
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->e(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    return-void
.end method

.method private aqM()V
    .locals 6

    .line 231
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->getStatusBarColor()I

    .line 232
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Ldef/bbg$g;->ic_photo_action_bar_back:I

    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 233
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->getStyle()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    .line 243
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v4, Ldef/bbg$e;->album_IconDark:I

    invoke-static {v1, v4}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-static {v0, v1}, Ldef/bcv;->a(Landroid/graphics/drawable/Drawable;I)V

    .line 244
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->y(Landroid/graphics/drawable/Drawable;)V

    .line 246
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFG:Landroid/view/MenuItem;

    invoke-interface {v0}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v4, Ldef/bbg$e;->album_IconDark:I

    invoke-static {v1, v4}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-static {v0, v1}, Ldef/bcv;->a(Landroid/graphics/drawable/Drawable;I)V

    .line 247
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFG:Landroid/view/MenuItem;

    invoke-interface {v0}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v0

    .line 250
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    .line 251
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getContext()Landroid/content/Context;

    move-result-object v4

    sget v5, Ldef/bbg$e;->album_FontDark:I

    invoke-static {v4, v5}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    .line 248
    invoke-static {v0, v2, v1, v4}, Ldef/bcv;->a(Ljava/lang/CharSequence;III)Landroid/text/SpannableString;

    move-result-object v0

    .line 252
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFG:Landroid/view/MenuItem;

    invoke-interface {v1, v0}, Landroid/view/MenuItem;->setTitle(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 255
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFF:Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;->getTitleTextView()Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 257
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFQ:I

    if-ne v0, v3, :cond_1

    .line 258
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFF:Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;->getMenuImageView()Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 260
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFF:Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;->getMenuImageView()Landroid/widget/ImageView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private aqR()V
    .locals 3

    .line 613
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFx:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 614
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFP:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v0, :cond_0

    if-nez v2, :cond_0

    .line 617
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFb:I

    packed-switch v0, :pswitch_data_0

    .line 628
    sget v0, Ldef/bbg$n;->album_check_album_little:I

    goto :goto_0

    .line 623
    :pswitch_0
    sget v0, Ldef/bbg$n;->album_check_video_little:I

    goto :goto_0

    .line 619
    :pswitch_1
    sget v0, Ldef/bbg$n;->album_check_image_little:I

    .line 632
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_1

    :cond_0
    if-nez v2, :cond_1

    .line 634
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->setResult(I)V

    .line 635
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->finish()V

    goto :goto_1

    :cond_1
    const/4 v0, -0x1

    .line 637
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->setResult(I)V

    .line 638
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFS:Ldef/bcd;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFP:Ljava/util/ArrayList;

    invoke-interface {v0, v1}, Ldef/bcd;->y(Ljava/util/ArrayList;)V

    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Ljava/util/ArrayList;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFP:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;I)V
    .locals 0

    .line 68
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->mS(I)V

    return-void
.end method

.method private synthetic bQ(Landroid/view/View;)V
    .locals 3

    .line 602
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFP:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_0

    .line 603
    const-class p1, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->a(Ljava/lang/Class;Landroid/os/Bundle;)Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    .line 604
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFP:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFP:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->a(Ljava/util/List;Ljava/util/List;I)V

    const/16 v0, 0x64

    .line 605
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->b(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;I)V

    :cond_0
    return-void
.end method

.method private synthetic bw(Landroid/view/View;)V
    .locals 0

    .line 159
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->aqR()V

    return-void
.end method

.method private synthetic bx(Landroid/view/View;)V
    .locals 0

    .line 149
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->finish()V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;I)I
    .locals 0

    .line 68
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFN:I

    return p1
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Lcom/mimikko/mimikkoui/photo_process/album/ui/a;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFJ:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I
    .locals 0

    .line 68
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFN:I

    return p0
.end method

.method private e(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V
    .locals 3

    .line 504
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFN:I

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 505
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFx:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object v0

    .line 506
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_0

    .line 507
    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_0

    .line 509
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 512
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFx:Ljava/util/List;

    iget v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFN:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object v0

    .line 513
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_2

    .line 514
    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 515
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFM:Ldef/bcq;

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEi:Z

    invoke-virtual {p1, v0}, Ldef/bcq;->notifyItemInserted(I)V

    goto :goto_1

    .line 517
    :cond_2
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 518
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFM:Ldef/bcq;

    invoke-virtual {p1}, Ldef/bcq;->notifyDataSetChanged()V

    .line 521
    :goto_1
    iget p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFQ:I

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    goto :goto_2

    .line 523
    :cond_3
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->aqR()V

    :goto_2
    return-void
.end method

.method static synthetic f(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Landroid/support/v7/widget/GridLayoutManager;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFL:Landroid/support/v7/widget/GridLayoutManager;

    return-object p0
.end method

.method static synthetic g(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I
    .locals 0

    .line 68
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cDX:I

    return p0
.end method

.method static synthetic h(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I
    .locals 0

    .line 68
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFb:I

    return p0
.end method

.method private hA(Ljava/lang/String;)V
    .locals 7
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 463
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFR:Ldef/bcg;

    if-nez v0, :cond_0

    .line 464
    new-instance v0, Ldef/bcg;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/bcg;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFR:Ldef/bcg;

    .line 466
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFR:Ldef/bcg;

    invoke-virtual {v0, p1}, Ldef/bcg;->ht(Ljava/lang/String;)V

    .line 468
    new-instance v0, Ldef/bcn;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFY:Ldef/bcn$a;

    iget-object v4, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    iget-object v6, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Ldef/bcn;-><init>(Landroid/content/Context;Ldef/bcn$a;Lcom/mimikko/mimikkoui/photo_process/album/e;Lcom/mimikko/mimikkoui/photo_process/album/e;Lcom/mimikko/mimikkoui/photo_process/album/e;)V

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Ldef/bcn;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method static synthetic i(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Lcom/mimikko/mimikkoui/photo_process/album/a;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFX:Lcom/mimikko/mimikkoui/photo_process/album/a;

    return-object p0
.end method

.method static synthetic j(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)J
    .locals 2

    .line 68
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEh:J

    return-wide v0
.end method

.method static synthetic k(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)J
    .locals 2

    .line 68
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEg:J

    return-wide v0
.end method

.method static synthetic l(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I
    .locals 0

    .line 68
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEf:I

    return p0
.end method

.method public static synthetic lambda$-pO_piz1hThQcHSWLw7MZWfswbg(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->bw(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$2lCbL4Zc0jDd18jExDVm3BniEEk(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->bx(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$GEU4hxvQgnOU1GlBzoY0YxS2Lgc(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;Landroid/os/Bundle;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->a(Landroid/os/Bundle;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$QITqaCxgXyeAMEd88doyQTfE6AM(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->z(ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$TtKRnQIXRldp_Dwe-SYhv5o22yE(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->bQ(Landroid/view/View;)V

    return-void
.end method

.method static synthetic m(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Landroid/support/v7/widget/PopupMenu;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFO:Landroid/support/v7/widget/PopupMenu;

    return-object p0
.end method

.method private mR(I)V
    .locals 2

    .line 286
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFx:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    .line 287
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFI:Landroid/widget/Button;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 288
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFM:Ldef/bcq;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/bcq;->ah(Ljava/util/List;)V

    return-void
.end method

.method private mS(I)V
    .locals 3

    .line 594
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFH:Landroid/widget/Button;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic n(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Landroid/support/v7/widget/PopupMenu$OnMenuItemClickListener;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFW:Landroid/support/v7/widget/PopupMenu$OnMenuItemClickListener;

    return-object p0
.end method

.method static synthetic o(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Z
    .locals 0

    .line 68
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEl:Z

    return p0
.end method

.method static synthetic p(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I
    .locals 0

    .line 68
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFQ:I

    return p0
.end method

.method static synthetic q(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)V
    .locals 0

    .line 68
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->aqR()V

    return-void
.end method

.method private synthetic z(ILjava/lang/String;)V
    .locals 0

    .line 459
    invoke-direct {p0, p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->hA(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(IILandroid/os/Bundle;)V
    .locals 1
    .param p3    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, -0x1

    packed-switch p1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    if-ne p2, v0, :cond_1

    .line 305
    invoke-static {p3}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->p(Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object p1

    .line 306
    invoke-static {p1}, Landroid/webkit/MimeTypeMap;->getFileExtensionFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 307
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object p3

    invoke-virtual {p3, p2}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 308
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_2

    .line 309
    iget-object p3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFX:Lcom/mimikko/mimikkoui/photo_process/album/a;

    const-string v0, "image"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x66

    goto :goto_0

    :cond_0
    const/16 p2, 0x67

    :goto_0
    invoke-interface {p3, p2, p1}, Lcom/mimikko/mimikkoui/photo_process/album/a;->onAction(ILjava/lang/Object;)V

    goto :goto_1

    .line 312
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFS:Ldef/bcd;

    invoke-interface {p1}, Ldef/bcd;->aqD()V

    goto :goto_1

    .line 295
    :pswitch_1
    iget p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFN:I

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->mR(I)V

    .line 296
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFP:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->mS(I)V

    if-ne p2, v0, :cond_2

    .line 299
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->aqR()V

    :cond_2
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x64
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public g(Lcom/mimikko/mimikkoui/photo_process/album/e;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 117
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    return-void
.end method

.method public h(Lcom/mimikko/mimikkoui/photo_process/album/e;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 121
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    return-void
.end method

.method public i(Lcom/mimikko/mimikkoui/photo_process/album/e;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 125
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 12
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 182
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->onActivityCreated(Landroid/os/Bundle;)V

    .line 183
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "KEY_INPUT_WIDGET"

    .line 184
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    const-string v0, "KEY_INPUT_FUNCTION"

    .line 186
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFb:I

    const-string v0, "KEY_INPUT_CHOICE_MODE"

    .line 188
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFQ:I

    const-string v0, "KEY_INPUT_COLUMN_COUNT"

    .line 189
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->qZ:I

    const-string v0, "KEY_INPUT_ALLOW_CAMERA"

    .line 190
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEi:Z

    const-string v0, "KEY_INPUT_LIMIT_COUNT"

    .line 191
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cDX:I

    const-string v0, "KEY_INPUT_CAMERA_QUALITY"

    const/4 v1, 0x1

    .line 192
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEf:I

    const-string v0, "KEY_INPUT_CAMERA_DURATION"

    const-wide v2, 0x7fffffffffffffffL

    .line 193
    invoke-virtual {p1, v0, v2, v3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEg:J

    const-string v0, "KEY_INPUT_CAMERA_BYTES"

    .line 194
    invoke-virtual {p1, v0, v2, v3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEh:J

    .line 196
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->aqM()V

    .line 198
    new-instance v0, Landroid/support/v7/widget/GridLayoutManager;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->qZ:I

    invoke-direct {v0, v2, v3}, Landroid/support/v7/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFL:Landroid/support/v7/widget/GridLayoutManager;

    .line 199
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFK:Landroid/support/v7/widget/RecyclerView;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFL:Landroid/support/v7/widget/GridLayoutManager;

    invoke-virtual {v0, v2}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    const/4 v0, -0x1

    .line 201
    invoke-static {v0}, Ldef/bcv;->mT(I)Ldef/bda;

    move-result-object v0

    .line 202
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFK:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v2, v0}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 204
    sget v2, Ldef/bcw;->cGQ:I

    invoke-virtual {v0}, Ldef/bda;->getWidth()I

    move-result v0

    iget v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->qZ:I

    add-int/2addr v3, v1

    mul-int v0, v0, v3

    sub-int/2addr v2, v0

    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->qZ:I

    div-int v5, v2, v0

    .line 205
    new-instance v0, Ldef/bcq;

    .line 206
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-boolean v6, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEi:Z

    iget v7, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFQ:I

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    .line 210
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->aqr()Landroid/content/res/ColorStateList;

    move-result-object v8

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Ldef/bcq;-><init>(Landroid/content/Context;IZILandroid/content/res/ColorStateList;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFM:Ldef/bcq;

    .line 211
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFM:Ldef/bcq;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFV:Ldef/bcf;

    invoke-virtual {v0, v2}, Ldef/bcq;->a(Ldef/bcf;)V

    .line 212
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFM:Ldef/bcq;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFZ:Ldef/bce;

    invoke-virtual {v0, v2}, Ldef/bcq;->a(Ldef/bce;)V

    .line 213
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFM:Ldef/bcq;

    new-instance v2, Lcom/mimikko/mimikkoui/photo_process/album/ui/-$$Lambda$b$GEU4hxvQgnOU1GlBzoY0YxS2Lgc;

    invoke-direct {v2, p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/-$$Lambda$b$GEU4hxvQgnOU1GlBzoY0YxS2Lgc;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;Landroid/os/Bundle;)V

    invoke-virtual {v0, v2}, Ldef/bcq;->b(Ldef/bcf;)V

    .line 219
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFK:Landroid/support/v7/widget/RecyclerView;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFM:Ldef/bcq;

    invoke-virtual {v0, v2}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    const-string v0, "KEY_INPUT_FILTER_VISIBILITY"

    .line 221
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEl:Z

    const-string v0, "KEY_INPUT_FILTER_LIST"

    .line 222
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v7

    .line 223
    new-instance v0, Ldef/bcj;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getContext()Landroid/content/Context;

    move-result-object v3

    iget v4, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFb:I

    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFT:Ldef/bcj$a;

    iget-object v6, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFP:Ljava/util/ArrayList;

    iget-object v8, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    iget-object v9, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    iget-object v10, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    iget-boolean v11, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cEl:Z

    move-object v2, v0

    invoke-direct/range {v2 .. v11}, Ldef/bcj;-><init>(Landroid/content/Context;ILdef/bcj$a;Ljava/util/List;Ljava/util/List;Lcom/mimikko/mimikkoui/photo_process/album/e;Lcom/mimikko/mimikkoui/photo_process/album/e;Lcom/mimikko/mimikkoui/photo_process/album/e;Z)V

    const-string v2, "KEY_INPUT_CHECKED_LIST"

    .line 225
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 227
    new-array v1, v1, [Ljava/util/ArrayList;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Ldef/bcj;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 321
    invoke-super {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->onActivityResult(IILandroid/content/Intent;)V

    const/16 p2, 0x66

    if-eq p1, p2, :cond_0

    const/16 p2, 0x67

    if-ne p1, p2, :cond_2

    .line 323
    :cond_0
    invoke-static {p3}, Lcom/mimikko/mimikkoui/photo_process/album/b;->l(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 327
    :cond_1
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->hA(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 0

    .line 130
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->onAttach(Landroid/content/Context;)V

    .line 131
    check-cast p1, Ldef/bcd;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFS:Ldef/bcd;

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1
    .param p2    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 143
    sget p3, Ldef/bbg$k;->album_fragment_album:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onDetach()V
    .locals 1

    .line 136
    invoke-super {p0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->onDetach()V

    const/4 v0, 0x0

    .line 137
    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFS:Ldef/bcd;

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 148
    sget p2, Ldef/bbg$h;->album_actionbar:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFF:Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;

    .line 149
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFF:Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;->getBackImageView()Landroid/widget/ImageView;

    move-result-object p2

    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/-$$Lambda$b$2lCbL4Zc0jDd18jExDVm3BniEEk;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/-$$Lambda$b$2lCbL4Zc0jDd18jExDVm3BniEEk;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)V

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 151
    sget p2, Ldef/bbg$h;->btn_preview:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFH:Landroid/widget/Button;

    .line 152
    sget p2, Ldef/bbg$h;->btn_switch_dir:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFI:Landroid/widget/Button;

    .line 153
    sget p2, Ldef/bbg$h;->rv_content_list:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/RecyclerView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFK:Landroid/support/v7/widget/RecyclerView;

    .line 154
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFF:Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->a(Landroid/support/v7/widget/Toolbar;)V

    .line 156
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFI:Landroid/widget/Button;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFU:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 157
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFH:Landroid/widget/Button;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cGa:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 159
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->cFF:Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;->getMenuImageView()Landroid/widget/ImageView;

    move-result-object p1

    new-instance p2, Lcom/mimikko/mimikkoui/photo_process/album/ui/-$$Lambda$b$-pO_piz1hThQcHSWLw7MZWfswbg;

    invoke-direct {p2, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/-$$Lambda$b$-pO_piz1hThQcHSWLw7MZWfswbg;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
