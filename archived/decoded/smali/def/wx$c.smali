.class Ldef/wx$c;
.super Ljava/lang/Object;
.source "SwipeItemMangerImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/wx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "c"
.end annotation


# instance fields
.field final synthetic aPJ:Ldef/wx;

.field aPK:Ldef/wx$a;

.field aPL:Ldef/wx$b;

.field position:I


# direct methods
.method constructor <init>(Ldef/wx;ILdef/wx$b;Ldef/wx$a;)V
    .locals 0

    .line 167
    iput-object p1, p0, Ldef/wx$c;->aPJ:Ldef/wx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 168
    iput-object p3, p0, Ldef/wx$c;->aPL:Ldef/wx$b;

    .line 169
    iput-object p4, p0, Ldef/wx$c;->aPK:Ldef/wx$a;

    .line 170
    iput p2, p0, Ldef/wx$c;->position:I

    return-void
.end method
