Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646029;
	b=xT5aNlnBKSEbAKK/6ocXofaHflLRqjqhm/ChQL3oDJ5k2weh/hdJdzXpt16+qSi5WXpD
	 T4pHqAljFOtS/DiFbRqJbjxmvEnIHL+DXDLQykjId31J8TeoYu/S6sCsEZlZaEq5ocss8
	 31h7g0pzxzNwvtZX/pr/ExwUVXBz/fTb8EQsFlfEtlNeIh1K0madr78v0yRHLYtDwn9zt
	 ZJlk8ajJXqpS0k0SC4SlUxq1uXYBC0FmTkQ80E1o3FVU3ZLfN16X5kCFdCsH0A8kEOTXW
	 GokV+rVgisLZLZ/1uaVgo56dfihs3QtV9uXdyfImp+6mKy+1EnnGWRVnnyrHdQkDtQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lCNKfqUkIiRhGcuYOyWatNUR0RaXJh19ApSpC+TiBVE=;
	b=vREZ6umCwryolg+K6UCrG7U2pi1v106/+SDmDRgfdzv3KSIQZC+23/ldGueD+pTpEBLQ
	 h39kGx7Yu2DbKK+vGm2VtEvzs2qnePTRGS2G5jDDeYbz98DLFZPGk6C8kU9I7kkaAWl4l
	 txqra7SKL640GXihO7Ed9txw/5HlA6jCGCSL83WR3fKaAKAeXCKOzDQAxTcS/6ygB+IFY
	 zF28t3kXU46x3PgTZ8GWvjlv3ng5kj6TUSGa3PceGM0nicJ87mwdRLWYcFJIe0sLjCCoT
	 Lg9Qb7UzezrhAM5W5f4xkk803lRoF3ROtlI3kbSFofjQbtGPoyW7+hGKyIPMnGBrKBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=ZWfXMesD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8712E606A33B
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 12:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8712E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=ZWfXMesD
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso3547887a12.1
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 04:20:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796646027; cv=none;
        d=google.com; s=arc-20260327;
        b=Uv+JFxNSk/Zpaftbs0HXvrGquypXbpJipsqSH9wVMlBQF9lsvLr7rWqWBUXCeIzf9h
         aSqpIaMYHIlqQeXn4YR4ujIIRRF+rIWSfEtFB0FJUHq3P7ZoHt3376sfdMvQR2jQRAUF
         eTrlI0WybxHSl0HCmw6+na510YSKBTnWg/OIEUu/pay3xCJOutZMbXmDMnlXSMBaFzaf
         kJrZcvXLChi/WfG9b0ZQN4i4nic7NJi2uPgxv/PZxhgmTfhFb8qvD1ieswmFUrCHYcTV
         riRPXnAo9r7XePqbrIPy6S+0MIOGME14s/Gvvp6ScMMr2J5vzVHJi5IMeK9ojcbRWP+z
         4x9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lCNKfqUkIiRhGcuYOyWatNUR0RaXJh19ApSpC+TiBVE=;
        fh=YyO7SLj25Ddw0LbyzWyIvxH/mUoahHRvKpafewsdK68=;
        b=j8GBlvBd6cy8UkJgA/VMADDiQIKqPRUlezeSuFJ0o2/pMyRcmJcPcu65hjuGMF74Wa
         1AuaJX5xSNNYImE2XHIjqlqfx3VsUbbu8CETZej2XZ8K2wAM3nEmFpMC/vY2MU90uh4g
         N1G4D4AG+/ILRzH060aqsD9988iPU5dcafu+aOa71IolXubWYEH+KsEIp8cxT68q7pTs
         6IHdPZlaGUqdsZXLrGM66IXGm2JvkJIIqJjVJg0NfF6dx39bbF8dbGoG8+SnuSa0ETkm
         VpDNDtv5E+WabEqsDUclI1/U8LaTkYiESeMiT365AahLQTnlbDbzLQblylJydenNyo3U
         OuOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796646027; x=1797250827; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lCNKfqUkIiRhGcuYOyWatNUR0RaXJh19ApSpC+TiBVE=;
        b=ZWfXMesDG1ErzTA0nvtvZn82KX/uWFV1ViJ/JRrD3B4eyF8crsqlNx1zTtx7/4XxvT
         a+flzN69yzk3gvUA/leQaT+j3v+WJpR8o4YQiGoI6t5eCdBtMgT+r/t66UIuVQWL/OuY
         6ErUqt39thd3+evttXQMHlPQnQzYmSV8UiEAI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646027; x=1797250827;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lCNKfqUkIiRhGcuYOyWatNUR0RaXJh19ApSpC+TiBVE=;
        b=VsIkuzC2+61pOB1+P3bdAWh4IB4iRsKCqCd9tg2NxhYA06ODpTH9H1udRwiDz+6YRZ
         Xq0mCw5rVNi8hHqWViiTQoo3c4wigxo8Cl8JDyWI4qvYa/wjlyvlTS8hiwzTq6wksm9f
         +XkUatVgt6/MGRZrHZQ6aUFqW6PcZsD9Z4q9uLJLT0IOZEihWOMsXuhwdCF6YOMXSOqW
         vHg+wxHBkziyBP4UoBYpZrPi6PMjjqhkhNuy7rul/93CZSEXs0K8hQH1sB8DVifXS50+
         cZJMP2NcfCtIr16GR8bdfWOd2pDlOxNtQBrtOJnh71ejpfT/hCfDRud6Eu+fDR7pEGku
         Znbg==
