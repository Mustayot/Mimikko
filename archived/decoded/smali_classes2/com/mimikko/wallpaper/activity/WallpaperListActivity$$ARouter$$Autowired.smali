.class public Lcom/mimikko/wallpaper/activity/WallpaperListActivity$$ARouter$$Autowired;
.super Ljava/lang/Object;
.source "WallpaperListActivity$$ARouter$$Autowired.java"

# interfaces
.implements Ldef/fz;


# instance fields
.field private serializationService:Ldef/fq;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public inject(Ljava/lang/Object;)V
    .locals 2

    .line 16
    invoke-static {}, Ldef/ga;->ff()Ldef/ga;

    move-result-object v0

    const-class v1, Ldef/fq;

    invoke-virtual {v0, v1}, Ldef/ga;->n(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/fq;

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperListActivity$$ARouter$$Autowired;->serializationService:Ldef/fq;

    .line 17
    check-cast p1, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;

    .line 18
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "cid"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwp:Ljava/lang/String;

    .line 19
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "cname"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwq:Ljava/lang/String;

    .line 20
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "ctype"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->dwr:Ljava/lang/String;

    .line 21
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "cover"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;->cover:Ljava/lang/String;

    return-void
.end method
