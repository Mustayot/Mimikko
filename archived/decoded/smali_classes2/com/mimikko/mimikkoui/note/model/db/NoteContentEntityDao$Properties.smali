.class public Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao$Properties;
.super Ljava/lang/Object;
.source "NoteContentEntityDao.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Properties"
.end annotation


# static fields
.field public static final czC:Ldef/chy;

.field public static final czD:Ldef/chy;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 27
    new-instance v6, Ldef/chy;

    const-class v2, Ljava/lang/Long;

    const-string v3, "id"

    const-string v5, "_id"

    const/4 v1, 0x0

    const/4 v4, 0x1

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Ldef/chy;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v6, Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao$Properties;->czC:Ldef/chy;

    .line 28
    new-instance v0, Ldef/chy;

    const-class v9, Ljava/lang/String;

    const-string v10, "content"

    const-string v12, "content"

    const/4 v8, 0x1

    const/4 v11, 0x0

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Ldef/chy;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao$Properties;->czD:Ldef/chy;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
