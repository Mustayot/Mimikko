.class final Ldef/is$a$1;
.super Ljava/lang/Object;
.source "Function.java"

# interfaces
.implements Ldef/is;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/is$a;->c(Ldef/is;Ldef/is;)Ldef/is;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/is<",
        "TT;TV;>;"
    }
.end annotation


# instance fields
.field final synthetic aqZ:Ldef/is;

.field final synthetic arw:Ldef/is;


# direct methods
.method constructor <init>(Ldef/is;Ldef/is;)V
    .locals 0

    .line 61
    iput-object p1, p0, Ldef/is$a$1;->aqZ:Ldef/is;

    iput-object p2, p0, Ldef/is$a$1;->arw:Ldef/is;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TV;"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Ldef/is$a$1;->aqZ:Ldef/is;

    iget-object v1, p0, Ldef/is$a$1;->arw:Ldef/is;

    invoke-interface {v1, p1}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
