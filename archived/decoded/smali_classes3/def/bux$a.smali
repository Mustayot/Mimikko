.class public Ldef/bux$a;
.super Ldef/bui;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bux;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field a:F

.field dMD:Ldef/bux;

.field final synthetic dME:Ldef/bux;


# direct methods
.method public constructor <init>(Ldef/bux;Ldef/bux;)V
    .locals 0

    iput-object p1, p0, Ldef/bux$a;->dME:Ldef/bux;

    invoke-direct {p0}, Ldef/bui;-><init>()V

    iput-object p2, p0, Ldef/bux$a;->dMD:Ldef/bux;

    return-void
.end method


# virtual methods
.method public aLP()F
    .locals 1

    iget v0, p0, Ldef/bux$a;->a:F

    return v0
.end method

.method public bA(F)V
    .locals 0

    iput p1, p0, Ldef/bux$a;->a:F

    return-void
.end method
