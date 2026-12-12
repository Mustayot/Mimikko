.class Ldef/azi$3;
.super Ljava/lang/Object;
.source "ServantViewProxy.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/servant_service/IServantBindViewCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/azi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ctG:Ldef/azi;


# direct methods
.method constructor <init>(Ldef/azi;)V
    .locals 0

    .line 277
    iput-object p1, p0, Ldef/azi$3;->ctG:Ldef/azi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public overlayTouchLock(I)V
    .locals 3

    .line 281
    iget-object v0, p0, Ldef/azi$3;->ctG:Ldef/azi;

    invoke-static {v0}, Ldef/azi;->b(Ldef/azi;)Lcom/mimikko/mimikkoui/launcher3/customization/a;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Ldef/azi$3;->ctG:Ldef/azi;

    invoke-static {v0}, Ldef/azi;->c(Ldef/azi;)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 285
    :cond_0
    iget-object v0, p0, Ldef/azi$3;->ctG:Ldef/azi;

    invoke-static {v0}, Ldef/azi;->b(Ldef/azi;)Lcom/mimikko/mimikkoui/launcher3/customization/a;

    move-result-object v0

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->setNeedFreeTouch(Z)V

    if-ne p1, v1, :cond_2

    .line 287
    iget-object p1, p0, Ldef/azi$3;->ctG:Ldef/azi;

    invoke-static {p1}, Ldef/azi;->c(Ldef/azi;)Lcom/android/launcher3/CellLayout;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/CellLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto :goto_1

    .line 289
    :cond_2
    iget-object p1, p0, Ldef/azi$3;->ctG:Ldef/azi;

    invoke-static {p1}, Ldef/azi;->c(Ldef/azi;)Lcom/android/launcher3/CellLayout;

    move-result-object p1

    iget-object v0, p0, Ldef/azi$3;->ctG:Ldef/azi;

    invoke-static {v0}, Ldef/azi;->b(Ldef/azi;)Lcom/mimikko/mimikkoui/launcher3/customization/a;

    move-result-object v0

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getOnLongClickListener()Landroid/view/View$OnLongClickListener;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/CellLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :goto_1
    return-void

    :cond_3
    :goto_2
    return-void
.end method