X-Forwarded-Encrypted: i=1; AL+hErG5SXySAfTE286INlvrpVfOh83QjfW1jmFRtQtOIDbrzNZK1ycNF+yLYP97pRQhQ1JHUTZ/2CGAigHF@vger.kernel.org
X-Gm-Message-State: AB4q+uFCZYU2V2v1iC7OTUTkyIkAlqTKx2+Pqb0LMg0rnluP3lRDwV5k
	WzgN8cx1/dABL6yPisvFfFv1K5oJrI0v5qMBVswnIVpmPLHqrMRNIYVQJS4l9TmY9bqwDykECgx
	KdKlcWq7Yq0qqUfYzqdkd+zNAUeK5PqcqpEYuH+QnDw==
X-Gm-Gg: AZFdTZdmKW2b3DVU0cUYyyRQd5i+yjW34OOoCRfFTcDbQPmVAnKnv0dtdS9x0Ci3qDJ
	ZAuvzr9mOMgdDMdoSlzXcm+ctA0RIlSDTotfnVuoKqoe4jvxYghUu8hMBIOMHuiZikeqKSBTI7v
	Cn5usnOjDsuj/mQjazIizlEs09K1coda0/jW5zr7XgVvhNie3AvbCb0cq5V/ccboSYWjeLbE9xg
	KrobB6JZ+1JgWJXE8NBR/ZkG7t9+oMVfhIqwJGegU2boWci/CetCHqN3Y/Cl81CqEOypTjBhqhS
	8hg9Q8bMdgi+QzNQIGYXY9BTcS5okglSO+hndGIeFaKKtZCPElKX4J7StvLCS/plM9DVFuDKwRj
	/oqbr8rCQ9R0HeyotEYCQF73i8jyaB3R7bcGgGl//6VD5u65Nm+ov46Z7zgxyQIYAL33oWSA/CA
	24tXcf6X3xQH4VI0as38vKPYNglMFSnyhfWlnT7u16vKJbnutwUEv4rsSrmT3M3K7KjpiHC+VPP
	8V9
X-Received: by 2002:a05:6402:c6d0:20b0:6ba:c8d4:1cad with SMTP id
 4fb4d7f45d1cf-6bd38e51502mr793993a12.15.1796646026728; Mon, 07 Dec 2026
 04:20:26 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201120335.3527546-1-piyus@iiitd.ac.in> <1cecd60a62106e4586f6c58ec1e1e2259ff3c219.camel@kernel.org>
In-Reply-To: <1cecd60a62106e4586f6c58ec1e1e2259ff3c219.camel@kernel.org>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Mon, 7 Dec 2026 17:50:14 +0530
X-Gm-Features: Aa3M54pyEsnO-SA8HpynB8c-85f4q42ot5JNNYwptc5O_bfUsKNzq_AIxjAn-Cc
Message-ID: <CADq=QSw7=PcRjbbzuVAMW2HO3NnEWZB2QvD3-nKcMz3qKqtiOA@mail.gmail.com>
Subject: Re: [PATCH net v2] net/rds: do not leave ic->i_cm_id pointing at a
 freed cm_id
To: Allison Henderson <achender@kernel.org>
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, 
	rds-devel@oss.oracle.com, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Santosh Shilimkar <ssantosh@kernel.org>, Avinash Repaka <avinash.repaka@oracle.com>, 
	linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Allison,

