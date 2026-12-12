.class Lcom/mimikko/mimikkoui/photo_process/album/fragment/a$2;
.super Ljava/lang/Object;
.source "NoFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->y(Landroid/graphics/drawable/Drawable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cEF:Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;)V
    .locals 0

    .line 186
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a$2;->cEF:Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 189
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a$2;->cEF:Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->aqB()Z

    move-result p1

    if-nez p1, :cond_0

    .line 190
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a$2;->cEF:Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->finish()V

    :cond_0
    return-void
.end method
