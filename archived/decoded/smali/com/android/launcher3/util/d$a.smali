.class public final Lcom/android/launcher3/util/d$a;
.super Ljava/lang/Object;
.source "ContentWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/util/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field alR:Ljava/lang/String;

.field mSelectionArgs:[Ljava/lang/String;

.field final mUri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    sget-object v0, Lcom/android/launcher3/al$d;->CONTENT_URI:Landroid/net/Uri;

    iput-object v0, p0, Lcom/android/launcher3/util/d$a;->mUri:Landroid/net/Uri;

    .line 121
    iput-object p1, p0, Lcom/android/launcher3/util/d$a;->alR:Ljava/lang/String;

    .line 122
    iput-object p2, p0, Lcom/android/launcher3/util/d$a;->mSelectionArgs:[Ljava/lang/String;

    return-void
.end method