Thanks for reviewing the patch! v3 is out.
https://lore.kernel.org/all/20261207121006.2416725-1-piyus@iiitd.ac.in/

We have incorporated your suggestions and Sashiko's comments.

Thanks for the pointers on fixing the destroyed-QP crash problem.
We'll go through them and post another patch.

Best,
Piyus

On Mon, Dec 7, 2026 at 1:47=E2=80=AFPM Allison Henderson <achender@kernel.o=
rg> wrote:
>
> On Tue, 2026-12-01 at 17:33 +0530, Piyus Kedia wrote:
> > rds_ib_conn_path_shutdown() frees the connection's rdma_cm_id and only
> > clears ic->i_cm_id afterwards:
> >
> >       rdma_destroy_id(ic->i_cm_id);
> >       if (ic->rds_ibdev)
> >               rds_ib_remove_conn(ic->rds_ibdev, conn);
> >       ic->i_cm_id =3D NULL;
> >
> > so between the free and the clear the field points at freed memory.  Bo=
th
> > FRMR paths read it with nothing that excludes this teardown -
> > rds_ib_get_mr() from sendmsg()'s RDS_CMSG_RDMA_MAP handling, and
> > rds_ib_post_inv() from the MR pool flush - and the NULL test in
> > rds_ib_post_inv() does not help, because the pointer is not NULL, it is
> > dangling:
> >
> >   BUG: KASAN: slab-use-after-free in rds_ib_unreg_frmr+0x119/0x860
> >   Read of size 8 at addr ffff888022d67010
> >    rds_ib_unreg_frmr+0x119/0x860
> >    rds_ib_flush_mr_pool+0x685/0x9f0
> >    rds_ib_flush_mrs+0x57/0xc0
> >    rds_release+0xc9/0x220
> >    __sock_release+0x65/0x160
> >
> >   Allocated by task 37:
> >    __rdma_create_id+0x48/0x4f0
> >    __rdma_create_kernel_id+0x3c/0x80
> >    rds_ib_conn_path_connect+0xfa/0x320
> >
> >   Freed by task 9508:
> >    kfree+0x1c7/0x660
> >    rds_ib_conn_path_shutdown+0xc2b/0xd30
> >    rds_conn_shutdown+0x3ca/0x940
> >
> > The load and the NULL test that KASAN caught are in rds_ib_post_inv(),
> > which the compiler inlines into rds_ib_unreg_frmr(), hence the frame.
> >
> > Clear ic->i_cm_id before destroying it, so a racing reader sees NULL
> > rather than freed memory, and test the pointer in rds_ib_post_reg_frmr(=
)
> > the way rds_ib_post_inv() already does - it is the one FRMR site that
> > dereferenced it without a test, and -ENODEV is what rds_ib_get_mr()
> > already reports for the same condition, so __rds_rdma_map() starts a
> > reconnect and rds_sendmsg() returns -EAGAIN.
> >
> > The readers hold no lock, so the store is WRITE_ONCE() and each reader
> > takes a single READ_ONCE() snapshot; rds_ib_get_mr() was loading the
> > field twice.  rds_ib_conn_path_connect() frees before clearing on both =
of
> > its failure paths and gets the same treatment.
> >
> > This does not serialise the two sides: a reader that has already loaded=
 a
