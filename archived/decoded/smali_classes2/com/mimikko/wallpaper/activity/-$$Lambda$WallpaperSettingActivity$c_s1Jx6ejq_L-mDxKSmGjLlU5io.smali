.class public final synthetic Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$c_s1Jx6ejq_L-mDxKSmGjLlU5io;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;

.field private final synthetic f$1:Z

.field private final synthetic f$2:I

.field private final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;ZIZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$c_s1Jx6ejq_L-mDxKSmGjLlU5io;->f$0:Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;

    iput-boolean p2, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$c_s1Jx6ejq_L-mDxKSmGjLlU5io;->f$1:Z

    iput p3, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$c_s1Jx6ejq_L-mDxKSmGjLlU5io;->f$2:I

    iput-boolean p4, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$c_s1Jx6ejq_L-mDxKSmGjLlU5io;->f$3:Z

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$c_s1Jx6ejq_L-mDxKSmGjLlU5io;->f$0:Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;

    iget-boolean v1, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$c_s1Jx6ejq_L-mDxKSmGjLlU5io;->f$1:Z

    iget v2, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$c_s1Jx6ejq_L-mDxKSmGjLlU5io;->f$2:I

    iget-boolean v3, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$c_s1Jx6ejq_L-mDxKSmGjLlU5io;->f$3:Z

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->lambda$c_s1Jx6ejq_L-mDxKSmGjLlU5io(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;ZIZLjava/lang/String;)Lcom/mimikko/wallpaper/beans/PositionWallpaper;

    move-result-object p1

    return-object p1
.end method
