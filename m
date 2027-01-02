Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798886867;
	b=jN10+SJoAeJ2efegYgeRDx2NAbesVEbMiR7OchBIVH/wgdlgM8XkBRfqIsT8ooQQ5Qk1
	 LtvN5wCUPwIn7QErA473dedC9cJnmXAEdbr1grsIays+5kMPn+GpzS6RDDeXsACyihjxi
	 SQOafVvZaH7inhSTFjzrcdAFT8qqlsXKUKl7QHQOklzN/4a53fDZwBMqf+8JotCTKBqEm
	 DbCoUyTcmRoMgqgd2BOi8x0D05MEtWVUBDEpo+XEctm1DWHsdlXWta6OaMzA0JqdgYoaM
	 9+YF+YhWeTcuRqYHrFzjFE4hFzTW3IfL/O09QwhKqOnhtx3Gp9zZAZ073kInE3WbRlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fCFR0VZEv8wE46ytdecVRNHQYesdpB67XU5byXRNx8Y=;
	b=yz4JUcMBre2Dc6abkYxQmnKJz4kdscykTjuOn8qoAveUhWpFfkGPgIaFFH53gOYboHTz
	 ZB4ctiy1lTT96hQLjuTnjdowoXqR+B+JhFZTOU9rxNtbOqNl7aGBdb7sqBWo+yc9o+fmR
	 FPRJ8y1Od8Y+1qrlTdSE7+lj2QRZuFrnc0LuebscTFg2KZKUt3fZVcH3rZ49ed5pT8VD7
	 aPTgf2JitoSrUaUq+S+xaeTS0mHHH00bVfUFOdgW6E0KeEizrh1PK8UxK40gE074bflrJ
	 kRRsR/eGR0G4PVM6sEtwRAPvY3VLqNlGgwX9RGfeQU8nCv5yqBKB2NVdmZLJugoR5dA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=C6xvQHO3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C2D6606A683
	for <linux-rdma@vger.kernel.org>; Sat,  2 Jan 2027 10:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C2D6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=C6xvQHO3
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-682574db753so5197136d50.0
        for <linux-rdma@vger.kernel.org>; Sat, 02 Jan 2027 02:47:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798886866; cv=none;
        d=google.com; s=arc-20260327;
        b=NnRxKYK4ZFT/fo+I0Kk27vqAJhF2GyIetMpseRNulTkyvHNQBt4nPn9O+ahwGBN62a
         UDHdM35K/t8/H86VzGDbBGVq9AZKkQzVUAgjzBrxeIVSDDUg8zRDkph2GgddwScXkoQC
         2y5VL22/jxt+VGmcAH54x+l9rHnDtgpFlinXSdF9r0cCCbT5fAYJ4jrfTdyczNALQtPW
         Q/m1jYPDYnVaGU+7gwYMkpYpI4wXSqOkkNkB317oEM/pz6qttOkRUk3zx7Zscdl0tfVW
         BjaoDSgLWqqFPxjXIT1z47Fb2XZGduaWVTl07OCwoaNVBG2JykQiFa+XQQ8Tki8cVJGV
         otxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fCFR0VZEv8wE46ytdecVRNHQYesdpB67XU5byXRNx8Y=;
        fh=AT3ggPBH8KuSkXlastr3awlqaa7w9MJMNWL6OuugWzg=;
        b=r4919CQxDGRUnle4eB1ZIvqACVJ4qQ6UBwAIPR05bkHVIASx/tOl4SawDQIFgUr2+j
         X/byPDMBumuiuYWy41H6YnrS0Pi8p6/6VCW9HecPqD3epArBPpfA4zlmjmtmF0JUf39y
         zJ61nBnQlhrChQTyY6XriLzu66eSoFtC0BsLYBRfVYI5fN0/3wHrLy7H+xtmLOGDR8Xj
         6sazJex/wbdJYKXoPn+CLp1lllOUiI4dVAUPUxvJ/iYvgAe8SlyKEdPOWmQHUG1L6jp4
         iP2924NXn7NUwNdhKSQaNfAa6Y6d2xRVdZGRL6rZBpm756vFIcVsv3vbm6pfQIoFlMQa
         2EFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1798886866; x=1799491666; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fCFR0VZEv8wE46ytdecVRNHQYesdpB67XU5byXRNx8Y=;
        b=C6xvQHO3X5IgehKtTRx746dkpum3mKp/vT5hQnvfERYTgZlCa4ievst/WHV9O9VihG
         sylNZLfYCSJw7jKhD4tVIp0qTXsNZaWzApASAe+3Tf1G460gsOWBCCWngyReSJN7jpQr
         s3GkFoGsSrHIhUNPbuvaM/EdCCCOcsTchoYGq/S0K9ilVlkic74wVU6B3YIC5GAPHpqq
         FQ9XOcEjHOdPjld4Uwp+DZLlAc9szGrWSHsUyuvrLw0k3uVP9VCjTHNe/V41Cd9YPOgh
         hWBvTxrGT+YyjrMDJ18Nw9IKlBgrz3Cd3TOgOAxy7dVEirOLc+1dLQDAvKvIPg5+L3Lk
         sydA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798886866; x=1799491666;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fCFR0VZEv8wE46ytdecVRNHQYesdpB67XU5byXRNx8Y=;
        b=nbfjd1LqB//Tqb4vksfni9edVZLE9fh18hZXneTvQS/bC8sGUBLZlUWMOhkgXh5EpP
         P9jDZMvEQvkS6S9Gd3gc+miQ0xaEHtVbRhILeYwPm8lALQY1FCZz5xxDKTVYAMXoF52h
         5ZB8ZGWC8YtkHOy74EZfranmagLpWWvGkxjyfMVMG19FTpz/2Cr9lgD2E0DgzzCQby2C
         58PfyTOy9opg/U1cC6U7037I14Zb+ldqi11kIfiKazbRyHkUWyLRLE8YGmp/U0OK83/8
         jACHNXb05bp76sHNCEHCjSj0Gn1ExfGqr/ZzmzAPEu6UscPPX6ule/nwHAQyr0M6DglG
         pB3A==
