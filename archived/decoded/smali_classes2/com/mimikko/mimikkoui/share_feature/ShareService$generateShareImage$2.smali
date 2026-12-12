.class final Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$2;
.super Ljava/lang/Object;
.source "ShareService.kt"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/share_feature/ShareService;->generateShareImage(Landroid/content/Context;Landroid/graphics/Bitmap;Landroid/graphics/Rect;ILjava/lang/String;[ILcom/mimikko/mimikkoui/share_service/IResultCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Consumer<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xd
    }
    aMB = {
        0x1,
        0x0,
        0x3
    }
    aMC = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u00012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    aMD = {
        "<anonymous>",
        "",
        "it",
        "",
        "accept"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic $callback:Lcom/mimikko/mimikkoui/share_service/IResultCallback;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/share_service/IResultCallback;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$2;->$callback:Lcom/mimikko/mimikkoui/share_service/IResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic accept(Ljava/lang/Object;)V
    .locals 0

    .line 28
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$2;->accept(Ljava/lang/String;)V

    return-void
.end method

.method public final accept(Ljava/lang/String;)V
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 49
    iget-object v0, p0, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$2;->$callback:Lcom/mimikko/mimikkoui/share_service/IResultCallback;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/share_service/IResultCallback;->onResult(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
