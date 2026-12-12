.class Lcom/mimikko/user/function/main/a$b;
.super Ljava/lang/Object;
.source "MinePageFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/function/main/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation


# instance fields
.field public bVH:I

.field public iconResId:I

.field public path:Ljava/lang/String;


# direct methods
.method public constructor <init>(IILjava/lang/String;)V
    .locals 0

    .line 567
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 568
    iput p1, p0, Lcom/mimikko/user/function/main/a$b;->iconResId:I

    .line 569
    iput p2, p0, Lcom/mimikko/user/function/main/a$b;->bVH:I

    .line 570
    iput-object p3, p0, Lcom/mimikko/user/function/main/a$b;->path:Ljava/lang/String;

    return-void
.end method