X-Forwarded-Encrypted: i=1; AL+hErFBE+CjrIjjB9WyF/YcI50B2Qvg5OBqM7ts1J6CTRgDU1rPg2N7hWn99qacrvndz6HiaXUa5f/kk9Ez@vger.kernel.org
X-Gm-Message-State: AB4q+uEssfnNZQsdfnkRQK/azzP/hexEbfcAZlnDTlRDROYxAfNiLtLx
	xjGwRxrQ6eZbsboojlTQJpnUYCSOAesQ0Yv+d86rXggjqUWWmTBQBv3Oy1ekxanRwMUPjCz/tPI
	kwugpOBNvb/XJauJehH9DeGxTm48cYU3I0UGUVx1HjFU=
X-Gm-Gg: AZFdTZdBPG/MyrGD25iANNCvF8ZGnmPtt08qwfJYiwLCBFcgu/CsZsUq0UD2mVawPpD
	+OJM99h6MCIAdFlodbpzkUr321hDyrAxQJgzySg81VEITTbPoiU2BqtgZtQEbUP6ahpcdTVNFT5
	uLEixtBr/xV9QfPMiHo3rLQW5pI/WehinL/AFf7sr9MRYETR7XMi00tGd5zZGU0BLfZXrFpTOpp
	AUq3AUB8wcjOPfz0mI4UMvUilsmfRzpWS7zv0iS3tY5076iBA6BH38CUZDeJOdgK/fxPYul/zUc
	dksLHaJocCQhAoO6BvbihIiXoB9NojvZ46ohn6C2STrwEH+afKdELH1CLOVp3J4oOTJm3d71tRH
	OYO87p+pFdqVcR2i0Bj1QMxGRUuIwbPlzdFiwd4uve9bbhfEPWVCMCNtk
