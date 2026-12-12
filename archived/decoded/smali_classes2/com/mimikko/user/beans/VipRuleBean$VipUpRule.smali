.class public Lcom/mimikko/user/beans/VipRuleBean$VipUpRule;
.super Ljava/lang/Object;
.source "VipRuleBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/beans/VipRuleBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VipUpRule"
.end annotation


# instance fields
.field public maxProcess:I
    .annotation runtime Ldef/zt;
        value = "MaxProcess"
    .end annotation
.end field

.field public process:I
    .annotation runtime Ldef/zt;
        value = "Process"
    .end annotation
.end field

.field public remark:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Remark"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
