.class Ldef/bdr$a;
.super Ljava/lang/Object;
.source "BitmapCropTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bdr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field final byY:Ljava/lang/Exception;

.field final path:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Ldef/bdr$a;->path:Ljava/lang/String;

    .line 52
    iput-object p2, p0, Ldef/bdr$a;->byY:Ljava/lang/Exception;

    return-void
.end method
