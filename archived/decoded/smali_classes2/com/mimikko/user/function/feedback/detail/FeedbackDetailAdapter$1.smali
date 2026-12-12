.class Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter$1;
.super Lcom/chad/library/adapter/base/util/MultiTypeDelegate;
.source "FeedbackDetailAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/util/MultiTypeDelegate<",
        "Lcom/mimikko/user/function/feedback/detail/a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dnz:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter$1;->dnz:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;

    invoke-direct {p0}, Lcom/chad/library/adapter/base/util/MultiTypeDelegate;-><init>()V

    return-void
.end method


# virtual methods
.method protected a(Lcom/mimikko/user/function/feedback/detail/a;)I
    .locals 0

    .line 38
    instance-of p1, p1, Ldef/bli;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method protected synthetic getItemType(Ljava/lang/Object;)I
    .locals 0

    .line 35
    check-cast p1, Lcom/mimikko/user/function/feedback/detail/a;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter$1;->a(Lcom/mimikko/user/function/feedback/detail/a;)I

    move-result p1

    return p1
.end method
