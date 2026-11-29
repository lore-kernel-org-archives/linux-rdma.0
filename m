Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912625;
	b=ZAdKWszcujKPlEtTxD8Xbb3scd6d4D4N6kNse6xOHmx706xl3i/xCSl5++iEkgNk17mf
	 wgMQXPPG4qx/bk9h2Fa5twHFLRQbTxHx20eRlRqjlkgcwMY0E2bAplEwxqFSTMsRE5CrC
	 yvetV0GPT1kYfWeJsu38OxZGB9A9z+GCxdbSXk8YCOTB0+cERflGhi0JS77Jad9lCKl6d
	 EggWTPkCdAdJszcUtWYHEMDaXuZB7X4wd4K3pWzxAlLhFPU7n2ScgnSgzZko2KVbkv0xs
	 LwY264Eyiu1xfLt64ZV6QQIgPkGOYf6kcscWccrLMf47QsPoc1jB+PRsaPAPDGgY1qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912625;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VF9daFSL/EfBLWCAqpgx+mMA3bfaGupJ8LQao97i/Tw=;
	b=bwjU2xTBt3e9shotUp3ShPqbZty2X8KSnBJdhqlXMPeyRG4rqoKyha7UV1aej30s1tpG
	 OWdNH4lm2qqI+TNRhPqlXZQd0O+OrH4u7h38gWqql9Jk7mz1i1BJONQMAK45wmDiWW0za
	 Os5MhNGrbUAQImkK0mt0AAvE5jMAgHAG9SCe0rt5muMDOrte1jHeXc0FY21tyh5RAjIWI
	 QpRIOrBieuC1SI3PEvIWQig022PEMJTxdKCSFANWHN5GfZ/e2k6hBA29w8b8KOgDgFbRv
	 iVT1U9PkA6qiQelkpraI6Gy8VmkJQp2gFLs/lyvCGnVjN1HeWxx4TprkLXur6mgE9ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkoFaRAm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3EB606A33C
	for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 00:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkoFaRAm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEA2F1F00899;
	Sun, 29 Nov 2026 00:37:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795912624;
	bh=VF9daFSL/EfBLWCAqpgx+mMA3bfaGupJ8LQao97i/Tw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fkoFaRAmOKYsR3RXIkKiPnZSxRrwqZyG94Pcuj/XLj1+qzeBWpKj4ICMcWdLJDeUq
	 Rb5tTKb7vCCmZgEt4rYDVztCTkD8pNNZjFXinXSE5YwHj9x8bM/ocHna/m+iw1/hEJ
	 oIqC1/1QCC++1dwPKS8bZG5Tf0xDJa/m8IdJ7ANVDn8PPS9cWqPSvQwxAxD9BsCGU+
	 g6om83DpTYaOfrJhnDt74OtNZnB8fmJ4KcbHnVj30jFv14muKQPFVvfzP3keG+g7lu
	 7VsLYffVgE67Jlxt+7FVwnCN5H3XnNNL/gxamEPVoln0xE0iNbs/wbN2z51TiMwQpg
	 qVjWEl6ISSPXw==
Message-ID: <sashiko-outbox-239200@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/iwcm: Handle CLOSE before passive
 establishment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261129001745.78689-1-bugs@stellman-greene.com>
References: <20261129001745.78689-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 00:37:04 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] RDMA/iwcm: BUG_ON() in cm_conn_est_handler() when CLOSE
  precedes ESTABLISHED
--

commit 987e45dea45deac1e061d0f23777d7b22f32b888
Author: Andrew Stellman <astellman@stellman-greene.com>

RDMA/iwcm: Handle CLOSE before passive establishment

This commit updates cm_close_handler() to handle IW_CM_EVENT_CLOSE while an
accepted passive IWCM ID is still in IW_CM_STATE_CONN_RECV, transitioning it
to IW_CM_STATE_IDLE and notifying the consumer.

