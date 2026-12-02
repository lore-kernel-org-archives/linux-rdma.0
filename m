Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216539;
	b=yIvxBAJ/hCwFxhuQuDl2ReWOAUkXHfDk2eiF0D02e3pbxWR2krzG3EJlsmZ6IxAu2xgT
	 fxb8dPtFFAEtR1CHjUIDIjY6CGon0v/+PMi4OOPyPAYW2elZSk3NxRA4uK6kUypSI0ITK
	 FIrwqi2Lyf9XDUd+IFHj0jiezHnSQGr6/aXv+5tkPmEQ3Jvsm4ox1qfJuCNpyljQcrrYX
	 CFXM0PhOLEDkf7ZTXd0d+HMxy9POR4yXQuzenDUJbMUqvieKchNebS9a+dFDCkGdpRMGB
	 1DiEP5bA/uo7lkp4JJycaTBVf262NRhAJBiVZudkoowvxKzsZ9TTFAppOMCxoYsnyrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216539;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ntFGlBitPLpcPdZGr3JQMb1tjOx3kkoUUm0lXkC58Pc=;
	b=XUb2FDm+HAwo4mTbnBsxWybKOcb8WDhtoBrz6N1tXw/ulyEfu3paUOvrrzS1M8dAiPiQ
	 y1r4X0eUSFm7bvw8++JAJjmdcpfounQBBKcWLoN+btVHYhmcAtfd6GEoPhpAKhQlsZhvC
	 54k2WDlN9sG9/X0qMhoOv1jE2Ub1CgL8vxhgnel66HF3/fwJd8szIqv3wFHRSh7wakkIT
	 /fia1Nz3aIEQOdl97knapu1LZJ0i65Zt6NJeeNe1Qgg452wmpS1xydVjxy/t7u5QShM45
	 E6+HV41MLJuo/isgkGhO09Pdxlm57rjPXTXc7UN1EqdSLTsP5axnwIZ2Op+a4SMmj2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1Lw5ESf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E53606A31A
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 13:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1Lw5ESf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CD731F00896;
	Wed,  2 Dec 2026 13:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796216538;
	bh=ntFGlBitPLpcPdZGr3JQMb1tjOx3kkoUUm0lXkC58Pc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j1Lw5ESfREFO/f1RVC0hLhs8taOu07Bdkv52LefXPv3yhc2h5VUu5viituNwRI1PX
	 VJdBEta9Egv9SVIpZ5wkcT9DRANRyjRgUecStR8BrVJmKypTyaL3f5LZJBA0xxuej2
	 2oRE+2XsUbhbuVHYtFarzECzRrVsBRznBRjfPFe3gxBVZRDFaNQmgEJnxmUysyJchq
	 9Tdn542733cPhOsEhk4RcCAgmfs7drjdRTwd0xCrlblLUuvk3j5kh/27RWaNEyXcRC
	 yX1cY/98rnEmUv2vkdpKrhAGUdX9riUAZB0MzXbZFZ46JjKbOmGBP27Lmk+eRIeQ/R
	 7X3YER5MrwOOw==
Message-ID: <sashiko-outbox-245835@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] RDMA/cma: reject a pending IB/RoCE connect in
 rdma_disconnect()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-rdma@vger.kernel.org
Cc: "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <f4db1dba1e6a98cd357fc9ff66164349cd16fbc6.1796215022.git.metze@samba.org>
References: <cover.1796215022.git.metze@samba.org>
 <f4db1dba1e6a98cd357fc9ff66164349cd16fbc6.1796215022.git.metze@samba.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 13:02:15 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] RDMA/cma: unhandled IB_CM_TIMEWAIT in
  cma_ib_abort_pending_connect()
- [Medium] RDMA/cma: unconditional cma_work alloc in
  cma_ib_abort_pending_connect()
- [Medium] RDMA/cma: race in cma_ib_abort_pending_connect() drops REP
  event without QP
- [Low] RDMA/cma: unconditional trace_cm_send_rej() in
  cma_ib_abort_pending_connect()
--

commit dcca139b10a4d4a837fd675d7aac97c93bfbb127
Author: Stefan Metzmacher <metze@samba.org>

RDMA/cma: reject a pending IB/RoCE connect in rdma_disconnect()

