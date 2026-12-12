.class public Lcom/mimikko/mimikkoui/eyeshield/setting/a;
.super Ljava/lang/Object;
.source "TempModeModel.java"


# instance fields
.field public bVG:I

.field public bVH:I

.field public bVI:I

.field public bVJ:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static n(IIII)Lcom/mimikko/mimikkoui/eyeshield/setting/a;
    .locals 1

    .line 16
    new-instance v0, Lcom/mimikko/mimikkoui/eyeshield/setting/a;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/eyeshield/setting/a;-><init>()V

    .line 17
    iput p0, v0, Lcom/mimikko/mimikkoui/eyeshield/setting/a;->bVG:I

    .line 18
    iput p1, v0, Lcom/mimikko/mimikkoui/eyeshield/setting/a;->bVH:I

    .line 19
    iput p2, v0, Lcom/mimikko/mimikkoui/eyeshield/setting/a;->bVI:I

    .line 20
    iput p3, v0, Lcom/mimikko/mimikkoui/eyeshield/setting/a;->bVJ:I

    return-object v0
.end method
