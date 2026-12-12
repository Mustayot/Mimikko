.class Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$2;
.super Ljava/lang/Object;
.source "WallpaperPickerActivity.java"

# interfaces
.implements Lio/reactivex/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->b(Lcom/mimikko/wallpaper/beans/Wallpaper;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/Observer<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dwX:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

.field final synthetic dwY:Lcom/mimikko/wallpaper/beans/Wallpaper;


# direct methods
.method constructor <init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Lcom/mimikko/wallpaper/beans/Wallpaper;)V
    .locals 0

    .line 188
    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$2;->dwX:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

    iput-object p2, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$2;->dwY:Lcom/mimikko/wallpaper/beans/Wallpaper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public lK(Ljava/lang/String;)V
    .locals 2

    .line 196
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$2;->dwX:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Ljava/lang/String;Z)V

    return-void
.end method

.method public onComplete()V
    .locals 3

    .line 206
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$2;->dwX:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->c(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 207
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$2;->dwX:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Z)Z

    .line 208
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/share/main"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "imagePath"

    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$2;->dwY:Lcom/mimikko/wallpaper/beans/Wallpaper;

    invoke-virtual {v2}, Lcom/mimikko/wallpaper/beans/Wallpaper;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldef/bmo;->lP(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$2;->dwX:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

    invoke-virtual {v0, v1}, Ldef/att;->cn(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 0

    return-void
.end method

.method public synthetic onNext(Ljava/lang/Object;)V
    .locals 0

    .line 188
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$2;->lK(Ljava/lang/String;)V

    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .locals 1

    .line 191
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$2;->dwX:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method
