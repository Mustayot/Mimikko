.class public Lcom/mimikko/mimikkoui/eyeshield/c$a;
.super Ljava/lang/Object;
.source "EyeShieldManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/eyeshield/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field static final bVy:Lcom/mimikko/mimikkoui/eyeshield/c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    new-instance v0, Lcom/mimikko/mimikkoui/eyeshield/c;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/eyeshield/c;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/eyeshield/c$a;->bVy:Lcom/mimikko/mimikkoui/eyeshield/c;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
