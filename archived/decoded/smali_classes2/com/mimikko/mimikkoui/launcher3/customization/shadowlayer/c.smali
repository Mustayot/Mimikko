.class public Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/c;
.super Ljava/lang/Object;
.source "ShadowLayerPresenter.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ShadowLayerPresenter"


# instance fields
.field private crS:Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/a;

.field private final crT:I

.field private final crU:I


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/a;)V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x3e8

    .line 13
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/c;->crT:I

    const/16 v0, 0xb4

    .line 14
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/c;->crU:I

    .line 17
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/c;->crS:Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/a;

    return-void
.end method


# virtual methods
.method public setAlpha(F)V
    .locals 2

    .line 21
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/c;->crS:Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/a;->getAnimationDrawable()Landroid/graphics/drawable/ColorDrawable;

    move-result-object v0

    const/high16 v1, 0x43340000    # 180.0f

    mul-float p1, p1, v1

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/ColorDrawable;->setAlpha(I)V

    return-void
.end method
