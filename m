Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120203;
	b=AJUB6yxe824kAONWBfqRvdIZXG7s+XHpCKWVoBJOiStf/MPMjCrZr6J0fOb/n8C8qsKy
	 bl3ZNEZgFUm2VzBZlnLc8NPokqCUdzgXPXL9oHB0WHnSkE1arxu81Wv12hKIxV7HDyeak
	 kS244K0/vbmqhJRBFm4IL3rYc/NJPJBFC5jMyYNL2/gU0jw5Ydvhu/PH1SZgjTnxk+LMF
	 39e8hyHPkSYkW+eIt88YOJQa9JCtmRQAldjDopjSWi4P9v5NXRg4eSseEDQDqFWKkz/tp
	 hgHIvSRk643J612Ibj1kbnk78+yK0rwPqL9g24yJPCu4XEIAdSTMAXEftR9fAuYirzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120203;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dy7zgOAa+g7Z4w7GsBElK19tEXh9SVbcxxi8399D8aw=;
	b=tPnia8USDDLRzJczAIMlSE6Fw9DMUeA5Pk3SD5VS7LlINhAUqxu1XsZxmXMjV5gRtgs1
	 Kr4BChbO+PzC0MQNVvLlJGuF0fqr3W2Eid8rkSNp3Gzbv1xJLctKDN4JasV+Llq25Y7nu
	 QH/XUBbgsfCIveeJHPmUzszP0kDuFtKqsfH/0SjEqLbRzrcH75szkr+HqrDXj+2LiXvP9
	 gTWDGUOfHcgRkwUoYIteDqLr+vYHVrXs7tOpDB0Jr+D08pVu1WM5KRxlL2cjeroxuOBh9
	 JdPAi1GUJd0JAgecKRQK64IyiykIMHaqG9kdMd69wz2cRCNrQnjiQknTpkML26XbATw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZpCuHsn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62DA606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 13:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZpCuHsn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39BC61F000D9;
	Thu, 24 Dec 2026 13:50:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798120203;
	bh=dy7zgOAa+g7Z4w7GsBElK19tEXh9SVbcxxi8399D8aw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SZpCuHsnJZrAudQep4PICUMF+sJkL3kIha+EOftbhuE/euUAd9FKOTiX4bykuOvRK
	 zZ+C6AiD7OS18CqFG+NthVh+SSUMC6xXdD7XF1fU9NBuGLqEKYA4PQxV6o/fMHJSwX
	 tNYy4kqTcRbEnWv3CnJ4WWhWLO/hqo4ke+eTs1wSllsRdpkx8KmWh6oNxPkdUiHrvc
	 D03KpCIe3Dv96NfOSbOZNKK/Hv6Zoeyf/t8elGLmlHy47C2Xa4E7W0osnMEp1RNvAa
	 4ef8G2bg6I2dUJmXcyhpVP1JEY6n0Kk1ei1ZnKhxBts+mXsHSz69McoBCzE01+T2cO
	 Zd/la+c1Dd/rw==
Message-ID: <sashiko-outbox-287394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next 1/2] RDMA/siw: Advance the ORQ when a READ
 completes in error
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Sawyer" <james@jamessawyer.co.uk>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261224-siw-flush-reads-v1-1-b850c41c4194@jamessawyer.co.uk>
References: <20261224-siw-flush-reads-v1-0-b850c41c4194@jamessawyer.co.uk>
 <20261224-siw-flush-reads-v1-1-b850c41c4194@jamessawyer.co.uk>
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
Date: Thu, 24 Dec 2026 13:50:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] RDMA/siw: unconditional orq_get++ in siw_rdmap_complete()
  corrupts ORQ
--

commit ad17bf840e786b8078d814f8dc8ee0ba4c4cc3ef
Author: James Sawyer <james@jamessawyer.co.uk>

RDMA/siw: Advance the ORQ when a READ completes in error

This commit takes qp->orq_lock and increments qp->orq_get when disabling
the current ORQ entry on the RDMAP_RDMA_READ_RESP error path in
siw_rdmap_complete().

> diff --git a/drivers/infiniband/sw/siw/siw_qp_rx.c b/drivers/infiniband/s=
w/siw/siw_qp_rx.c
> index 92110132ee562..2df74be69ddd1 100644
> --- a/drivers/infiniband/sw/siw/siw_qp_rx.c
> +++ b/drivers/infiniband/sw/siw/siw_qp_rx.c
> @@ -1319,8 +1319,14 @@ static int siw_rdmap_complete(struct siw_qp *qp, i=
nt error)
>  			rv =3D siw_check_tx_fence(qp);
>  		} else {
>  			/* Disable current ORQ element */
> -			if (qp->attrs.orq_size)
> +			if (qp->attrs.orq_size) {
> +				unsigned long flags;
> +
> +				spin_lock_irqsave(&qp->orq_lock, flags);
>  				WRITE_ONCE(orq_get_current(qp)->flags, 0);
> +				qp->orq_get++;
> +				spin_unlock_irqrestore(&qp->orq_lock, flags);
> +			}
>  		}
>  		break;
> =20

[Severity: High]
Can this unconditional qp->orq_get++ advance qp->orq_get past qp->orq_put
when siw_rdmap_complete() is reached for an unrelated WQE?

A remote peer can send two non-LAST segments of an RDMAP_SEND so that
qp->rx_fpdu stays on &qp->rx_untagged with more_ddp_segs set,
first_ddp_seg cleared, and wqe->wr_status =3D=3D SIW_WR_INPROGRESS.

If the peer then sends a header with opcode RDMAP_RDMA_READ_RESP and an
invalid DDP or RDMAP version, siw_get_hdr() copies it into srx->hdr.ctrl
and returns -EINVAL before set_rx_fpdu_context() updates qp->rx_fpdu.

siw_tcp_rx_data() sees more_ddp_segs and calls siw_rdmap_complete(qp,
-EINVAL), which dispatches solely on __rdmap_get_opcode(&srx->hdr.ctrl)
and increments qp->orq_get without verifying that the active WQE is a READ
or that the current ORQ slot has non-zero flags.

On an empty ORQ (orq_size >=3D 2), this regression leaves qp->orq_get ahead
of qp->orq_put while the QP is still in RTS before asynchronous LLP close
runs:

CPU0                              CPU1
siw_tcp_rx_data()
  siw_get_hdr() -> -EINVAL
  siw_rdmap_complete(qp, -EINVAL)
    qp->orq_get++ (0 -> 1)
  siw_qp_cm_drop(qp, 1)
                                  siw_post_send() (READ)
                                    siw_activate_tx()
                                      qp->orq[0] =3D rreq (orq_put: 0 -> 1)
siw_qp_llp_close()
  siw_sq_flush()
    qp->orq[1].flags =3D=3D 0         <-- breaks; qp->orq[0] never completed

Because siw_post_send() does not check tx_suspend, a READ queued into
qp->orq[0] before siw_qp_llp_close() is never flushed, hanging consumers
like nvmet-rdma in D state during queue teardown.  On a non-empty ORQ, the
same misdispatch wipes and skips a live pending READ at qp->orq_get.

Restoring frx->prev_rdmap_op on early siw_get_hdr() errors when
frx->more_ddp_segs is set, and checking both that the active WQE is a READ
and that READ_ONCE(orq_get_current(qp)->flags) is non-zero before
advancing qp->orq_get, would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-siw-flush-=
reads-v1-0-b850c41c4194@jamessawyer.co.uk?part=3D1
