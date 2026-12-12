.class public Lcom/android/launcher3/y;
.super Ljava/lang/Object;
.source "InvariantDeviceProfile.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "InvariantDeviceProfile"

.field private static yB:F = 60.0f

.field private static final yC:F = 48.0f

.field private static yD:F = 3.0f

.field private static yE:F = 5.0f

.field private static yF:F = 100000.0f

.field public static final yG:I = 0x1

.field public static final yH:I = 0x2

.field public static final yI:I = 0x3

.field public static final yJ:I = 0x4

.field public static final yK:I = 0x5

.field public static final yL:I = 0x6


# instance fields
.field defaultLayoutId:I

.field demoModeLayoutId:I

.field public gridSizeId:I

.field minAllAppsPredictionColumns:I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field name:Ljava/lang/String;

.field public numColumns:I

.field public numFolderColumns:I

.field public numFolderRows:I

.field public numHotseatIcons:I

.field public numRows:I

.field yM:F

.field yN:F

.field public yO:F

.field public yP:F

.field public yQ:I

.field public yR:I

.field public yS:F

.field public yT:F

.field public yU:F

.field public yV:Lcom/android/launcher3/k;

.field public yW:Lcom/android/launcher3/k;

.field public yX:Landroid/graphics/Point;

.field public yY:Landroid/graphics/Point;

.field public yZ:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 100
    iput v0, p0, Lcom/android/launcher3/y;->yT:F

    .line 101
    iput v0, p0, Lcom/android/launcher3/y;->yU:F

    return-void
.end method

