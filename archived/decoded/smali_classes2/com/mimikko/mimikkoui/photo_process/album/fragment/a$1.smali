.class Lcom/mimikko/mimikkoui/photo_process/album/fragment/a$1;
.super Ljava/lang/Object;
.source "NoFragment.java"

# interfaces
.implements Landroid/support/v7/widget/Toolbar$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->a(Landroid/support/v7/widget/Toolbar;)V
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

    .line 162
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a$1;->cEF:Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a$1;->cEF:Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method
