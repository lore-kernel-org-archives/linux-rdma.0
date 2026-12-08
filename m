Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696657;
	b=TtAHz3rsJ/jRRcaD79OdVSDHPKX+O0P6WYE7wojo0SxlCKk/dLlgaGJrDOtbNLv7Eq3D
	 oQ8XZj9y7xEQVBdbkn6lr8A70Wfc/L+Y3FoYCCiv7jUofDpRKEDfgKt5mIyL7aeKhc4Nb
	 ExeSj+ufZ9bB1x2/mNGCJEzUu1kRZ9hS2IAIUpAvdL5eTkoIusPv9Nk5/ietd7Zv8WfCA
	 +1HvV7jNVbUVKxStiBU0WdGnofH32gtD7MMKTAUxsy+d8c9sa6vCa3TLc8p1kAStmsn0+
	 yR2oBa87bEGJJGy86LyPJDYBn2siOUpW0jn7jDKiFqVi98WHEciZ349pgqfAbGe0kOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696657;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K1DClSU7GjKB/d+O3fqYc5/oiU41hg+KtDjpfqOK/ao=;
	b=4MJB0tmAXU+wBkM2TMhto/GgzAvpePUfUsH/Z5UBoJBj/IuS0vJON3QG4rnmONqOOtw6
	 wv688h2RmTI5cFvdQj198lLdvKpH0TYO9L3CqFr0BU/Cb2nBFcEONsp2APdwDpqWiOeAl
	 x7wBtiUaogJG0mKj9+JQe6rHeZZV4yBWoTjBOvTNXRhfWXiDaOsfrW+Aa94Oxu1tdm8bY
	 eM7et6/2lfr0agCn0Q7LUBdTEi7jPY7uEWY+4ifZpHuBkW1v43wh5tnuULPMPfnnh30v5
	 JkgcRqKe+8ORfzPbqrrpl28Cy2ut/y9UnVsVfBTOqR6sJezfHVeHT5GNjms3FwgDxMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B/tBb/hj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55C4606A6A2
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 02:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B/tBb/hj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75C3B1F00A06;
	Tue,  8 Dec 2026 02:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696656;
	bh=K1DClSU7GjKB/d+O3fqYc5/oiU41hg+KtDjpfqOK/ao=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B/tBb/hjR3exu+beSvZx4zumW9kgeLKBMJkr65O/Lnu8QyruIZAxJY2qR5iJHSip6
	 YKawMlOOuCLygvF3S53zcEh4DlEhH/fRCCKIh0XfvGotYJDi2eaF2/sXW869O6PEU3
	 HjCGXWTuQyDRBQe4xv3l8sBr3wCQKy2Seedm9WT83aGwxlS0CxBi8w7Bkjip7VTdWY
	 LAJZpPKAmtAHznxDnCI8GWUELWGEqQC3YGuZghzr9QBNURPlLnQ2Q7fbiMEAEyLkMt
	 g3yXWw+M7czOUk92CroNoykFcjzgkWwXALsS4rrSq/NJU7XT4Q448MGedQ9hMcL5qb
	 XS2aqYWnz/ZlQ==
Message-ID: <sashiko-outbox-255619@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next 1/2] RDMA/irdma: Do not flush WQEs when a RoCE
 QP is moved to SQD
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacob Moroni" <jmoroni@google.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261208015538.1050656-1-jmoroni@google.com>
References: <20261208015538.1050656-1-jmoroni@google.com>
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
Date: Tue, 08 Dec 2026 02:24:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/irdma: stale hw_iwarp_state after SQD suppresses SQ
  doorbells
--

commit ae3359d310bb8e2df48ddfd0d29c5c1b3bb783f5
Author: Jacob Moroni <jmoroni@google.com>

RDMA/irdma: Do not flush WQEs when a RoCE QP is moved to SQD

This commit changes irdma_modify_qp_roce() to flush SQ and RQ WQEs only
when transitioning to a state above IB_QPS_SQD instead of above
IB_QPS_RTS, so moving a RoCE QP to SQD no longer flushes WQEs or sets
flush_issued.

> diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/=
irdma/verbs.c
> index 3eb0d4c77c872..9266dfc278dd7 100644
> --- a/drivers/infiniband/hw/irdma/verbs.c
> +++ b/drivers/infiniband/hw/irdma/verbs.c
> @@ -1725,7 +1725,7 @@ int irdma_modify_qp_roce(struct ib_qp *ibqp, struct=
 ib_qp_attr *attr,
>  				iwqp->iwarp_state =3D info.next_iwarp_state;
>  				iwqp->ibqp_state =3D attr->qp_state;
>  			}
> -			if (iwqp->ibqp_state > IB_QPS_RTS &&
> +			if (iwqp->ibqp_state > IB_QPS_SQD &&
>  			    !iwqp->flush_issued) {
>  				spin_unlock_irqrestore(&iwqp->lock, flags);
>  				irdma_flush_wqes(iwqp, IRDMA_FLUSH_SQ |

[Severity: Medium]
Can leaving iwqp->hw_iwarp_state stale at IRDMA_QP_STATE_SQD stall kernel
RoCE sends after an RTS -> SQD -> RTS transition?

When a RoCE QP moves to IB_QPS_SQD, irdma_process_aeq() handles
IRDMA_AE_QP_SUSPEND_COMPLETE and unconditionally sets iwqp->hw_iwarp_state
to info->iwarp_state (IRDMA_QP_STATE_SQD).

When irdma_modify_qp_roce() later moves the QP back to IB_QPS_RTS, it
updates iwqp->iwarp_state and iwqp->ibqp_state, but leaves
iwqp->hw_iwarp_state unchanged, and SQD -> RTS produces no AE.

Now that SQD leaves iwqp->flush_issued cleared, subsequent kernel
irdma_post_send() calls enter the !iwqp->flush_issued branch:

drivers/infiniband/hw/irdma/verbs.c:irdma_post_send() {
    ...
	if (!iwqp->flush_issued) {
		if (iwqp->hw_iwarp_state <=3D IRDMA_QP_STATE_RTS)
			irdma_uk_qp_post_wr(ukqp);
		spin_unlock_irqrestore(&iwqp->lock, flags);
	}
    ...
}

Because iwqp->hw_iwarp_state remains above IRDMA_QP_STATE_RTS,
irdma_uk_qp_post_wr() is skipped, so send WRs are enqueued without ringing
the SQ doorbell and stall on that QP.  Updating iwqp->hw_iwarp_state when
irdma_modify_qp_roce() transitions the QP back to RTS would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208015538.1050=
656-1-jmoroni@google.com?part=3D1
