Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696099;
	b=39qYPjBkAXdkiYGcfZ9M4+tyClWtcYjrqPwpkkiPsB5oh9Runly3UKUKGaDAVZRJF7Lw
	 E/iwraf13Fbop84uj0RjHogfWBmY0Iag1G2ilxdP456NDf+h2P+xecsu5c3DtnttYqmKF
	 h9z54KCyzuQgO/UO+hct6FeZcVrnh8KA1gOLGPmaltXS7WHshv8wEiGc2tZacEdMEJxkL
	 WpFe+V3NholGYJctq9jtb4SfADcstFD6mGVrmHtOEa/q0a+gFjmtTRwYAiwRCK0AU8w7W
	 QbA8ySY5cUN/+K40k4GHguib2VGR8xT7ssfcXNYWeNqho1NwBBvYaFO+IYT+jlAkUiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696099;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Naas4GDjKp5uEKyb6QCCkQ4kSEF9zKjQLa+Bow1XDIw=;
	b=ey88zkOo8I9BS02SjyfGn0UbqMJTsozaA9KP3bF+3IZ5wrR6QJDQLG3II75HG8aosW5a
	 Xs0uCxYTx6+vE+7cNZFVwJDTdHjoWJeELJx78N+Byyh1+/bWVoCKqscZ+MPzGeLvofbl1
	 Q9Peq/HO7V0rOEicLcVML7x4SarvUhlId6oIkT50W58ak9/Fs4r4uxAEUw5zlFCtbIQgC
	 HAbm4zG7OPMU5i3C1HqOLL+UAuQvIUJHplD0EZKW50nPnxAKZ02qPWFzWPU9c6HwTK+hV
	 M5R/QlVkb0RsTLxlWIkFivfFL6Dar++MMaemzoPl9tqyXMa2zBfSBBGj0Vi5ItZCeLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPGq+OPO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6829606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 02:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPGq+OPO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FE0B1F00A10;
	Tue,  8 Dec 2026 02:14:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696099;
	bh=Naas4GDjKp5uEKyb6QCCkQ4kSEF9zKjQLa+Bow1XDIw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nPGq+OPOqVuIcJJ95z4/twrGxkfK7M0+tj1fqff5PDGd12FAxABRgvJI1+wi2RxhS
	 zAjTOhiUl9CAs084hiBAkmfXjGx6Wq4YvLzHId6F3Pxj8R3EAPL+0D5XpbLFFNFTGq
	 gQ9w24FwqK2Pz/JG/vgBtQzs2mZBlX5XT1JDhDd5lP2LQKSjZlJx9RTWugc6TLinSj
	 l3GQlEx18/AP4BZ0GT4A2CPtlI40S6R7PsXutZTwozGR+U2ZKtyvKLCyvarN/ZiHoj
	 ifRycLJiJISp1I/r0OirIzI+BqdoSEXhVDtSirfZmb6JA/rCu2vVpVAngTmhbt3aMJ
	 FthnqnsyGnHaQ==
Message-ID: <sashiko-outbox-255599@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next 2/2] RDMA/irdma: Generate
 IB_EVENT_QP_LAST_WQE_REACHED on error transition
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacob Moroni" <jmoroni@google.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261208015538.1050656-2-jmoroni@google.com>
References: <20261208015538.1050656-1-jmoroni@google.com>
 <20261208015538.1050656-2-jmoroni@google.com>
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
Date: Tue, 08 Dec 2026 02:14:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] RDMA/irdma: bitfield data race clobbers destroy_pending
  during QP flush
- [Medium] RDMA/irdma: LAST_WQE_REACHED precedes QP error in
  irdma_cm_disconn_true()
- [Medium] RDMA/irdma: LAST_WQE_REACHED emitted despite ignored flush
  failure
--

commit ae7727c08a31f32fdf7b9841b2d3ce67129378c3
Author: Kang Pu <kpu@google.com>

RDMA/irdma: Generate IB_EVENT_QP_LAST_WQE_REACHED on error transition

This commit adds IRDMA_QP_EVENT_LAST_WQE_REACHED and emits
IB_EVENT_QP_LAST_WQE_REACHED after flushing WQEs when an SRQ-attached
RoCE QP transitions to IB_QPS_ERR.

> diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/=
irdma/verbs.c
> index 9266dfc278dd7..858f8d80b9f75 100644
> --- a/drivers/infiniband/hw/irdma/verbs.c
> +++ b/drivers/infiniband/hw/irdma/verbs.c
> @@ -1727,11 +1727,18 @@ int irdma_modify_qp_roce(struct ib_qp *ibqp, stru=
ct ib_qp_attr *attr,
>  			}
>  			if (iwqp->ibqp_state > IB_QPS_SQD &&
>  			    !iwqp->flush_issued) {
> +				bool last_wqe_event;
> +
> +				iwqp->flush_issued =3D 1;
> +				last_wqe_event =3D iwqp->ibqp_state =3D=3D IB_QPS_ERR;
>  				spin_unlock_irqrestore(&iwqp->lock, flags);
>  				irdma_flush_wqes(iwqp, IRDMA_FLUSH_SQ |
>  						       IRDMA_FLUSH_RQ |
>  						       IRDMA_FLUSH_WAIT);
> -				iwqp->flush_issued =3D 1;
> +				if (last_wqe_event && iwqp->ibqp.srq &&
> +				    !iwqp->sc_qp.qp_uk.destroy_pending)
> +					irdma_ib_qp_event(iwqp,
> +							  IRDMA_QP_EVENT_LAST_WQE_REACHED);

[Severity: Medium]
Can concurrent writes to sibling bitfields in struct irdma_qp_uk clobber
destroy_pending back to false during irdma_flush_wqes()?

In struct irdma_qp_uk, destroy_pending shares a bitfield byte with
sq_flush_complete and rq_flush_complete.  _irdma_destroy_qp() sets
destroy_pending without holding any lock, while irdma_hw_flush_wqes()
updates sq_flush_complete and rq_flush_complete without locking:

CPU0                              CPU1
irdma_disconnect_worker()         _irdma_destroy_qp()
  ...
  irdma_hw_flush_wqes()
    load bitfield byte (0)
                                    destroy_pending =3D true
    rq_flush_complete =3D true
    store stale byte              <-- clobbers destroy_pending to false
  if (!...destroy_pending)
    irdma_ib_qp_event(...)        <-- spurious LAST_WQE_REACHED

This defeats the new destroy_pending check and delivers
IB_EVENT_QP_LAST_WQE_REACHED for a QP already being destroyed (and
irdma_uk_cq_poll_cmpl() also sees destroy_pending as false).  The
unlocked read of destroy_pending here also races directly with
_irdma_destroy_qp() in the window before irdma_ib_qp_event().  Making
destroy_pending its own field (or lock-protected) would avoid the
shared-byte race.

[Severity: Medium]
Does emitting IB_EVENT_QP_LAST_WQE_REACHED inside irdma_modify_qp_roce()
invert event ordering on AEQ-triggered QP errors?

On an abnormal RoCE AEQ error, irdma_process_aeq() records qp->event_type
and schedules irdma_cm_disconn_true(), which moves the QP to IB_QPS_ERR
before dispatching the error event:

drivers/infiniband/hw/irdma/cm.c:irdma_cm_disconn_true() {
	...
	attr.qp_state =3D IB_QPS_ERR;
	irdma_modify_qp_roce(&iwqp->ibqp, &attr, IB_QP_STATE, NULL);
	irdma_ib_qp_event(iwqp, qp->event_type);
	return;
}

As a result, IB_EVENT_QP_LAST_WQE_REACHED is delivered before
IB_EVENT_QP_FATAL / IB_EVENT_QP_ACCESS_ERR / IB_EVENT_QP_REQ_ERR.
Consumers that react to a QP error event by waiting for
IB_EVENT_QP_LAST_WQE_REACHED will miss the event and hang, while
consumers that treat IB_EVENT_QP_LAST_WQE_REACHED as terminal (such as
__ib_drain_srq()) still receive a trailing QP error event afterward.

[Severity: Medium]
Should IB_EVENT_QP_LAST_WQE_REACHED be suppressed when the hardware WQE
flush fails to submit or complete?

irdma_flush_wqes() returns void and discards the status of
irdma_hw_flush_wqes(), which can fail with -ENOMEM if
irdma_alloc_and_get_cqp_request() cannot allocate a CQP request or if
the CQP SQ ring is full in irdma_sc_qp_flush_wqes().  In those cases
hardware never executes the flush, and software dwork_flush cannot flush
SRQ WQEs, yet IB_EVENT_QP_LAST_WQE_REACHED is still delivered and tells
consumers such as __ib_drain_srq() that all SRQ WQEs have been flushed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208015538.1050=
656-1-jmoroni@google.com?part=3D2
