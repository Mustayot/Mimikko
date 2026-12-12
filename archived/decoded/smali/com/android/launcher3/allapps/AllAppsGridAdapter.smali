.class public Lcom/android/launcher3/allapps/AllAppsGridAdapter;
.super Landroid/support/v7/widget/RecyclerView$Adapter;
.source "AllAppsGridAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/allapps/AllAppsGridAdapter$a;,
        Lcom/android/launcher3/allapps/AllAppsGridAdapter$c;,
        Lcom/android/launcher3/allapps/AllAppsGridAdapter$AppsGridLayoutManager;,
        Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;,
        Lcom/android/launcher3/allapps/AllAppsGridAdapter$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/support/v7/widget/RecyclerView$Adapter<",
        "Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;",
        ">;"
    }
.end annotation


# static fields
.field public static final OA:I = 0x20

.field public static final OB:I = 0x40

.field public static final OC:I = 0x80

.field public static final OD:I = 0x100

.field public static final OE:I = 0x60

.field public static final OG:I = 0x6

.field public static final OH:I = 0x106

.field public static final OI:I = 0x46

.field public static final Ow:I = 0x2

.field public static final Ox:I = 0x4

.field public static final Oy:I = 0x8

.field public static final Oz:I = 0x10

.field public static final TAG:Ljava/lang/String; = "AppsGridAdapter"


# instance fields
.field private final NW:Lcom/android/launcher3/allapps/e;

.field private final OJ:Landroid/support/v7/widget/GridLayoutManager;

.field private final OK:Lcom/android/launcher3/allapps/AllAppsGridAdapter$c;

.field private final OL:Landroid/view/View$OnClickListener;

.field private final OM:Landroid/view/View$OnLongClickListener;

.field private OO:I

.field private OP:Lcom/android/launcher3/allapps/AllAppsGridAdapter$b;

.field private OQ:Landroid/view/View$OnFocusChangeListener;

.field private OT:Ljava/lang/String;

.field private OU:Landroid/content/Intent;

.field private Of:Ldef/gr;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/gr<",
            "Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;",
            ">;"
        }
    .end annotation
.end field

.field private final mLayoutInflater:Landroid/view/LayoutInflater;

