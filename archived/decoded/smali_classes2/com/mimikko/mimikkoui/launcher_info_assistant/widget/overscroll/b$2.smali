.class Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b$2;
.super Ljava/lang/Object;
.source "MimikkoViewDragHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cxS:Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;)V
    .locals 0

    .line 326
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b$2;->cxS:Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 329
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b$2;->cxS:Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;->setDragState(I)V

    return-void
.end method