> diff --git a/drivers/infiniband/core/iwcm.c b/drivers/infiniband/core/iwc=
m.c
> index 94a92434063ae..554cef2469aac 100644
> --- a/drivers/infiniband/core/iwcm.c
> +++ b/drivers/infiniband/core/iwcm.c
> @@ -867,9 +867,10 @@ static void cm_conn_req_handler(struct iwcm_id_priva=
te *listen_id_priv,
>   * FPDU mode.
>   *
>   * This event can only be received in the CONN_RECV state. If the
> - * remote peer closed, the ESTABLISHED event would be received followed
> - * by the CLOSE event. If the app closes, it will block until we wake
> - * it up after processing this event.
> + * remote peer closes after establishment, ESTABLISHED is followed by
> + * CLOSE. If it closes before establishment, CLOSE can arrive first.
> + * If the app closes, it will block until we wake it up after processing
> + * this event.
>   */
>  static int cm_conn_est_handler(struct iwcm_id_private *cm_id_priv,
>  			       struct iw_cm_event *iw_event)
> @@ -974,6 +975,8 @@ static int cm_close_handler(struct iwcm_id_private *c=
m_id_priv,
>  	struct ib_qp *qp;
>  	unsigned long flags;
>  	int ret =3D 0, notify_event =3D 0;
> +	bool wake_connect =3D false;
> +
>  	spin_lock_irqsave(&cm_id_priv->lock, flags);
>  	qp =3D cm_id_priv->qp;
>  	cm_id_priv->qp =3D NULL;
> @@ -984,6 +987,15 @@ static int cm_close_handler(struct iwcm_id_private *=
cm_id_priv,
>  		cm_id_priv->state =3D IW_CM_STATE_IDLE;
>  		notify_event =3D 1;
>  		break;
> +	case IW_CM_STATE_CONN_RECV:
> +		/* The accepted connection closed before establishment. */
> +		cm_id_priv->state =3D IW_CM_STATE_IDLE;
> +		clear_bit(IWCM_F_CONNECT_WAIT, &cm_id_priv->flags);
> +		if (!iw_event->status)
> +			iw_event->status =3D -ECONNRESET;
> +		notify_event =3D 1;
> +		wake_connect =3D true;
> +		break;

[Severity: High]
Can cm_conn_est_handler() hit BUG_ON(cm_id_priv->state !=3D
IW_CM_STATE_CONN_RECV) if IW_CM_EVENT_CLOSE is queued before
IW_CM_EVENT_ESTABLISHED?

When a peer sends a TCP packet with FIN (such as an MPA v2 RTR frame with
TCPHDR_FIN), tcp_data_queue() runs tcp_fin() before tcp_data_ready().  In
siw, siw_cm_llp_state_change() queues SIW_CM_WORK_PEER_CLOSE without setting
qp->rx_stream.rx_suspend, while siw_rtr_data_ready() runs without
siw_cep_set_inuse() and queues IW_CM_EVENT_ESTABLISHED if rx_suspend is
still zero:

<softirq>                         siw_cm_wq / iw_cm_wq
tcp_data_queue()
  tcp_fin()
    siw_cm_llp_state_change()
      siw_cm_queue_work(...,
        SIW_CM_WORK_PEER_CLOSE)
                                  siw_cm_work_handler()
                                    siw_cm_upcall(..., IW_CM_EVENT_CLOSE)
  tcp_data_ready()
    siw_rtr_data_ready()
      if (!qp->rx_stream.rx_suspend)
        siw_cm_upcall(...,
          IW_CM_EVENT_ESTABLISHED)
                                  cm_close_handler()
                                    cm_id_priv->state =3D IW_CM_STATE_IDLE
                                  cm_conn_est_handler()
                                    BUG_ON(cm_id_priv->state !=3D
                                           IW_CM_STATE_CONN_RECV)  <-- BUG()

Since cm_close_handler() now transitions cm_id_priv->state from
IW_CM_STATE_CONN_RECV to IW_CM_STATE_IDLE without crashing, a subsequent
IW_CM_EVENT_ESTABLISHED reaches cm_conn_est_handler() in IW_CM_STATE_IDLE
(when the consumer callback does not destroy the cm_id on disconnect) and
triggers the BUG_ON().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129001745.7868=
9-1-bugs@stellman-greene.com?part=3D1
