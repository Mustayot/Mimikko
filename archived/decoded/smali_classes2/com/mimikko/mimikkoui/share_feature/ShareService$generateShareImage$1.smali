.class final Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$1;
.super Ljava/lang/Object;
.source "ShareService.kt"

# interfaces
.implements Lio/reactivex/functions/Function;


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
        "R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "TT;TR;>;"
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
        "\u0000\u000e\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    aMD = {
        "<anonymous>",
        "",
        "it",
        "Landroid/graphics/Bitmap;",
        "apply"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic $appContext:Landroid/content/Context;

.field final synthetic $bgs:[I

.field final synthetic $bitmap:Landroid/graphics/Bitmap;

.field final synthetic $fileName:Ljava/lang/String;

.field final synthetic $minHeight:I

.field final synthetic $offset:Landroid/graphics/Rect;

.field final synthetic this$0:Lcom/mimikko/mimikkoui/share_feature/ShareService;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/share_feature/ShareService;Landroid/content/Context;Landroid/graphics/Bitmap;Landroid/graphics/Rect;ILjava/lang/String;[I)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$1;->this$0:Lcom/mimikko/mimikkoui/share_feature/ShareService;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$1;->$appContext:Landroid/content/Context;

    iput-object p3, p0, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$1;->$bitmap:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$1;->$offset:Landroid/graphics/Rect;

    iput p5, p0, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$1;->$minHeight:I

    iput-object p6, p0, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$1;->$fileName:Ljava/lang/String;

    iput-object p7, p0, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$1;->$bgs:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 28
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$1;->apply(Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final apply(Landroid/graphics/Bitmap;)Ljava/lang/String;
    .locals 8
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/ckb;
    .end annotation

    const-string v0, "it"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    iget-object v1, p0, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$1;->this$0:Lcom/mimikko/mimikkoui/share_feature/ShareService;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$1;->$appContext:Landroid/content/Context;

    const-string p1, "appContext"

    invoke-static {v2, p1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$1;->$bitmap:Landroid/graphics/Bitmap;

    iget-object v4, p0, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$1;->$offset:Landroid/graphics/Rect;

    iget v5, p0, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$1;->$minHeight:I

    iget-object v6, p0, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$1;->$fileName:Ljava/lang/String;

    iget-object v7, p0, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$1;->$bgs:[I

    invoke-static/range {v1 .. v7}, Lcom/mimikko/mimikkoui/share_feature/ShareService;->access$generateImage(Lcom/mimikko/mimikkoui/share_feature/ShareService;Landroid/content/Context;Landroid/graphics/Bitmap;Landroid/graphics/Rect;ILjava/lang/String;[I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
