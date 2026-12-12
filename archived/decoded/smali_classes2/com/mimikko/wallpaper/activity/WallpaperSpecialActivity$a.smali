.class Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity$a;
.super Landroid/support/v7/widget/RecyclerView$ItemDecoration;
.source "WallpaperSpecialActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field private cqo:I

.field final synthetic dxH:Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;


# direct methods
.method public constructor <init>(Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;I)V
    .locals 0

    .line 154
    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity$a;->dxH:Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;

    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;-><init>()V

    .line 155
    iput p2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity$a;->cqo:I

    return-void
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 1

    .line 160
    iget p2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity$a;->cqo:I

    iget p3, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity$a;->cqo:I

    iget p4, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity$a;->cqo:I

    iget v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity$a;->cqo:I

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method
