.class public Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;
.super Lcom/android/launcher3/BaseContainerView;
.source "MimikkoAllAppsContainerView.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;
.implements Lcom/android/launcher3/l;
.implements Lcom/android/launcher3/w;
.implements Ldef/ayd;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$a;,
        Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$b;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MimikkoAllAppsContainer"

.field private static final cln:I = 0x4

.field public static final clo:I = 0x1

.field public static final clp:I = 0x2

.field public static final clq:I = 0x4

.field public static final clr:I = 0x8

.field public static final clt:I = 0x10

.field private static clu:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Landroid/widget/ImageView;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private NY:Landroid/support/v7/widget/LinearLayoutManager;

.field private Od:I

.field private Oe:I

.field private ckw:I

.field private clA:Landroid/widget/LinearLayout;

.field private clB:I

.field private clC:Landroid/graphics/Canvas;

.field private clD:Landroid/graphics/Bitmap;

.field private clE:Landroid/graphics/Bitmap;

.field private clF:Landroid/graphics/Bitmap;

.field private clg:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;

.field private clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

.field private clv:Ldef/ayf;

.field private clw:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

.field private clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

.field private cly:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;

.field private clz:Landroid/widget/ImageView;

.field private pD:Lcom/android/launcher3/Launcher;

.field private paint:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 87
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$1;

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const-string v2, "alpha"

    invoke-direct {v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$1;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clu:Landroid/util/Property;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 127
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 131
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 135
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/BaseContainerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x4

    .line 113
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->Od:I

    .line 114
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->Oe:I

    .line 136
    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->a(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clF:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clg:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;

    return-object p0
.end method

.method private ajf()V
    .locals 2

    .line 542
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clz:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 543
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->ajg()V

    .line 544
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clz:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 545
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clz:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 547
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clz:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private ajg()V
    .locals 2

    .line 551
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clD:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 552
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clD:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 553
    iput-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clD:Landroid/graphics/Bitmap;

    .line 555
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clE:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 556
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clE:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 557
    iput-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clE:Landroid/graphics/Bitmap;

    :cond_1
    return-void
.end method

.method private ajh()V
    .locals 2

    .line 638
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clw:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    .line 640
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajr()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    move-result-object v1

    .line 641
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->getAppListIconTextColor()I

    move-result v1

    .line 638
    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->setTitleColor(I)V

    .line 647
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajr()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->aju()I

    move-result v0

    if-nez v0, :cond_0

    .line 648
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clz:Landroid/widget/ImageView;

    .line 650
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajr()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    move-result-object v1

    .line 651
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->getAppListBackgroundColor()I

    move-result v1

    .line 648
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    :cond_0
    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->cly:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;)Landroid/graphics/Bitmap;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clF:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;)Landroid/widget/ImageView;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clz:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->ajf()V

    return-void
.end method

.method private getCurrentLauncherBackground()Landroid/graphics/Bitmap;
    .locals 10

    .line 450
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajr()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->aju()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 454
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clB:I

    int-to-float v0, v0

    invoke-static {}, Ldef/bjp;->avq()F

    move-result v1

    mul-float v0, v0, v1

    float-to-int v6, v0

    .line 455
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->ckw:I

    int-to-float v0, v0

    invoke-static {}, Ldef/bjp;->avq()F

    move-result v1

    mul-float v0, v0, v1

    float-to-int v7, v0

    .line 456
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->ajg()V

    .line 457
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v7, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clD:Landroid/graphics/Bitmap;

    .line 462
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v7, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clE:Landroid/graphics/Bitmap;

    .line 467
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    .line 468
    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getCurrentX()F

    move-result v8

    .line 470
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clC:Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->paint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clE:Landroid/graphics/Bitmap;

    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clD:Landroid/graphics/Bitmap;

    iget-object v5, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    .line 479
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajr()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->aju()I

    move-result v9

    .line 470
    invoke-static/range {v1 .. v9}, Ldef/bjp;->a(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/app/Activity;IIFI)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method protected a(IIII)V
    .locals 0

    return-void
.end method

