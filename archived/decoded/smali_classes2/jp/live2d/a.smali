.class public Ljp/live2d/a;
.super Ljava/lang/Object;


# static fields
.field public static final a:I = 0x1

.field public static final b:I = 0x2

.field public static final bEG:F = 0.001f

.field public static final c:I = 0x0

.field public static final d:I = 0x2

.field public static final e:I = 0x1

.field public static final f:Z

.field public static final g:I = 0x5

.field public static final h:I = 0x41

.field public static final k:I = 0x3

.field public static final od:F = 1.0E-4f


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "Dalvik"

    const-string v1, "java.vm.name"

    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    sput-boolean v1, Ljp/live2d/a;->f:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
