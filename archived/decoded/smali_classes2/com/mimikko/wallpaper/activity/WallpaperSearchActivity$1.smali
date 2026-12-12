.class Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity$1;
.super Lcom/mimikko/common/network/c;
.source "WallpaperSearchActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->aDl()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/f<",
        "Lcom/mimikko/common/bean/b;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dxh:Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;Landroid/content/Context;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity$1;->dxh:Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/common/bean/b;)V
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity$1;->dxh:Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/common/bean/b;->Xz()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static synthetic lambda$fZFxq5Ye8lyBks3_w7ylB9n9TyQ(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity$1;Lcom/mimikko/common/bean/b;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity$1;->a(Lcom/mimikko/common/bean/b;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/f;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/common/bean/b;",
            ">;)V"
        }
    .end annotation

    .line 115
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity$1;->dxh:Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;Ljava/util/List;)Ljava/util/List;

    .line 116
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 117
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p1

    new-instance v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSearchActivity$1$fZFxq5Ye8lyBks3_w7ylB9n9TyQ;

    invoke-direct {v0, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSearchActivity$1$fZFxq5Ye8lyBks3_w7ylB9n9TyQ;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity$1;)V

    invoke-virtual {p1, v0}, Ldef/ib;->f(Ldef/ij;)V

    .line 119
    :cond_0
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity$1;->dxh:Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 120
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    .line 121
    invoke-virtual {p1}, Ldef/bja;->avd()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 122
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity$1;->dxh:Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity$1;->dxh:Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;

    invoke-static {v1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;)Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity$1;->dxh:Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;

    invoke-static {v2}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->c(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;)Lcom/google/android/flexbox/FlexboxLayout;

    move-result-object v2

    invoke-virtual {p1}, Ldef/bja;->getSkinThemeColor()I

    move-result p1

    invoke-static {v0, v1, v2, p1}, Ldef/bmj;->a(Landroid/content/Context;Ljava/util/List;Lcom/google/android/flexbox/FlexboxLayout;I)V

    goto :goto_0

    .line 124
    :cond_1
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity$1;->dxh:Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;

    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity$1;->dxh:Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity$1;->dxh:Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;

    invoke-static {v1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->c(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;)Lcom/google/android/flexbox/FlexboxLayout;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity$1;->dxh:Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;

    sget v3, Ldef/bmh$f;->colorPrimary:I

    invoke-static {v2, v3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p1, v0, v1, v2}, Ldef/bmj;->a(Landroid/content/Context;Ljava/util/List;Lcom/google/android/flexbox/FlexboxLayout;I)V

    :goto_0
    return-void
.end method

.method public cE(Z)V
    .locals 0

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 110
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity$1;->dxh:Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity$1;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 107
    check-cast p1, Lcom/mimikko/common/bean/f;

    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity$1;->a(Lcom/mimikko/common/bean/f;)V

    return-void
.end method
