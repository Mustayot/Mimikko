.class public Lcom/mimikko/user/function/feedback/list/b;
.super Ljava/lang/Object;
.source "HttpFeedbackPage.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field content:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .annotation runtime Ldef/zt;
        value = "content"
    .end annotation
.end field

.field dph:I
    .annotation runtime Ldef/zt;
        value = "totalPages"
    .end annotation
.end field

.field dpi:I
    .annotation runtime Ldef/zt;
        value = "totalElements"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
