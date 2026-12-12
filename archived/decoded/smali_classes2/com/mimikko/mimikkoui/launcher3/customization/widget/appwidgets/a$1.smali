.class Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a$1;
.super Ljava/lang/Object;
.source "MimikkoSpecAppWidgetManager.java"

# interfaces
.implements Lcom/android/launcher3/i;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->a(Ldef/ayy;)Lcom/android/launcher3/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic csq:Ldef/ayy;

.field final synthetic csr:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;Ldef/ayy;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a$1;->csr:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a$1;->csq:Ldef/ayy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getIcon()I
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a$1;->csq:Ldef/ayy;

    iget v0, v0, Ldef/ayy;->iconResId:I

    return v0
.end method

.method public getLabel()Ljava/lang/String;
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a$1;->csq:Ldef/ayy;

    iget-object v0, v0, Ldef/ayy;->label:Ljava/lang/String;

    return-object v0
.end method

.method public hR()I
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a$1;->csq:Ldef/ayy;

    iget v0, v0, Ldef/ayy;->csK:I

    return v0
.end method

.method public hS()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public hT()I
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a$1;->csq:Ldef/ayy;

    iget v0, v0, Ldef/ayy;->spanX:I

    return v0
.end method

.method public hU()I
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a$1;->csq:Ldef/ayy;

    iget v0, v0, Ldef/ayy;->spanY:I

    return v0
.end method

.method public hV()I
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a$1;->csq:Ldef/ayy;

    iget v0, v0, Ldef/ayy;->zf:I

    return v0
.end method

.method public hW()I
    .locals 1

    .line 132
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a$1;->csq:Ldef/ayy;

    iget v0, v0, Ldef/ayy;->zg:I

    return v0
.end method

.method public hX()I
    .locals 1

    .line 137
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a$1;->csq:Ldef/ayy;

    iget v0, v0, Ldef/ayy;->resizeMode:I

    return v0
.end method

.method public hY()I
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a$1;->csq:Ldef/ayy;

    iget v0, v0, Ldef/ayy;->csM:I

    return v0
.end method
