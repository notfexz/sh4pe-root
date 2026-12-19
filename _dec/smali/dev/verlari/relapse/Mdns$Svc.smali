.class final Ldev/verlari/relapse/Mdns$Svc;
.super Ljava/lang/Object;
.source "Mdns.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/verlari/relapse/Mdns;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Svc"
.end annotation


# instance fields
.field final at:J

.field final host:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field final port:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Ldev/verlari/relapse/Mdns$Svc;->name:Ljava/lang/String;

    .line 41
    iput-object p2, p0, Ldev/verlari/relapse/Mdns$Svc;->host:Ljava/lang/String;

    .line 42
    iput p3, p0, Ldev/verlari/relapse/Mdns$Svc;->port:I

    .line 43
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Ldev/verlari/relapse/Mdns$Svc;->at:J

    .line 44
    return-void
.end method