> > non-NULL pointer can still be preempted before using it.  Closing that
> > would mean giving the registration path the exclusion the other users o=
f
> > ic->i_cm_id have, which is a larger change than this one.
> >
> > We found this with a syzkaller-based fuzzing harness driven by an AI to=
ol.
> >
> > Fixes: 1659185fb4d0 ("RDS: IB: Support Fastreg MR (FRMR) memory registr=
ation mode")
> > Cc: stable@vger.kernel.org
> > Link: https://lore.kernel.org/all/20261128033737.467966-1-piyus@iiitd.a=
c.in/
> > Suggested-by: Allison Henderson <achender@kernel.org>
> > Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
>
> Hi Piyus,
>
> Thanks for the v2.  It looks like it has some sashiko findings, and at le=
ast wo of its
> points should be fixed in v3, both straightforward:
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261201120335.352754=
6-1-piyus%40iiitd.ac.in
>
> In rds_ib_conn_path_connect(), assign rdma_create_id() to the local cm_id=
 and do the
> IS_ERR() check on that, so only a valid pointer is ever stored in ic->i_c=
m_id. Today
> a reader can see the ERR_PTR.  Then the store in rds_ib_cm_handle_connect=
() should be
> WRITE_ONCE() too.
>
> The comment nits are worth picking up as well. The findings about the inf=
o visitors
> in ib.c are pre-existing and not something this patch needs to solve.
>
> The two high findings have one root cause: the FRMR posters aren't exclud=
ed from
> teardown. Your commit message already says this patch doesn't close that,=
 and I'm
> fine with it as a first step, so please keep that paragraph.
>
> For the destroyed-QP crash you mentioned sending a separate fix for: what=
 the
> registration path needs is a gate that shutdown waits on. The UEK tree ha=
s one you
> can use as a model, and it has been on my backlog:
>
> https://github.com/oracle/linux-uek/commit/81b038b57dee
>
> That's a big commit, but the relevant part is cp_rdma_map_pending (in rdm=
a.c, connection.c
> and rds.h). rds_cmsg_rdma_map() increments the counter, then checks rds_c=
onn_path_up()
> and backs off if the path isn't up. rds_conn_shutdown() waits for the cou=
nter to reach
> zero after moving the state out of UP and before calling the transport sh=
utdown.
> Upstream would need to keep the rds_conn_connect_if_down() call when back=
ing off.
>
> You're welcome to pick that up as a separate patch if you like.  Note it =
covers
> registration only. The invalidate path in your KASAN trace needs a separa=
te change. If
> you choose to pursue it, please reference the UEK commit in the commit me=
ssage. If it's
> more than you were looking to take on, that's fine too, just let me know =
and I'll circle
> back to it.
>
> Thanks!
> Allison
>
> > ---
> >
> > Changes in v2, all from Allison Henderson's review of v1
> > <https://lore.kernel.org/all/20261128033737.467966-1-piyus@iiitd.ac.in/=
>:
> >
> >  - the claim that the rxe "qp has been destroyed" crash comes from the =
freed
> >    cm_id is gone from the commit message.  The review is right, as is t=
he same
> >    point in the Sashiko review of v1 <sashiko-outbox-239301@kernel.org>=
:
> >    rdma_destroy_qp() frees the QP inside ib_destroy_qp() and clears id.=
qp only
> >    afterwards, so that post went through a live cm_id and the new test =
here does
> >    not close it.  It needs its own fix, which I will send separately ra=
ther than
> >    keep the claim.
> >  - "rds_ib_remove_conn() can sleep" is gone from the comment and the co=
mmit
> >    message.  It takes ib_nodev_conns_lock and rds_ibdev->spinlock and d=
oes a
> >    kref put; nothing in it sleeps.  The reorder stands on the window it=
self,
> >    however short it is.
> >  - the load and the NULL test are rds_ib_post_inv()'s, not rds_ib_unreg=
_frmr()'s.
> >    The comment in rds_ib_conn_path_shutdown(), the new comment in
> >    rds_ib_post_reg_frmr() and the commit message all name post_inv now,=
 and the
> >    message says why KASAN prints the other frame.
> >  - WRITE_ONCE() for the store, and a single READ_ONCE() snapshot in eac=
h reader.
> >    rds_ib_get_mr() was loading ic->i_cm_id twice; it takes one snapshot=
 now.