.method protected a(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 142
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    .line 143
    new-instance p2, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    invoke-direct {p2, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    .line 144
    new-instance p2, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-direct {p2, p1}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->NY:Landroid/support/v7/widget/LinearLayoutManager;

    .line 145
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-direct {p1, p2, p3, v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;-><init>(Lcom/android/launcher3/Launcher;Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clw:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    .line 146
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clw:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->b(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;)V

    .line 148
    new-instance p1, Landroid/graphics/Canvas;

    invoke-direct {p1}, Landroid/graphics/Canvas;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clC:Landroid/graphics/Canvas;

    .line 150
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->paint:Landroid/graphics/Paint;

    .line 151
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->paint:Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 152
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->paint:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/PorterDuffXfermode;

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC_OVER:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p2, p3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 154
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clB:I

    .line 155
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->ckw:I

    return-void
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/aa;Ldef/hl$f;Ldef/hl$f;)V
    .locals 0

    return-void
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/m$a;ZZ)V
    .locals 2

    if-nez p3, :cond_0

    if-eqz p4, :cond_0

    .line 300
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p3}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object p3

    if-eq p1, p3, :cond_1

    instance-of p3, p1, Lcom/android/launcher3/DeleteDropTarget;

    if-nez p3, :cond_1

    instance-of p1, p1, Lcom/android/launcher3/folder/Folder;

    if-nez p1, :cond_1

    .line 304
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    const/4 p3, 0x1

    const/16 v0, 0x1f4

    const/4 v1, 0x0

    invoke-virtual {p1, p3, v0, v1}, Lcom/android/launcher3/Launcher;->a(ZILjava/lang/Runnable;)V

    .line 307
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Lcom/android/launcher3/Launcher;->ae(Z)V

    if-nez p4, :cond_2

    .line 310
    iput-boolean p3, p2, Lcom/android/launcher3/m$a;->wq:Z

    :cond_2
    return-void
.end method

.method protected a(ZIIII)V
    .locals 1

    .line 227
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getTouchDelegateTargetView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 229
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->ro:Lcom/android/launcher3/util/af;

    .line 230
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p3

    sget-object p4, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->rl:Landroid/graphics/Rect;

    iget p4, p4, Landroid/graphics/Rect;->left:I

    sub-int/2addr p3, p4

    .line 231
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p4

    sget-object p5, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->rl:Landroid/graphics/Rect;

    iget p5, p5, Landroid/graphics/Rect;->top:I

    sub-int/2addr p4, p5

    .line 232
    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result p5

    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->rl:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    add-int/2addr p5, v0

    .line 233
    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->rl:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p1, v0

    .line 229
    invoke-virtual {p2, p3, p4, p5, p1}, Lcom/android/launcher3/util/af;->setBounds(IIII)V

    :cond_0
    return-void
.end method

.method public aji()V
    .locals 1

    .line 656
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clw:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->notifyDataSetChanged()V

    return-void
.end method

.method public b(Lcom/android/launcher3/az;)V
    .locals 4

    .line 421
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 423
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-virtual {v2, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 424
    instance-of v3, v2, Lcom/android/launcher3/BubbleTextView;

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, p1, :cond_0

    .line 425
    check-cast v2, Lcom/android/launcher3/BubbleTextView;

    .line 426
    iget v3, p1, Lcom/android/launcher3/az;->level:I

    invoke-virtual {v2, v3}, Lcom/android/launcher3/BubbleTextView;->N(I)Lcom/android/launcher3/graphics/PreloadIconDrawable;

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public c(Ljava/util/Set;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/android/launcher3/util/u;",
            ">;)V"
        }
    .end annotation

    .line 432
    new-instance v0, Lcom/android/launcher3/util/u;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/android/launcher3/util/u;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 433
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    .line 435
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-virtual {v4, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    .line 436
    invoke-virtual {v4, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 437
    instance-of v5, v4, Lcom/android/launcher3/BubbleTextView;

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    instance-of v5, v5, Lcom/android/launcher3/aa;

    if-nez v5, :cond_0

    goto :goto_1

    .line 440
    :cond_0
    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/aa;

    .line 441
    invoke-virtual {v0, v5}, Lcom/android/launcher3/util/u;->v(Lcom/android/launcher3/aa;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 442
    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 443
    check-cast v4, Lcom/android/launcher3/BubbleTextView;

    const/4 v6, 0x1

    invoke-virtual {v4, v5, v6}, Lcom/android/launcher3/BubbleTextView;->a(Lcom/android/launcher3/aa;Z)V

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public dJ(Z)Landroid/animation/Animator;
    .locals 6

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_0
    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 508
    :goto_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clz:Landroid/widget/ImageView;

    sget-object v3, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clu:Landroid/util/Property;

    const/4 v4, 0x2

    new-array v4, v4, [F

    const/4 v5, 0x0

    aput v2, v4, v5

    const/4 v2, 0x1

    aput v0, v4, v2

    invoke-static {v1, v3, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    if-eqz p1, :cond_2

    .line 510
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$4;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$4;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;)V

    invoke-virtual {v0, p1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    goto :goto_2

    .line 531
    :cond_2
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$5;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$5;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;)V

    invoke-virtual {v0, p1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    :goto_2
    return-object v0
.end method

.method public getAppListContainer()Landroid/view/View;
    .locals 1

    .line 497
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clA:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public getBlurBackgroundView()Landroid/view/View;
    .locals 1

    .line 501
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clz:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getCurrentLauncherBackgroundWithoutSelf()V
    .locals 1

    .line 489
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getCurrentLauncherBackground()Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clF:Landroid/graphics/Bitmap;

    return-void
.end method

.method public getIntrinsicIconScaleFactor()F
    .locals 2

    .line 326
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    .line 327
    iget v1, v0, Lcom/android/launcher3/k;->wa:I

    int-to-float v1, v1

    iget v0, v0, Lcom/android/launcher3/k;->vy:I

    int-to-float v0, v0

    div-float/2addr v1, v0

    return v1
.end method

.method public getNewFolderTitle()Ljava/lang/String;
    .locals 1

    .line 582
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->cly:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->getNewFolderTitle()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getProfile()Lcom/android/launcher3/k;
    .locals 1

    .line 661
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    return-object v0
.end method

.method public getRecyclerViewHeight()I
    .locals 1

    .line 622
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getMeasuredHeight()I

    move-result v0

    return v0
.end method

.method public getSearchBar()Ldef/aye;
    .locals 1

    .line 563
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->cly:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;

    return-object v0
.end method

.method public getSelectedInfos()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;"
        }
    .end annotation

    .line 577
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clw:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->ajn()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getTouchDelegateTargetView()Landroid/view/View;
    .locals 1

    .line 332
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    return-object v0
.end method

.method public ip()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public iq()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public k(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;)V"
        }
    .end annotation

    .line 416
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->k(Ljava/util/List;)V

    .line 417
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->cly:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->ot()V

    return-void
.end method

.method public l(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;)V"
        }
    .end annotation

    .line 401
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->l(Ljava/util/List;)V

    .line 402
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->cly:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->ot()V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    const-string v0, "MimikkoAllAppsContainer"

    .line 210
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAttachedToWindow...hashCode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    invoke-super {p0}, Lcom/android/launcher3/BaseContainerView;->onAttachedToWindow()V

    .line 212
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clv:Ldef/ayf;

    invoke-virtual {v0}, Ldef/ayf;->ajF()V

    .line 213
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajr()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->a(Ldef/ayd;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 3

    const-string v0, "MimikkoAllAppsContainer"

    .line 218
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDetachedFromWindow..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    invoke-super {p0}, Lcom/android/launcher3/BaseContainerView;->onDetachedFromWindow()V

    .line 220
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clv:Ldef/ayf;

    invoke-virtual {v0}, Ldef/ayf;->onDetachedFromWindow()V

    .line 221
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajr()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajs()V

    return-void
.end method

.method protected onFinishInflate()V
    .locals 3

    .line 162
    invoke-super {p0}, Lcom/android/launcher3/BaseContainerView;->onFinishInflate()V

    .line 164
    sget v0, Lcom/android/launcher3/ba$j;->mimikko_all_apps_recyclerview:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    .line 165
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->setApps(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;)V

    .line 166
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->NY:Landroid/support/v7/widget/LinearLayoutManager;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 167
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clw:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 168
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->setHasFixedSize(Z)V

    .line 170
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->setItemAnimator(Landroid/support/v7/widget/RecyclerView$ItemAnimator;)V

    .line 171
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clw:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;)V

    .line 173
    sget v0, Lcom/android/launcher3/ba$j;->slide_bar:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clg:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;

    .line 174
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clg:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->setSlideBar(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;)V

    .line 176
    sget v0, Lcom/android/launcher3/ba$j;->mimikko_search_bar:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->cly:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;

    .line 177
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->cly:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)V

    .line 179
    sget v0, Lcom/android/launcher3/ba$j;->mimikko_all_apps_blur_bg:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clz:Landroid/widget/ImageView;

    .line 180
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clz:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 182
    sget v0, Lcom/android/launcher3/ba$j;->app_list_container_bg:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clA:Landroid/widget/LinearLayout;

    .line 183
    new-instance v0, Ldef/ayf;

    .line 184
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-direct {v0, p0, v1}, Ldef/ayf;-><init>(Ldef/ayd;Lcom/mimikko/mimikkoui/launcher3/customization/a;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clv:Ldef/ayf;

    .line 186
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->ajh()V

    .line 188
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$2;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$2;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->setOnScrollEventListener(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$a;)V

    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 262
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->cly:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->ajw()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 267
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jM()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    .line 268
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->mV()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 272
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->je()Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    .line 275
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/b;->isDragging()Z

    move-result v0

    if-eqz v0, :cond_3

    return v1

    .line 280
    :cond_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object v0

    .line 281
    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$3;

    invoke-direct {v2, p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$3;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;Landroid/view/View;Lcom/android/launcher3/dragndrop/b;)V

    invoke-virtual {v0, v2}, Lcom/android/launcher3/dragndrop/b;->a(Lcom/android/launcher3/dragndrop/b$a;)V

    .line 293
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    new-instance v2, Lcom/android/launcher3/dragndrop/d;

    invoke-direct {v2}, Lcom/android/launcher3/dragndrop/d;-><init>()V

    invoke-virtual {v0, p1, p0, v2}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;Lcom/android/launcher3/l;Lcom/android/launcher3/dragndrop/d;)V

    return v1

    :cond_4
    :goto_0
    return v1
.end method

.method protected onMeasure(II)V
    .locals 3

    .line 240
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    .line 241
    invoke-virtual {v0}, Lcom/android/launcher3/k;->ia()V

    .line 251
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->Od:I

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->Oe:I

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->A(II)V

    .line 252
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clw:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->Od:I

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->aK(I)V

    .line 253
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v1

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->Od:I

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->setNumAppsPerRow(Lcom/android/launcher3/k;I)V

    .line 255
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/BaseContainerView;->onMeasure(II)V

    return-void
.end method

.method public reset()V
    .locals 1

    .line 484
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->nR()V

    .line 485
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->cly:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->reset()V

    return-void
.end method

.method public setAppListBackgroundColor(I)V
    .locals 1

    .line 606
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clz:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    const/4 p1, 0x0

    .line 607
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clF:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setAppListBlurRadius(I)V
    .locals 0

    return-void
.end method

.method public setAppListIconTextColor(I)V
    .locals 1

    .line 627
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clw:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->setTitleColor(I)V

    .line 628
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clw:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->notifyDataSetChanged()V

    return-void
.end method

.method public setAppListMode(I)V
    .locals 1

    .line 387
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clw:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->lh(I)V

    return-void
.end method

.method public setAppListSelectedCallback(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$a;)V
    .locals 1

    .line 572
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clv:Ldef/ayf;

    invoke-virtual {v0, p1}, Ldef/ayf;->setAppListSelectedCallback(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$a;)V

    return-void
.end method

.method public setAppListTextSize(I)V
    .locals 1

    .line 633
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clw:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->li(I)V

    .line 634
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clw:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->notifyDataSetChanged()V

    return-void
.end method

.method public setApps(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;)V"
        }
    .end annotation

    .line 394
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->setApps(Ljava/util/List;)V

    return-void
.end method

.method public setBlurBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 493
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clF:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setColumnsPerRow(I)V
    .locals 0

    .line 588
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->Od:I

    .line 589
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->Oe:I

    .line 590
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->requestLayout()V

    return-void
.end method

.method public setIconsCountPerPage(I)V
    .locals 0

    .line 595
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->requestLayout()V

    .line 596
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clw:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->notifyDataSetChanged()V

    return-void
.end method

.method public setIconsCountPerPage(II)V
    .locals 0

    return-void
.end method

.method public setInsets(Landroid/graphics/Rect;)V
    .locals 6

    .line 337
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    .line 338
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    .line 339
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getPaddingLeft()I

    move-result v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getPaddingTop()I

    move-result v3

    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    .line 340
    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getPaddingRight()I

    move-result v4

    iget v5, p1, Landroid/graphics/Rect;->bottom:I

    .line 338
    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->setPadding(IIII)V

    .line 342
    invoke-virtual {v0}, Lcom/android/launcher3/k;->ih()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 343
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 344
    iget v1, p1, Landroid/graphics/Rect;->left:I

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 345
    iget v1, p1, Landroid/graphics/Rect;->top:I

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 346
    iget p1, p1, Landroid/graphics/Rect;->right:I

    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 347
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 353
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->cly:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->cly:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;

    .line 354
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->getPaddingLeft()I

    move-result v1

    iget p1, p1, Landroid/graphics/Rect;->top:I

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->cly:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;

    .line 356
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->getPaddingRight()I

    move-result v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->cly:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;

    .line 357
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->getPaddingBottom()I

    move-result v3

    .line 353
    invoke-virtual {v0, v1, p1, v2, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->setPadding(IIII)V

    :goto_0
    return-void
.end method

.method public setPredictedApps(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/util/c<",
            "Lcom/android/launcher3/e;",
            ">;>;)V"
        }
    .end annotation

    .line 409
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->setPredictedApps(Ljava/util/List;)V

    return-void
.end method
