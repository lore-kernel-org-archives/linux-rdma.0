Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698022;
	b=4IvkxHW9J3V8KpPip8iBPNNFQ1WueckLGNL5XmVceLprn9SaT7M7zDMHWdDxiDULQ6yo
	 5Lcz/HJ3lMEouag2bONFOnkTqxPE7VMWgxuBNN1oWHpZsDn2LYN3sWut+pw+bGwjBHRcU
	 w6/A4PsMXgdXLx5EoeVnIXMw/BldumAdq8lrVm83SddjKFITPCBu9j8D992r9/rvUJIVE
	 qUgHvLtxL6rAprl6p+IRNwwFrJd8JFxrRuAI/frOFk3aXScGtTd1uGJluQE3536h8CI9J
	 XiC8LTMkrJYNzpBn1ls4GrPN12erAiVSEza++Ym8RNxPT4a/atMtH2GFzOywRmjM8GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698022;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rEjVDjGCY5X1ACnzrMN/gCif2eXj+qeDHmqIAo7oJ84=;
	b=kKvnX16vipAGPGxkhfDEbl6d9WH0J+bW/8Ohv7d9hXr77eAxAkOR84L/3Gg/+jZ9OdhD
	 bioiTTne11HeecSc5khASfkJcBdEFd0a9zIpIS6L6bu4qdMS7pSusqLFo337OYkGI+STr
	 zMExzX7I2742a7mhfI22pAi8+t07h0t6feMzw9efNH1UHXocAN+i2yR5Jc5+IB9HY04sE
	 eZQ7jLEQ5lysg/ezyssrvyRy9ZmNoWu92KkkrNw0OV2XYsWIK1o44/oyZRTyrhwrIFQPn
	 hTCnLd9mym2zRTIXCsGjclKb8IV+i4Ldh8pHJ11loAL21w5TYAow8gwrAH2WfD3kiNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIrS6G6t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93ADF606A31F
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 06:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIrS6G6t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 154E21F000DA;
	Thu, 31 Dec 2026 06:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798698022;
	bh=rEjVDjGCY5X1ACnzrMN/gCif2eXj+qeDHmqIAo7oJ84=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PIrS6G6tXMLlE+QxBAi05uNLF22f5UQiqQ2QG+ZAts+wiwwH3z0L5MM1Ko2vOKmhb
	 BiPg+DBo+ea5vn/AyYhb24u/Ei1DDNGhlfsttBrQ5IJ+Ed+kinMK3QmDdmz/cRg9CK
	 r8XTk6GzlxdaC+NfMMmP78EUwuOf9qJUfXhzicg0mD6rNjmFZslSQCykxpnYUOZI5o
	 3X62znQ7+L+Ou6J+RZyiB/aHHlMdVaHrDYYGjSaac1ST/VieoN6JbnMuAO1lkSP9z2
	 m2b/08XSgJLACSmf0/4HjGWN/dtd47ivD/0Lzt9iunTTwIEdkEAOTGXKlR/VRAJCVu
	 Nh+ktmVDAu9SA==
Message-ID: <sashiko-outbox-293627@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] RDMA/siw: Fix early peer close handling on
 listeners
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jaeyeong Lee" <lee@jaeyeong.cc>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261231.siw.v4.1.d9758d483f75bb2e@jaeyeong.cc>
References: <20261105022253.368316-1-lee@jaeyeong.cc>
 <850a06b0-d77b-40a2-acb9-4b3f974aa064@linux.dev>
 <20261231.siw.v4.1.d9758d483f75bb2e@jaeyeong.cc>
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
Date: Thu, 31 Dec 2026 06:20:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] RDMA/siw: double-read TOCTOU race on cep->state in
  siw_cm_llp_state_change()
--

commit edca2325090c289c7041c51ba0d5e52485a9cb66
Author: Jaeyeong Lee <lee@jaeyeong.cc>

RDMA/siw: Fix early peer close handling on listeners

This commit ignores TCP_CLOSE and TCP_CLOSE_WAIT callbacks inherited from
a listener before accept handoff, serializes the socket handoff in
siw_accept_newconn(), and holds the listening endpoint in use until
siw_create_listen() finishes publishing it.

Link: https://lore.kernel.org/r/33abff2233b36a51e468d691cb4327d0294d2734.16=
20343860.git.metze@samba.org

> diff --git a/drivers/infiniband/sw/siw/siw_cm.c b/drivers/infiniband/sw/s=
iw/siw_cm.c
> index 0fe1d16f291cd..effb17bee741c 100644
> --- a/drivers/infiniband/sw/siw/siw_cm.c
> +++ b/drivers/infiniband/sw/siw/siw_cm.c

[ ... ]

> @@ -1378,6 +1391,10 @@ static void siw_cm_llp_state_change(struct sock *s=
k)
> =20
>  	case TCP_CLOSE:
>  	case TCP_CLOSE_WAIT:
> +		if (cep->state =3D=3D SIW_EPSTATE_LISTENING ||
> +		    (cep->state =3D=3D SIW_EPSTATE_IDLE &&
> +		     !READ_ONCE(sk->sk_socket)))
> +			break;
>  		if (cep->qp)
>  			cep->qp->tx_ctx.tx_suspend =3D 1;
>  		siw_cm_queue_work(cep, SIW_CM_WORK_PEER_CLOSE);

[Severity: High]
Can reading cep->state twice here miss the SIW_EPSTATE_IDLE to
SIW_EPSTATE_LISTENING transition and still queue SIW_CM_WORK_PEER_CLOSE
against a listening endpoint?

siw_create_listen() exposes the listening socket via s->ops->listen() while
cep->state is SIW_EPSTATE_IDLE, then writes SIW_EPSTATE_LISTENING without
WRITE_ONCE() or a lock shared with child socket callbacks.  If a remote
peer connects and closes in that window, both plain loads can fail:

CPU0                               CPU1 (<softirq>)
siw_create_listen()
  s->ops->listen(s, backlog)
                                   siw_cm_llp_state_change(child_sk)
                                     cep->state =3D=3D SIW_EPSTATE_LISTENING
                                       /* reads IDLE -> false */
  cep->state =3D SIW_EPSTATE_LISTENING
                                     cep->state =3D=3D SIW_EPSTATE_IDLE
                                       /* reads LISTENING -> false */
                                     siw_cm_queue_work(cep,
                                         SIW_CM_WORK_PEER_CLOSE)
  siw_cep_set_free(cep)
                                   kworker: siw_cm_work_handler()
                                     ... frees listening cep  <-- dangling

Once siw_create_listen() calls siw_cep_set_free(), siw_cm_work_handler()
frees the listening cep while it remains on id->provider_data, triggering
the same slab use-after-free in siw_destroy_listen().

Qualifying the SIW_EPSTATE_IDLE check with !READ_ONCE(sk->sk_socket) also
leaves the listening socket itself (where sk->sk_socket is non-NULL)
unprotected if it is closed via tcp_abort() while still in SIW_EPSTATE_IDLE,
whereas no non-listener socket can ever observe SIW_EPSTATE_IDLE.

Loading cep->state once with READ_ONCE() (paired with WRITE_ONCE() on state
transitions) and ignoring both SIW_EPSTATE_LISTENING and SIW_EPSTATE_IDLE,
or setting SIW_EPSTATE_LISTENING before siw_cep_socket_assoc(), would close
both gaps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231.siw.v4.1.d=
9758d483f75bb2e@jaeyeong.cc?part=3D1