.field private final pD:Lcom/android/launcher3/Launcher;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/allapps/e;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V
    .locals 1

    .line 212
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;-><init>()V

    .line 213
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 214
    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->pD:Lcom/android/launcher3/Launcher;

    .line 215
    iput-object p2, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->NW:Lcom/android/launcher3/allapps/e;

    .line 216
    sget p2, Lcom/android/launcher3/ba$q;->all_apps_loading_message:I

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OT:Ljava/lang/String;

    .line 217
    new-instance p2, Lcom/android/launcher3/allapps/AllAppsGridAdapter$c;

    invoke-direct {p2, p0}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$c;-><init>(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)V

    iput-object p2, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OK:Lcom/android/launcher3/allapps/AllAppsGridAdapter$c;

    .line 218
    new-instance p2, Lcom/android/launcher3/allapps/AllAppsGridAdapter$AppsGridLayoutManager;

    invoke-direct {p2, p0, p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$AppsGridLayoutManager;-><init>(Lcom/android/launcher3/allapps/AllAppsGridAdapter;Landroid/content/Context;)V

    iput-object p2, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OJ:Landroid/support/v7/widget/GridLayoutManager;

    .line 219
    iget-object p2, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OJ:Landroid/support/v7/widget/GridLayoutManager;

    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OK:Lcom/android/launcher3/allapps/AllAppsGridAdapter$c;

    invoke-virtual {p2, v0}, Landroid/support/v7/widget/GridLayoutManager;->setSpanSizeLookup(Landroid/support/v7/widget/GridLayoutManager$SpanSizeLookup;)V

    .line 220
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    .line 221
    iput-object p3, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OL:Landroid/view/View$OnClickListener;

    .line 222
    iput-object p4, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OM:Landroid/view/View$OnLongClickListener;

    .line 224
    new-instance p1, Ldef/gr;

    new-instance p2, Lcom/android/launcher3/allapps/AllAppsGridAdapter$a;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$a;-><init>(Lcom/android/launcher3/allapps/AllAppsGridAdapter;Lcom/android/launcher3/allapps/AllAppsGridAdapter$1;)V

    const/4 p3, 0x0

    invoke-direct {p1, p3, p2}, Ldef/gr;-><init>(ILdef/gr$a;)V

    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->Of:Ldef/gr;

    return-void
.end method

.method public static aI(I)Z
    .locals 1

    const/16 v0, 0x60

    .line 234
    invoke-static {p0, v0}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->x(II)Z

    move-result p0

    return p0
.end method

.method public static aJ(I)Z
    .locals 1

    const/4 v0, 0x6

    .line 238
    invoke-static {p0, v0}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->x(II)Z

    move-result p0

    return p0
.end method

.method static synthetic b(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)Lcom/android/launcher3/allapps/e;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->NW:Lcom/android/launcher3/allapps/e;

    return-object p0
.end method

.method static synthetic c(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)I
    .locals 0

    .line 54
    iget p0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OO:I

    return p0
.end method

.method static synthetic d(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)Landroid/content/Intent;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OU:Landroid/content/Intent;

    return-object p0
.end method

.method static synthetic e(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)Lcom/android/launcher3/Launcher;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->pD:Lcom/android/launcher3/Launcher;

    return-object p0
.end method

.method public static x(II)Z
    .locals 0

    and-int/2addr p0, p1

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public a(Landroid/view/View$OnFocusChangeListener;)V
    .locals 0

    .line 258
    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OQ:Landroid/view/View$OnFocusChangeListener;

    return-void
.end method

.method public a(Lcom/android/launcher3/allapps/AllAppsGridAdapter$b;)V
    .locals 0

    .line 275
    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OP:Lcom/android/launcher3/allapps/AllAppsGridAdapter$b;

    return-void
.end method

.method public a(Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;I)V
    .locals 4

    .line 334
    invoke-virtual {p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;->getItemViewType()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_8

    const/4 v1, 0x4

    if-eq v0, v1, :cond_8

    const/16 v1, 0x8

    if-eq v0, v1, :cond_6

    const/16 v2, 0x10

    const/4 v3, 0x0

    if-eq v0, v2, :cond_4

    const/16 v2, 0x80

    if-eq v0, v2, :cond_1

    const/16 v1, 0x100

    if-eq v0, v1, :cond_0

    goto/16 :goto_2

    .line 342
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->NW:Lcom/android/launcher3/allapps/e;

    .line 343
    invoke-virtual {v0}, Lcom/android/launcher3/allapps/e;->of()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/allapps/e$a;

    iget-object p2, p2, Lcom/android/launcher3/allapps/e$a;->Qu:Lcom/android/launcher3/e;

    check-cast p2, Lcom/android/launcher3/discovery/a;

    .line 344
    iget-object v0, p1, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;->itemView:Landroid/view/View;

    check-cast v0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;

    .line 345
    invoke-virtual {v0, p2}, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->a(Lcom/android/launcher3/discovery/a;)V

    goto :goto_2

    .line 362
    :cond_1
    iget-object p2, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {p2}, Lcom/android/launcher3/allapps/e;->or()Z

    move-result p2

    if-eqz p2, :cond_2

    const/4 p2, 0x0

    goto :goto_0

    :cond_2
    const/16 p2, 0x8

    .line 363
    :goto_0
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/e;->or()Z

    move-result v0

    if-nez v0, :cond_3

    const/4 v1, 0x0

    .line 364
    :cond_3
    iget-object v0, p1, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;->itemView:Landroid/view/View;

    sget v2, Lcom/android/launcher3/ba$j;->loadingProgressBar:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/view/View;->setVisibility(I)V

    .line 365
    iget-object p2, p1, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;->itemView:Landroid/view/View;

    sget v0, Lcom/android/launcher3/ba$j;->loadedDivider:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    .line 354
    :cond_4
    iget-object p2, p1, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;->itemView:Landroid/view/View;

    check-cast p2, Landroid/widget/TextView;

    .line 355
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OU:Landroid/content/Intent;

    if-eqz v0, :cond_5

    .line 356
    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2

    .line 358
    :cond_5
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2

    .line 348
    :cond_6
    iget-object p2, p1, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;->itemView:Landroid/view/View;

    check-cast p2, Landroid/widget/TextView;

    .line 349
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OT:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 350
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/e;->oj()Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x11

    goto :goto_1

    :cond_7
    const v0, 0x800013

    :goto_1
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_2

    .line 337
    :cond_8
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/e;->of()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/allapps/e$a;

    iget-object p2, p2, Lcom/android/launcher3/allapps/e$a;->Qu:Lcom/android/launcher3/e;

    .line 338
    iget-object v0, p1, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;->itemView:Landroid/view/View;

    check-cast v0, Lcom/android/launcher3/BubbleTextView;

    .line 339
    invoke-virtual {v0, p2}, Lcom/android/launcher3/BubbleTextView;->b(Lcom/android/launcher3/e;)V

    .line 371
    :goto_2
    iget-object p2, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OP:Lcom/android/launcher3/allapps/AllAppsGridAdapter$b;

    if-eqz p2, :cond_9

    .line 372
    iget-object p2, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OP:Lcom/android/launcher3/allapps/AllAppsGridAdapter$b;

    invoke-interface {p2, p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$b;->a(Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;)V

    :cond_9
    return-void
.end method

.method public aE(Ljava/lang/String;)V
    .locals 4

    .line 266
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 267
    sget v1, Lcom/android/launcher3/ba$q;->all_apps_no_search_results:I

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OT:Ljava/lang/String;

    .line 268
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0, p1}, Lcom/android/launcher3/util/t;->q(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OU:Landroid/content/Intent;

    return-void
.end method

.method public aK(I)V
    .locals 1

    .line 249
    iput p1, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OO:I

    .line 250
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OJ:Landroid/support/v7/widget/GridLayoutManager;

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/GridLayoutManager;->setSpanCount(I)V

    return-void
.end method

.method public b(Landroid/view/ViewGroup;I)Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;
    .locals 3

    const/4 v0, 0x2

    const/4 v1, 0x0

    if-eq p2, v0, :cond_5

    const/4 v0, 0x4

    if-eq p2, v0, :cond_5

    const/16 v0, 0x8

    if-eq p2, v0, :cond_4

    const/16 v0, 0x10

    if-eq p2, v0, :cond_3

    const/16 v0, 0x20

    if-eq p2, v0, :cond_2

    const/16 v0, 0x40

    if-eq p2, v0, :cond_2

    const/16 v0, 0x80

    if-eq p2, v0, :cond_1

    const/16 v0, 0x100

    if-ne p2, v0, :cond_0

    .line 301
    iget-object p2, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    sget v0, Lcom/android/launcher3/ba$m;->all_apps_discovery_item:I

    .line 302
    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/discovery/AppDiscoveryItemView;

    .line 303
    iget-object p2, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OL:Landroid/view/View$OnClickListener;

    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->getAccessibilityDelegate()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OM:Landroid/view/View$OnLongClickListener;

    invoke-virtual {p1, p2, v0, v1}, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->a(Landroid/view/View$OnClickListener;Landroid/view/View$AccessibilityDelegate;Landroid/view/View$OnLongClickListener;)V

    .line 305
    new-instance p2, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;

    invoke-direct {p2, p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;-><init>(Landroid/view/View;)V

    return-object p2

    .line 328
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Unexpected view type"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 320
    :cond_1
    iget-object p2, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    sget v0, Lcom/android/launcher3/ba$m;->all_apps_discovery_loading_divider:I

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 322
    new-instance p2, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;

    invoke-direct {p2, p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;-><init>(Landroid/view/View;)V

    return-object p2

    .line 325
    :cond_2
    new-instance p2, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;

    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    sget v2, Lcom/android/launcher3/ba$m;->all_apps_divider:I

    invoke-virtual {v0, v2, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-direct {p2, p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;-><init>(Landroid/view/View;)V

    return-object p2

    .line 310
    :cond_3
    iget-object p2, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    sget v0, Lcom/android/launcher3/ba$m;->all_apps_search_market:I

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 312
    new-instance p2, Lcom/android/launcher3/allapps/AllAppsGridAdapter$1;

    invoke-direct {p2, p0}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$1;-><init>(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 318
    new-instance p2, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;

    invoke-direct {p2, p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;-><init>(Landroid/view/View;)V

    return-object p2

    .line 307
    :cond_4
    new-instance p2, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;

    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    sget v2, Lcom/android/launcher3/ba$m;->all_apps_empty_search:I

    invoke-virtual {v0, v2, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-direct {p2, p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;-><init>(Landroid/view/View;)V

    return-object p2

    .line 290
    :cond_5
    iget-object p2, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    sget v0, Lcom/android/launcher3/ba$m;->all_apps_icon:I

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/BubbleTextView;

    .line 292
    iget-object p2, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OL:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/BubbleTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 293
    iget-object p2, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OM:Landroid/view/View$OnLongClickListener;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/BubbleTextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 294
    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/launcher3/BubbleTextView;->setLongPressTimeout(I)V

    .line 295
    iget-object p2, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OQ:Landroid/view/View$OnFocusChangeListener;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/BubbleTextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 298
    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    iget v0, v0, Lcom/android/launcher3/k;->vW:I

    iput v0, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 299
    new-instance p2, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;

    invoke-direct {p2, p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;-><init>(Landroid/view/View;)V

    return-object p2
.end method

.method public b(Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;)V
    .locals 2

    .line 378
    invoke-virtual {p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;->getItemViewType()I

    move-result v0

    const/16 v1, 0x46

    .line 379
    invoke-static {v0, v1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->x(II)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 380
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->Of:Ldef/gr;

    iget-object v1, p1, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;->itemView:Landroid/view/View;

    invoke-virtual {v0, v1, p1}, Ldef/gr;->a(Landroid/view/View;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public c(Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;)V
    .locals 2

    .line 386
    invoke-virtual {p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;->getItemViewType()I

    move-result v0

    const/16 v1, 0x46

    .line 387
    invoke-static {v0, v1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->x(II)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 388
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->Of:Ldef/gr;

    iget-object p1, p1, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;->itemView:Landroid/view/View;

    invoke-virtual {v0, p1}, Ldef/gr;->remove(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public d(Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public getItemCount()I
    .locals 1

    .line 400
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/e;->of()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItemViewType(I)I
    .locals 1

    .line 405
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/e;->of()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/allapps/e$a;

    .line 406
    iget p1, p1, Lcom/android/launcher3/allapps/e$a;->Qq:I

    return p1
.end method

.method public getSpringAnimationHandler()Ldef/gr;
    .locals 1

    .line 230
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->Of:Ldef/gr;

    return-object v0
.end method

.method public nP()I
    .locals 1

    .line 254
    iget v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OO:I

    return v0
.end method

.method public nQ()Landroid/support/v7/widget/GridLayoutManager;
    .locals 1

    .line 282
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->OJ:Landroid/support/v7/widget/GridLayoutManager;

    return-object v0
.end method

.method public synthetic onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 54
    check-cast p1, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->a(Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;I)V

    return-void
.end method

.method public synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 54
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->b(Landroid/view/ViewGroup;I)Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;

    move-result-object p1

    return-object p1
.end method

.method public synthetic onFailedToRecycleView(Landroid/support/v7/widget/RecyclerView$ViewHolder;)Z
    .locals 0

    .line 54
    check-cast p1, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->d(Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;)Z

    move-result p1

    return p1
.end method

.method public synthetic onViewAttachedToWindow(Landroid/support/v7/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 54
    check-cast p1, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->b(Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;)V

    return-void
.end method

.method public synthetic onViewDetachedFromWindow(Landroid/support/v7/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 54
    check-cast p1, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->c(Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;)V

    return-void
.end method
