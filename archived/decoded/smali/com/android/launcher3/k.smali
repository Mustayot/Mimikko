.class public Lcom/android/launcher3/k;
.super Ljava/lang/Object;
.source "DeviceProfile.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/k$a;
    }
.end annotation


# static fields
.field public static final uS:Z = false

.field private static final vd:F = 0.14f

.field private static final ve:F = 2.0f


# instance fields
.field private mListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/k$a;",
            ">;"
        }
    .end annotation
.end field

.field public rF:Ldef/gt;

.field public final uT:Lcom/android/launcher3/y;

.field public final uU:Z

.field public final uV:Z

.field public final uW:Z

.field public final uX:Z

.field public final uY:Z

.field public final uZ:I

.field public vA:I

.field public vB:I

.field public vC:I

.field public vD:I

.field public vE:I

.field public vF:I

.field public vG:I

.field public vH:I

.field public vI:I

.field public vJ:I

.field public vK:I

.field public vL:I

.field public vM:I

.field public vN:I

.field public vO:I

.field public vP:I

.field public vQ:I

.field public vR:I

.field public vS:I

.field public vT:I

.field public vU:I

.field public vV:I

.field public vW:I

.field public vX:I

.field public vY:I

.field public vZ:I

.field public final va:I

.field public final vb:I

.field public final vc:I

.field private final vf:I

.field private final vg:I

.field private final vh:I

.field private final vi:I

.field private final vj:F

.field private vk:I

.field private final vl:I

.field public final vm:I

.field public final vn:I

.field public final vo:I

.field public final vp:Landroid/graphics/Rect;

.field private final vq:I

.field private final vr:I

.field public vs:F

.field public final vt:I

.field private vu:I

.field private final vv:I

.field private final vw:I

.field private final vx:I

.field public vy:I

.field public vz:I

.field public wa:I

.field public wb:I

.field public wc:I

.field public wd:F

.field public final we:Landroid/graphics/PointF;

.field public wf:I

