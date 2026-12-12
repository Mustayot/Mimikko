.class public Ldef/bc;
.super Ljava/lang/Object;
.source "Font.java"


# annotations
.annotation build Landroid/support/annotation/RestrictTo;
    value = {
        .enum Landroid/support/annotation/RestrictTo$Scope;->LIBRARY:Landroid/support/annotation/RestrictTo$Scope;
    }
.end annotation


# instance fields
.field private final ascent:F

.field private final ir:Ljava/lang/String;

.field private final is:Ljava/lang/String;

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;F)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Ldef/bc;->ir:Ljava/lang/String;

    .line 17
    iput-object p2, p0, Ldef/bc;->name:Ljava/lang/String;

    .line 18
    iput-object p3, p0, Ldef/bc;->is:Ljava/lang/String;

    .line 19
    iput p4, p0, Ldef/bc;->ascent:F

    return-void
.end method


# virtual methods
.method public cs()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Ldef/bc;->is:Ljava/lang/String;

    return-object v0
.end method

.method ct()F
    .locals 1

    .line 35
    iget v0, p0, Ldef/bc;->ascent:F

    return v0
.end method

.method public getFamily()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Ldef/bc;->ir:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Ldef/bc;->name:Ljava/lang/String;

    return-object v0
.end method
