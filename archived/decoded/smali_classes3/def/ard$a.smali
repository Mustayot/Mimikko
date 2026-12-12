.class public Ldef/ard$a;
.super Ljava/lang/Object;
.source "APS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# instance fields
.field final synthetic bEq:Ldef/arc;


# direct methods
.method constructor <init>(Ldef/arc;)V
    .locals 0

    iput-object p1, p0, Ldef/ard$a;->bEq:Ldef/arc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(I)V
    .locals 1

    iget-object v0, p0, Ldef/ard$a;->bEq:Ldef/arc;

    iput p1, v0, Ldef/arc;->b:I

    return-void
.end method