This commit rejects a pending active IB/RoCE connect in rdma_disconnect()
via ib_cm_reject_pending_connect() and reports RDMA_CM_EVENT_CONNECT_ERROR
with -ECONNABORTED instead of forcing RDMA_CM_EVENT_DISCONNECTED.

> diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
> index 337a49d1acf72..077a98cd2caae 100644
> --- a/drivers/infiniband/core/cma.c
> +++ b/drivers/infiniband/core/cma.c
> @@ -4846,6 +4846,114 @@ static int cma_force_disconnect(struct rdma_id_pr=
ivate *id_priv)
>  	return 0;
>  }
> =20

[ ... ]

> +/*
> + * Returns true if rdma_disconnect() is done with *ret, false if the
> + * connection is established (or closing) and needs a DREQ or DREP.
> + */
> +static bool cma_ib_abort_pending_connect(struct rdma_id_private *id_priv,
> +					 int *ret)
> +{
> +	struct ib_cm_id *cm_id =3D id_priv->cm_id.ib;
> +	enum ib_cm_state old_state;
> +	struct cma_work *work;
> +
> +	/*
> +	 * Allocated before the REJ, so that a rejected connect is
> +	 * always reported.
> +	 */
> +	work =3D cma_alloc_abort_work();
> +	if (!work) {
> +		*ret =3D -ENOMEM;
> +		return true;
> +	}

[Severity: Medium]
Does calling cma_alloc_abort_work() unconditionally here allocate and
immediately free an unused struct cma_work on every normal disconnect of
an established IB/RoCE connection?  If that allocation fails under memory
pressure on an established connection, rdma_disconnect() returns -ENOMEM
after moving the QP to IB_QPS_ERR without sending a DREQ or DREP.

Also, in the IB_CM_REP_RCVD / IB_CM_MRA_REP_SENT path without a QP below,
work is freed and cma_force_disconnect() allocates a second struct
cma_work after the REJ has already been sent, losing the disconnect event
if the second allocation fails.

> +
> +	trace_cm_send_rej(id_priv);

[Severity: Low]
Doesn't calling trace_cm_send_rej() before ib_cm_reject_pending_connect()
emit a spurious cm_send_rej trace event on every normal disconnect of an
established IB/RoCE connection where no REJ is sent?

> +	if (ib_cm_reject_pending_connect(cm_id, &old_state)) {
> +		kfree(work);
> +		if (old_state =3D=3D IB_CM_IDLE) {
> +			/*
> +			 * The connect already failed, e.g. the peer sent
> +			 * a REJ or our REQ timed out, and the pending
> +			 * REJECTED or UNREACHABLE event reports it, or
> +			 * it was already aborted.
> +			 */
> +			*ret =3D 0;
> +			return true;
> +		}
> +		return false;
> +	}

[Severity: High]
What happens if the peer rejected the pending connect and cm_rej_handler()
moved cm_id->state to IB_CM_TIMEWAIT instead of IB_CM_IDLE?

drivers/infiniband/core/cm.c:cm_rej_handler() {
	...
	case IB_CM_REQ_SENT:
	case IB_CM_MRA_REQ_RCVD:
		ib_cancel_mad(cm_id_priv->msg);
		if (IBA_GET(CM_REJ_REASON, rej_msg) =3D=3D IB_CM_REJ_STALE_CONN)
			cm_enter_timewait(cm_id_priv);
		else
			cm_reset_to_idle(cm_id_priv);
		break;
	case IB_CM_DREQ_SENT:
		ib_cancel_mad(cm_id_priv->msg);
		fallthrough;
	case IB_CM_REP_RCVD:
	case IB_CM_MRA_REP_SENT:
		cm_enter_timewait(cm_id_priv);
		break;
	...
}

When a pending connect is rejected with IB_CM_REJ_STALE_CONN (or rejected
in IB_CM_REP_RCVD or IB_CM_MRA_REP_SENT), cm_id->state remains in
IB_CM_TIMEWAIT until the timewait timer expires.  Because only
old_state =3D=3D IB_CM_IDLE is checked here, cma_ib_abort_pending_connect()
returns false and rdma_disconnect() falls through to
cma_force_disconnect(), queuing a spurious RDMA_CM_EVENT_DISCONNECTED for
a connection that was never established.

In xprtrdma, xprt_rdma_connect_worker() calls rpcrdma_xprt_disconnect() ->
rdma_disconnect() right after waking up from RDMA_CM_EVENT_REJECTED; in
rpcrdma_cm_event_handler(), receiving the subsequent
RDMA_CM_EVENT_DISCONNECTED calls rpcrdma_ep_put(ep) without a matching
rpcrdma_ep_get(ep) from RDMA_CM_EVENT_ESTABLISHED, causing a reference
count underflow and use-after-free of struct rpcrdma_ep.

> +
> +	switch (old_state) {
> +	case IB_CM_REQ_SENT:
> +	case IB_CM_MRA_REQ_RCVD:
> +		/*
> +		 * Still waiting for the REP, so no other event is pending
> +		 * for the connect: report it as failed connect. A REP
> +		 * arriving later is dropped by ib_cm.
> +		 */
> +		cma_queue_abort_work(id_priv, work);
> +		*ret =3D 0;
> +		return true;
> +	default:
> +		break;
> +	}
> +
> +	/*
> +	 * The REP arrived (IB_CM_REP_RCVD or IB_CM_MRA_REP_SENT). With a
> +	 * QP it is being processed by cma_ib_handler() under the
> +	 * handler_mutex: cma_rep_recv() fails, as the QP is in error or
> +	 * ib_send_cm_rtu() fails after the REJ, and the REP upcall
> +	 * reports RDMA_CM_EVENT_CONNECT_ERROR itself, so we must not
> +	 * queue a second event.
> +	 *
> +	 * Without a QP the caller got (or is about to get)
> +	 * RDMA_CM_EVENT_CONNECT_RESPONSE and its rdma_accept() fails
> +	 * after the REJ, so keep reporting RDMA_CM_EVENT_DISCONNECTED via
> +	 * cma_force_disconnect() as before, librdmacm ignores it if it
> +	 * created the QP.
> +	 */
> +	kfree(work);
> +	*ret =3D id_priv->id.qp ? 0 : cma_force_disconnect(id_priv);
> +	return true;
> +}

