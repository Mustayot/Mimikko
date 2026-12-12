.class Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity$1;
.super Ljava/lang/Object;
.source "BaseSkinActivity.java"

# interfaces
.implements Ldef/bjh;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->aeq()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cYM:Landroid/view/View;

.field final synthetic cYN:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;Landroid/view/View;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity$1;->cYN:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity$1;->cYM:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public H(Landroid/graphics/Bitmap;)V
    .locals 3

    .line 95
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity$1;->cYN:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity$1;->cYM:Landroid/view/View;

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    invoke-static {v0, v1, p1, v2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;Landroid/view/View;Landroid/graphics/Bitmap;I)V

    return-void
.end method

.method public iA(Ljava/lang/String;)V
    .locals 2

    .line 101
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity$1;->cYN:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity$1;->cYN:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/bic$m;->skin_apply_error:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    .line 102
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity$1;->cYN:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;)V

    .line 103
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity$1;->cYN:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/bja;->gz(Landroid/content/Context;)V

    return-void
.end method