> >  - both failure paths of rds_ib_conn_path_connect() clear the field bef=
ore the
> >    free, the same way the shutdown path now does.
> >  - rds_ib_post_reg_frmr() reports -ENODEV, not v1's -ECONNABORTED, so
> >    __rds_rdma_map() calls rds_conn_connect_if_down() and rds_sendmsg() =
returns
> >    -EAGAIN and retries once the connection is back.
> >  - Co-developed-by: added ahead of Kapil's Signed-off-by, which otherwi=
se read
> >    as if he had handled the patch before its author.
> >
> > CONFLICT WITH net-next.  This targets net.  The CI on v1 reported a con=
flict
> > with commit 5b61d9aed8f6 ("net/rds: give cm_id->context a reference on =
its
> > connection") in net-next, and v2 still touches the same two regions: bo=
th
> > failure paths of rds_ib_conn_path_connect().  Both should resolve as "k=
eep both
> > sides" - clear ic->i_cm_id, then rdma_destroy_id(), then whatever that =
commit
> > adds to the same path.  I do not have net-next here to build that merge=
, so
> > the resolution above is its shape and not a tested one; happy to post a
> > net-next version separately if that is easier to carry.
> >
> > Compile-tested on the base below with CONFIG_RDS_RDMA=3Dy: net/rds buil=
ds clean
> > and checkpatch --strict is quiet.
> >
> > Both reproducers are available on request; per security-bugs.rst they a=
re not
> > posted.
> >  net/rds/ib_cm.c   | 27 ++++++++++++++++++++-------
> >  net/rds/ib_frmr.c | 19 +++++++++++++++++--
> >  net/rds/ib_rdma.c |  7 ++++++-
> >  3 files changed, 43 insertions(+), 10 deletions(-)
> >
> > diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
> > index 16bfeaaf3b97..1de3866b1ab6 100644
> > --- a/net/rds/ib_cm.c
> > +++ b/net/rds/ib_cm.c
> > @@ -978,6 +978,7 @@ int rds_ib_conn_path_connect(struct rds_conn_path *=
cp)
> >       struct sockaddr_storage src, dest;
> >       rdma_cm_event_handler handler;
> >       struct rds_ib_connection *ic;
> > +     struct rdma_cm_id *cm_id;
> >       int ret;
> >
> >       ic =3D conn->c_transport_data;
> > @@ -994,7 +995,7 @@ int rds_ib_conn_path_connect(struct rds_conn_path *=
cp)
> >                                    RDMA_PS_TCP, IB_QPT_RC);
> >       if (IS_ERR(ic->i_cm_id)) {
> >               ret =3D PTR_ERR(ic->i_cm_id);
> > -             ic->i_cm_id =3D NULL;
> > +             WRITE_ONCE(ic->i_cm_id, NULL);
> >               rdsdebug("rdma_create_id() failed: %d\n", ret);
> >               goto out;
> >       }
> > @@ -1006,8 +1007,12 @@ int rds_ib_conn_path_connect(struct rds_conn_pat=
h *cp)
> >       ret =3D rdma_restrict_node_type(ic->i_cm_id, RDMA_NODE_IB_CA);
> >       if (ret) {
> >               rdsdebug("rdma_restrict_node_type() failed: %d\n", ret);
> > -             rdma_destroy_id(ic->i_cm_id);
> > -             ic->i_cm_id =3D NULL;
> > +             /* Clear it before the free, as rds_ib_conn_path_shutdown=
()
> > +              * does: the readers below take no lock.
> > +              */
> > +             cm_id =3D ic->i_cm_id;
> > +             WRITE_ONCE(ic->i_cm_id, NULL);
> > +             rdma_destroy_id(cm_id);
> >               goto out;
> >       }
> >
> > @@ -1047,8 +1052,9 @@ int rds_ib_conn_path_connect(struct rds_conn_path=
 *cp)
