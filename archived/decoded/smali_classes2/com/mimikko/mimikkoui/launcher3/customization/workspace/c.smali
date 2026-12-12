.class public Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;
.super Ljava/lang/Object;
.source "MimikkoWorkspacePresenter.java"


# static fields
.field private static final TAG:Ljava/lang/String;

.field public static final cub:I = -0x64


# instance fields
.field private clB:I

.field private context:Landroid/content/Context;

.field private cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const-class v0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->context:Landroid/content/Context;

    .line 38
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    .line 39
    invoke-static {p1}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->clB:I

    .line 41
    invoke-static {}, Ldef/ayr;->alr()Ldef/ayr;

    move-result-object p1

    invoke-virtual {p1, p2}, Ldef/ayr;->a(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;)V

    return-void
.end method

.method private synthetic a(Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/CellLayout;)I
    .locals 1

    .line 91
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->clB:I

    invoke-virtual {p1, v0}, Lcom/android/launcher3/CellLayout;->P(I)F

    move-result p1

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->clB:I

    .line 92
    invoke-virtual {p2, v0}, Lcom/android/launcher3/CellLayout;->P(I)F

    move-result p2

    sub-float/2addr p1, p2

    float-to-int p1, p1

    return p1
.end method

.method private aO(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/CellLayout;",
            ">;)V"
        }
    .end annotation

    .line 90
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/-$$Lambda$c$_riD7kr-Yer9-6vcTpulgasRVyI;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/-$$Lambda$c$_riD7kr-Yer9-6vcTpulgasRVyI;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;)V

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method public static synthetic lambda$_riD7kr-Yer9-6vcTpulgasRVyI(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/CellLayout;)I
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->a(Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/CellLayout;)I

    move-result p0

    return p0
.end method


# virtual methods
.method public a(Lcom/android/launcher3/util/n;Ljava/util/ArrayList;Landroid/view/ViewGroup;ZJI)Lcom/android/launcher3/CellLayout;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/util/n<",
            "Lcom/android/launcher3/CellLayout;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;",
            "Landroid/view/ViewGroup;",
            "ZJI)",
            "Lcom/android/launcher3/CellLayout;"
        }
    .end annotation

    .line 45
    invoke-virtual {p1, p5, p6}, Lcom/android/launcher3/util/n;->containsKey(J)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    invoke-interface {v0, p5, p6}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->u(J)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 46
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Screen id "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p5, p6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, " already exists!"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 50
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->context:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$m;->fullscreen_widget:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/android/launcher3/CellLayout;

    .line 52
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->getOnLongClickListener()Landroid/view/View$OnLongClickListener;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/android/launcher3/CellLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 53
    invoke-virtual {p3, v2}, Lcom/android/launcher3/CellLayout;->setSoundEffectsEnabled(Z)V

    .line 55
    invoke-virtual {p1, p5, p6, p3}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    .line 56
    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p2, p7, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 57
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    invoke-interface {p1, p7, p3, p4}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->b(ILandroid/view/View;Z)V

    .line 60
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->getLauncher()Lcom/android/launcher3/Launcher;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    invoke-interface {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->getScreenOrder()Ljava/util/ArrayList;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/launcher3/LauncherModel;->a(Landroid/content/Context;Ljava/util/ArrayList;)V

    return-object p3
.end method

.method public e(ILjava/util/List;)Ljava/util/List;
    .locals 5
    .param p2    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/android/launcher3/CellLayout;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/android/launcher3/CellLayout;",
            ">;"
        }
    .end annotation

    .line 71
    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->getWorkspaceScreens()Lcom/android/launcher3/util/n;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/util/n;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout;

    .line 73
    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->clB:I

    invoke-virtual {v1, v2}, Lcom/android/launcher3/CellLayout;->P(I)F

    move-result v2

    int-to-float v3, p1

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_1

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->clB:I

    .line 74
    invoke-virtual {v1, v2}, Lcom/android/launcher3/CellLayout;->P(I)F

    move-result v2

    iget v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->clB:I

    add-int/2addr v4, p1

    int-to-float v4, v4

    cmpg-float v2, v2, v4

    if-lez v2, :cond_2

    :cond_1
    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->clB:I

    .line 75
    invoke-virtual {v1, v2}, Lcom/android/launcher3/CellLayout;->P(I)F

    move-result v2

    iget v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->clB:I

    int-to-float v4, v4

    add-float/2addr v2, v4

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_0

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->clB:I

    .line 76
    invoke-virtual {v1, v2}, Lcom/android/launcher3/CellLayout;->P(I)F

    move-result v2

    iget v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->clB:I

    int-to-float v3, v3

    add-float/2addr v2, v3

    iget v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->clB:I

    add-int/2addr v3, p1

    int-to-float v3, v3

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_0

    .line 77
    :cond_2
    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 80
    :cond_3
    invoke-direct {p0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->aO(Ljava/util/List;)V

    return-object p2
.end method
