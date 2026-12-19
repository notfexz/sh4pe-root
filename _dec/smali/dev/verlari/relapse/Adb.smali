.class final Ldev/verlari/relapse/Adb;
.super Ljava/lang/Object;
.source "Adb.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/verlari/relapse/Adb$Res;,
        Ldev/verlari/relapse/Adb$MdnsRec;
    }
.end annotation


# static fields
.field private static final MDNS_LINE:Ljava/util/regex/Pattern;

.field static final SERVER_PORT:I = 0x13ae


# instance fields
.field final bin:Ljava/io/File;

.field final ctx:Landroid/content/Context;

.field final home:Ljava/io/File;

.field private mdnsPorts:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mdnsPortsAt:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 280
    const-string v0, "(_adb-tls-(?:connect|pairing)[^\\s]*\\.?)[\\s]+(\\S+):(\\d+)\\s*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/verlari/relapse/Adb;->MDNS_LINE:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 332
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Ldev/verlari/relapse/Adb;->mdnsPorts:Ljava/util/Set;

    .line 38
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Ldev/verlari/relapse/Adb;->ctx:Landroid/content/Context;

    .line 39
    invoke-static {p1}, Ldev/verlari/relapse/Adb;->findLibBin(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Ldev/verlari/relapse/Adb;->bin:Ljava/io/File;

    .line 40
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v1, "adbhome"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Ldev/verlari/relapse/Adb;->home:Ljava/io/File;

    .line 42
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 44
    new-instance p1, Ljava/io/File;

    const-string v1, ".android"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 45
    return-void
.end method

.method static extractLib(Landroid/content/Context;)Ljava/io/File;
    .locals 7

    .line 92
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 93
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    .line 94
    return-object v0

    .line 96
    :cond_0
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v3, "libadb.so"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 97
    new-instance p0, Ljava/util/zip/ZipFile;

    invoke-direct {p0, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 98
    :try_start_1
    const-string v1, "lib/arm64-v8a/libadb.so"

    invoke-virtual {p0, v1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 99
    if-nez v1, :cond_1

    .line 100
    nop

    .line 110
    :try_start_2
    invoke-virtual {p0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    .line 100
    return-object v0

    .line 102
    :cond_1
    :try_start_3
    invoke-virtual {p0, v1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 103
    :try_start_4
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 104
    const/high16 v4, 0x10000

    :try_start_5
    new-array v4, v4, [B

    .line 106
    :goto_0
    invoke-virtual {v1, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, 0x0

    if-lez v5, :cond_2

    .line 107
    invoke-virtual {v3, v4, v6, v5}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_0

    .line 109
    :cond_2
    :try_start_6
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    if-eqz v1, :cond_3

    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 110
    :cond_3
    :try_start_8
    invoke-virtual {p0}, Ljava/util/zip/ZipFile;->close()V

    .line 112
    const/4 p0, 0x1

    invoke-virtual {v2, p0, v6}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 113
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    if-eqz p0, :cond_4

    move-object v0, v2

    :cond_4
    return-object v0

    .line 102
    :catchall_0
    move-exception v2

    :try_start_9
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    :try_start_a
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    :catchall_2
    move-exception v2

    if-eqz v1, :cond_5

    :try_start_b
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v1

    :try_start_c
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_2
    throw v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 97
    :catchall_4
    move-exception v1

    :try_start_d
    invoke-virtual {p0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    goto :goto_3

    :catchall_5
    move-exception p0

    :try_start_e
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    .line 114
    :catchall_6
    move-exception p0

    .line 115
    return-object v0
.end method

.method static findLibBin(Landroid/content/Context;)Ljava/io/File;
    .locals 6

    .line 54
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 55
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 56
    iget-object v2, v0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v3, "libadb.so"

    if-eqz v2, :cond_0

    .line 57
    new-instance v2, Ljava/io/File;

    iget-object v4, v0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-direct {v2, v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 61
    :cond_0
    iget-object v2, v0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    const/4 v4, 0x0

    if-nez v2, :cond_1

    move-object v0, v4

    goto :goto_0

    :cond_1
    new-instance v2, Ljava/io/File;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 62
    :goto_0
    if-eqz v0, :cond_2

    .line 63
    new-instance v2, Ljava/io/File;

    const-string v5, "lib/arm64/libadb.so"

    invoke-direct {v2, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    new-instance v2, Ljava/io/File;

    const-string v5, "lib/arm64-v8a/libadb.so"

    invoke-direct {v2, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 65
    new-instance v2, Ljava/io/File;

    const-string v5, "lib/libadb.so"

    invoke-direct {v2, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 67
    :cond_2
    nop

    .line 68
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 69
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 70
    invoke-virtual {v2}, Ljava/io/File;->canExecute()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 71
    return-object v2

    .line 73
    :cond_3
    if-nez v4, :cond_4

    .line 74
    move-object v4, v2

    .line 77
    :cond_4
    goto :goto_1

    .line 78
    :cond_5
    if-eqz v4, :cond_7

    .line 79
    invoke-static {p0}, Ldev/verlari/relapse/Adb;->extractLib(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 80
    if-eqz p0, :cond_6

    move-object v4, p0

    :cond_6
    return-object v4

    .line 82
    :cond_7
    invoke-static {p0}, Ldev/verlari/relapse/Adb;->extractLib(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 83
    if-eqz v0, :cond_8

    .line 84
    return-object v0

    .line 86
    :cond_8
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 87
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-direct {v0, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_2

    :cond_9
    const/4 p0, 0x0

    invoke-interface {v1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/io/File;

    .line 86
    :goto_2
    return-object v0
.end method

.method static firstSerial(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 379
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 380
    return-object v0

    .line 382
    :cond_0
    const-string v1, "\\r?\\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v4, p0, v3

    .line 383
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 384
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "List of devices"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "*"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 385
    const-string v5, "adb server"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 386
    goto :goto_1

    .line 388
    :cond_1
    const-string v5, "\\s+"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 389
    array-length v5, v4

    const/4 v6, 0x2

    if-lt v5, v6, :cond_2

    const-string v5, "device"

    const/4 v6, 0x1

    aget-object v6, v4, v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 390
    aget-object p0, v4, v2

    return-object p0

    .line 382
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 393
    :cond_3
    return-object v0
.end method

.method static synthetic lambda$run$0(Ljava/lang/Process;Ljava/io/ByteArrayOutputStream;)V
    .locals 4

    .line 182
    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 183
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 185
    :goto_0
    :try_start_1
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_1

    .line 186
    monitor-enter p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 187
    :try_start_2
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    const/high16 v3, 0x100000

    sub-int/2addr v3, v2

    .line 188
    if-lez v3, :cond_0

    .line 189
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 191
    :cond_0
    monitor-exit p1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 193
    :cond_1
    if-eqz p0, :cond_2

    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 194
    :cond_2
    goto :goto_2

    .line 183
    :catchall_1
    move-exception p1

    if-eqz p0, :cond_3

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p0

    :try_start_6
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 193
    :catchall_3
    move-exception p0

    .line 195
    :goto_2
    return-void
.end method

.method static parseMdns(Ljava/lang/String;)Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ldev/verlari/relapse/Adb$MdnsRec;",
            ">;"
        }
    .end annotation

    .line 285
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 286
    if-nez p0, :cond_0

    .line 287
    return-object v0

    .line 289
    :cond_0
    const-string v1, "\\r?\\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_6

    aget-object v4, p0, v3

    .line 290
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 291
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_5

    const-string v6, "List of"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_5

    const-string v6, "*"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_5

    .line 292
    const-string v6, "adb server"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 293
    goto/16 :goto_4

    .line 295
    :cond_1
    nop

    .line 296
    nop

    .line 297
    nop

    .line 298
    nop

    .line 299
    const-string v6, "\\t"

    invoke-virtual {v4, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 300
    array-length v6, v4

    const/4 v7, 0x2

    const/4 v8, 0x3

    const-string v9, ""

    const/4 v10, 0x1

    if-lt v6, v8, :cond_3

    .line 301
    aget-object v5, v4, v2

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 302
    aget-object v6, v4, v10

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 303
    aget-object v4, v4, v7

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 304
    const/16 v7, 0x3a

    invoke-virtual {v4, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    .line 305
    if-lez v7, :cond_2

    .line 306
    invoke-virtual {v4, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 308
    add-int/lit8 v7, v7, 0x1

    :try_start_0
    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 310
    move-object v9, v8

    goto :goto_1

    .line 309
    :catchall_0
    move-exception v4

    move v4, v2

    move-object v9, v8

    goto :goto_1

    .line 305
    :cond_2
    move v4, v2

    .line 312
    :goto_1
    move-object v11, v9

    move-object v9, v6

    move-object v6, v11

    goto :goto_3

    .line 313
    :cond_3
    sget-object v4, Ldev/verlari/relapse/Adb;->MDNS_LINE:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 314
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 315
    invoke-virtual {v4, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    .line 316
    invoke-virtual {v4, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    .line 318
    :try_start_1
    invoke-virtual {v4, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 320
    goto :goto_2

    .line 319
    :catchall_1
    move-exception v7

    move v7, v2

    .line 321
    :goto_2
    invoke-virtual {v4, v10}, Ljava/util/regex/Matcher;->start(I)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v5, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    move-object v5, v4

    move v4, v7

    goto :goto_3

    .line 314
    :cond_4
    move v4, v2

    move-object v5, v9

    move-object v6, v5

    .line 324
    :goto_3
    if-lez v4, :cond_5

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_5

    .line 325
    new-instance v7, Ldev/verlari/relapse/Adb$MdnsRec;

    invoke-direct {v7, v5, v9, v6, v4}, Ldev/verlari/relapse/Adb$MdnsRec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 289
    :cond_5
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 328
    :cond_6
    return-object v0
.end method


# virtual methods
.method declared-synchronized clearMdnsCache()V
    .locals 2

    monitor-enter p0

    .line 355
    const-wide/16 v0, 0x0

    :try_start_0
    iput-wide v0, p0, Ldev/verlari/relapse/Adb;->mdnsPortsAt:J

    .line 356
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Ldev/verlari/relapse/Adb;->mdnsPorts:Ljava/util/Set;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 357
    monitor-exit p0

    return-void

    .line 354
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method connect(Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;
    .locals 1

    .line 233
    const-string v0, "connect"

    filled-new-array {v0, p1}, [Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x1e

    invoke-virtual {p0, v0, p1}, Ldev/verlari/relapse/Adb;->run(I[Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object p1

    return-object p1
.end method

.method devices()Ldev/verlari/relapse/Adb$Res;
    .locals 2

    .line 229
    const-string v0, "devices"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x19

    invoke-virtual {p0, v1, v0}, Ldev/verlari/relapse/Adb;->run(I[Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object v0

    return-object v0
.end method

.method executable()Z
    .locals 1

    .line 124
    iget-object v0, p0, Ldev/verlari/relapse/Adb;->bin:Ljava/io/File;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldev/verlari/relapse/Adb;->bin:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->canExecute()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method killServer()Ldev/verlari/relapse/Adb$Res;
    .locals 2

    .line 225
    const-string v0, "kill-server"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xf

    invoke-virtual {p0, v1, v0}, Ldev/verlari/relapse/Adb;->run(I[Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object v0

    return-object v0
.end method

.method declared-synchronized mdnsConnectPorts()Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 336
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 337
    iget-wide v2, p0, Ldev/verlari/relapse/Adb;->mdnsPortsAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x4b0

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    .line 338
    new-instance v0, Ljava/util/LinkedHashSet;

    iget-object v1, p0, Ldev/verlari/relapse/Adb;->mdnsPorts:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit p0

    return-object v0

    .line 340
    :cond_0
    :try_start_1
    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 342
    :try_start_2
    invoke-virtual {p0}, Ldev/verlari/relapse/Adb;->mdnsServices()Ldev/verlari/relapse/Adb$Res;

    move-result-object v3

    iget-object v3, v3, Ldev/verlari/relapse/Adb$Res;->out:Ljava/lang/String;

    invoke-static {v3}, Ldev/verlari/relapse/Adb;->parseMdns(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/verlari/relapse/Adb$MdnsRec;

    .line 343
    invoke-virtual {v4}, Ldev/verlari/relapse/Adb$MdnsRec;->connect()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 344
    iget v4, v4, Ldev/verlari/relapse/Adb$MdnsRec;->port:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 346
    :cond_1
    goto :goto_0

    .line 348
    :cond_2
    goto :goto_1

    .line 347
    :catchall_0
    move-exception v3

    .line 349
    :goto_1
    :try_start_3
    iput-wide v0, p0, Ldev/verlari/relapse/Adb;->mdnsPortsAt:J

    .line 350
    iput-object v2, p0, Ldev/verlari/relapse/Adb;->mdnsPorts:Ljava/util/Set;

    .line 351
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0, v2}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    monitor-exit p0

    return-object v0

    .line 335
    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method mdnsServices()Ldev/verlari/relapse/Adb$Res;
    .locals 2

    .line 255
    const-string v0, "mdns"

    const-string v1, "services"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    invoke-virtual {p0, v1, v0}, Ldev/verlari/relapse/Adb;->run(I[Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object v0

    return-object v0
.end method

.method pair(Ljava/lang/String;Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;
    .locals 1

    .line 251
    const-string v0, "pair"

    filled-new-array {v0, p1, p2}, [Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x46

    invoke-virtual {p0, p2, p1}, Ldev/verlari/relapse/Adb;->run(I[Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object p1

    return-object p1
.end method

.method present()Z
    .locals 1

    .line 120
    iget-object v0, p0, Ldev/verlari/relapse/Adb;->bin:Ljava/io/File;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method push(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;
    .locals 2

    .line 371
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 374
    :cond_0
    const-string v0, "push"

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    const-string v1, "-s"

    filled-new-array {v1, p1, v0, p2, p3}, [Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0xb4

    invoke-virtual {p0, p2, p1}, Ldev/verlari/relapse/Adb;->run(I[Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object p1

    return-object p1

    .line 372
    :cond_1
    :goto_0
    new-instance p1, Ldev/verlari/relapse/Adb$Res;

    const/4 p2, -0x1

    const-string p3, "no device"

    invoke-direct {p1, p2, p3}, Ldev/verlari/relapse/Adb$Res;-><init>(ILjava/lang/String;)V

    return-object p1
.end method

.method reboot(Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;
    .locals 1

    .line 237
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Ldev/verlari/relapse/Adb;->reboot(Ljava/lang/String;Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object p1

    return-object p1
.end method

.method reboot(Ljava/lang/String;Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;
    .locals 4

    .line 241
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 244
    :cond_0
    const-string v0, "reboot"

    const-string v1, "-s"

    const/16 v2, 0x14

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 247
    :cond_1
    filled-new-array {v1, p1, v0, p2}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v2, p1}, Ldev/verlari/relapse/Adb;->run(I[Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object p1

    return-object p1

    .line 245
    :cond_2
    :goto_0
    filled-new-array {v1, p1, v0}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v2, p1}, Ldev/verlari/relapse/Adb;->run(I[Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object p1

    return-object p1

    .line 242
    :cond_3
    :goto_1
    new-instance p1, Ldev/verlari/relapse/Adb$Res;

    const/4 p2, -0x1

    const-string v0, "no device"

    invoke-direct {p1, p2, v0}, Ldev/verlari/relapse/Adb$Res;-><init>(ILjava/lang/String;)V

    return-object p1
.end method

.method varargs run(I[Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;
    .locals 6

    .line 150
    iget-object v0, p0, Ldev/verlari/relapse/Adb;->bin:Ljava/io/File;

    const/4 v1, -0x1

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 153
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 154
    iget-object v2, p0, Ldev/verlari/relapse/Adb;->bin:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 155
    const-string v2, "-P"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 156
    const/16 v2, 0x13ae

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 157
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 159
    nop

    .line 161
    const/4 p2, 0x0

    :try_start_0
    new-instance v2, Ljava/lang/ProcessBuilder;

    invoke-direct {v2, v0}, Ljava/lang/ProcessBuilder;-><init>(Ljava/util/List;)V

    .line 162
    iget-object v0, p0, Ldev/verlari/relapse/Adb;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    .line 163
    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 164
    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v3

    .line 165
    const-string v4, "HOME"

    iget-object v5, p0, Ldev/verlari/relapse/Adb;->home:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    const-string v4, "TMPDIR"

    iget-object v5, p0, Ldev/verlari/relapse/Adb;->ctx:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    const-string v4, "ADB_MDNS"

    const-string v5, "1"

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    const-string v4, "PATH"

    const-string v5, "/system/bin:/system/xbin:/vendor/bin"

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 175
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 177
    goto :goto_0

    .line 176
    :catchall_0
    move-exception v2

    .line 179
    :goto_0
    nop

    .line 180
    :try_start_2
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 181
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Ldev/verlari/relapse/Adb$$ExternalSyntheticLambda0;

    invoke-direct {v4, p2, v2}, Ldev/verlari/relapse/Adb$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Process;Ljava/io/ByteArrayOutputStream;)V

    const-string v5, "adb-out"

    invoke-direct {v3, v4, v5}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 196
    invoke-virtual {v3, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 197
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 199
    int-to-long v4, p1

    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p2, v4, v5, p1}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1

    .line 200
    if-nez p1, :cond_1

    .line 201
    invoke-virtual {p2}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    .line 203
    :cond_1
    const-wide/16 v4, 0x5dc

    invoke-virtual {v3, v4, v5}, Ljava/lang/Thread;->join(J)V

    .line 206
    monitor-enter v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 207
    :try_start_3
    const-string v0, "UTF-8"

    invoke-virtual {v2, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 208
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 209
    if-eqz p1, :cond_2

    :try_start_4
    invoke-virtual {p2}, Ljava/lang/Process;->exitValue()I

    move-result p1

    goto :goto_1

    :cond_2
    const/16 p1, -0x9

    .line 210
    :goto_1
    new-instance v2, Ldev/verlari/relapse/Adb$Res;

    invoke-direct {v2, p1, v0}, Ldev/verlari/relapse/Adb$Res;-><init>(ILjava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 214
    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/Process;->isAlive()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 215
    invoke-virtual {p2}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    .line 210
    :cond_3
    return-object v2

    .line 208
    :catchall_1
    move-exception p1

    :try_start_5
    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 211
    :catchall_2
    move-exception p1

    .line 212
    :try_start_7
    new-instance v0, Ldev/verlari/relapse/Adb$Res;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ldev/verlari/relapse/Adb$Res;-><init>(ILjava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 214
    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/lang/Process;->isAlive()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 215
    invoke-virtual {p2}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    .line 212
    :cond_4
    return-object v0

    .line 214
    :catchall_3
    move-exception p1

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Ljava/lang/Process;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 215
    invoke-virtual {p2}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    .line 217
    :cond_5
    throw p1

    .line 151
    :cond_6
    :goto_2
    new-instance p1, Ldev/verlari/relapse/Adb$Res;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "libadb.so not found ("

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Ldev/verlari/relapse/Adb;->bin:Ljava/io/File;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ")"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, v1, p2}, Ldev/verlari/relapse/Adb$Res;-><init>(ILjava/lang/String;)V

    return-object p1
.end method

.method shell(Ljava/lang/String;Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;
    .locals 1

    .line 360
    const/16 v0, 0x3c

    invoke-virtual {p0, p1, p2, v0}, Ldev/verlari/relapse/Adb;->shell(Ljava/lang/String;Ljava/lang/String;I)Ldev/verlari/relapse/Adb$Res;

    move-result-object p1

    return-object p1
.end method

.method shell(Ljava/lang/String;Ljava/lang/String;I)Ldev/verlari/relapse/Adb$Res;
    .locals 2

    .line 364
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 367
    :cond_0
    const-string v0, "-s"

    const-string v1, "shell"

    filled-new-array {v0, p1, v1, p2}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p3, p1}, Ldev/verlari/relapse/Adb;->run(I[Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object p1

    return-object p1

    .line 365
    :cond_1
    :goto_0
    new-instance p1, Ldev/verlari/relapse/Adb$Res;

    const/4 p2, -0x1

    const-string p3, "no device"

    invoke-direct {p1, p2, p3}, Ldev/verlari/relapse/Adb$Res;-><init>(ILjava/lang/String;)V

    return-object p1
.end method

.method startServer()Ldev/verlari/relapse/Adb$Res;
    .locals 2

    .line 221
    const-string v0, "start-server"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3c

    invoke-virtual {p0, v1, v0}, Ldev/verlari/relapse/Adb;->run(I[Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object v0

    return-object v0
.end method
