.class public Lcom/mimikko/mimikkoui/photo_process/durban/model/c;
.super Ljava/lang/Object;
.source "ImageState.java"


# instance fields
.field private LK:F

.field private cIY:Landroid/graphics/RectF;

.field private cIZ:Landroid/graphics/RectF;

.field private cJa:F


# direct methods
.method public constructor <init>(Landroid/graphics/RectF;Landroid/graphics/RectF;FF)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/c;->cIY:Landroid/graphics/RectF;

    .line 32
    iput-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/c;->cIZ:Landroid/graphics/RectF;

    .line 33
    iput p3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/c;->LK:F

    .line 34
    iput p4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/c;->cJa:F

    return-void
.end method


# virtual methods
.method public arS()Landroid/graphics/RectF;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/c;->cIY:Landroid/graphics/RectF;

    return-object v0
.end method

.method public arT()Landroid/graphics/RectF;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/c;->cIZ:Landroid/graphics/RectF;

    return-object v0
.end method

.method public getCurrentAngle()F
    .locals 1

    .line 50
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/c;->cJa:F

    return v0
.end method

.method public getCurrentScale()F
    .locals 1

    .line 46
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/c;->LK:F

    return v0
.end method
