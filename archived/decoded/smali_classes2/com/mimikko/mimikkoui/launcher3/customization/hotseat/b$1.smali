.class Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b$1;
.super Ljava/lang/Object;
.source "MimikkoHotseatPresenter.java"

# interfaces
.implements Ldef/ays$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cqI:Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b$1;->cqI:Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bb(F)V
    .locals 3

    .line 61
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b$1;->cqI:Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;->a(Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;)Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/a;

    move-result-object v0

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/a;->getLayout()Lcom/android/launcher3/CellLayout;

    move-result-object v0

    .line 62
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b$1;->cqI:Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;->a(Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;)Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/a;

    move-result-object v1

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/a;->getHotSeatHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, p1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/CellLayout;->setY(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v2, p1, v1

    if-gez v2, :cond_0

    .line 63
    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getVisibility()I

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x0

    .line 64
    invoke-virtual {v0, p1}, Lcom/android/launcher3/CellLayout;->setVisibility(I)V

    goto :goto_0

    :cond_0
    cmpl-float p1, p1, v1

    if-ltz p1, :cond_1

    .line 65
    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getVisibility()I

    move-result p1

    const/16 v1, 0x8

    if-eq p1, v1, :cond_1

    .line 66
    invoke-virtual {v0, v1}, Lcom/android/launcher3/CellLayout;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public h(Lcom/android/launcher3/CellLayout;)Z
    .locals 0

    .line 56
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->hy()Z

    move-result p1

    return p1
.end method