> >       if (ret) {
> >               rdsdebug("addr resolve failed for cm id %p: %d\n", ic->i_=
cm_id,
> >                        ret);
> > -             rdma_destroy_id(ic->i_cm_id);
> > -             ic->i_cm_id =3D NULL;
> > +             cm_id =3D ic->i_cm_id;
> > +             WRITE_ONCE(ic->i_cm_id, NULL);
> > +             rdma_destroy_id(cm_id);
> >       }
> >
> >  out:
> > @@ -1077,6 +1083,7 @@ void rds_ib_conn_path_shutdown(struct rds_conn_pa=
th *cp)
> >  {
> >       struct rds_connection *conn =3D cp->cp_conn;
> >       struct rds_ib_connection *ic =3D conn->c_transport_data;
> > +     struct rdma_cm_id *cm_id;
> >       int err =3D 0;
> >
> >       rdsdebug("cm %p pd %p cq %p %p qp %p\n", ic->i_cm_id,
> > @@ -1178,7 +1185,14 @@ void rds_ib_conn_path_shutdown(struct rds_conn_p=
ath *cp)
> >               if (ic->i_recvs)
> >                       rds_ib_recv_clear_ring(ic);
> >
> > -             rdma_destroy_id(ic->i_cm_id);
> > +             /* Clear the pointer before freeing what it points at, so=
 a
> > +              * racing reader sees NULL instead of a dangling pointer.
> > +              * rds_ib_post_inv() and rds_ib_get_mr() read ic->i_cm_id
> > +              * without holding anything that excludes this teardown.
> > +              */
> > +             cm_id =3D ic->i_cm_id;
> > +             WRITE_ONCE(ic->i_cm_id, NULL);
> > +             rdma_destroy_id(cm_id);
> >
> >               /*
> >                * Move connection back to the nodev list.
> > @@ -1186,7 +1200,6 @@ void rds_ib_conn_path_shutdown(struct rds_conn_pa=
th *cp)
> >               if (ic->rds_ibdev)
> >                       rds_ib_remove_conn(ic->rds_ibdev, conn);
> >
> > -             ic->i_cm_id =3D NULL;
> >               ic->i_pd =3D NULL;
> >               ic->i_send_cq =3D NULL;
> >               ic->i_recv_cq =3D NULL;
> > diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
> > index 8397aa4a17ac..1fd7837dd53b 100644
> > --- a/net/rds/ib_frmr.c
> > +++ b/net/rds/ib_frmr.c
> > @@ -123,6 +123,7 @@ static void rds_ib_free_frmr(struct rds_ib_mr *ibmr=
, bool drop)
> >  static int rds_ib_post_reg_frmr(struct rds_ib_mr *ibmr)
> >  {
> >       struct rds_ib_frmr *frmr =3D &ibmr->u.frmr;
> > +     struct rdma_cm_id *i_cm_id;
> >       struct ib_reg_wr reg_wr;
> >       int ret, off =3D 0;
> >
> > @@ -164,7 +165,21 @@ static int rds_ib_post_reg_frmr(struct rds_ib_mr *=
ibmr)
> >                       IB_ACCESS_REMOTE_WRITE;
> >       reg_wr.wr.send_flags =3D IB_SEND_SIGNALED;
> >
> > -     ret =3D ib_post_send(ibmr->ic->i_cm_id->qp, &reg_wr.wr, NULL);
> > +     /* Test it the way rds_ib_post_inv() does: the teardown clears
> > +      * ic->i_cm_id and nothing here excludes it.  -ENODEV is what
> > +      * rds_ib_get_mr() reports for the same condition, and
> > +      * __rds_rdma_map() turns that into rds_conn_connect_if_down() an=
d
> > +      * rds_sendmsg() into -EAGAIN, so the caller retries once the
> > +      * connection is back.
> > +      */
> > +     i_cm_id =3D READ_ONCE(ibmr->ic->i_cm_id);
> > +     if (!i_cm_id || !i_cm_id->qp) {
> > +             rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_ST=
ALE);
> > +             ret =3D -ENODEV;
> > +             goto out_inc;
> > +     }
> > +
> > +     ret =3D ib_post_send(i_cm_id->qp, &reg_wr.wr, NULL);
> >       if (unlikely(ret)) {
> >               /* Failure here can be because of -ENOMEM as well */
> >               rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_ST=
ALE);
> > @@ -270,7 +285,7 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
> >  {
> >       struct ib_send_wr *s_wr;
> >       struct rds_ib_frmr *frmr =3D &ibmr->u.frmr;
> > -     struct rdma_cm_id *i_cm_id =3D ibmr->ic->i_cm_id;
> > +     struct rdma_cm_id *i_cm_id =3D READ_ONCE(ibmr->ic->i_cm_id);
> >       int ret =3D -EINVAL;
> >
> >       if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
> > diff --git a/net/rds/ib_rdma.c b/net/rds/ib_rdma.c
> > index db7e92e7bd29..b85486734a4b 100644
> > --- a/net/rds/ib_rdma.c
> > +++ b/net/rds/ib_rdma.c
> > @@ -549,6 +549,7 @@ void *rds_ib_get_mr(struct scatterlist *sg, unsigne=
d long nents,
> >       struct rds_ib_device *rds_ibdev;
> >       struct rds_ib_mr *ibmr =3D NULL;
> >       struct rds_ib_connection *ic =3D NULL;
> > +     struct rdma_cm_id *i_cm_id;
> >       int ret;
> >
> >       rds_ibdev =3D rds_ib_get_device(rs->rs_bound_addr.s6_addr32[3]);
> > @@ -604,7 +605,11 @@ void *rds_ib_get_mr(struct scatterlist *sg, unsign=
ed long nents,
> >
> >       if (conn) {
> >               ic =3D conn->c_transport_data;
> > -             if (!ic || !ic->i_cm_id || !ic->i_cm_id->qp) {
> > +             /* One snapshot: the teardown can clear ic->i_cm_id betwe=
en
> > +              * two loads of it.
> > +              */
> > +             i_cm_id =3D ic ? READ_ONCE(ic->i_cm_id) : NULL;
> > +             if (!i_cm_id || !i_cm_id->qp) {
> >                       ret =3D -ENODEV;
> >                       goto out;
> >               }
> >
> > base-commit: 639a75a3539f621e4437ffeec7ab51bf8a1fb170
>
