.class public Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;
.super Ljava/lang/Object;
.source "MimikkoSpecWidgetsProvider.java"


# instance fields
.field private csB:Lcom/android/launcher3/ad;

.field private csC:Lcom/android/launcher3/y;

.field private kK:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/launcher3/y;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;->kK:Landroid/content/Context;

    .line 35
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;->csC:Lcom/android/launcher3/y;

    .line 36
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;->kK:Landroid/content/Context;

    invoke-static {p1}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;->csB:Lcom/android/launcher3/ad;

    return-void
.end method

.method private synthetic a(ZZLdef/ayz;)Lcom/android/launcher3/widget/f;
    .locals 5

    .line 50
    new-instance v0, Lcom/android/launcher3/model/l;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;->kK:Landroid/content/Context;

    .line 51
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/launcher3/model/l;-><init>(Ljava/lang/String;)V

    .line 52
    invoke-virtual {p3}, Ldef/ayz;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/launcher3/model/l;->packageName:Ljava/lang/String;

    .line 53
    invoke-virtual {p3}, Ldef/ayz;->getTitle()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/launcher3/model/l;->title:Ljava/lang/CharSequence;

    .line 54
    invoke-virtual {p3}, Ldef/ayz;->alZ()Z

    move-result v1

    iput-boolean v1, v0, Lcom/android/launcher3/model/l;->zj:Z

    .line 56
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;->kK:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 57
    invoke-virtual {p3}, Ldef/ayz;->ama()Ljava/lang/String;

    move-result-object v2

    const-string v3, "drawable"

    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;->kK:Landroid/content/Context;

    .line 59
    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 56
    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 61
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;->kK:Landroid/content/Context;

    .line 62
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 61
    invoke-static {v2, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/android/launcher3/model/l;->zi:Landroid/graphics/Bitmap;

    .line 66
    invoke-virtual {p3}, Ldef/ayz;->amc()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v1

    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$c$KlKOTh8RgMK1hE7T5AyRgF6PGFM;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$c$KlKOTh8RgMK1hE7T5AyRgF6PGFM;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;)V

    .line 67
    invoke-virtual {v1, v2}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object v1

    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$c$QPZ_iTFyIJ8DBcyVp2r-aLaGyvk;

    invoke-direct {v2, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$c$QPZ_iTFyIJ8DBcyVp2r-aLaGyvk;-><init>(Z)V

    .line 79
    invoke-virtual {v1, v2}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$c$GvSeIK-xTx4g-pkxGPJAyiY1tf0;

    invoke-direct {v1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$c$GvSeIK-xTx4g-pkxGPJAyiY1tf0;-><init>(Z)V

    .line 84
    invoke-virtual {p1, v1}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    .line 91
    invoke-virtual {p1}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 93
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    .line 96
    :cond_0
    new-instance p2, Lcom/android/launcher3/widget/f;

    invoke-direct {p2, v0, p1}, Lcom/android/launcher3/widget/f;-><init>(Lcom/android/launcher3/model/l;Ljava/util/List;)V

    .line 99
    invoke-virtual {p3}, Ldef/ayz;->amb()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/android/launcher3/widget/f;->apf:Ljava/lang/String;

    return-object p2

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private static synthetic a(Lcom/android/launcher3/widget/f;)Z
    .locals 0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static synthetic a(ZLcom/android/launcher3/model/p;)Z
    .locals 3

    .line 86
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->alW()Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;

    move-result-object v0

    iget-object p1, p1, Lcom/android/launcher3/model/p;->afg:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    iget-object p1, p1, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    .line 87
    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->d(Landroid/content/ComponentName;)I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/16 v2, 0x10

    if-ne p1, v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private static synthetic b(ZLcom/android/launcher3/model/p;)Z
    .locals 1

    .line 80
    iget-object p1, p1, Lcom/android/launcher3/model/p;->afg:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;

    .line 82
    iget p1, p1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->csA:I

    const/16 v0, 0x2017

    if-ne p1, v0, :cond_1

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private synthetic e(Landroid/content/ComponentName;)Lcom/android/launcher3/model/p;
    .locals 4

    .line 69
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->alW()Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;

    move-result-object v0

    const/4 v1, 0x0

    .line 70
    invoke-virtual {v0, p1, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->g(Landroid/content/ComponentName;Landroid/os/UserHandle;)Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;

    move-result-object v0

    .line 71
    iput-object p1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    .line 73
    new-instance p1, Lcom/android/launcher3/model/p;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;->kK:Landroid/content/Context;

    .line 75
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;->csB:Lcom/android/launcher3/ad;

    .line 76
    invoke-virtual {v2}, Lcom/android/launcher3/ad;->kA()Lcom/android/launcher3/y;

    move-result-object v2

    .line 77
    invoke-static {}, Lcom/android/launcher3/compat/r;->oY()Landroid/os/UserHandle;

    move-result-object v3

    invoke-direct {p1, v0, v1, v2, v3}, Lcom/android/launcher3/model/p;-><init>(Lcom/android/launcher3/LauncherAppWidgetProviderInfo;Landroid/content/pm/PackageManager;Lcom/android/launcher3/y;Landroid/os/UserHandle;)V

    return-object p1
.end method

.method public static synthetic lambda$8KIY26zS4TVg7PEZmnDI1VoG3-k(Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;ZZLdef/ayz;)Lcom/android/launcher3/widget/f;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;->a(ZZLdef/ayz;)Lcom/android/launcher3/widget/f;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$GvSeIK-xTx4g-pkxGPJAyiY1tf0(ZLcom/android/launcher3/model/p;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;->a(ZLcom/android/launcher3/model/p;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$Iqn4yVcOrPDjxOraPd1qoNZ_h2s(Lcom/android/launcher3/widget/f;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;->a(Lcom/android/launcher3/widget/f;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$KlKOTh8RgMK1hE7T5AyRgF6PGFM(Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;Landroid/content/ComponentName;)Lcom/android/launcher3/model/p;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;->e(Landroid/content/ComponentName;)Lcom/android/launcher3/model/p;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$QPZ_iTFyIJ8DBcyVp2r-aLaGyvk(ZLcom/android/launcher3/model/p;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;->b(ZLcom/android/launcher3/model/p;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public lO(I)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/android/launcher3/widget/f;",
            ">;"
        }
    .end annotation

    .line 43
    invoke-static {}, Ldef/azb;->amd()Ldef/azb;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;->kK:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/azb;->c(Landroid/content/res/Resources;)Ljava/util/List;

    move-result-object p1

    .line 44
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;->kK:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fz(Landroid/content/Context;)Z

    move-result v0

    .line 45
    invoke-static {}, Lcom/mimikko/common/b;->Xo()Z

    move-result v1

    .line 47
    invoke-static {p1}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p1

    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$c$8KIY26zS4TVg7PEZmnDI1VoG3-k;

    invoke-direct {v2, p0, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$c$8KIY26zS4TVg7PEZmnDI1VoG3-k;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;ZZ)V

    .line 48
    invoke-virtual {p1, v2}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$c$Iqn4yVcOrPDjxOraPd1qoNZ_h2s;->INSTANCE:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$c$Iqn4yVcOrPDjxOraPd1qoNZ_h2s;

    .line 103
    invoke-virtual {p1, v0}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    .line 104
    invoke-virtual {p1}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
