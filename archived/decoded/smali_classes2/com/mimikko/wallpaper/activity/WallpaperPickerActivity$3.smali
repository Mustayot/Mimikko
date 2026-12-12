.class Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$3;
.super Ljava/lang/Object;
.source "WallpaperPickerActivity.java"

# interfaces
.implements Lio/reactivex/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->a(Lcom/mimikko/wallpaper/beans/Wallpaper;)V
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


# direct methods
.method constructor <init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V
    .locals 0

    .line 245
    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$3;->dwX:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public lK(Ljava/lang/String;)V
    .locals 2

    .line 253
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$3;->dwX:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Ljava/lang/String;Z)V

    return-void
.end method

.method public onComplete()V
    .locals 0

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 1

    .line 258
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$3;->dwX:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->b(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)Landroid/widget/TextView;

    move-result-object p1

    sget v0, Ldef/bmh$p;->setting_failed:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method public synthetic onNext(Ljava/lang/Object;)V
    .locals 0

    .line 245
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$3;->lK(Ljava/lang/String;)V

    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .locals 1

    .line 248
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$3;->dwX:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

    invoke-static {v0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method
