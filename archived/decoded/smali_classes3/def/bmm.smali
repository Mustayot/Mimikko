.class public Ldef/bmm;
.super Ljava/lang/Object;
.source "WallPaperTaskUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "WallPaperTaskUtils"

.field private static final bXR:Lcom/mimikko/mimikkoui/task/TaskType;

.field private static final bXT:I = 0x2

.field private static final bXU:I = 0x3

.field private static final bXV:I = 0x4

.field private static final bXW:I = 0x5

.field private static final bXX:I = 0x6

.field private static final bXY:I = 0x7

.field private static final bXZ:I = 0x8


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->WALLPAPER:Lcom/mimikko/mimikkoui/task/TaskType;

    sput-object v0, Ldef/bmm;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static A(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)Z
    .locals 8
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 121
    sget v0, Ldef/bmh$i;->common_rcv:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 125
    :cond_0
    invoke-virtual {v0}, Landroid/support/v7/widget/RecyclerView;->getAdapter()Landroid/support/v7/widget/RecyclerView$Adapter;

    move-result-object v2

    check-cast v2, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    if-nez v2, :cond_1

    return v1

    :cond_1
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 130
    :goto_0
    invoke-virtual {v2}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->aut()I

    move-result v5

    if-ge v4, v5, :cond_3

    .line 131
    invoke-virtual {v2, v4}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->py(I)Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 133
    invoke-virtual {v5}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getType()Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    move-result-object v6

    sget-object v7, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->TITLE:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    if-ne v6, v7, :cond_2

    .line 134
    invoke-virtual {v5}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getContentType()Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    move-result-object v5

    sget-object v6, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->SPECIAL:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    if-ne v5, v6, :cond_2

    .line 135
    sget v3, Ldef/bmh$i;->tv_header_right:I

    invoke-virtual {v2, v0, v4, v3}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->getViewByPosition(Landroid/support/v7/widget/RecyclerView;II)Landroid/view/View;

    move-result-object v3

    goto :goto_1

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    if-nez v3, :cond_4

    return v1

    .line 143
    :cond_4
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 144
    invoke-virtual {v3, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 145
    iget v2, v0, Landroid/graphics/Rect;->left:I

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    sub-int/2addr v2, v3

    iput v2, v0, Landroid/graphics/Rect;->left:I

    .line 146
    iget v2, v0, Landroid/graphics/Rect;->right:I

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    sub-int/2addr v2, v3

    iput v2, v0, Landroid/graphics/Rect;->right:I

    const/high16 v2, 0x40800000    # 4.0f

    .line 147
    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    neg-int v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Rect;->inset(II)V

    const/high16 v2, 0x40a00000    # 5.0f

    .line 148
    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v0, v2}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 149
    invoke-static {p0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v3

    iget v4, v0, Landroid/graphics/Rect;->right:I

    sub-int/2addr v3, v4

    const/4 v4, 0x4

    .line 150
    invoke-virtual {p1, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/4 v4, 0x6

    iget v0, v0, Landroid/graphics/Rect;->top:I

    .line 151
    invoke-virtual {p1, v2, v4, v3, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Ldef/bmh$h;->guide_imge_click:I

    const/16 v2, 0x4080

    .line 152
    invoke-virtual {p1, v0, v2, v1, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->r(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Ldef/bmh$p;->guide_tip_wallpaper_04:I

    const/16 v2, 0x82

    const/high16 v3, 0x41a00000    # 20.0f

    .line 155
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    .line 154
    invoke-virtual {p1, v0, v2, v1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 156
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    const/4 p0, 0x1

    return p0
.end method

.method public static B(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)Z
    .locals 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 190
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 191
    sget v1, Ldef/bmh$i;->home:I

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 195
    :cond_0
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 196
    invoke-virtual {v0, v2}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    const/high16 v0, 0x41000000    # 8.0f

    .line 197
    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v2, v3, v0}, Landroid/graphics/Rect;->inset(II)V

    const/high16 v0, 0x40a00000    # 5.0f

    .line 198
    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, v2, v0}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 199
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Ldef/bmh$h;->guide_imge_click:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    const/4 v4, 0x6

    .line 200
    invoke-virtual {p1, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/16 v4, 0x80

    .line 201
    invoke-virtual {p1, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->nE(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/4 v4, 0x5

    iget v5, v2, Landroid/graphics/Rect;->left:I

    iget v2, v2, Landroid/graphics/Rect;->top:I

    .line 202
    invoke-virtual {p1, v0, v4, v5, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/16 v0, 0x280

    .line 204
    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    neg-int v2, v2

    div-int/lit8 v2, v2, 0x2

    const/high16 v4, 0x41200000    # 10.0f

    .line 205
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    neg-int v4, v4

    .line 203
    invoke-virtual {p1, v3, v0, v2, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->b(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Ldef/bmh$p;->guide_tip_wallpaper_06:I

    const/16 v2, 0x81

    const/high16 v3, 0x41a00000    # 20.0f

    .line 207
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p0

    .line 206
    invoke-virtual {p1, v0, v2, v1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    const/4 p1, 0x0

    .line 208
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Lcom/mimikko/mimikkoui/task/ui/d;)V

    const/4 p0, 0x1

    return p0
.end method

.method private static synthetic G(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 265
    sget-object p1, Ldef/bmm;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskType;)Z

    return-void
.end method

.method private static synthetic H(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 182
    invoke-static {p0, p1}, Ldef/bmm;->B(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)Z

    return-void
.end method

.method private static synthetic I(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 112
    invoke-static {p0, p1}, Ldef/bmm;->A(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)Z

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "WallPaperTaskUtils"

    const-string p2, "checkHasWallPaperStep4: false"

    .line 113
    invoke-static {p0, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/b;->close()V

    :cond_0
    return-void
.end method

.method private static synthetic J(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 61
    invoke-static {p0, p1}, Ldef/bmm;->z(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 62
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/b;->close()V

    const-string p0, "WallPaperTaskUtils"

    const-string p1, "checkHasWallPaperStep3 false"

    .line 63
    invoke-static {p0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static ahP()Lcom/mimikko/mimikkoui/task/b;
    .locals 1

    .line 43
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    return-object v0
.end method

.method public static as(Landroid/app/Activity;)Z
    .locals 7
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 47
    invoke-static {}, Ldef/bmm;->ahP()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/bmm;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 49
    invoke-static {}, Ldef/bmm;->ahP()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v1

    sget-object v3, Ldef/bmm;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v1, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    return v3

    .line 53
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Ldef/bmh$h;->guide_task_image_favorite:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 54
    invoke-static {p0}, Ldef/bhk;->go(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v6

    sub-int/2addr v5, v6

    .line 55
    new-instance v6, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v6, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 56
    invoke-virtual {v6, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    const/16 v2, 0x14

    .line 57
    invoke-virtual {v1, v4, v2, v3, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    sget v2, Ldef/bmh$p;->guide_tip_wallpaper_02:I

    const/16 v4, 0x90

    const/high16 v5, 0x41a00000    # 20.0f

    .line 59
    invoke-static {p0, v5}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v5

    .line 58
    invoke-virtual {v1, v2, v4, v3, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    new-instance v2, Ldef/-$$Lambda$bmm$JL0BH5W8wtsJLXnYjScQOBdYJ_A;

    invoke-direct {v2, p0}, Ldef/-$$Lambda$bmm$JL0BH5W8wtsJLXnYjScQOBdYJ_A;-><init>(Landroid/app/Activity;)V

    .line 60
    invoke-virtual {v1, p0, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    :cond_1
    return v0
.end method

.method public static at(Landroid/app/Activity;)Z
    .locals 7
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 161
    invoke-static {}, Ldef/bmm;->ahP()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/bmm;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 163
    invoke-static {}, Ldef/bmm;->ahP()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v1

    sget-object v3, Ldef/bmm;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v1, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    return v3

    .line 167
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    const v5, 0x1020002

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/FrameLayout;

    .line 168
    sget v5, Ldef/bmh$i;->title:I

    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_1

    return v3

    .line 172
    :cond_1
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    .line 173
    invoke-virtual {v4, v5}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    const/high16 v4, 0x40800000    # 4.0f

    .line 174
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    neg-int v4, v4

    invoke-virtual {v5, v3, v4}, Landroid/graphics/Rect;->inset(II)V

    const/high16 v4, 0x40a00000    # 5.0f

    .line 175
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v5, v4}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 176
    new-instance v6, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v6, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 177
    invoke-virtual {v6, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    iget v6, v5, Landroid/graphics/Rect;->left:I

    iget v5, v5, Landroid/graphics/Rect;->top:I

    .line 178
    invoke-virtual {v1, v4, v2, v6, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    sget v2, Ldef/bmh$p;->guide_tip_wallpaper_05:I

    const/16 v4, 0x90

    const/high16 v5, 0x41a00000    # 20.0f

    .line 180
    invoke-static {p0, v5}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v5

    .line 179
    invoke-virtual {v1, v2, v4, v3, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    new-instance v2, Ldef/-$$Lambda$bmm$U6j3VfywmawUrpApLoUUG3u5unE;

    invoke-direct {v2, p0}, Ldef/-$$Lambda$bmm$U6j3VfywmawUrpApLoUUG3u5unE;-><init>(Landroid/app/Activity;)V

    .line 181
    invoke-virtual {v1, p0, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    :cond_2
    return v0
.end method

.method public static au(Landroid/app/Activity;)Z
    .locals 7
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 214
    invoke-static {}, Ldef/bmm;->ahP()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/bmm;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x7

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 216
    invoke-static {}, Ldef/bmm;->ahP()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v1

    sget-object v3, Ldef/bmm;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v1, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    return v3

    .line 220
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    const v5, 0x1020002

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/FrameLayout;

    .line 221
    sget v5, Ldef/bmh$i;->right_picture:I

    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_1

    return v3

    .line 225
    :cond_1
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    .line 226
    invoke-virtual {v4, v5}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    const/high16 v4, 0x40800000    # 4.0f

    .line 227
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v5, v6, v4}, Landroid/graphics/Rect;->inset(II)V

    const/high16 v4, 0x40a00000    # 5.0f

    .line 228
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v5, v4}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 229
    new-instance v6, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v6, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 230
    invoke-virtual {v6, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    const/16 v2, 0x80

    .line 231
    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nE(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    const/4 v2, 0x5

    iget v6, v5, Landroid/graphics/Rect;->left:I

    iget v5, v5, Landroid/graphics/Rect;->top:I

    .line 232
    invoke-virtual {v1, v4, v2, v6, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    sget v2, Ldef/bmh$h;->guide_imge_click:I

    const/16 v4, 0x4080

    const/high16 v5, 0x41000000    # 8.0f

    .line 234
    invoke-static {p0, v5}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v5

    neg-int v5, v5

    .line 233
    invoke-virtual {v1, v2, v4, v3, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->r(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    sget v2, Ldef/bmh$p;->guide_tip_wallpaper_07:I

    const/16 v4, 0x82

    const/high16 v5, 0x41a00000    # 20.0f

    .line 236
    invoke-static {p0, v5}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v5

    .line 235
    invoke-virtual {v1, v2, v4, v3, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    .line 237
    invoke-virtual {v1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    :cond_2
    return v0
.end method

.method public static av(Landroid/app/Activity;)Z
    .locals 8
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 243
    invoke-static {}, Ldef/bmm;->ahP()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/bmm;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/16 v2, 0x8

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 245
    invoke-static {}, Ldef/bmm;->ahP()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v1

    sget-object v3, Ldef/bmm;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v1, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    return v3

    .line 249
    :cond_0
    sget v4, Ldef/bmh$i;->wallpaper_setting_open:I

    invoke-virtual {p0, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 250
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v5

    sget v6, Ldef/bmh$l;->layout_task_wallpaper_setting:I

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v5

    .line 251
    invoke-static {p0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    invoke-static {v6, v7}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 252
    invoke-virtual {v5, v6, v3}, Landroid/view/View;->measure(II)V

    .line 253
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v6

    invoke-virtual {v5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v7

    invoke-virtual {v5, v3, v3, v6, v7}, Landroid/view/View;->layout(IIII)V

    .line 254
    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6}, Landroid/graphics/Rect;-><init>()V

    .line 255
    invoke-virtual {v4, v6}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 256
    invoke-static {v5}, Ldef/bhv;->cb(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 257
    new-instance v5, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v5, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 258
    invoke-virtual {v5, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    const/4 v2, 0x5

    iget v5, v6, Landroid/graphics/Rect;->left:I

    iget v6, v6, Landroid/graphics/Rect;->top:I

    .line 259
    invoke-virtual {v1, v4, v2, v5, v6}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    sget v2, Ldef/bmh$p;->guide_tip_wallpaper_08:I

    const/16 v4, 0x90

    const/high16 v5, 0x41a00000    # 20.0f

    .line 262
    invoke-static {p0, v5}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v5

    .line 260
    invoke-virtual {v1, v2, v4, v3, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    .line 263
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/task/ui/b;->asW()Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    new-instance v2, Ldef/-$$Lambda$bmm$pAQyLFvRpFQRj9c_Bs4dprztRx4;

    invoke-direct {v2, p0}, Ldef/-$$Lambda$bmm$pAQyLFvRpFQRj9c_Bs4dprztRx4;-><init>(Landroid/app/Activity;)V

    .line 264
    invoke-virtual {v1, p0, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    :cond_1
    return v0
.end method

.method public static synthetic lambda$JL0BH5W8wtsJLXnYjScQOBdYJ_A(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/bmm;->J(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$U6j3VfywmawUrpApLoUUG3u5unE(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/bmm;->H(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$pAQyLFvRpFQRj9c_Bs4dprztRx4(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/bmm;->G(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$uDXhJQ6FHbvrfXSTCfpKydYenMw(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/bmm;->I(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static z(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)Z
    .locals 9
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 71
    sget v0, Ldef/bmh$i;->common_rcv:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 75
    :cond_0
    invoke-virtual {v0}, Landroid/support/v7/widget/RecyclerView;->getAdapter()Landroid/support/v7/widget/RecyclerView$Adapter;

    move-result-object v2

    check-cast v2, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    if-nez v2, :cond_1

    return v1

    :cond_1
    const/4 v3, 0x0

    move-object v4, v3

    move-object v5, v4

    const/4 v3, 0x0

    .line 81
    :goto_0
    invoke-virtual {v2}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->aut()I

    move-result v6

    if-ge v3, v6, :cond_4

    .line 82
    invoke-virtual {v2, v3}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->py(I)Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    move-result-object v6

    if-eqz v6, :cond_3

    .line 84
    invoke-virtual {v6}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getType()Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    move-result-object v7

    sget-object v8, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->TITLE:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    if-ne v7, v8, :cond_2

    .line 85
    invoke-virtual {v6}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getContentType()Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    move-result-object v7

    sget-object v8, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->CATEGORY:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    if-ne v7, v8, :cond_2

    .line 86
    sget v4, Ldef/bmh$i;->layout_header:I

    invoke-virtual {v2, v0, v3, v4}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->getViewByPosition(Landroid/support/v7/widget/RecyclerView;II)Landroid/view/View;

    move-result-object v4

    .line 88
    :cond_2
    invoke-virtual {v6}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getType()Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    move-result-object v7

    sget-object v8, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->TITLE:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    if-ne v7, v8, :cond_3

    .line 89
    invoke-virtual {v6}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getContentType()Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    move-result-object v6

    sget-object v7, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->SPECIAL:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    if-ne v6, v7, :cond_3

    .line 90
    sget v5, Ldef/bmh$i;->layout_header:I

    invoke-virtual {v2, v0, v3, v5}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->getViewByPosition(Landroid/support/v7/widget/RecyclerView;II)Landroid/view/View;

    move-result-object v5

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    if-eqz v4, :cond_6

    if-nez v5, :cond_5

    goto :goto_1

    :cond_5
    const/4 v0, 0x2

    .line 97
    new-array v2, v0, [I

    .line 98
    new-array v0, v0, [I

    .line 99
    invoke-virtual {v4, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 100
    invoke-virtual {v5, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 101
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 102
    iput v1, v3, Landroid/graphics/Rect;->left:I

    .line 103
    invoke-static {p0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v4

    iput v4, v3, Landroid/graphics/Rect;->right:I

    const/4 v4, 0x1

    .line 104
    aget v2, v2, v4

    iput v2, v3, Landroid/graphics/Rect;->top:I

    .line 105
    aget v0, v0, v4

    iput v0, v3, Landroid/graphics/Rect;->bottom:I

    .line 106
    invoke-static {p0, v3, v1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v2, 0x3

    .line 107
    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/4 v2, 0x5

    iget v5, v3, Landroid/graphics/Rect;->left:I

    iget v3, v3, Landroid/graphics/Rect;->top:I

    .line 108
    invoke-virtual {p1, v0, v2, v5, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Ldef/bmh$p;->guide_tip_wallpaper_03:I

    const/16 v2, 0x90

    const/high16 v3, 0x41a00000    # 20.0f

    .line 110
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    .line 109
    invoke-virtual {p1, v0, v2, v1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$bmm$uDXhJQ6FHbvrfXSTCfpKydYenMw;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$bmm$uDXhJQ6FHbvrfXSTCfpKydYenMw;-><init>(Landroid/app/Activity;)V

    .line 111
    invoke-virtual {p1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return v4

    :cond_6
    :goto_1
    return v1
.end method