.method constructor <init>(ILjava/lang/String;IIIIFFFII)V
    .locals 1

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 100
    iput v0, p0, Lcom/android/launcher3/y;->yT:F

    .line 101
    iput v0, p0, Lcom/android/launcher3/y;->yU:F

    .line 149
    iput p1, p0, Lcom/android/launcher3/y;->gridSizeId:I

    .line 150
    iput-object p2, p0, Lcom/android/launcher3/y;->name:Ljava/lang/String;

    .line 151
    iput p3, p0, Lcom/android/launcher3/y;->numRows:I

    .line 152
    iput p4, p0, Lcom/android/launcher3/y;->numColumns:I

    .line 153
    iput p5, p0, Lcom/android/launcher3/y;->numFolderRows:I

    .line 154
    iput p6, p0, Lcom/android/launcher3/y;->numFolderColumns:I

    .line 155
    iput p7, p0, Lcom/android/launcher3/y;->yO:F

    .line 156
    iput p8, p0, Lcom/android/launcher3/y;->yP:F

    .line 157
    iput p9, p0, Lcom/android/launcher3/y;->yS:F

    .line 158
    iput p10, p0, Lcom/android/launcher3/y;->numHotseatIcons:I

    .line 159
    iput p11, p0, Lcom/android/launcher3/y;->defaultLayoutId:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 13
    .annotation build Landroid/annotation/TargetApi;
        value = 0x17
    .end annotation

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 100
    iput v0, p0, Lcom/android/launcher3/y;->yT:F

    .line 101
    iput v0, p0, Lcom/android/launcher3/y;->yU:F

    const-string v1, "window"

    .line 164
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    .line 165
    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    .line 166
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 167
    invoke-virtual {v1, v2}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 169
    new-instance v11, Landroid/graphics/Point;

    invoke-direct {v11}, Landroid/graphics/Point;-><init>()V

    .line 170
    new-instance v12, Landroid/graphics/Point;

    invoke-direct {v12}, Landroid/graphics/Point;-><init>()V

    .line 171
    invoke-virtual {v1, v11, v12}, Landroid/view/Display;->getCurrentSizeRange(Landroid/graphics/Point;Landroid/graphics/Point;)V

    .line 173
    iget v3, v2, Landroid/util/DisplayMetrics;->densityDpi:I

    iput v3, p0, Lcom/android/launcher3/y;->yZ:I

    .line 175
    iget v3, v11, Landroid/graphics/Point;->x:I

    iget v4, v11, Landroid/graphics/Point;->y:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v3, v2}, Lcom/android/launcher3/bf;->a(ILandroid/util/DisplayMetrics;)F

    move-result v3

    iput v3, p0, Lcom/android/launcher3/y;->yM:F

    .line 176
    iget v3, v12, Landroid/graphics/Point;->x:I

    iget v4, v12, Landroid/graphics/Point;->y:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v3, v2}, Lcom/android/launcher3/bf;->a(ILandroid/util/DisplayMetrics;)F

    move-result v3

    iput v3, p0, Lcom/android/launcher3/y;->yN:F

    .line 180
    invoke-virtual {p0, p1}, Lcom/android/launcher3/y;->P(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v3

    .line 181
    invoke-static {p1}, Lcom/mimikko/common/utils/h;->cv(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "settings_key_desktop_grid_size_id"

    const/4 v6, 0x2

    .line 182
    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    if-gtz v5, :cond_0

    const/4 v5, 0x2

    .line 184
    :cond_0
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/launcher3/y;

    .line 185
    iget v7, v6, Lcom/android/launcher3/y;->gridSizeId:I

    if-ne v5, v7, :cond_1

    goto :goto_0

    :cond_2
    const/4 v6, 0x0

    :goto_0
    if-nez v6, :cond_3

    .line 191
    iget v3, p0, Lcom/android/launcher3/y;->yM:F

    iget v5, p0, Lcom/android/launcher3/y;->yN:F

    .line 192
    invoke-virtual {p0, p1}, Lcom/android/launcher3/y;->Q(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v6

    .line 191
    invoke-virtual {p0, v3, v5, v6}, Lcom/android/launcher3/y;->a(FFLjava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v3

    .line 193
    iget v5, p0, Lcom/android/launcher3/y;->yM:F

    iget v6, p0, Lcom/android/launcher3/y;->yN:F

    invoke-virtual {p0, v5, v6, v3}, Lcom/android/launcher3/y;->b(FFLjava/util/ArrayList;)Lcom/android/launcher3/y;

    const/4 v5, 0x0

    .line 194
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lcom/android/launcher3/y;

    :cond_3
    const-string v3, "settings_key_desktop_icon_size_scale"

    const/16 v5, 0x64

    .line 197
    invoke-interface {v4, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    int-to-float v3, v3

    const/high16 v7, 0x42c80000    # 100.0f

    div-float/2addr v3, v7

    .line 198
    iput v3, p0, Lcom/android/launcher3/y;->yT:F

    .line 199
    iget v3, p0, Lcom/android/launcher3/y;->yT:F

    const/4 v8, 0x0

    cmpg-float v3, v3, v8

    if-gtz v3, :cond_4

    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_4
    iget v3, p0, Lcom/android/launcher3/y;->yT:F

    :goto_1
    iput v3, p0, Lcom/android/launcher3/y;->yT:F

    const-string v3, "settings_key_desktop_icon_text_size_scale"

    .line 200
    invoke-interface {v4, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v7

    .line 201
    iput v3, p0, Lcom/android/launcher3/y;->yU:F

    .line 202
    iget v3, p0, Lcom/android/launcher3/y;->yU:F

    cmpg-float v3, v3, v8

    if-gtz v3, :cond_5

    goto :goto_2

    :cond_5
    iget v0, p0, Lcom/android/launcher3/y;->yU:F

    :goto_2
    iput v0, p0, Lcom/android/launcher3/y;->yU:F

    .line 204
    iget v0, v6, Lcom/android/launcher3/y;->numRows:I

    iput v0, p0, Lcom/android/launcher3/y;->numRows:I

    .line 205
    iget v0, v6, Lcom/android/launcher3/y;->numColumns:I

    iput v0, p0, Lcom/android/launcher3/y;->numColumns:I

    .line 206
    iget v0, v6, Lcom/android/launcher3/y;->numHotseatIcons:I

    iput v0, p0, Lcom/android/launcher3/y;->numHotseatIcons:I

    .line 207
    iget v0, v6, Lcom/android/launcher3/y;->defaultLayoutId:I

    iput v0, p0, Lcom/android/launcher3/y;->defaultLayoutId:I

    .line 208
    iget v0, v6, Lcom/android/launcher3/y;->demoModeLayoutId:I

    iput v0, p0, Lcom/android/launcher3/y;->demoModeLayoutId:I

    .line 209
    iget v0, v6, Lcom/android/launcher3/y;->numFolderRows:I

    iput v0, p0, Lcom/android/launcher3/y;->numFolderRows:I

    .line 210
    iget v0, v6, Lcom/android/launcher3/y;->numFolderColumns:I

    iput v0, p0, Lcom/android/launcher3/y;->numFolderColumns:I

    .line 212
    iget v0, v6, Lcom/android/launcher3/y;->yO:F

    iput v0, p0, Lcom/android/launcher3/y;->yO:F

    .line 213
    iget v0, v6, Lcom/android/launcher3/y;->yP:F

    cmpl-float v0, v0, v8

    if-lez v0, :cond_6

    iget v0, v6, Lcom/android/launcher3/y;->yP:F

    goto :goto_3

    :cond_6
    iget v0, p0, Lcom/android/launcher3/y;->yO:F

    :goto_3
    iput v0, p0, Lcom/android/launcher3/y;->yP:F

    .line 214
    iget v0, v6, Lcom/android/launcher3/y;->yS:F

    iput v0, p0, Lcom/android/launcher3/y;->yS:F

    .line 216
    iget v0, p0, Lcom/android/launcher3/y;->yO:F

    invoke-static {v0, v2}, Lcom/android/launcher3/bf;->a(FLandroid/util/DisplayMetrics;)I

    move-result v0

    int-to-float v0, v0

    iget v3, p0, Lcom/android/launcher3/y;->yT:F

    mul-float v0, v0, v3

    float-to-int v0, v0

    iput v0, p0, Lcom/android/launcher3/y;->yQ:I

    .line 217
    iget v0, p0, Lcom/android/launcher3/y;->yQ:I

    invoke-direct {p0, v0}, Lcom/android/launcher3/y;->Y(I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/y;->yR:I

    .line 221
    invoke-direct {p0, p1, v2}, Lcom/android/launcher3/y;->a(Landroid/content/Context;Landroid/util/DisplayMetrics;)V

    .line 223
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 224
    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 227
    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v2, v0, Landroid/graphics/Point;->y:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 228
    iget v2, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 230
    new-instance v2, Lcom/android/launcher3/k;

    const/4 v10, 0x1

    move-object v3, v2

    move-object v4, p1

    move-object v5, p0

    move-object v6, v11

    move-object v7, v12

    move v8, v0

    move v9, v1

    invoke-direct/range {v3 .. v10}, Lcom/android/launcher3/k;-><init>(Landroid/content/Context;Lcom/android/launcher3/y;Landroid/graphics/Point;Landroid/graphics/Point;IIZ)V

    iput-object v2, p0, Lcom/android/launcher3/y;->yV:Lcom/android/launcher3/k;

    .line 232
    new-instance v2, Lcom/android/launcher3/k;

    const/4 v10, 0x0

    move-object v3, v2

    move v8, v1

    move v9, v0

    invoke-direct/range {v3 .. v10}, Lcom/android/launcher3/k;-><init>(Landroid/content/Context;Lcom/android/launcher3/y;Landroid/graphics/Point;Landroid/graphics/Point;IIZ)V

    iput-object v2, p0, Lcom/android/launcher3/y;->yW:Lcom/android/launcher3/k;

    .line 237
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    const/16 v2, 0x2d0

    if-lt p1, v2, :cond_7

    .line 238
    new-instance p1, Landroid/graphics/Point;

    int-to-float v2, v0

    .line 239
    invoke-static {v0, v1}, Lcom/android/launcher3/y;->q(II)F

    move-result v3

    mul-float v2, v2, v3

    float-to-int v2, v2

    invoke-direct {p1, v2, v0}, Landroid/graphics/Point;-><init>(II)V

    iput-object p1, p0, Lcom/android/launcher3/y;->yX:Landroid/graphics/Point;

    goto :goto_4

    .line 242
    :cond_7
    new-instance p1, Landroid/graphics/Point;

    mul-int/lit8 v2, v1, 0x2

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-direct {p1, v2, v0}, Landroid/graphics/Point;-><init>(II)V

    iput-object p1, p0, Lcom/android/launcher3/y;->yX:Landroid/graphics/Point;

    .line 244
    :goto_4
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1, v1, v0}, Landroid/graphics/Point;-><init>(II)V

    iput-object p1, p0, Lcom/android/launcher3/y;->yY:Landroid/graphics/Point;

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/y;)V
    .locals 15

    move-object/from16 v0, p1

    .line 123
    iget-object v1, v0, Lcom/android/launcher3/y;->name:Ljava/lang/String;

    iget v2, v0, Lcom/android/launcher3/y;->yM:F

    iget v3, v0, Lcom/android/launcher3/y;->yN:F

    iget v4, v0, Lcom/android/launcher3/y;->numRows:I

    iget v5, v0, Lcom/android/launcher3/y;->numColumns:I

    iget v6, v0, Lcom/android/launcher3/y;->numFolderRows:I

    iget v7, v0, Lcom/android/launcher3/y;->numFolderColumns:I

    iget v8, v0, Lcom/android/launcher3/y;->minAllAppsPredictionColumns:I

    iget v9, v0, Lcom/android/launcher3/y;->yO:F

    iget v10, v0, Lcom/android/launcher3/y;->yP:F

    iget v11, v0, Lcom/android/launcher3/y;->yS:F

    iget v12, v0, Lcom/android/launcher3/y;->numHotseatIcons:I

    iget v13, v0, Lcom/android/launcher3/y;->defaultLayoutId:I

    iget v14, v0, Lcom/android/launcher3/y;->demoModeLayoutId:I

    move-object v0, p0

    invoke-direct/range {v0 .. v14}, Lcom/android/launcher3/y;-><init>(Ljava/lang/String;FFIIIIIFFFIII)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;FFIIIIIFFFIII)V
    .locals 1

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 100
    iput v0, p0, Lcom/android/launcher3/y;->yT:F

    .line 101
    iput v0, p0, Lcom/android/launcher3/y;->yU:F

    .line 131
    iput-object p1, p0, Lcom/android/launcher3/y;->name:Ljava/lang/String;

    .line 132
    iput p2, p0, Lcom/android/launcher3/y;->yM:F

    .line 133
    iput p3, p0, Lcom/android/launcher3/y;->yN:F

    .line 134
    iput p4, p0, Lcom/android/launcher3/y;->numRows:I

    .line 135
    iput p5, p0, Lcom/android/launcher3/y;->numColumns:I

    .line 136
    iput p6, p0, Lcom/android/launcher3/y;->numFolderRows:I

    .line 137
    iput p7, p0, Lcom/android/launcher3/y;->numFolderColumns:I

    .line 138
    iput p8, p0, Lcom/android/launcher3/y;->minAllAppsPredictionColumns:I

    .line 139
    iput p9, p0, Lcom/android/launcher3/y;->yO:F

    .line 140
    iput p10, p0, Lcom/android/launcher3/y;->yP:F

    .line 141
    iput p11, p0, Lcom/android/launcher3/y;->yS:F

    .line 142
    iput p12, p0, Lcom/android/launcher3/y;->numHotseatIcons:I

    .line 143
    iput p13, p0, Lcom/android/launcher3/y;->defaultLayoutId:I

    .line 144
    iput p14, p0, Lcom/android/launcher3/y;->demoModeLayoutId:I

    return-void
.end method

.method private Y(I)I
    .locals 5

    const/4 v0, 0x7

    .line 324
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    .line 335
    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    const/16 v2, 0x280

    :goto_0
    if-ltz v1, :cond_1

    const/high16 v3, 0x42400000    # 48.0f

    .line 336
    aget v4, v0, v1

    int-to-float v4, v4

    mul-float v4, v4, v3

    const/high16 v3, 0x43200000    # 160.0f

    div-float/2addr v4, v3

    int-to-float v3, p1

    cmpl-float v3, v4, v3

    if-ltz v3, :cond_0

    .line 339
    aget v2, v0, v1

    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_1
    return v2

    :array_0
    .array-data 4
        0x78
        0xa0
        0xd5
        0xf0
        0x140
        0x1e0
        0x280
    .end array-data
.end method

.method private a(FFFFF)F
    .locals 2

    .line 433
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/launcher3/y;->dist(FFFF)F

    move-result p1

    const/4 p2, 0x0

    .line 434
    invoke-static {p1, p2}, Ljava/lang/Float;->compare(FF)I

    move-result p2

    if-nez p2, :cond_0

    const/high16 p1, 0x7f800000    # Float.POSITIVE_INFINITY

    return p1

    .line 437
    :cond_0
    sget p2, Lcom/android/launcher3/y;->yF:F

    float-to-double p2, p2

    float-to-double v0, p1

    float-to-double p4, p5

    invoke-static {v0, v1, p4, p5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p4

    invoke-static {p2, p3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p2, p4

    double-to-float p1, p2

    return p1
.end method

.method private a(Landroid/content/Context;Landroid/util/DisplayMetrics;)V
    .locals 0

    .line 352
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/au;->b(Landroid/content/pm/PackageManager;)Lcom/android/launcher3/au;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 354
    invoke-virtual {p1, p0, p2}, Lcom/android/launcher3/au;->a(Lcom/android/launcher3/y;Landroid/util/DisplayMetrics;)V

    :cond_0
    return-void
.end method

.method private a(Lcom/android/launcher3/y;)V
    .locals 2

    .line 403
    iget v0, p0, Lcom/android/launcher3/y;->yO:F

    iget v1, p1, Lcom/android/launcher3/y;->yO:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/android/launcher3/y;->yO:F

    .line 404
    iget v0, p0, Lcom/android/launcher3/y;->yP:F

    iget v1, p1, Lcom/android/launcher3/y;->yP:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/android/launcher3/y;->yP:F

    .line 405
    iget v0, p0, Lcom/android/launcher3/y;->yS:F

    iget p1, p1, Lcom/android/launcher3/y;->yS:F

    add-float/2addr v0, p1

    iput v0, p0, Lcom/android/launcher3/y;->yS:F

    return-void
.end method

.method private o(F)Lcom/android/launcher3/y;
    .locals 1

    .line 409
    iget v0, p0, Lcom/android/launcher3/y;->yO:F

    mul-float v0, v0, p1

    iput v0, p0, Lcom/android/launcher3/y;->yO:F

    .line 410
    iget v0, p0, Lcom/android/launcher3/y;->yP:F

    mul-float v0, v0, p1

    iput v0, p0, Lcom/android/launcher3/y;->yP:F

    .line 411
    iget v0, p0, Lcom/android/launcher3/y;->yS:F

    mul-float v0, v0, p1

    iput v0, p0, Lcom/android/launcher3/y;->yS:F

    return-object p0
.end method

.method private static q(II)F
    .locals 0

    int-to-float p0, p0

    int-to-float p1, p1

    div-float/2addr p0, p1

    const p1, 0x3e9d89d7

    mul-float p0, p0, p1

    const p1, 0x3f80fc10

    add-float/2addr p0, p1

    return p0
.end method


# virtual methods
.method P(Landroid/content/Context;)Ljava/util/ArrayList;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/y;",
            ">;"
        }
    .end annotation

    .annotation build Lio/reactivex/annotations/NonNull;
    .end annotation

    .line 249
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 250
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/android/launcher3/ba$t;->custom_device_profiles:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_2

    .line 251
    :try_start_1
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v3

    .line 254
    :goto_0
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_0

    .line 255
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v5

    if-le v5, v3, :cond_2

    :cond_0
    const/4 v5, 0x1

    if-eq v4, v5, :cond_2

    const/4 v5, 0x2

    if-ne v4, v5, :cond_1

    const-string v4, "profile"

    .line 256
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 258
    invoke-static {v1}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v4

    sget-object v5, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile:[I

    move-object/from16 v6, p1

    .line 257
    invoke-virtual {v6, v4, v5}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v4

    .line 259
    sget v5, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_gridSizeId:I

    const/4 v7, 0x0

    invoke-virtual {v4, v5, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v9

    .line 260
    sget v5, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_numRows:I

    invoke-virtual {v4, v5, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v11

    .line 261
    sget v5, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_numColumns:I

    invoke-virtual {v4, v5, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v12

    .line 262
    sget v5, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_iconDefSize:I

    const/4 v8, 0x0

    invoke-virtual {v4, v5, v8}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v15

    .line 263
    new-instance v5, Lcom/android/launcher3/y;

    sget v10, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_name:I

    .line 265
    invoke-virtual {v4, v10}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v10

    sget v13, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_numFolderRows:I

    .line 268
    invoke-virtual {v4, v13, v11}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v13

    sget v14, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_numFolderColumns:I

    .line 269
    invoke-virtual {v4, v14, v12}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v14

    sget v2, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_landscapeIconSize:I

    .line 271
    invoke-virtual {v4, v2, v15}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v16

    sget v2, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_iconTextSize:I

    .line 272
    invoke-virtual {v4, v2, v8}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v17

    sget v2, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_numHotseatIcons:I

    .line 273
    invoke-virtual {v4, v2, v12}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v18

    sget v2, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_defaultLayoutId:I

    .line 274
    invoke-virtual {v4, v2, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v19

    move-object v8, v5

    invoke-direct/range {v8 .. v19}, Lcom/android/launcher3/y;-><init>(ILjava/lang/String;IIIIFFFII)V

    .line 263
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 275
    invoke-virtual {v4}, Landroid/content/res/TypedArray;->recycle()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_1
    move-object/from16 v6, p1

    goto :goto_0

    :cond_2
    if-eqz v1, :cond_3

    .line 278
    :try_start_2
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_2} :catch_2

    :cond_3
    return-object v0

    :catchall_0
    move-exception v0

    move-object v2, v0

    const/4 v3, 0x0

    goto :goto_1

    :catch_0
    move-exception v0

    move-object v2, v0

    .line 250
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    move-object v3, v2

    move-object v2, v0

    :goto_1
    if-eqz v1, :cond_5

    if-eqz v3, :cond_4

    .line 278
    :try_start_4
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_2

    :catch_1
    move-exception v0

    move-object v1, v0

    :try_start_5
    invoke-virtual {v3, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_4
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    :cond_5
    :goto_2
    throw v2
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    move-exception v0

    .line 279
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method Q(Landroid/content/Context;)Ljava/util/ArrayList;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/y;",
            ">;"
        }
    .end annotation

    .line 285
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 286
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/android/launcher3/ba$t;->device_profiles:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_2

    .line 287
    :try_start_1
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v3

    .line 290
    :goto_0
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_0

    .line 291
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v5

    if-le v5, v3, :cond_2

    :cond_0
    const/4 v5, 0x1

    if-eq v4, v5, :cond_2

    const/4 v5, 0x2

    if-ne v4, v5, :cond_1

    const-string v4, "profile"

    .line 292
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 294
    invoke-static {v1}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v4

    sget-object v5, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile:[I

    move-object/from16 v6, p1

    .line 293
    invoke-virtual {v6, v4, v5}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v4

    .line 295
    sget v5, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_numRows:I

    const/4 v7, 0x0

    invoke-virtual {v4, v5, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v12

    .line 296
    sget v5, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_numColumns:I

    invoke-virtual {v4, v5, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v13

    .line 297
    sget v5, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_iconDefSize:I

    const/4 v8, 0x0

    invoke-virtual {v4, v5, v8}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v5

    .line 298
    new-instance v15, Lcom/android/launcher3/y;

    sget v9, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_name:I

    .line 299
    invoke-virtual {v4, v9}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    sget v10, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_minWidthDps:I

    .line 300
    invoke-virtual {v4, v10, v8}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v10

    sget v11, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_minHeightDps:I

    .line 301
    invoke-virtual {v4, v11, v8}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v11

    sget v14, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_numFolderRows:I

    .line 304
    invoke-virtual {v4, v14, v12}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v14

    sget v2, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_numFolderColumns:I

    .line 305
    invoke-virtual {v4, v2, v13}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    sget v7, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_minAllAppsPredictionColumns:I

    .line 306
    invoke-virtual {v4, v7, v13}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v16

    sget v7, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_landscapeIconSize:I

    .line 308
    invoke-virtual {v4, v7, v5}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v18

    sget v7, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_iconTextSize:I

    .line 309
    invoke-virtual {v4, v7, v8}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v19

    sget v7, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_numHotseatIcons:I

    .line 310
    invoke-virtual {v4, v7, v13}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v20

    sget v7, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_defaultLayoutId:I

    const/4 v8, 0x0

    .line 311
    invoke-virtual {v4, v7, v8}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v21

    sget v7, Lcom/android/launcher3/ba$s;->InvariantDeviceProfile_demoModeLayoutId:I

    .line 312
    invoke-virtual {v4, v7, v8}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v22

    move-object v8, v15

    move-object v7, v15

    move v15, v2

    move/from16 v17, v5

    invoke-direct/range {v8 .. v22}, Lcom/android/launcher3/y;-><init>(Ljava/lang/String;FFIIIIIFFFIII)V

    .line 298
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 313
    invoke-virtual {v4}, Landroid/content/res/TypedArray;->recycle()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_0

    :cond_1
    move-object/from16 v6, p1

    goto/16 :goto_0

    :cond_2
    if-eqz v1, :cond_3

    .line 316
    :try_start_2
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_2} :catch_2

    :cond_3
    return-object v0

    :catchall_0
    move-exception v0

    move-object v2, v0

    const/4 v3, 0x0

    goto :goto_1

    :catch_0
    move-exception v0

    move-object v2, v0

    .line 286
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    move-object v3, v2

    move-object v2, v0

    :goto_1
    if-eqz v1, :cond_5

    if-eqz v3, :cond_4

    .line 316
    :try_start_4
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_2

    :catch_1
    move-exception v0

    move-object v1, v0

    :try_start_5
    invoke-virtual {v3, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_4
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    :cond_5
    :goto_2
    throw v2
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    move-exception v0

    .line 317
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public R(Landroid/content/Context;)Lcom/android/launcher3/k;
    .locals 0

    .line 429
    iget-object p1, p0, Lcom/android/launcher3/y;->yW:Lcom/android/launcher3/k;

    return-object p1
.end method

.method public Z(I)Z
    .locals 1

    .line 423
    invoke-virtual {p0}, Lcom/android/launcher3/y;->iP()I

    move-result v0

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method a(FFLjava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FF",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/y;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/y;",
            ">;"
        }
    .end annotation

    .line 372
    new-instance v0, Lcom/android/launcher3/y$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/launcher3/y$1;-><init>(Lcom/android/launcher3/y;FF)V

    invoke-static {p3, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object p3
.end method

.method b(FFLjava/util/ArrayList;)Lcom/android/launcher3/y;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FF",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/y;",
            ">;)",
            "Lcom/android/launcher3/y;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 387
    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/y;

    .line 388
    iget v2, v1, Lcom/android/launcher3/y;->yM:F

    iget v3, v1, Lcom/android/launcher3/y;->yN:F

    invoke-virtual {p0, p1, p2, v2, v3}, Lcom/android/launcher3/y;->dist(FFFF)F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-nez v2, :cond_0

    return-object v1

    .line 392
    :cond_0
    new-instance v1, Lcom/android/launcher3/y;

    invoke-direct {v1}, Lcom/android/launcher3/y;-><init>()V

    .line 393
    :goto_0
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    int-to-float v2, v0

    sget v4, Lcom/android/launcher3/y;->yD:F

    cmpg-float v2, v2, v4

    if-gez v2, :cond_1

    .line 394
    new-instance v2, Lcom/android/launcher3/y;

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/y;

    invoke-direct {v2, v4}, Lcom/android/launcher3/y;-><init>(Lcom/android/launcher3/y;)V

    .line 395
    iget v8, v2, Lcom/android/launcher3/y;->yM:F

    iget v9, v2, Lcom/android/launcher3/y;->yN:F

    sget v10, Lcom/android/launcher3/y;->yE:F

    move-object v5, p0

    move v6, p1

    move v7, p2

    invoke-direct/range {v5 .. v10}, Lcom/android/launcher3/y;->a(FFFFF)F

    move-result v4

    add-float/2addr v3, v4

    .line 397
    invoke-direct {v2, v4}, Lcom/android/launcher3/y;->o(F)Lcom/android/launcher3/y;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/android/launcher3/y;->a(Lcom/android/launcher3/y;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/high16 p1, 0x3f800000    # 1.0f

    div-float/2addr p1, v3

    .line 399
    invoke-direct {v1, p1}, Lcom/android/launcher3/y;->o(F)Lcom/android/launcher3/y;

    move-result-object p1

    return-object p1
.end method

.method dist(FFFF)F
    .locals 2

    sub-float/2addr p3, p1

    float-to-double v0, p3

    sub-float/2addr p4, p2

    float-to-double p1, p4

    .line 360
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide p1

    double-to-float p1, p1

    return p1
.end method

.method public iP()I
    .locals 1

    .line 419
    iget v0, p0, Lcom/android/launcher3/y;->numHotseatIcons:I

    div-int/lit8 v0, v0, 0x2

    return v0
.end method