[Severity: Medium]
When old_state is IB_CM_REP_RCVD and id_priv->id.qp is NULL (such as for
userspace rdma_ucm connections), can cma_force_disconnect() race with
cma_ib_handler() and drop RDMA_CM_EVENT_CONNECT_RESPONSE?

CPU0 (cm.wq)                      CPU1
cm_rep_handler()
  lock(&cm_id_priv->lock)
  cm_id->state =3D IB_CM_REP_RCVD
  unlock(&cm_id_priv->lock)
                                  rdma_disconnect()
                                    cma_ib_abort_pending_connect()
                                      ib_cm_reject_pending_connect()
                                        old_state =3D=3D IB_CM_REP_RCVD
                                      cma_force_disconnect()
                                        queue_work(cma_wq, &work->work)

                                  cma_work_handler()
                                    mutex_lock(&id_priv->handler_mutex)
                                    id_priv->state =3D RDMA_CM_DISCONNECT
                                    deliver RDMA_CM_EVENT_DISCONNECTED
                                    mutex_unlock(&id_priv->handler_mutex)
cma_ib_handler(IB_CM_REP_RECEIVED)
  mutex_lock(&id_priv->handler_mutex)
  state !=3D RDMA_CM_CONNECT
  goto out;  <-- drops RDMA_CM_EVENT_CONNECT_RESPONSE

cm_rep_handler() sets cm_id->state to IB_CM_REP_RCVD and drops
cm_id_priv->lock before cma_ib_handler() acquires id_priv->handler_mutex
and calls ib_prepare_cm_mra() (which moves cm_id->state to
IB_CM_MRA_REP_SENT).  If cma_work_handler() runs first, cma_ib_handler()
drops IB_CM_REP_RECEIVED, and because librdmacm ignores
RDMA_CM_EVENT_DISCONNECTED when it manages the QP in userspace, the caller
never receives RDMA_CM_EVENT_CONNECT_RESPONSE or fails in rdma_accept().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796215022.gi=
t.metze@samba.org?part=3D3