X-Received: by 2002:a05:690e:1244:b0:682:20ae:b992 with SMTP id
 956f58d0204a3-68220aebd14mr9888630d50.5.1798886865999; Sat, 02 Jan 2027
 02:47:45 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228074504.3189928-1-piyus@presceralabs.ai> <12650907c5664fff105af460e33470b8aea633a4.camel@kernel.org>
In-Reply-To: <12650907c5664fff105af460e33470b8aea633a4.camel@kernel.org>
From: Piyus Kedia <piyus@presceralabs.ai>
Date: Sat, 2 Jan 2027 16:17:32 +0530
X-Gm-Features: Aa3M54rdc7VszxN90xXWBUPCY1U26appK8NFYFtVbGCJ5u4luiCioG6Vl07S6b8
Message-ID: <CAEWgk+VVir4z4N392SgsVconV-49H0wcwMmHqc5Ya=4d9aXW1w@mail.gmail.com>
Subject: Re: [PATCH net v8] net/rds: fix FRMR use-after-free of the QP and
 cm_id at shutdown
To: Allison Henderson <achender@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, linux-rdma@vger.kernel.org, 
	Simon Horman <horms@kernel.org>, rds-devel@oss.oracle.com, 
	Santosh Shilimkar <ssantosh@kernel.org>, Avinash Repaka <avinash.repaka@oracle.com>, 
	linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Allison,

Thank you so much for the review!

Best,
Piyus

On Sat, Jan 2, 2027 at 2:54=E2=80=AFAM Allison Henderson <achender@kernel.o=
rg> wrote:
>
> On Mon, 2026-12-28 at 07:45 +0000, Piyus Kedia wrote:
> > The FRMR code uses the connection's QP and cm_id with nothing that make=
s
> > the connection teardown wait for it, so rds_ib_conn_path_shutdown() can
> > free them while they are in use.  Mapping memory with RDS_CMSG_RDMA_MAP
> > while the connection drops posts the registration to a freed QP:
> >
> >   BUG: KASAN: slab-use-after-free in rxe_post_send.cold+0x2bd/0x385
> >    rds_ib_post_reg_frmr+0x401/0x600
> >    rds_ib_get_mr+0x189/0x3d0
> >    __rds_rdma_map+0x5a0/0xc30
> >   Freed by task 13:
> >    rdma_destroy_qp+0x97/0x1f0
> >    rds_ib_conn_path_shutdown+0x19c/0xaa0
> >
> > and closing a socket at that time makes the MR pool flush read the free=
d
> > cm_id in rds_ib_post_inv() (KASAN in rds_ib_unreg_frmr()).  A local use=
r
> > with an RDS socket on an RDMA device can trigger both.  In other runs r=
xe
> > unlocked a spinlock in the freed QP, which writes to freed memory.
> >
> > Registration: add the gate the UEK tree uses (Link below).
> > __rds_rdma_map() counts the request in cp_rdma_map_pending and then
> > checks that the path is up; the shutdown marks the path down and waits
> > for the count to reach zero after rdma_disconnect() has put the QP in
> > the error state, so that a registration stuck behind other work request=
s
> > is flushed.  A full barrier between the two steps makes sure that eithe=
r
> > the shutdown waits for the request or the request sees the path down.
> > Then it fails with -ENODEV as with no QP, so sendmsg() returns -EAGAIN.
> > RDS_GET_MR has no connection and ODP does not use the QP: neither is ga=
ted.
> >
> > Invalidation: the teardown already waits for every MR in use, and only
> > an MR in use needs invalidating, so rds_ib_post_inv() checks the state
> > before it reads the cm_id.  The completion can release the MR before
> > ib_post_send() returns, so it counts the MR in use once more until then=
.
> > After the state change another connection can reuse the MR, so read the
> > MR's connection before it; else the wrong connection's count is lowered=
.
> >
> > This was found with syzkaller driven by an AI agent; the fix and this
> > changelog were drafted with Claude Code and reviewed and tested by us.
> >
>
> Hi Piyus,
>
> Thanks for sticking with this. I've gone through the other sashiko findin=
gs,
> and I think your v7 reply to the medium sev rdma_disconnect() complaint s=
till
> applies.  The two other High sev findings are pre-existing bugs also repo=
rted
> in v7, so I dont think they should hold up this patch.
>
> Reviewed-by: Allison Henderson <achender@kernel.org>
>
> I'm working on a follow up series for the shutdown reconnect deadlock the=
 review
