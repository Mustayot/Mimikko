.class public Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/AttacherImageView;
.super Landroid/support/v7/widget/AppCompatImageView;
.source "AttacherImageView.java"


# instance fields
.field private cGV:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Landroid/support/v7/widget/AppCompatImageView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2}, Landroid/support/v7/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public setAttacher(Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/AttacherImageView;->cGV:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    return-void
.end method

.method public setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 34
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 35
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/AttacherImageView;->cGV:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    if-eqz p1, :cond_0

    .line 36
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/AttacherImageView;->cGV:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->update()V

    :cond_0
    return-void
.end method
