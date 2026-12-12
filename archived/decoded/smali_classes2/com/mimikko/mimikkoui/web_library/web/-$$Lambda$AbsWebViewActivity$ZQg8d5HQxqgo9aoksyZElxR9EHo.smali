.class public final synthetic Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$ZQg8d5HQxqgo9aoksyZElxR9EHo;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$ZQg8d5HQxqgo9aoksyZElxR9EHo;->f$0:Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$ZQg8d5HQxqgo9aoksyZElxR9EHo;->f$0:Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->lambda$ZQg8d5HQxqgo9aoksyZElxR9EHo(Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method
