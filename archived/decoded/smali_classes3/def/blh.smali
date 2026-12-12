.class public Ldef/blh;
.super Ljava/lang/Object;
.source "FeedbackCommentModel.java"

# interfaces
.implements Lcom/mimikko/user/function/feedback/detail/a;


# instance fields
.field public content:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "body"
    .end annotation
.end field

.field public createTime:J
    .annotation runtime Ldef/zt;
        value = "createTime"
    .end annotation
.end field

.field public dnA:Z
    .annotation runtime Ldef/zt;
        value = "isUser"
    .end annotation
.end field

.field public dnB:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Ldef/zt;
        value = "attachment"
    .end annotation
.end field

.field public dnC:Ljava/lang/CharSequence;

.field public dnD:Ljava/lang/String;

.field public id:I
    .annotation runtime Ldef/zt;
        value = "id"
    .end annotation
.end field

.field public updateTime:J
    .annotation runtime Ldef/zt;
        value = "updateTime"
    .end annotation
.end field

.field public userName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
