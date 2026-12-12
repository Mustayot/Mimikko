.class public Lcom/mimikko/user/beans/HttpValue;
.super Ljava/lang/Object;
.source "HttpValue.java"


# instance fields
.field private Value:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 12
    iget v0, p0, Lcom/mimikko/user/beans/HttpValue;->Value:I

    return v0
.end method

.method public setValue(I)V
    .locals 0

    .line 16
    iput p1, p0, Lcom/mimikko/user/beans/HttpValue;->Value:I

    return-void
.end method
