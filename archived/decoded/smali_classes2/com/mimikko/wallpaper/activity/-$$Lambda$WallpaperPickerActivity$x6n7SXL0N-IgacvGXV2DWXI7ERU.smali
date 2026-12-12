.class public final synthetic Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$x6n7SXL0N-IgacvGXV2DWXI7ERU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$x6n7SXL0N-IgacvGXV2DWXI7ERU;->f$0:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$x6n7SXL0N-IgacvGXV2DWXI7ERU;->f$0:Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->lambda$x6n7SXL0N-IgacvGXV2DWXI7ERU(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Ljava/lang/Boolean;)Lcom/mimikko/wallpaper/beans/Wallpaper;

    move-result-object p1

    return-object p1
.end method
