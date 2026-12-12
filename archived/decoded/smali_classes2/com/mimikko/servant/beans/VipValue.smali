.class public Lcom/mimikko/servant/beans/VipValue;
.super Ljava/lang/Object;
.source "VipValue.java"


# instance fields
.field private value:Z
    .annotation runtime Ldef/zt;
        value = "Value"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isValue()Z
    .locals 1

    .line 15
    iget-boolean v0, p0, Lcom/mimikko/servant/beans/VipValue;->value:Z

    return v0
.end method

.method public setValue(Z)V
    .locals 0

    .line 19
    iput-boolean p1, p0, Lcom/mimikko/servant/beans/VipValue;->value:Z

    return-void
.end method
