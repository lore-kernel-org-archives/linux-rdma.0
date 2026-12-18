Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622883;
	b=t/PC1tnbpclVcKilgCCmVE3N8f528T5TFzziXURlqe2qX4cAG/wsi1UtJDDrZSHPnAQj
	 zBehtuigsYbfzZO+QIcXRWMdOEWkLJ/PHdHybnNxKKhiVNKEtSXN7tsiN0dAEVtcZf7jZ
	 4X7rsDY1wVXPAMhVm6TnoMRKR1bwIRYa3WiiXr4RV3AnzRGpLJyHrUDP3BW70bqL6bEbb
	 EzKykZ8Wa8TBgOkiu3OZK8zvoVj9cvSjq8yRsqHipeyfxD+aLIyM11itwR5epBM3iaaeD
	 rVNNaQTTR11Mquo0x/hCN2o5UC8PpQJmnQbBzEGbG1isdjCwOfKtH7LyYccGHSTSnZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622883;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d5jSp3oGUx/cVQ0220XCnAYqjzpiK0/HspzwRRgCFNg=;
	b=dVnXOYbjMDaIgomrzr229/idRnIUU+tOQMq3SOgqB8NyVtPeidObBAmpw9X9oa973IG9
	 ZGrxMSo5+ETeQ2IHf+Wl0PyqQZWnATuCCQHHi7FGXwXIEz/P8dv+CLEmDStwRTnofOO+Y
	 piCQ9O4adny6TgCacqxgpLW5gEL2BunWga/GpjCptpvSo1nYwvDaYGHrBTG/+q0lXYgD0
	 tImOQQHBfXQQEe3nZk9ixZOzwBAN+pSbbICo2dEEy00larXUgmMfq6owqvAii5cwyesTT
	 gBejF0AWdEi5aaPZBz5CXgUa+x4Nk2tfBxM0MrsLZOv3KwZnmZyAwGj0Osmv453eVfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNnyKqrZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0BF0606A32D;
	Fri, 18 Dec 2026 19:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNnyKqrZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F02621F000D9;
	Fri, 18 Dec 2026 19:41:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622882;
	bh=d5jSp3oGUx/cVQ0220XCnAYqjzpiK0/HspzwRRgCFNg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GNnyKqrZ/n0SX8TKJvzW3fVKs85BWeA536G3jssLekhED/peV/xfLO5PAHn7kAkq2
	 gjc3jYyrCHtuzCTBrDzwctVgagsddk82XK0tIG7fCNrji6YWYDGsYBGYaB5xHwsnmY
	 zYjhjysR6emFP+xdCuA3G+qHv/Eug3ehED/qmiwL6dvwkRr6hMuqTYCFFklVjTb7eL
	 CP2iiWCf5Xd6lw+y3vTEeKq1jVc+OSNpyOrG/01rr/cYZF1RMZnA8zYs4m9q+AwMoT
	 IRDWe/JdVCapk1Dgedjb+5kZUT16UYtTGLLPayaBss00nTuRoE6Hddg1WetUAEdOo9
	 pRMwomkKzHICA==
Message-ID: <sashiko-outbox-278551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 02/83] net/smc: don't reuse a receive buffer that a
 pipe still points into
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Linus Torvalds" <torvalds@linux-foundation.org>, "Jeff Layton" <jlayton@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, "David
 Hildenbrand" <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, virtualization@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org, "Jens
 Axboe" <axboe@kernel.dk>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-2-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-2-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:41:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net/smc: unlocked smc_buf_discard() races with
  smcr_link_clear()
- [High] net/smc: smc_buf_discard() allows unprivileged un-accounted RMB
  folio pinning
--

commit 2563f7966b8df13659af1a3fec84501b7c96b077
Author: Christian Brauner <brauner@kernel.org>

net/smc: don't reuse a receive buffer that a pipe still points into

This commit changes smc_buf_unuse() to unlink and free an RMB via a new
smc_buf_discard() helper instead of zeroing and returning it to the link
group when conn->splice_pending is non-zero.

> diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
> index ce2d96d7bdefb..feeae4323f1c6 100644
> --- a/net/smc/smc_core.c
> +++ b/net/smc/smc_core.c
> @@ -1192,10 +1192,24 @@ struct smc_link *smc_switch_conns(struct smc_link=
_group *lgr,
>  	return NULL;
>  }
> =20
> -static void smcr_buf_unuse(struct smc_buf_desc *buf_desc, bool is_rmb,
> -			   struct smc_link_group *lgr)
> +/* take a buffer that can't be reused off its list and free it */
> +static void smc_buf_discard(struct smc_link_group *lgr, bool is_rmb,
> +			    struct smc_buf_desc *buf_desc)
>  {
>  	struct rw_semaphore *lock;	/* lock buffer list */
> +
> +	lock =3D is_rmb ? &lgr->rmbs_lock :
> +			&lgr->sndbufs_lock;
> +	down_write(lock);
> +	smc_lgr_buf_list_del(lgr, is_rmb, buf_desc);
> +	up_write(lock);
> +
> +	smc_buf_free(lgr, is_rmb, buf_desc);
> +}
> +
> +static void smcr_buf_unuse(struct smc_buf_desc *buf_desc, bool is_rmb,
> +			   struct smc_link_group *lgr, bool reuse)
> +{
>  	int rc;
> =20
>  	if (is_rmb && buf_desc->is_conf_rkey && !list_empty(&lgr->list)) {
> @@ -1211,15 +1225,11 @@ static void smcr_buf_unuse(struct smc_buf_desc *b=
uf_desc, bool is_rmb,
>  		}
>  	}
> =20
> -	if (buf_desc->is_reg_err) {
> -		/* buf registration failed, reuse not possible */
> -		lock =3D is_rmb ? &lgr->rmbs_lock :
> -				&lgr->sndbufs_lock;
> -		down_write(lock);
> -		smc_lgr_buf_list_del(lgr, is_rmb, buf_desc);
> -		up_write(lock);
> -
> -		smc_buf_free(lgr, is_rmb, buf_desc);
> +	if (buf_desc->is_reg_err || !reuse) {
> +		/* buf registration failed or a pipe still points into the
> +		 * buf, reuse not possible
> +		 */
> +		smc_buf_discard(lgr, is_rmb, buf_desc);
>  	} else {
>  		/* memzero_explicit provides potential memory barrier semantics */
>  		memzero_explicit(buf_desc->cpu_addr, buf_desc->len);

[Severity: High]
Can smc_buf_discard() race with smcr_link_clear() and cause an RDMA
protection domain use-after-free or NULL pointer dereference?

smcr_buf_unuse() drops lgr->llc_conf_mutex before calling smc_buf_discard().
smc_buf_discard() removes buf_desc from lgr->rmbs[] and drops rmbs_lock, th=
en
calls smc_buf_free() -> smcr_buf_free() -> smcr_buf_unmap_link() across
lgr->lnk[] without holding lgr->llc_conf_mutex:

CPU0                              CPU1
smcr_buf_unuse()
  up_read(&lgr->llc_conf_mutex)
  smc_buf_discard()
    smc_lgr_buf_list_del()
                                  down_write(&lgr->llc_conf_mutex)
                                  smcr_link_clear(lnk, ...)
                                    smcr_buf_unmap_lgr(lnk)
                                    smc_ib_dealloc_protection_domain()
                                    smcr_link_put(lnk)
                                      __smcr_link_clear(lnk)
    smc_buf_free()
      smcr_buf_unmap_link()
        ib_dereg_mr()             <-- use-after-free on freed PD
        smc_ib_buf_unmap_sg()     <-- NULL deref on lnk->smcibdev

On a multi-link SMC-R link group, closing a socket with pending spliced data
while a link-down or link deletion event runs can hit this window.  Because
buf_desc is already off lgr->rmbs[], smcr_buf_unmap_lgr() skips it,
smcr_link_clear() frees lnk->roce_pd and zeroes struct smc_link, and
smcr_buf_free() then deregisters MRs against the freed PD and dereferences a
NULL lnk->smcibdev.

Holding down_read(&lgr->llc_conf_mutex) across smcr_buf_free() would
serialize buffer unmapping against link teardown.

[ ... ]

> @@ -1261,9 +1271,19 @@ static void smc_buf_unuse(struct smc_connection *c=
onn,
>  		SMC_STAT_RMB_SIZE(smc, is_smcd, false, false, bufsize);
>  	}
>  	if (conn->rmb_desc) {
> +		/*
> +		 * A pipe that still holds spliced data points into the rmb so
> +		 * it must not be cleared or handed to the next connection. Free
> +		 * it instead. The pipe has a reference to its pages.
> +		 */
> +		bool reuse =3D !atomic_read(&conn->splice_pending);
> +
>  		bufsize =3D conn->rmb_desc->len;
>  		if (!is_smcd) {
> -			smcr_buf_unuse(conn->rmb_desc, true, lgr);
> +			smcr_buf_unuse(conn->rmb_desc, true, lgr, reuse);
> +		} else if (!reuse) {
> +			bufsize +=3D sizeof(struct smcd_cdc_msg);
> +			smc_buf_discard(lgr, true, conn->rmb_desc);
>  		} else {
>  			bufsize +=3D sizeof(struct smcd_cdc_msg);
>  			memzero_explicit(conn->rmb_desc->cpu_addr, bufsize);

[Severity: High]
Can smc_buf_discard() let an unprivileged user pin unbounded un-accounted R=
MB
folios until host OOM?

Before this patch, closing a spliced connection returned its RMB to
lgr->rmbs[], bounding total RMB memory by RLIMIT_NOFILE, lgr->max_conns, and
DMB slot limits.  With smc_buf_discard(), closing a connection after splici=
ng
1 byte unlinks the RMB, decrements lgr->alloc_rmbs, and frees the DMB slot
and socket fd while the pipe retains a reference to the entire multi-page
compound folio.

Because smc_rx_splice() places the full compound folio into a single
pipe_buffer slot (charged as one page in fs/pipe.c) and RMB allocations in
dibs_lo_register_dmb(), ism_alloc_dmb(), and smcr_new_buf_create() omit
__GFP_ACCOUNT, a repeated 1-byte splice-and-close loop can pin non-swappable
kernel memory at 16x to 256x amplification on SMC-D (up to 1 MiB per slot v=
ia
per-netns net.smc.rmem, or up to 4 MiB on physically contiguous SMC-R),
bypassing memcg and pipe limits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D2
