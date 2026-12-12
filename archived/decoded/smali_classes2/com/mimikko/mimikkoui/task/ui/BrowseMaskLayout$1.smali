.class Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$1;
.super Ljava/lang/Object;
.source "BrowseMaskLayout.java"

# interfaces
.implements Landroid/support/v4/view/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cB(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cPT:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$1;->cPT:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 3

    const-string v0, "BrowseMaskLayout"

    .line 89
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " onPageScrollStateChanged = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 1

    const-string p2, "BrowseMaskLayout"

    .line 76
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " onPageScrolled = "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onPageSelected(I)V
    .locals 3

    const-string v0, "BrowseMaskLayout"

    .line 81
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " onPageSelected = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$1;->cPT:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPS:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$a;

    if-eqz v0, :cond_0

    .line 83
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$1;->cPT:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPS:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$a;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$a;->nz(I)V

    :cond_0
    return-void
.end method
