.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;
.super Ljava/lang/Object;
.source "Dock.java"


# instance fields
.field private isConfirm:Z

.field private isSeleted:Z

.field private resId:I

.field private type:I


# direct methods
.method public constructor <init>(Lcom/mimikko/common/config/enums/Docks;Z)V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    invoke-virtual {p1}, Lcom/mimikko/common/config/enums/Docks;->getType()I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->type:I

    .line 29
    invoke-virtual {p1}, Lcom/mimikko/common/config/enums/Docks;->getResId()I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->resId:I

    .line 30
    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->isSeleted:Z

    .line 31
    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->isConfirm:Z

    return-void
.end method


# virtual methods
.method public getResId()I
    .locals 1

    .line 43
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->resId:I

    return v0
.end method

.method public getType()I
    .locals 1

    .line 35
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->type:I

    return v0
.end method

.method public isConfirm()Z
    .locals 1

    .line 20
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->isConfirm:Z

    return v0
.end method

.method public isSeleted()Z
    .locals 1

    .line 51
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->isSeleted:Z

    return v0
.end method

.method public setConfirm(Z)V
    .locals 0

    .line 24
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->isConfirm:Z

    return-void
.end method

.method public setResId(I)V
    .locals 0

    .line 47
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->resId:I

    return-void
.end method

.method public setSeleted(Z)V
    .locals 0

    .line 55
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->isSeleted:Z

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 39
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->type:I

    return-void
.end method
