.class public Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;
.super Landroid/support/v7/app/AppCompatActivity;
.source "DurbanActivity.java"


# static fields
.field private static final cHO:I = 0x1


# instance fields
.field private cDJ:Ljava/lang/String;

.field private cHP:I

.field private cHQ:I

.field private cHR:I

.field private cHS:I

.field private cHT:[F

.field private cHU:[I

.field private cHV:Landroid/graphics/Bitmap$CompressFormat;

.field private cHW:I

.field private cHX:Ljava/lang/String;

.field private cHY:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cHZ:Lcom/mimikko/mimikkoui/photo_process/durban/Controller;

.field private cIa:Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;

.field private cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

.field private cIc:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cId:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;

.field private cIe:Landroid/view/View$OnClickListener;

.field private cIf:Ldef/bdl;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 53
    invoke-direct {p0}, Landroid/support/v7/app/AppCompatActivity;-><init>()V

    .line 199
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$1;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cId:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;

    .line 254
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$2;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$2;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIe:Landroid/view/View$OnClickListener;

    .line 366
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$3;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$3;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIf:Ldef/bdl;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIa:Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;

    return-object p0
.end method

.method private arA()V
    .locals 3

    .line 387
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "AlbumCrop.KEY_OUTPUT_IMAGE_LIST"

    .line 388
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIc:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    const/4 v1, 0x0

    .line 389
    invoke-virtual {p0, v1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->setResult(ILandroid/content/Intent;)V

    .line 390
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->finish()V

    return-void
.end method

.method private ars()V
    .locals 2

    .line 135
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 136
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    const/high16 v1, -0x80000000

    .line 138
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 139
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHP:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 140
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHQ:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    :cond_0
    return-void
.end method

.method private art()V
    .locals 6

    .line 155
    sget v0, Ldef/bbg$h;->durban_toolbar:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;

    .line 156
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;->getTitleTextView()Landroid/widget/TextView;

    move-result-object v1

    sget v2, Ldef/bbg$n;->durban_title_crop:I

    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    sget v1, Ldef/bbg$h;->crop_view:I

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIa:Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;

    .line 158
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;->getBackImageView()Landroid/widget/ImageView;

    move-result-object v1

    new-instance v2, Lcom/mimikko/mimikkoui/photo_process/durban/-$$Lambda$DurbanActivity$jhoRHT-zI_eYXVAntEQU_Ybik9s;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/photo_process/durban/-$$Lambda$DurbanActivity$jhoRHT-zI_eYXVAntEQU_Ybik9s;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 161
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;->getMenuImageView()Landroid/widget/ImageView;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/photo_process/durban/-$$Lambda$DurbanActivity$82t_uYyloaOcLumzlzziIgMlgbY;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/photo_process/durban/-$$Lambda$DurbanActivity$82t_uYyloaOcLumzlzziIgMlgbY;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 164
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIa:Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;->getCropImageView()Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    .line 165
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHX:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->setOutputDirectory(Ljava/lang/String;)V

    .line 166
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cId:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->setTransformImageListener(Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;)V

    .line 167
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHS:I

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v2, :cond_1

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHS:I

    if-ne v1, v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->setScaleEnabled(Z)V

    .line 168
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHS:I

    const/4 v5, 0x2

    if-eq v1, v2, :cond_3

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHS:I

    if-ne v1, v5, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    goto :goto_3

    :cond_3
    :goto_2
    const/4 v1, 0x1

    :goto_3
    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->setRotateEnabled(Z)V

    .line 170
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    invoke-virtual {v0, v3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->setMaxBitmapSize(I)V

    .line 171
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->setMaxScaleMultiplier(F)V

    .line 172
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->setImageToWrapCropBoundsAnimDuration(J)V

    .line 175
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIa:Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;->getOverlayView()Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;

    move-result-object v0

    .line 176
    invoke-virtual {v0, v3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->setFreestyleCropMode(I)V

    .line 177
    sget v1, Ldef/bbg$e;->durban_CropDimmed:I

    invoke-static {p0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->setDimmedColor(I)V

    .line 178
    invoke-virtual {v0, v3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->setCircleDimmedLayer(Z)V

    .line 179
    invoke-virtual {v0, v4}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->setShowCropFrame(Z)V

    .line 180
    sget v1, Ldef/bbg$e;->durban_CropFrameLine:I

    invoke-static {p0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->setCropFrameColor(I)V

    .line 181
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ldef/bbg$f;->durban_dp_1:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->setCropFrameStrokeWidth(I)V

    .line 182
    invoke-virtual {v0, v4}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->setShowCropGrid(Z)V

    .line 183
    invoke-virtual {v0, v5}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->setCropGridRowCount(I)V

    .line 184
    invoke-virtual {v0, v5}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->setCropGridColumnCount(I)V

    .line 185
    sget v1, Ldef/bbg$e;->durban_CropGridLine:I

    invoke-static {p0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->setCropGridColor(I)V

    .line 186
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ldef/bbg$f;->durban_dp_1:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/OverlayView;->setCropGridStrokeWidth(I)V

    .line 189
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHT:[F

    aget v0, v0, v3

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_4

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHT:[F

    aget v0, v0, v4

    cmpl-float v0, v0, v1

    if-lez v0, :cond_4

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHT:[F

    aget v1, v1, v3

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHT:[F

    aget v2, v2, v4

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->setTargetAspectRatio(F)V

    goto :goto_4

    .line 190
    :cond_4
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->setTargetAspectRatio(F)V

    .line 193
    :goto_4
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHU:[I

    aget v0, v0, v3

    if-lez v0, :cond_5

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHU:[I

    aget v0, v0, v4

    if-lez v0, :cond_5

    .line 194
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHU:[I

    aget v1, v1, v3

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->setMaxResultImageSizeX(I)V

    .line 195
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHU:[I

    aget v1, v1, v4

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->setMaxResultImageSizeY(I)V

    :cond_5
    return-void
.end method

.method private aru()V
    .locals 10

    .line 223
    sget v0, Ldef/bbg$h;->iv_controller_root:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 225
    sget v1, Ldef/bbg$h;->tv_controller_title_rotation:I

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 226
    sget v2, Ldef/bbg$h;->layout_controller_rotation_left:I

    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 227
    sget v3, Ldef/bbg$h;->layout_controller_rotation_right:I

    invoke-virtual {p0, v3}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 228
    sget v4, Ldef/bbg$h;->tv_controller_title_scale:I

    invoke-virtual {p0, v4}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 229
    sget v5, Ldef/bbg$h;->layout_controller_scale_big:I

    invoke-virtual {p0, v5}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 230
    sget v6, Ldef/bbg$h;->layout_controller_scale_small:I

    invoke-virtual {p0, v6}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v6

    .line 232
    iget-object v7, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHZ:Lcom/mimikko/mimikkoui/photo_process/durban/Controller;

    invoke-virtual {v7}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->isEnable()Z

    move-result v7

    const/4 v8, 0x0

    const/16 v9, 0x8

    if-eqz v7, :cond_0

    const/4 v7, 0x0

    goto :goto_0

    :cond_0
    const/16 v7, 0x8

    :goto_0
    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    .line 234
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHZ:Lcom/mimikko/mimikkoui/photo_process/durban/Controller;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->arm()Z

    move-result v0

    const/4 v7, 0x4

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    const/4 v0, 0x4

    :goto_1
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 235
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHZ:Lcom/mimikko/mimikkoui/photo_process/durban/Controller;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->arl()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    goto :goto_2

    :cond_2
    const/16 v0, 0x8

    :goto_2
    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 236
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHZ:Lcom/mimikko/mimikkoui/photo_process/durban/Controller;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->arl()Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    goto :goto_3

    :cond_3
    const/16 v0, 0x8

    :goto_3
    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 237
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHZ:Lcom/mimikko/mimikkoui/photo_process/durban/Controller;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->aro()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v7, 0x0

    :cond_4
    invoke-virtual {v4, v7}, Landroid/view/View;->setVisibility(I)V

    .line 238
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHZ:Lcom/mimikko/mimikkoui/photo_process/durban/Controller;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->arn()Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x0

    goto :goto_4

    :cond_5
    const/16 v0, 0x8

    :goto_4
    invoke-virtual {v5, v0}, Landroid/view/View;->setVisibility(I)V

    .line 239
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHZ:Lcom/mimikko/mimikkoui/photo_process/durban/Controller;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->arn()Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_5

    :cond_6
    const/16 v8, 0x8

    :goto_5
    invoke-virtual {v6, v8}, Landroid/view/View;->setVisibility(I)V

    .line 241
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHZ:Lcom/mimikko/mimikkoui/photo_process/durban/Controller;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->arm()Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHZ:Lcom/mimikko/mimikkoui/photo_process/durban/Controller;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->aro()Z

    move-result v0

    if-nez v0, :cond_7

    .line 242
    sget v0, Ldef/bbg$h;->layout_controller_title_root:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/view/View;->setVisibility(I)V

    .line 243
    :cond_7
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHZ:Lcom/mimikko/mimikkoui/photo_process/durban/Controller;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->arl()Z

    move-result v0

    if-nez v0, :cond_8

    .line 244
    invoke-virtual {v1, v9}, Landroid/view/View;->setVisibility(I)V

    .line 245
    :cond_8
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHZ:Lcom/mimikko/mimikkoui/photo_process/durban/Controller;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->arn()Z

    move-result v0

    if-nez v0, :cond_9

    .line 246
    invoke-virtual {v4, v9}, Landroid/view/View;->setVisibility(I)V

    .line 248
    :cond_9
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIe:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 249
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIe:Landroid/view/View$OnClickListener;

    invoke-virtual {v3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 250
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIe:Landroid/view/View$OnClickListener;

    invoke-virtual {v5, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 251
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIe:Landroid/view/View$OnClickListener;

    invoke-virtual {v6, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private arv()V
    .locals 1

    .line 280
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->arw()V

    const/4 v0, 0x1

    .line 281
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->nc(I)V

    return-void
.end method

.method private arw()V
    .locals 2

    .line 288
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->getCurrentAngle()F

    move-result v1

    neg-float v1, v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->bp(F)V

    .line 289
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->setImageToWrapCropBounds()V

    return-void
.end method

.method private arx()V
    .locals 2

    .line 330
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHY:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    .line 331
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHY:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 332
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHY:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 334
    :try_start_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->setImagePath(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 336
    :catch_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->arv()V

    goto :goto_0

    .line 338
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIc:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_1

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->arz()V

    goto :goto_0

    .line 339
    :cond_1
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->arA()V

    goto :goto_0

    :cond_2
    const-string v0, "Durban"

    const-string v1, "The file list is empty."

    .line 341
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->arA()V

    :goto_0
    return-void
.end method

.method private ary()V
    .locals 4

    .line 363
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHV:Landroid/graphics/Bitmap$CompressFormat;

    iget v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHW:I

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIf:Ldef/bdl;

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->a(Landroid/graphics/Bitmap$CompressFormat;ILdef/bdl;)V

    return-void
.end method

.method private arz()V
    .locals 3

    .line 380
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "AlbumCrop.KEY_OUTPUT_IMAGE_LIST"

    .line 381
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIc:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    const/4 v1, -0x1

    .line 382
    invoke-virtual {p0, v1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->setResult(ILandroid/content/Intent;)V

    .line 383
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->finish()V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->arv()V

    return-void
.end method

.method private synthetic bR(Landroid/view/View;)V
    .locals 0

    .line 162
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->ary()V

    return-void
.end method

.method private synthetic bS(Landroid/view/View;)V
    .locals 0

    .line 159
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->arA()V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)Ljava/util/ArrayList;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIc:Ljava/util/ArrayList;

    return-object p0
.end method

.method public static synthetic lambda$82t_uYyloaOcLumzlzziIgMlgbY(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->bR(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$jhoRHT-zI_eYXVAntEQU_Ybik9s(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->bS(Landroid/view/View;)V

    return-void
.end method

.method private nc(I)V
    .locals 4

    .line 293
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0x17

    if-lt v0, v3, :cond_1

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 294
    invoke-static {p0, v0}, Landroid/support/v4/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 296
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    new-array v1, v1, [I

    aput v2, v1, v2

    invoke-virtual {p0, p1, v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    goto :goto_0

    :cond_0
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    .line 301
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, p1}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_0

    :cond_1
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 307
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    new-array v1, v1, [I

    aput v2, v1, v2

    invoke-virtual {p0, p1, v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    :goto_0
    return-void
.end method

.method private o(Landroid/content/Intent;)V
    .locals 2

    .line 103
    sget v0, Ldef/bbg$e;->durban_ColorPrimary:I

    invoke-static {p0, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHP:I

    .line 104
    sget v0, Ldef/bbg$e;->durban_ColorPrimary:I

    invoke-static {p0, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHR:I

    .line 105
    sget v0, Ldef/bbg$e;->durban_ColorPrimaryBlack:I

    invoke-static {p0, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHQ:I

    const-string v0, "AlbumCrop.KEY_INPUT_STATUS_COLOR"

    .line 107
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHP:I

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHP:I

    const-string v0, "AlbumCrop.KEY_INPUT_TOOLBAR_COLOR"

    .line 108
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHR:I

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHR:I

    const-string v0, "AlbumCrop.KEY_INPUT_NAVIGATION_COLOR"

    .line 109
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHQ:I

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHQ:I

    const-string v0, "AlbumCrop.KEY_INPUT_TITLE"

    .line 110
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cDJ:Ljava/lang/String;

    .line 111
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cDJ:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Ldef/bbg$n;->durban_title_crop:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cDJ:Ljava/lang/String;

    :cond_0
    const-string v0, "AlbumCrop.KEY_INPUT_GESTURE"

    const/4 v1, 0x3

    .line 113
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHS:I

    const-string v0, "AlbumCrop.KEY_INPUT_ASPECT_RATIO"

    .line 114
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getFloatArrayExtra(Ljava/lang/String;)[F

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHT:[F

    .line 115
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHT:[F

    const/4 v1, 0x2

    if-nez v0, :cond_1

    new-array v0, v1, [F

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHT:[F

    :cond_1
    const-string v0, "AlbumCrop.KEY_INPUT_MAX_WIDTH_HEIGHT"

    .line 116
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHU:[I

    .line 117
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHU:[I

    if-nez v0, :cond_2

    new-array v0, v1, [I

    fill-array-data v0, :array_1

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHU:[I

    :cond_2
    const-string v0, "AlbumCrop.KEY_INPUT_COMPRESS_FORMAT"

    const/4 v1, 0x0

    .line 120
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 121
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    goto :goto_0

    :cond_3
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    :goto_0
    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHV:Landroid/graphics/Bitmap$CompressFormat;

    const-string v0, "AlbumCrop.KEY_INPUT_COMPRESS_QUALITY"

    const/16 v1, 0x5a

    .line 122
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHW:I

    const-string v0, "AlbumCrop.KEY_INPUT_DIRECTORY"

    .line 124
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHX:Ljava/lang/String;

    .line 125
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHX:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHX:Ljava/lang/String;

    :cond_4
    const-string v0, "AlbumCrop.KEY_INPUT_PATH_ARRAY"

    .line 126
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHY:Ljava/util/ArrayList;

    const-string v0, "AlbumCrop.KEY_INPUT_CONTROLLER"

    .line 128
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHZ:Lcom/mimikko/mimikkoui/photo_process/durban/Controller;

    .line 129
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHZ:Lcom/mimikko/mimikkoui/photo_process/durban/Controller;

    if-nez p1, :cond_5

    invoke-static {}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->ark()Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->arp()Lcom/mimikko/mimikkoui/photo_process/durban/Controller;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cHZ:Lcom/mimikko/mimikkoui/photo_process/durban/Controller;

    .line 131
    :cond_5
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIc:Ljava/util/ArrayList;

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x1f4
        0x1f4
    .end array-data
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 81
    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 82
    invoke-static {p0}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/a;->W(Landroid/app/Activity;)V

    .line 83
    invoke-static {}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->arq()Lcom/mimikko/mimikkoui/photo_process/durban/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/b;->getLocale()Ljava/util/Locale;

    move-result-object p1

    .line 84
    invoke-static {p0, p1}, Ldef/bdv;->a(Landroid/content/Context;Ljava/util/Locale;)Landroid/content/Context;

    .line 86
    sget p1, Ldef/bbg$k;->durban_activity_photobox:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->setContentView(I)V

    .line 87
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 89
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->o(Landroid/content/Intent;)V

    .line 90
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->ars()V

    .line 91
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->art()V

    .line 92
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->aru()V

    .line 93
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->arv()V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 348
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    sget v1, Ldef/bbg$l;->durban_menu_activity:I

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0
    .param p2    # [Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # [I
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 p2, 0x1

    if-eq p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 318
    aget p1, p3, p1

    if-nez p1, :cond_1

    .line 319
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->arx()V

    goto :goto_0

    :cond_1
    const-string p1, "Durban"

    const-string p2, "Storage device permission is denied."

    .line 321
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->arA()V

    :goto_0
    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 98
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onStop()V

    .line 99
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->cIb:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->asa()V

    :cond_0
    return-void
.end method