> found in rds_ib_conn_path_shutdown().  The rds_ib_post_inv() checks you h=
ave
> here are fine for this patch, but the follow up will do some refactoring =
here,
> so if you follow up with the other sashiko findings, please avoid anythin=
g
> further in i_fastreg_inuse_count.
>
> Thanks for working on this!
> Allison
>
> > Fixes: 1659185fb4d0 ("RDS: IB: Support Fastreg MR (FRMR) memory registr=
ation mode")
> > Cc: stable@vger.kernel.org
> > Link: https://github.com/oracle/linux-uek/commit/81b038b57dee
> > Suggested-by: Allison Henderson <achender@kernel.org>
> > Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Piyus Kedia <piyus@presceralabs.ai>
> > ---
> > v8, for Sashiko's review of v7: kick the send CQ work only if there is =
a
> > send CQ, check that the path is up before counting a map request too, a=
nd
> > read the MR's connection before its state change.  Also read the count =
of
> > map requests with acquire in the shutdown.
> > Tested on rxe with KASAN, lockdep and debug delays: v7 crashes on the N=
ULL
> > CQ, waits 21 s for retrying tasks and can leave both connections down; =
v8
> > does not.  12 four-minute stress runs show no KASAN or lockdep report.
> > v7: https://lore.kernel.org/r/20261223152349.2630576-1-piyus@prescerala=
bs.ai/
> >
> >  net/rds/connection.c |  1 +
> >  net/rds/ib_cm.c      | 17 +++++++++++++++++
> >  net/rds/ib_frmr.c    | 28 ++++++++++++++++++++++++----
> >  net/rds/rdma.c       | 35 +++++++++++++++++++++++++++++++++++
> >  net/rds/rds.h        |  1 +
> >  5 files changed, 78 insertions(+), 4 deletions(-)
> >
> > diff --git a/net/rds/connection.c b/net/rds/connection.c
> > index 8c4df7d6b294..f4ad3b09f4a4 100644
> > --- a/net/rds/connection.c
> > +++ b/net/rds/connection.c
> > @@ -167,6 +167,7 @@ static void __rds_conn_path_init(struct rds_connect=
ion *conn,
> >       atomic_set(&cp->cp_state, RDS_CONN_DOWN);
> >       cp->cp_send_gen =3D 0;
> >       cp->cp_reconnect_jiffies =3D 0;
> > +     atomic_set(&cp->cp_rdma_map_pending, 0);
> >       cp->cp_conn->c_proposed_version =3D RDS_PROTOCOL_VERSION;
> >       INIT_DELAYED_WORK(&cp->cp_send_w, rds_send_worker);
> >       INIT_DELAYED_WORK(&cp->cp_recv_w, rds_recv_worker);
> > diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
> > index a580a8c667ca..b1fe463c5f76 100644
> > --- a/net/rds/ib_cm.c
> > +++ b/net/rds/ib_cm.c
> > @@ -1132,6 +1132,23 @@ void rds_ib_conn_path_shutdown(struct rds_conn_p=
ath *cp)
> >                               ic->i_cm_id, err);
> >               }
> >
> > +             /* The path is not up now, so no new RDMA map request wil=
l
> > +              * use the QP.  Wait for the ones still using it; see
> > +              * __rds_rdma_map().  Wait only after rdma_disconnect(): =
it
> > +              * moves the QP to the error state, so their work request=
s
> > +              * complete even if the send queue was stuck.  They compl=
ete
> > +              * on the send CQ; kick its handler as the wait below doe=
s,
> > +              * in case an event was missed.  There is no send CQ if t=
he
> > +              * connection attempt failed before creating it.  Acquire=
:
> > +              * read i_fastreg_inuse_count below only after this count=
.
> > +              */
> > +             while (!wait_event_timeout(cp->cp_waitq,
> > +                                        !atomic_read_acquire(&cp->cp_r=
dma_map_pending),
> > +                                        msecs_to_jiffies(1000))) {
> > +                     if (ic->i_send_cq)
> > +                             queue_work(system_bh_wq, &ic->i_send_work=
);
> > +             }
> > +
> >               /* kick off "flush_worker" for all pools in order to reap
> >                * all FRMR registrations that are still marked "FRMR_IS_=
INUSE"
> >                */
> > diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
> > index b6172d8ca43d..4559ca260e57 100644
> > --- a/net/rds/ib_frmr.c
> > +++ b/net/rds/ib_frmr.c
> > @@ -37,6 +37,11 @@ rds_transition_frwr_state(struct rds_ib_mr *ibmr,
> >                         enum rds_ib_fr_state old_state,
> >                         enum rds_ib_fr_state new_state)
> >  {
> > +     /* Once the state has changed, the MR can be reused on another
> > +      * connection.  So read the connection to uncount it from first.
> > +      */
> > +     struct rds_ib_connection *ic =3D ibmr->ic;
> > +
> >       if (cmpxchg(&ibmr->u.frmr.fr_state,
> >                   old_state, new_state) =3D=3D old_state &&
> >           old_state =3D=3D FRMR_IS_INUSE) {
> > @@ -44,7 +49,7 @@ rds_transition_frwr_state(struct rds_ib_mr *ibmr,
> >                * before decrementing i_fastreg_inuse_count
> >                */
> >               smp_mb__before_atomic();
> > -             atomic_dec(&ibmr->ic->i_fastreg_inuse_count);
> > +             atomic_dec(&ic->i_fastreg_inuse_count);
> >       }
> >  }
> >
> > @@ -278,13 +283,19 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr=
)
> >  {
> >       struct ib_send_wr *s_wr;
> >       struct rds_ib_frmr *frmr =3D &ibmr->u.frmr;
> > -     struct rdma_cm_id *i_cm_id =3D ibmr->ic->i_cm_id;
> > +     struct rdma_cm_id *i_cm_id;
> >       int ret =3D -EINVAL;
> >
> > -     if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
> > +     /* rds_ib_conn_path_shutdown() frees the cm_id and its QP only
> > +      * after every MR in use has been released.  So read them only if
> > +      * this MR is in use (an MR not in use has nothing to invalidate)=
.
> > +      * Acquire: read them only after this check.
> > +      */
> > +     if (smp_load_acquire(&frmr->fr_state) !=3D FRMR_IS_INUSE)
> >               goto out;
> >
> > -     if (frmr->fr_state !=3D FRMR_IS_INUSE)
> > +     i_cm_id =3D ibmr->ic->i_cm_id;
> > +     if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
> >               goto out;
> >
> >       while (atomic_dec_return(&ibmr->ic->i_fastreg_wrs) <=3D 0) {
> > @@ -301,7 +312,16 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
> >       s_wr->ex.invalidate_rkey =3D frmr->mr->rkey;
> >       s_wr->send_flags =3D IB_SEND_SIGNALED;
> >
> > +     /* The invalidation can complete and release the MR before
> > +      * ib_post_send() returns, and the shutdown could then free the Q=
P
> > +      * that ib_post_send() is still using.  Count one more MR in use
> > +      * until it returns, so the shutdown keeps waiting.
> > +      */
> > +     atomic_inc(&ibmr->ic->i_fastreg_inuse_count);
> >       ret =3D ib_post_send(i_cm_id->qp, s_wr, NULL);
> > +     if (atomic_dec_and_test(&ibmr->ic->i_fastreg_inuse_count) &&
> > +         wq_has_sleeper(&rds_ib_ring_empty_wait))
> > +             wake_up(&rds_ib_ring_empty_wait);
> >       if (unlikely(ret)) {
> >               rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_ST=
ALE);
> >               frmr->fr_inv =3D false;
> > diff --git a/net/rds/rdma.c b/net/rds/rdma.c
> > index 71b57abb96c4..b4bab00f6ae2 100644
> > --- a/net/rds/rdma.c
> > +++ b/net/rds/rdma.c
> > @@ -288,6 +288,35 @@ static int __rds_rdma_map(struct rds_sock *rs, str=
uct rds_get_mr_args *args,
> >
> >               rdsdebug("RDS: trans_private nents is %u\n", nents);
> >       }
> > +
> > +     /* get_mr() uses the connection's QP, and the connection shutdown
> > +      * frees that QP.  The shutdown first marks the path down and the=
n
> > +      * waits until cp_rdma_map_pending is zero; see
> > +      * rds_ib_conn_path_shutdown().  We do the reverse: count ourselv=
es
> > +      * first, then check that the path is up.  So either the shutdown
> > +      * waits for us, or we see the path down and give up without
> > +      * touching the QP.  An ODP mapping does not use the QP, so it ne=
eds
> > +      * neither.
> > +      *
> > +      * Check the state before counting as well: otherwise callers tha=
t
> > +      * keep retrying while the path is down could keep the count abov=
e
> > +      * zero and hold up the shutdown.
> > +      */
> > +     if (cp && !need_odp) {
> > +             if (!rds_conn_path_up(cp)) {
> > +                     trans_private =3D ERR_PTR(-ENODEV);
> > +                     goto get_mr_failed;
> > +             }
> > +             atomic_inc(&cp->cp_rdma_map_pending);
> > +             /* The count must be visible before we read the state. */
> > +             smp_mb__after_atomic();
> > +             /* Acquire: if the path is up, its QP is fully set up. */
> > +             if (atomic_read_acquire(&cp->cp_state) !=3D RDS_CONN_UP) =
{
> > +                     trans_private =3D ERR_PTR(-ENODEV);
> > +                     goto get_mr_done;
> > +             }
> > +     }
> > +
> >       /* Obtain a transport specific MR. If this succeeds, the
> >        * s/g list is now owned by the MR.
> >        * Note that dma_map() implies that pending writes are
> > @@ -296,7 +325,13 @@ static int __rds_rdma_map(struct rds_sock *rs, str=
uct rds_get_mr_args *args,
> >               sg, nents, rs, &mr->r_key, cp ? cp->cp_conn : NULL,
> >               args->vec.addr, args->vec.bytes,
> >               need_odp ? ODP_ZEROBASED : ODP_NOT_NEEDED);
> > +get_mr_done:
> > +     if (cp && !need_odp &&
> > +         atomic_dec_and_test(&cp->cp_rdma_map_pending) &&
> > +         wq_has_sleeper(&cp->cp_waitq))
> > +             wake_up_all(&cp->cp_waitq);
> >
> > +get_mr_failed:
> >       if (IS_ERR(trans_private)) {
> >               /* In ODP case, we don't GUP pages, so don't need
> >                * to release anything.
> > diff --git a/net/rds/rds.h b/net/rds/rds.h
> > index f476168c904c..35cce56d88a3 100644
> > --- a/net/rds/rds.h
> > +++ b/net/rds/rds.h
> > @@ -119,6 +119,7 @@ struct rds_conn_path {
> >
> >       struct workqueue_struct *cp_wq;
> >       atomic_t                cp_state;
> > +     atomic_t                cp_rdma_map_pending;
> >       unsigned long           cp_send_gen;
> >       unsigned long           cp_flags;
> >       unsigned long           cp_reconnect_jiffies;
>
