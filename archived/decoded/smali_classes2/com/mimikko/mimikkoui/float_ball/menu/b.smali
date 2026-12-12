.class public Lcom/mimikko/mimikkoui/float_ball/menu/b;
.super Ljava/lang/Object;
.source "FloatMenuItem.java"


# instance fields
.field private chx:I
    .annotation build Landroid/support/annotation/DrawableRes;
    .end annotation
.end field

.field private name:Ljava/lang/String;

.field private type:I


# direct methods
.method public constructor <init>(ILjava/lang/String;I)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/b;->chx:I

    .line 19
    iput-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/b;->name:Ljava/lang/String;

    .line 20
    iput p3, p0, Lcom/mimikko/mimikkoui/float_ball/menu/b;->type:I

    return-void
.end method


# virtual methods
.method public ahg()I
    .locals 1

    .line 25
    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/b;->chx:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/b;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .line 42
    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/b;->type:I

    return v0
.end method

.method public kY(I)V
    .locals 0

    .line 29
    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/b;->chx:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/b;->name:Ljava/lang/String;

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 46
    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/b;->type:I

    return-void
.end method
