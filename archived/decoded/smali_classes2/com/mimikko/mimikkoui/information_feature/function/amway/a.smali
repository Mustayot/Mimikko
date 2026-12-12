.class public Lcom/mimikko/mimikkoui/information_feature/function/amway/a;
.super Ljava/lang/Object;
.source "SimpleDailyAmwayModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;
    }
.end annotation


# instance fields
.field private page:I
    .annotation runtime Ldef/zt;
        value = "page"
    .end annotation
.end field

.field private rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;",
            ">;"
        }
    .end annotation

    .annotation runtime Ldef/zt;
        value = "rows"
    .end annotation
.end field

.field private total:I
    .annotation runtime Ldef/zt;
        value = "total"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getRows()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;",
            ">;"
        }
    .end annotation

    .line 97
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/a;->rows:Ljava/util/List;

    return-object v0
.end method
