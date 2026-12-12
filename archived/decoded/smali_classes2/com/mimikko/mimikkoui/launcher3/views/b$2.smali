.class Lcom/mimikko/mimikkoui/launcher3/views/b$2;
.super Ljava/lang/Object;
.source "ViewDragHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/views/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cuO:Lcom/mimikko/mimikkoui/launcher3/views/b;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/views/b;)V
    .locals 0

    .line 344
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b$2;->cuO:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 347
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b$2;->cuO:Lcom/mimikko/mimikkoui/launcher3/views/b;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->setDragState(I)V

    return-void
.end method