.field private wg:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/launcher3/y;Landroid/graphics/Point;Landroid/graphics/Point;IIZ)V
    .locals 6

    .line 166
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 150
    new-instance v0, Landroid/graphics/PointF;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/android/launcher3/k;->we:Landroid/graphics/PointF;

    .line 156
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    .line 159
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/k;->mListeners:Ljava/util/ArrayList;

    .line 168
    iput-object p2, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    .line 169
    iput-boolean p7, p0, Lcom/android/launcher3/k;->uY:Z

    .line 171
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 172
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 175
    sget v2, Lcom/android/launcher3/ba$e;->is_tablet:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/launcher3/k;->uU:Z

    .line 176
    sget v2, Lcom/android/launcher3/ba$e;->is_large_tablet:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/launcher3/k;->uV:Z

    .line 177
    iget-boolean v2, p0, Lcom/android/launcher3/k;->uU:Z

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_0

    iget-boolean v2, p0, Lcom/android/launcher3/k;->uV:Z

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    iput-boolean v2, p0, Lcom/android/launcher3/k;->uW:Z

    .line 180
    sget v2, Lcom/android/launcher3/ba$e;->hotseat_transpose_layout_with_orientation:I

    .line 181
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/launcher3/k;->uX:Z

    .line 183
    invoke-virtual {p0}, Lcom/android/launcher3/k;->ih()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v3, 0x2

    :cond_1
    invoke-static {p1, v3}, Lcom/android/launcher3/k;->e(Landroid/content/Context;I)Landroid/content/Context;

    move-result-object p1

    .line 186
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 189
    new-instance v2, Landroid/content/ComponentName;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 190
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v3, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 191
    invoke-static {p1, v2, v3}, Landroid/appwidget/AppWidgetHostView;->getDefaultPaddingForWidget(Landroid/content/Context;Landroid/content/ComponentName;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v2

    iput-object v2, p0, Lcom/android/launcher3/k;->vp:Landroid/graphics/Rect;

    .line 192
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_edge_margin:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vo:I

    .line 193
    invoke-virtual {p0}, Lcom/android/launcher3/k;->ih()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    iget v4, p0, Lcom/android/launcher3/k;->vo:I

    :goto_1
    iput v4, p0, Lcom/android/launcher3/k;->vl:I

    .line 194
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_cell_layout_padding:I

    .line 195
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vm:I

    .line 196
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_cell_layout_bottom_padding:I

    .line 197
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vn:I

    .line 198
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_min_page_indicator_size:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vu:I

    .line 200
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_page_indicator_land_left_nav_bar_gutter_width:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vv:I

    .line 202
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_page_indicator_land_right_nav_bar_gutter_width:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vw:I

    .line 204
    sget v2, Lcom/android/launcher3/ba$g;->all_apps_caret_workspace_offset:I

    .line 205
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vx:I

    .line 206
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_workspace_page_spacing:I

    .line 207
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vq:I

    .line 208
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_workspace_top_padding:I

    .line 209
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vr:I

    .line 210
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_overview_min_icon_zone_height:I

    .line 211
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vf:I

    .line 212
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_overview_max_icon_zone_height:I

    .line 213
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vg:I

    .line 214
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_overview_bar_item_width:I

    .line 215
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vh:I

    .line 216
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_overview_bar_spacer_width:I

    .line 217
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vi:I

    .line 218
    sget v2, Lcom/android/launcher3/ba$k;->config_dynamic_grid_overview_icon_zone_percentage:I

    .line 219
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v2, v3

    iput v2, p0, Lcom/android/launcher3/k;->vj:F

    .line 220
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_icon_drawable_padding:I

    .line 221
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vB:I

    .line 222
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_drop_target_size:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->wf:I

    .line 223
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_min_spring_loaded_space:I

    .line 224
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vt:I

    .line 226
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_cell_padding_x:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vE:I

    .line 228
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_hotseat_top_padding:I

    .line 229
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vQ:I

    .line 230
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_hotseat_bottom_padding:I

    .line 231
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vR:I

    .line 232
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_hotseat_land_left_nav_bar_right_padding:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vT:I

    .line 234
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_hotseat_land_right_nav_bar_right_padding:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vV:I

    .line 236
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_hotseat_land_left_nav_bar_left_padding:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vS:I

    .line 238
    sget v2, Lcom/android/launcher3/ba$g;->dynamic_grid_hotseat_land_right_nav_bar_left_padding:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/k;->vU:I

    .line 240
    invoke-virtual {p0}, Lcom/android/launcher3/k;->ih()Z

    move-result v2

    if-eqz v2, :cond_3

    iget p2, p2, Lcom/android/launcher3/y;->yO:F

    .line 241
    invoke-static {p2, v1}, Lcom/android/launcher3/bf;->a(FLandroid/util/DisplayMetrics;)I

    move-result p2

    goto :goto_2

    :cond_3
    sget p2, Lcom/android/launcher3/ba$g;->dynamic_grid_hotseat_size:I

    .line 242
    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iget v2, p0, Lcom/android/launcher3/k;->vQ:I

    add-int/2addr p2, v2

    iget v2, p0, Lcom/android/launcher3/k;->vR:I

    add-int/2addr p2, v2

    :goto_2
    iput p2, p0, Lcom/android/launcher3/k;->vP:I

    .line 246
    iput p5, p0, Lcom/android/launcher3/k;->uZ:I

    .line 247
    iput p6, p0, Lcom/android/launcher3/k;->va:I

    if-eqz p7, :cond_4

    .line 249
    iget p2, p4, Landroid/graphics/Point;->x:I

    iput p2, p0, Lcom/android/launcher3/k;->vb:I

    .line 250
    iget p2, p3, Landroid/graphics/Point;->y:I

    iput p2, p0, Lcom/android/launcher3/k;->vc:I

    goto :goto_3

    .line 252
    :cond_4
    iget p2, p3, Landroid/graphics/Point;->x:I

    iput p2, p0, Lcom/android/launcher3/k;->vb:I

    .line 253
    iget p2, p4, Landroid/graphics/Point;->y:I

    iput p2, p0, Lcom/android/launcher3/k;->vc:I

    .line 256
    :goto_3
    sget p2, Lcom/android/launcher3/ba$g;->mimikko_all_apps_radio_icon_size:I

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/android/launcher3/k;->wc:I

    .line 259
    invoke-direct {p0, v1, v0}, Lcom/android/launcher3/k;->a(Landroid/util/DisplayMetrics;Landroid/content/res/Resources;)V

    .line 262
    iget p2, p0, Lcom/android/launcher3/k;->uZ:I

    iget p3, p0, Lcom/android/launcher3/k;->va:I

    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-float p2, p2

    iget p3, p0, Lcom/android/launcher3/k;->uZ:I

    iget p4, p0, Lcom/android/launcher3/k;->va:I

    invoke-static {p3, p4}, Ljava/lang/Math;->min(II)I

    move-result p3

    int-to-float p3, p3

    div-float/2addr p2, p3

    const/high16 p3, 0x40000000    # 2.0f

    .line 263
    invoke-static {p2, p3}, Ljava/lang/Float;->compare(FF)I

    move-result p2

    .line 276
    invoke-direct {p0, p1}, Lcom/android/launcher3/k;->L(Landroid/content/Context;)V

    .line 279
    new-instance p2, Ldef/gt;

    iget p3, p0, Lcom/android/launcher3/k;->vy:I

    invoke-direct {p2, p1, p3}, Ldef/gt;-><init>(Landroid/content/Context;I)V

    iput-object p2, p0, Lcom/android/launcher3/k;->rF:Ldef/gt;

    return-void
.end method

.method private L(Landroid/content/Context;)V
    .locals 3

    .line 344
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 345
    sget v1, Lcom/android/launcher3/ba$k;->config_allAppsButtonPaddingPercent:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    .line 346
    iget v1, p0, Lcom/android/launcher3/k;->vy:I

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, v0

    mul-float v1, v1, v2

    float-to-int v0, v1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Lcom/android/launcher3/ba$g;->all_apps_button_scale_down:I

    .line 347
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/android/launcher3/k;->vZ:I

    return-void
.end method

.method private a(Landroid/view/ViewGroup;)I
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 622
    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 623
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-eq v2, v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private a(FLandroid/content/res/Resources;Landroid/util/DisplayMetrics;)V
    .locals 2

    .line 370
    invoke-virtual {p0}, Lcom/android/launcher3/k;->ih()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v0, v0, Lcom/android/launcher3/y;->yP:F

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v0, v0, Lcom/android/launcher3/y;->yO:F

    .line 371
    :goto_0
    invoke-static {v0, p3}, Lcom/android/launcher3/bf;->a(FLandroid/util/DisplayMetrics;)I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, p1

    iget-object v1, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v1, v1, Lcom/android/launcher3/y;->yT:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/android/launcher3/k;->vy:I

    .line 372
    iget-object v0, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v0, v0, Lcom/android/launcher3/y;->yS:F

    invoke-static {v0, p3}, Lcom/android/launcher3/bf;->b(FLandroid/util/DisplayMetrics;)I

    move-result p3

    int-to-float p3, p3

    mul-float p3, p3, p1

    iget-object v0, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v0, v0, Lcom/android/launcher3/y;->yU:F

    mul-float p3, p3, v0

    float-to-int p3, p3

    iput p3, p0, Lcom/android/launcher3/k;->vz:I

    .line 373
    iget p3, p0, Lcom/android/launcher3/k;->vB:I

    int-to-float p3, p3

    mul-float p3, p3, p1

    float-to-int p1, p3

    iput p1, p0, Lcom/android/launcher3/k;->vA:I

    .line 375
    iget p1, p0, Lcom/android/launcher3/k;->vy:I

    iget p3, p0, Lcom/android/launcher3/k;->vA:I

    add-int/2addr p1, p3

    iget p3, p0, Lcom/android/launcher3/k;->vz:I

    int-to-float p3, p3

    .line 376
    invoke-static {p3}, Lcom/android/launcher3/bf;->D(F)I

    move-result p3

    add-int/2addr p1, p3

    iput p1, p0, Lcom/android/launcher3/k;->vD:I

    .line 377
    invoke-virtual {p0}, Lcom/android/launcher3/k;->ic()Landroid/graphics/Point;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Point;->y:I

    iget p3, p0, Lcom/android/launcher3/k;->vD:I

    sub-int/2addr p1, p3

    div-int/lit8 p1, p1, 0x2

    .line 378
    iget p3, p0, Lcom/android/launcher3/k;->vA:I

    if-le p3, p1, :cond_1

    invoke-virtual {p0}, Lcom/android/launcher3/k;->ih()Z

    move-result p3

    if-nez p3, :cond_1

    .line 379
    invoke-virtual {p0}, Lcom/android/launcher3/k;->im()Z

    move-result p3

    if-nez p3, :cond_1

    .line 383
    iget p3, p0, Lcom/android/launcher3/k;->vD:I

    iget v0, p0, Lcom/android/launcher3/k;->vA:I

    sub-int/2addr v0, p1

    sub-int/2addr p3, v0

    iput p3, p0, Lcom/android/launcher3/k;->vD:I

    .line 384
    iput p1, p0, Lcom/android/launcher3/k;->vA:I

    .line 386
    :cond_1
    iget p1, p0, Lcom/android/launcher3/k;->vy:I

    iget p3, p0, Lcom/android/launcher3/k;->vA:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/android/launcher3/k;->vC:I

    .line 389
    iget p1, p0, Lcom/android/launcher3/k;->vz:I

    int-to-float p1, p1

    iput p1, p0, Lcom/android/launcher3/k;->wd:F

    .line 390
    iget p1, p0, Lcom/android/launcher3/k;->vy:I

    iput p1, p0, Lcom/android/launcher3/k;->wa:I

    .line 391
    iget p1, p0, Lcom/android/launcher3/k;->vA:I

    iput p1, p0, Lcom/android/launcher3/k;->wb:I

    .line 392
    invoke-virtual {p0}, Lcom/android/launcher3/k;->ic()Landroid/graphics/Point;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Point;->y:I

    iput p1, p0, Lcom/android/launcher3/k;->vW:I

    .line 394
    invoke-virtual {p0}, Lcom/android/launcher3/k;->ih()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 396
    invoke-direct {p0}, Lcom/android/launcher3/k;->hZ()V

    .line 400
    :cond_2
    invoke-virtual {p0}, Lcom/android/launcher3/k;->ih()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 401
    iget p1, p0, Lcom/android/launcher3/k;->vy:I

    iput p1, p0, Lcom/android/launcher3/k;->vP:I

    .line 403
    :cond_3
    iget p1, p0, Lcom/android/launcher3/k;->vy:I

    iput p1, p0, Lcom/android/launcher3/k;->vO:I

    .line 405
    invoke-virtual {p0}, Lcom/android/launcher3/k;->ih()Z

    move-result p1

    const/high16 p3, 0x42c80000    # 100.0f

    if-nez p1, :cond_4

    .line 406
    iget p1, p0, Lcom/android/launcher3/k;->vc:I

    iget v0, p0, Lcom/android/launcher3/k;->vP:I

    sub-int/2addr p1, v0

    iget v0, p0, Lcom/android/launcher3/k;->vu:I

    sub-int/2addr p1, v0

    iget v0, p0, Lcom/android/launcher3/k;->vr:I

    sub-int/2addr p1, v0

    .line 408
    iget v0, p0, Lcom/android/launcher3/k;->wf:I

    iget v1, p0, Lcom/android/launcher3/k;->vt:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    .line 409
    sget v1, Lcom/android/launcher3/ba$k;->config_workspaceSpringLoadShrinkPercentage:I

    .line 410
    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, p3

    const/high16 p3, 0x3f800000    # 1.0f

    int-to-float p1, p1

    div-float/2addr v0, p1

    sub-float/2addr p3, v0

    .line 409
    invoke-static {v1, p3}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Lcom/android/launcher3/k;->vs:F

    goto :goto_1

    .line 413
    :cond_4
    sget p1, Lcom/android/launcher3/ba$k;->config_workspaceSpringLoadShrinkPercentage:I

    .line 414
    invoke-virtual {p2, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, p3

    iput p1, p0, Lcom/android/launcher3/k;->vs:F

    .line 418
    :goto_1
    iget p1, p0, Lcom/android/launcher3/k;->vy:I

    iput p1, p0, Lcom/android/launcher3/k;->vG:I

    .line 419
    iget p1, p0, Lcom/android/launcher3/k;->vG:I

    iget p3, p0, Lcom/android/launcher3/k;->vy:I

    sub-int/2addr p1, p3

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/android/launcher3/k;->vF:I

    .line 420
    sget p1, Lcom/android/launcher3/ba$g;->folder_preview_padding:I

    invoke-virtual {p2, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/k;->vH:I

    .line 421
    sget p1, Lcom/android/launcher3/ba$g;->folder_preview_items_padding:I

    invoke-virtual {p2, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/k;->vI:I

    return-void
.end method

.method private a(FLandroid/util/DisplayMetrics;Landroid/content/res/Resources;)V
    .locals 2

    .line 451
    iget-object v0, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v0, v0, Lcom/android/launcher3/y;->yO:F

    invoke-static {v0, p2}, Lcom/android/launcher3/bf;->a(FLandroid/util/DisplayMetrics;)I

    move-result p2

    int-to-float p2, p2

    mul-float p2, p2, p1

    iget-object v0, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v0, v0, Lcom/android/launcher3/y;->yT:F

    mul-float p2, p2, v0

    float-to-int p2, p2

    iput p2, p0, Lcom/android/launcher3/k;->vL:I

    .line 452
    sget p2, Lcom/android/launcher3/ba$g;->folder_child_text_size:I

    .line 453
    invoke-virtual {p3, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    int-to-float p2, p2

    mul-float p2, p2, p1

    iget-object v0, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v0, v0, Lcom/android/launcher3/y;->yU:F

    mul-float p2, p2, v0

    float-to-int p2, p2

    iput p2, p0, Lcom/android/launcher3/k;->vM:I

    .line 455
    iget p2, p0, Lcom/android/launcher3/k;->vM:I

    int-to-float p2, p2

    invoke-static {p2}, Lcom/android/launcher3/bf;->D(F)I

    move-result p2

    .line 456
    sget v0, Lcom/android/launcher3/ba$g;->folder_cell_x_padding:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, p1

    float-to-int v0, v0

    .line 457
    sget v1, Lcom/android/launcher3/ba$g;->folder_cell_y_padding:I

    invoke-virtual {p3, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    int-to-float p3, p3

    mul-float p3, p3, p1

    float-to-int p1, p3

    .line 459
    iget p3, p0, Lcom/android/launcher3/k;->vL:I

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr p3, v0

    iput p3, p0, Lcom/android/launcher3/k;->vJ:I

    .line 460
    iget p3, p0, Lcom/android/launcher3/k;->vL:I

    mul-int/lit8 p1, p1, 0x2

    add-int/2addr p3, p1

    add-int/2addr p3, p2

    iput p3, p0, Lcom/android/launcher3/k;->vK:I

    .line 461
    iget p1, p0, Lcom/android/launcher3/k;->vK:I

    iget p3, p0, Lcom/android/launcher3/k;->vL:I

    sub-int/2addr p1, p3

    sub-int/2addr p1, p2

    div-int/lit8 p1, p1, 0x3

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/k;->vN:I

    return-void
.end method

.method private a(Landroid/util/DisplayMetrics;Landroid/content/res/Resources;)V
    .locals 3

    const/high16 v0, 0x3f800000    # 1.0f

    .line 351
    invoke-direct {p0, v0, p2, p1}, Lcom/android/launcher3/k;->a(FLandroid/content/res/Resources;Landroid/util/DisplayMetrics;)V

    .line 354
    iget v0, p0, Lcom/android/launcher3/k;->vD:I

    iget-object v1, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v1, v1, Lcom/android/launcher3/y;->numRows:I

    mul-int v0, v0, v1

    int-to-float v0, v0

    .line 355
    iget v1, p0, Lcom/android/launcher3/k;->vc:I

    invoke-virtual {p0}, Lcom/android/launcher3/k;->id()Landroid/graphics/Point;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Point;->y:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    cmpl-float v2, v0, v1

    if-lez v2, :cond_0

    div-float/2addr v1, v0

    .line 358
    invoke-direct {p0, v1, p2, p1}, Lcom/android/launcher3/k;->a(FLandroid/content/res/Resources;Landroid/util/DisplayMetrics;)V

    .line 360
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/k;->c(Landroid/util/DisplayMetrics;Landroid/content/res/Resources;)V

    .line 361
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/k;->b(Landroid/util/DisplayMetrics;Landroid/content/res/Resources;)V

    return-void
.end method

.method private b(Landroid/util/DisplayMetrics;Landroid/content/res/Resources;)V
    .locals 0

    const/high16 p2, 0x42820000    # 65.0f

    .line 365
    invoke-static {p2, p1}, Lcom/android/launcher3/bf;->a(FLandroid/util/DisplayMetrics;)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/k;->vk:I

    return-void
.end method

.method private c(Landroid/util/DisplayMetrics;Landroid/content/res/Resources;)V
    .locals 6

    .line 425
    sget v0, Lcom/android/launcher3/ba$g;->folder_label_padding_top:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sget v1, Lcom/android/launcher3/ba$g;->folder_label_padding_bottom:I

    .line 426
    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    add-int/2addr v0, v1

    sget v1, Lcom/android/launcher3/ba$g;->folder_label_text_size:I

    .line 427
    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-static {v1}, Lcom/android/launcher3/bf;->D(F)I

    move-result v1

    add-int/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    .line 429
    invoke-direct {p0, v1, p1, p2}, Lcom/android/launcher3/k;->a(FLandroid/util/DisplayMetrics;Landroid/content/res/Resources;)V

    .line 432
    iget v2, p0, Lcom/android/launcher3/k;->vo:I

    .line 435
    iget v3, p0, Lcom/android/launcher3/k;->vK:I

    iget-object v4, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v4, v4, Lcom/android/launcher3/y;->numFolderRows:I

    mul-int v3, v3, v4

    add-int/2addr v3, v0

    int-to-float v0, v3

    .line 436
    iget v3, p0, Lcom/android/launcher3/k;->vc:I

    invoke-virtual {p0}, Lcom/android/launcher3/k;->id()Landroid/graphics/Point;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Point;->y:I

    sub-int/2addr v3, v4

    sub-int/2addr v3, v2

    int-to-float v3, v3

    div-float/2addr v3, v0

    .line 440
    iget v0, p0, Lcom/android/launcher3/k;->vJ:I

    iget-object v4, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v4, v4, Lcom/android/launcher3/y;->numFolderColumns:I

    mul-int v0, v0, v4

    int-to-float v0, v0

    .line 441
    iget v4, p0, Lcom/android/launcher3/k;->vb:I

    invoke-virtual {p0}, Lcom/android/launcher3/k;->id()Landroid/graphics/Point;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Point;->x:I

    sub-int/2addr v4, v5

    sub-int/2addr v4, v2

    int-to-float v2, v4

    div-float/2addr v2, v0

    .line 444
    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    cmpg-float v1, v0, v1

    if-gez v1, :cond_0

    .line 446
    invoke-direct {p0, v0, p1, p2}, Lcom/android/launcher3/k;->a(FLandroid/util/DisplayMetrics;Landroid/content/res/Resources;)V

    :cond_0
    return-void
.end method

.method private static e(Landroid/content/Context;I)Landroid/content/Context;
    .locals 2

    .line 814
    new-instance v0, Landroid/content/res/Configuration;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 815
    iput p1, v0, Landroid/content/res/Configuration;->orientation:I

    .line 816
    invoke-virtual {p0, v0}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method private hZ()V
    .locals 4

    const/4 v0, 0x0

    .line 326
    iput v0, p0, Lcom/android/launcher3/k;->vz:I

    .line 327
    iput v0, p0, Lcom/android/launcher3/k;->vA:I

    .line 328
    iget v0, p0, Lcom/android/launcher3/k;->vy:I

    iput v0, p0, Lcom/android/launcher3/k;->vD:I

    .line 333
    iget v0, p0, Lcom/android/launcher3/k;->wb:I

    invoke-virtual {p0}, Lcom/android/launcher3/k;->ih()Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    :goto_0
    mul-int v0, v0, v1

    .line 334
    iget v1, p0, Lcom/android/launcher3/k;->wa:I

    iget v3, p0, Lcom/android/launcher3/k;->wb:I

    add-int/2addr v1, v3

    iget v3, p0, Lcom/android/launcher3/k;->wd:F

    .line 335
    invoke-static {v3}, Lcom/android/launcher3/bf;->D(F)I

    move-result v3

    add-int/2addr v1, v3

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr v1, v0

    iput v1, p0, Lcom/android/launcher3/k;->vW:I

    return-void
.end method

.method private if()I
    .locals 2

    .line 581
    invoke-virtual {p0}, Lcom/android/launcher3/k;->ih()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/android/launcher3/k;->uV:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 588
    :cond_0
    iget v0, p0, Lcom/android/launcher3/k;->vq:I

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/android/launcher3/k;->e(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    .line 583
    :cond_1
    :goto_0
    iget v0, p0, Lcom/android/launcher3/k;->vq:I

    return v0
.end method

.method private ij()I
    .locals 2

    .line 755
    iget-boolean v0, p0, Lcom/android/launcher3/k;->uY:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/k;->uZ:I

    iget v1, p0, Lcom/android/launcher3/k;->va:I

    .line 756
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/android/launcher3/k;->uZ:I

    iget v1, p0, Lcom/android/launcher3/k;->va:I

    .line 757
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    :goto_0
    return v0
.end method

.method private ik()I
    .locals 2

    .line 761
    iget-boolean v0, p0, Lcom/android/launcher3/k;->uY:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/k;->uZ:I

    iget v1, p0, Lcom/android/launcher3/k;->va:I

    .line 762
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/android/launcher3/k;->uZ:I

    iget v1, p0, Lcom/android/launcher3/k;->va:I

    .line 763
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_0
    return v0
.end method

.method public static n(II)I
    .locals 0

    .line 601
    div-int/2addr p0, p1

    return p0
.end method

.method public static o(II)I
    .locals 0

    .line 604
    div-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method public S(I)I
    .locals 0

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    return p1

    .line 771
    :pswitch_0
    iget p1, p0, Lcom/android/launcher3/k;->vD:I

    return p1

    .line 773
    :pswitch_1
    iget p1, p0, Lcom/android/launcher3/k;->vK:I

    return p1

    .line 775
    :pswitch_2
    iget p1, p0, Lcom/android/launcher3/k;->vO:I

    return p1

    .line 769
    :pswitch_3
    iget p1, p0, Lcom/android/launcher3/k;->vD:I

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method a(Landroid/content/Context;Landroid/graphics/Point;)Lcom/android/launcher3/k;
    .locals 10

    .line 285
    iget v0, p0, Lcom/android/launcher3/k;->vb:I

    iget v1, p2, Landroid/graphics/Point;->x:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget v1, p0, Lcom/android/launcher3/k;->vc:I

    iget v2, p2, Landroid/graphics/Point;->y:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {p2, v0, v1}, Landroid/graphics/Point;->set(II)V

    .line 290
    new-instance v0, Lcom/android/launcher3/k;

    iget-object v4, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v7, p2, Landroid/graphics/Point;->x:I

    iget v8, p2, Landroid/graphics/Point;->y:I

    iget-boolean v9, p0, Lcom/android/launcher3/k;->uY:Z

    move-object v2, v0

    move-object v3, p1

    move-object v5, p2

    move-object v6, p2

    invoke-direct/range {v2 .. v9}, Lcom/android/launcher3/k;-><init>(Landroid/content/Context;Lcom/android/launcher3/y;Landroid/graphics/Point;Landroid/graphics/Point;IIZ)V

    .line 294
    invoke-direct {v0}, Lcom/android/launcher3/k;->hZ()V

    .line 298
    invoke-virtual {v0}, Lcom/android/launcher3/k;->ic()Landroid/graphics/Point;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Point;->x:I

    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/android/launcher3/k;->ic()Landroid/graphics/Point;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Point;->x:I

    int-to-float p2, p2

    div-float/2addr p1, p2

    .line 299
    invoke-virtual {v0}, Lcom/android/launcher3/k;->ic()Landroid/graphics/Point;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Point;->y:I

    int-to-float p2, p2

    invoke-virtual {p0}, Lcom/android/launcher3/k;->ic()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    div-float/2addr p2, v1

    .line 300
    iget-object v1, v0, Lcom/android/launcher3/k;->we:Landroid/graphics/PointF;

    invoke-virtual {v1, p1, p2}, Landroid/graphics/PointF;->set(FF)V

    return-object v0
.end method

.method public a(Lcom/android/launcher3/k$a;)V
    .locals 1

    .line 306
    iget-object v0, p0, Lcom/android/launcher3/k;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 307
    iget-object v0, p0, Lcom/android/launcher3/k;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public b(Lcom/android/launcher3/Launcher;Z)V
    .locals 9

    .line 632
    invoke-virtual {p0}, Lcom/android/launcher3/k;->ih()Z

    move-result v0

    .line 635
    invoke-virtual {p0}, Lcom/android/launcher3/k;->ib()Landroid/graphics/Point;

    move-result-object v1

    .line 636
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jw()Lcom/android/launcher3/DropTargetBar;

    move-result-object v2

    .line 637
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 638
    iget v4, v1, Landroid/graphics/Point;->x:I

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 639
    iget v1, v1, Landroid/graphics/Point;->y:I

    iput v1, v3, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 640
    iget-object v1, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget v4, p0, Lcom/android/launcher3/k;->vo:I

    add-int/2addr v1, v4

    iput v1, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 641
    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 644
    sget v1, Lcom/android/launcher3/ba$j;->workspace:I

    invoke-virtual {p1, v1}, Lcom/android/launcher3/Launcher;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/PagedView;

    const/4 v2, 0x0

    .line 645
    invoke-virtual {p0, v2}, Lcom/android/launcher3/k;->e(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v2

    .line 646
    iget v3, v2, Landroid/graphics/Rect;->left:I

    iget v4, v2, Landroid/graphics/Rect;->top:I

    iget v5, v2, Landroid/graphics/Rect;->right:I

    iget v6, v2, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v1, v3, v4, v5, v6}, Lcom/android/launcher3/PagedView;->setPadding(IIII)V

    .line 648
    invoke-direct {p0}, Lcom/android/launcher3/k;->if()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/android/launcher3/PagedView;->setPageSpacing(I)V

    .line 651
    sget v1, Lcom/android/launcher3/ba$j;->hotseat:I

    invoke-virtual {p1, v1}, Lcom/android/launcher3/Launcher;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/Hotseat;

    .line 652
    invoke-virtual {v1}, Lcom/android/launcher3/Hotseat;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 657
    invoke-direct {p0}, Lcom/android/launcher3/k;->ij()I

    move-result v4

    int-to-float v4, v4

    iget-object v5, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v5, v5, Lcom/android/launcher3/y;->numColumns:I

    int-to-float v5, v5

    div-float/2addr v4, v5

    .line 658
    invoke-direct {p0}, Lcom/android/launcher3/k;->ij()I

    move-result v5

    int-to-float v5, v5

    iget-object v6, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v6, v6, Lcom/android/launcher3/y;->numHotseatIcons:I

    int-to-float v6, v6

    div-float/2addr v5, v6

    sub-float/2addr v4, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    .line 659
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/4 v5, -0x1

    if-eqz v0, :cond_2

    .line 663
    iget-object v0, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/k;->vT:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/android/launcher3/k;->vV:I

    .line 666
    :goto_0
    iget-object v4, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->left:I

    if-lez v4, :cond_1

    iget v4, p0, Lcom/android/launcher3/k;->vS:I

    goto :goto_1

    :cond_1
    iget v4, p0, Lcom/android/launcher3/k;->vU:I

    :goto_1
    const/4 v6, 0x5

    .line 670
    iput v6, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 671
    iget v6, p0, Lcom/android/launcher3/k;->vP:I

    iget-object v7, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->left:I

    add-int/2addr v6, v7

    iget-object v7, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->right:I

    add-int/2addr v6, v7

    add-int/2addr v6, v4

    add-int/2addr v6, v0

    iput v6, v3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 673
    iput v5, v3, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 675
    invoke-virtual {v1}, Lcom/android/launcher3/Hotseat;->getLayout()Lcom/android/launcher3/CellLayout;

    move-result-object v5

    iget-object v6, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->left:I

    iget v7, p0, Lcom/android/launcher3/k;->vm:I

    add-int/2addr v6, v7

    add-int/2addr v6, v4

    iget-object v4, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    iget-object v7, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->right:I

    iget v8, p0, Lcom/android/launcher3/k;->vm:I

    add-int/2addr v7, v8

    add-int/2addr v7, v0

    iget v0, v2, Landroid/graphics/Rect;->bottom:I

    iget v8, p0, Lcom/android/launcher3/k;->vn:I

    add-int/2addr v0, v8

    invoke-virtual {v5, v6, v4, v7, v0}, Lcom/android/launcher3/CellLayout;->setPadding(IIII)V

    goto :goto_2

    .line 680
    :cond_2
    iget-boolean v0, p0, Lcom/android/launcher3/k;->uU:Z

    const/16 v6, 0x50

    if-eqz v0, :cond_3

    .line 682
    iput v6, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 683
    iput v5, v3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 684
    iget v0, p0, Lcom/android/launcher3/k;->vP:I

    iget-object v5, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v0, v5

    iput v0, v3, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 685
    invoke-virtual {v1}, Lcom/android/launcher3/Hotseat;->getLayout()Lcom/android/launcher3/CellLayout;

    move-result-object v0

    iget v5, v2, Landroid/graphics/Rect;->left:I

    add-int/2addr v5, v4

    iget v6, p0, Lcom/android/launcher3/k;->vm:I

    add-int/2addr v5, v6

    iget v6, p0, Lcom/android/launcher3/k;->vQ:I

    iget v7, v2, Landroid/graphics/Rect;->right:I

    add-int/2addr v4, v7

    iget v7, p0, Lcom/android/launcher3/k;->vm:I

    add-int/2addr v4, v7

    iget v7, p0, Lcom/android/launcher3/k;->vR:I

    iget-object v8, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v8, v8, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v7, v8

    iget v8, p0, Lcom/android/launcher3/k;->vn:I

    add-int/2addr v7, v8

    invoke-virtual {v0, v5, v6, v4, v7}, Lcom/android/launcher3/CellLayout;->setPadding(IIII)V

    goto :goto_2

    .line 693
    :cond_3
    iput v6, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 694
    iput v5, v3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 695
    iget v0, p0, Lcom/android/launcher3/k;->vP:I

    iget-object v5, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v0, v5

    iput v0, v3, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 696
    invoke-virtual {v1}, Lcom/android/launcher3/Hotseat;->getLayout()Lcom/android/launcher3/CellLayout;

    move-result-object v0

    iget v5, v2, Landroid/graphics/Rect;->left:I

    add-int/2addr v5, v4

    iget v6, p0, Lcom/android/launcher3/k;->vm:I

    add-int/2addr v5, v6

    iget v6, p0, Lcom/android/launcher3/k;->vQ:I

    iget v7, p0, Lcom/android/launcher3/k;->vD:I

    iget v8, p0, Lcom/android/launcher3/k;->vy:I

    sub-int/2addr v7, v8

    div-int/lit8 v7, v7, 0x2

    add-int/2addr v6, v7

    iget v7, v2, Landroid/graphics/Rect;->right:I

    add-int/2addr v4, v7

    iget v7, p0, Lcom/android/launcher3/k;->vm:I

    add-int/2addr v4, v7

    iget v7, p0, Lcom/android/launcher3/k;->vR:I

    iget-object v8, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v8, v8, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v7, v8

    iget v8, p0, Lcom/android/launcher3/k;->vn:I

    add-int/2addr v7, v8

    invoke-virtual {v0, v5, v6, v4, v7}, Lcom/android/launcher3/CellLayout;->setPadding(IIII)V

    .line 702
    :goto_2
    invoke-virtual {v1, v3}, Lcom/android/launcher3/Hotseat;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 705
    sget v0, Lcom/android/launcher3/ba$j;->page_indicator:I

    invoke-virtual {p1, v0}, Lcom/android/launcher3/Launcher;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 707
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 708
    invoke-virtual {p0}, Lcom/android/launcher3/k;->ih()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 709
    iget-object v3, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    if-lez v3, :cond_4

    .line 710
    iget-object v3, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    goto :goto_3

    .line 712
    :cond_4
    iget v3, p0, Lcom/android/launcher3/k;->vx:I

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 714
    :goto_3
    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    goto :goto_4

    :cond_5
    const/16 v2, 0x51

    .line 717
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 718
    iget v2, p0, Lcom/android/launcher3/k;->vu:I

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 719
    iget v2, p0, Lcom/android/launcher3/k;->vP:I

    iget-object v3, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v2, v3

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 721
    :goto_4
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 725
    :cond_6
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jv()Landroid/view/ViewGroup;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 727
    invoke-direct {p0, p1}, Lcom/android/launcher3/k;->a(Landroid/view/ViewGroup;)I

    move-result v0

    .line 728
    iget v1, p0, Lcom/android/launcher3/k;->vh:I

    mul-int v1, v1, v0

    add-int/lit8 v0, v0, -0x1

    .line 729
    iget v2, p0, Lcom/android/launcher3/k;->vi:I

    mul-int v0, v0, v2

    add-int/2addr v1, v0

    .line 731
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 732
    iget v2, p0, Lcom/android/launcher3/k;->vb:I

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 733
    invoke-virtual {p0}, Lcom/android/launcher3/k;->ig()I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 734
    iget-object v1, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 735
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    if-eqz p2, :cond_8

    .line 748
    iget-object p1, p0, Lcom/android/launcher3/k;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :goto_5
    if-ltz p1, :cond_8

    .line 749
    iget-object p2, p0, Lcom/android/launcher3/k;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/k$a;

    invoke-interface {p2}, Lcom/android/launcher3/k$a;->gY()V

    add-int/lit8 p1, p1, -0x1

    goto :goto_5

    :cond_8
    return-void
.end method

.method public b(Lcom/android/launcher3/k$a;)V
    .locals 1

    .line 312
    iget-object v0, p0, Lcom/android/launcher3/k;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 313
    iget-object v0, p0, Lcom/android/launcher3/k;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public d(Landroid/graphics/Rect;)V
    .locals 1

    .line 466
    iget-object v0, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    return-void
.end method

.method public e(Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .locals 7

    if-nez p1, :cond_0

    .line 516
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    .line 517
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/k;->ih()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 518
    iget-object v0, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    if-lez v0, :cond_1

    .line 519
    iget-object v0, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget v2, p0, Lcom/android/launcher3/k;->vv:I

    add-int/2addr v0, v2

    iget v2, p0, Lcom/android/launcher3/k;->vP:I

    iget v3, p0, Lcom/android/launcher3/k;->vT:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/android/launcher3/k;->vS:I

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/android/launcher3/k;->vo:I

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 526
    :cond_1
    iget v0, p0, Lcom/android/launcher3/k;->vw:I

    iget v2, p0, Lcom/android/launcher3/k;->vP:I

    iget v3, p0, Lcom/android/launcher3/k;->vV:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/android/launcher3/k;->vU:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/android/launcher3/k;->vo:I

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 533
    :cond_2
    iget v0, p0, Lcom/android/launcher3/k;->vP:I

    iget v2, p0, Lcom/android/launcher3/k;->vu:I

    add-int/2addr v0, v2

    .line 534
    iget-boolean v2, p0, Lcom/android/launcher3/k;->uU:Z

    if-eqz v2, :cond_3

    .line 537
    invoke-direct {p0}, Lcom/android/launcher3/k;->ij()I

    move-result v2

    .line 538
    invoke-direct {p0}, Lcom/android/launcher3/k;->ik()I

    move-result v3

    .line 540
    iget-object v4, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v4, v4, Lcom/android/launcher3/y;->numColumns:I

    iget v5, p0, Lcom/android/launcher3/k;->vC:I

    mul-int v4, v4, v5

    iget-object v5, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v5, v5, Lcom/android/launcher3/y;->numColumns:I

    add-int/lit8 v5, v5, -0x1

    iget v6, p0, Lcom/android/launcher3/k;->vC:I

    mul-int v5, v5, v6

    add-int/2addr v4, v5

    sub-int v4, v2, v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    int-to-float v2, v2

    const v5, 0x3e0f5c29    # 0.14f

    mul-float v2, v2, v5

    .line 542
    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    float-to-int v2, v2

    .line 544
    iget v4, p0, Lcom/android/launcher3/k;->vr:I

    sub-int/2addr v3, v4

    sub-int/2addr v3, v0

    iget-object v4, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v4, v4, Lcom/android/launcher3/y;->numRows:I

    mul-int/lit8 v4, v4, 0x2

    iget v5, p0, Lcom/android/launcher3/k;->vD:I

    mul-int v4, v4, v5

    sub-int/2addr v3, v4

    iget v4, p0, Lcom/android/launcher3/k;->vQ:I

    sub-int/2addr v3, v4

    iget v4, p0, Lcom/android/launcher3/k;->vR:I

    sub-int/2addr v3, v4

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 547
    div-int/lit8 v2, v2, 0x2

    iget v3, p0, Lcom/android/launcher3/k;->vr:I

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v3, v1

    add-int/2addr v0, v1

    invoke-virtual {p1, v2, v3, v2, v0}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 551
    :cond_3
    iget v1, p0, Lcom/android/launcher3/k;->vl:I

    iget v2, p0, Lcom/android/launcher3/k;->vr:I

    iget v3, p0, Lcom/android/launcher3/k;->vl:I

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/graphics/Rect;->set(IIII)V

    :goto_0
    return-object p1
.end method

.method public getInsets()Landroid/graphics/Rect;
    .locals 1

    .line 318
    iget-object v0, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    return-object v0
.end method

.method public ia()V
    .locals 1

    .line 470
    iget-object v0, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v0, v0, Lcom/android/launcher3/y;->numColumns:I

    iput v0, p0, Lcom/android/launcher3/k;->vY:I

    iput v0, p0, Lcom/android/launcher3/k;->vX:I

    return-void
.end method

.method public ib()Landroid/graphics/Point;
    .locals 4

    .line 475
    invoke-virtual {p0}, Lcom/android/launcher3/k;->ih()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 476
    new-instance v0, Landroid/graphics/Point;

    iget v1, p0, Lcom/android/launcher3/k;->wf:I

    iget v2, p0, Lcom/android/launcher3/k;->vc:I

    iget v3, p0, Lcom/android/launcher3/k;->vo:I

    mul-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    return-object v0

    .line 479
    :cond_0
    iget-boolean v0, p0, Lcom/android/launcher3/k;->uU:Z

    if-eqz v0, :cond_1

    .line 482
    invoke-direct {p0}, Lcom/android/launcher3/k;->ij()I

    move-result v0

    .line 485
    iget v1, p0, Lcom/android/launcher3/k;->vo:I

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v1, v1, Lcom/android/launcher3/y;->numColumns:I

    iget v2, p0, Lcom/android/launcher3/k;->vC:I

    mul-int v1, v1, v2

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v1, v1, Lcom/android/launcher3/y;->numColumns:I

    add-int/lit8 v1, v1, 0x1

    mul-int/lit8 v1, v1, 0x2

    div-int/2addr v0, v1

    iget v1, p0, Lcom/android/launcher3/k;->vo:I

    add-int/2addr v0, v1

    goto :goto_0

    .line 489
    :cond_1
    iget v0, p0, Lcom/android/launcher3/k;->vl:I

    iget-object v1, p0, Lcom/android/launcher3/k;->vp:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v0, v1

    .line 491
    :goto_0
    new-instance v1, Landroid/graphics/Point;

    iget v2, p0, Lcom/android/launcher3/k;->vb:I

    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr v2, v0

    iget v0, p0, Lcom/android/launcher3/k;->wf:I

    invoke-direct {v1, v2, v0}, Landroid/graphics/Point;-><init>(II)V

    return-object v1
.end method

.method public ic()Landroid/graphics/Point;
    .locals 4

    .line 496
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 499
    invoke-virtual {p0}, Lcom/android/launcher3/k;->id()Landroid/graphics/Point;

    move-result-object v1

    .line 500
    iget v2, p0, Lcom/android/launcher3/k;->vb:I

    iget v3, v1, Landroid/graphics/Point;->x:I

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/android/launcher3/k;->vm:I

    mul-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v3, v3, Lcom/android/launcher3/y;->numColumns:I

    invoke-static {v2, v3}, Lcom/android/launcher3/k;->n(II)I

    move-result v2

    iput v2, v0, Landroid/graphics/Point;->x:I

    .line 502
    iget v2, p0, Lcom/android/launcher3/k;->vc:I

    iget v1, v1, Landroid/graphics/Point;->y:I

    sub-int/2addr v2, v1

    iget v1, p0, Lcom/android/launcher3/k;->vn:I

    sub-int/2addr v2, v1

    iget-object v1, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v1, v1, Lcom/android/launcher3/y;->numRows:I

    invoke-static {v2, v1}, Lcom/android/launcher3/k;->o(II)I

    move-result v1

    iput v1, v0, Landroid/graphics/Point;->y:I

    return-object v0
.end method

.method public id()Landroid/graphics/Point;
    .locals 4

    const/4 v0, 0x0

    .line 508
    invoke-virtual {p0, v0}, Lcom/android/launcher3/k;->e(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v0

    .line 509
    new-instance v1, Landroid/graphics/Point;

    iget v2, v0, Landroid/graphics/Rect;->left:I

    iget v3, v0, Landroid/graphics/Rect;->right:I

    add-int/2addr v2, v3

    iget v3, v0, Landroid/graphics/Rect;->top:I

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v3, v0

    invoke-direct {v1, v2, v3}, Landroid/graphics/Point;-><init>(II)V

    return-object v1
.end method

.method public ie()Landroid/graphics/Rect;
    .locals 6

    .line 564
    invoke-virtual {p0}, Lcom/android/launcher3/k;->ih()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 566
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    iget v2, p0, Lcom/android/launcher3/k;->wf:I

    add-int/2addr v1, v2

    iget v2, p0, Lcom/android/launcher3/k;->vo:I

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    iget-object v3, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    iget v4, p0, Lcom/android/launcher3/k;->vb:I

    add-int/2addr v3, v4

    iget v4, p0, Lcom/android/launcher3/k;->vP:I

    sub-int/2addr v3, v4

    iget v4, p0, Lcom/android/launcher3/k;->vo:I

    sub-int/2addr v3, v4

    iget-object v4, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    iget v5, p0, Lcom/android/launcher3/k;->vc:I

    add-int/2addr v4, v5

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0

    .line 572
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    iget-object v2, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    iget v3, p0, Lcom/android/launcher3/k;->wf:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/android/launcher3/k;->vo:I

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    iget v4, p0, Lcom/android/launcher3/k;->vb:I

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    iget v5, p0, Lcom/android/launcher3/k;->vc:I

    add-int/2addr v4, v5

    iget v5, p0, Lcom/android/launcher3/k;->vP:I

    sub-int/2addr v4, v5

    iget v5, p0, Lcom/android/launcher3/k;->vu:I

    sub-int/2addr v4, v5

    iget v5, p0, Lcom/android/launcher3/k;->vo:I

    sub-int/2addr v4, v5

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method public ig()I
    .locals 3

    .line 594
    iget v0, p0, Lcom/android/launcher3/k;->vk:I

    .line 595
    iget v1, p0, Lcom/android/launcher3/k;->vf:I

    iget v2, p0, Lcom/android/launcher3/k;->vg:I

    invoke-static {v0, v1, v2}, Lcom/android/launcher3/bf;->c(III)I

    move-result v0

    return v0
.end method

.method public ih()Z
    .locals 1

    .line 613
    iget-boolean v0, p0, Lcom/android/launcher3/k;->uY:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/android/launcher3/k;->uX:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method ii()Z
    .locals 1

    .line 617
    invoke-virtual {p0}, Lcom/android/launcher3/k;->ih()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/android/launcher3/k;->uV:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public final il()[I
    .locals 5

    .line 787
    iget-boolean v0, p0, Lcom/android/launcher3/k;->uW:Z

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/launcher3/k;->ih()Z

    move-result v0

    if-nez v0, :cond_0

    .line 788
    new-array v0, v1, [I

    fill-array-data v0, :array_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 792
    invoke-virtual {p0, v0}, Lcom/android/launcher3/k;->e(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v0

    .line 793
    new-array v1, v1, [I

    const/4 v2, 0x0

    iget v3, v0, Landroid/graphics/Rect;->left:I

    iget-object v4, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v4

    aput v3, v1, v2

    const/4 v2, 0x1

    iget v0, v0, Landroid/graphics/Rect;->right:I

    iget-object v3, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    add-int/2addr v0, v3

    aput v0, v1, v2

    return-object v1

    nop

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public im()Z
    .locals 1

    .line 797
    iget-object v0, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget-object v0, v0, Lcom/android/launcher3/y;->yV:Lcom/android/launcher3/k;

    if-eq p0, v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget-object v0, v0, Lcom/android/launcher3/y;->yW:Lcom/android/launcher3/k;

    if-eq p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public in()I
    .locals 2

    .line 809
    iget v0, p0, Lcom/android/launcher3/k;->vW:I

    iget v1, p0, Lcom/android/launcher3/k;->wc:I

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    return v0
.end method

.method public n(F)Z
    .locals 5

    .line 801
    iget-object v0, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/k;->vo:I

    int-to-float v0, v0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 802
    :goto_0
    iget-object v3, p0, Lcom/android/launcher3/k;->wg:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    if-nez v3, :cond_1

    iget v3, p0, Lcom/android/launcher3/k;->uZ:I

    iget v4, p0, Lcom/android/launcher3/k;->vo:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    cmpl-float p1, p1, v3

    if-lez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 803
    :goto_1
    invoke-virtual {p0}, Lcom/android/launcher3/k;->im()Z

    move-result v3

    if-nez v3, :cond_2

    if-nez v0, :cond_3

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :cond_3
    :goto_2
    return v1
.end method
