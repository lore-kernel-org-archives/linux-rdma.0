Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798760328;
	b=oWpT18jcuYrziu7tqoFsaQ3+H/cg5rbgtZV2YXCVyfB2worHqBPxuAV6058qXXl8vpv3
	 f02kjo9HQi7mz517ITeaSsXeypmw0D5jCYkzP6P1ZBOalPcb5VAF3oiv1dJupAYLkNHKE
	 2nDgOtVy//5g40QdvQCQGX9O1GEFUn/X9XbZlYmBVlXn6SsHugByY2Ln3atLxAfikZ/rY
	 ObPNOTG+yndrbLAdRmQPkMgv09p153++bcQMDnAzbfSwyEclBQHm2Y355XDqjKCREpx5S
	 Cta2aCu5acpIC2U4uoIc5lzP+Xm8B0oiF5CF/re6J/64keWKZgz8SMa82FLGTO6sPPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760328;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vt4tYt83dXXyY1YiNBx/IGhDxVOgDZRh6r9FW2jS9LI=;
	b=Cvz2UsOJ7KYQ2ZxxHMuA92+zbcLHVFeFqzJpRcN/1RyIVjpI2v2H+Dh/LoctvL1g85XI
	 U8zK3+RMUgLvRF9COqb/Fe9nIdv1IIeigvg9fW5QynLgT55dzFofc8eFbzoZGuASU8Ssm
	 jZAhcT5z7O998CfJrd0uBffEwjXqMVS+YufD7P8kvJhSNqdF7fH2mgEtD40XOaQSvI1Yp
	 BI+90WdX6o3BpPkOJpIkUUIiJ5QC+Qqnh2ZfMXWJKxnvnMVwgd5BbQznSiKPcRh+8BF1l
	 sJ7nTQcJCvatkbSClZzU7Q1o80HW7HHubi0ZPE6PfGt1l9K+CXLcIEEVWljyuwYTy9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJh+qCcQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8CD606A31F
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 23:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJh+qCcQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FD6C1F000C4;
	Thu, 31 Dec 2026 23:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798760328;
	bh=Vt4tYt83dXXyY1YiNBx/IGhDxVOgDZRh6r9FW2jS9LI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AJh+qCcQZqj+0faIop6SGXhSwgOZUvxzeNGiLrHOkP2LMnmZzOwYZiShqD4XSohs4
	 Tav+7yQdXVGvqy41NyeMc7tI5FoUTwL2zQ9EQuuDBPZo+4liisWps+EZhwN+YitZ7B
	 stG6730h/q7bSZxed/FuX9XbMS+nH2Q/wEoiwWLzSVixtfpKK5Vk2HJXZZB+qYlWcO
	 fzyEjXpL/dlOMg4QNUDGSrM7HzqnZBuzTJTjFQdc7iwNJrv+PE1LQd/CD/PAx0q6ib
	 4PzEEw8AlI1FxlExcUSnRwFh1LZuz30Xid9LVAHsxt8mN/J4ufgULoK6Kta5/eawe6
	 /gQop/mOQ+iQg==
Message-ID: <sashiko-outbox-294327@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/siw: Don't report private data that was
 never received
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Sawyer" <james@jamessawyer.co.uk>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261231-siw-mpa-reply-v1-1-cba8f4dc3941@jamessawyer.co.uk>
References: <20261231-siw-mpa-reply-v1-1-cba8f4dc3941@jamessawyer.co.uk>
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
Date: Thu, 31 Dec 2026 23:38:47 +0000

> From: James Sawyer <james@jamessawyer.co.uk>
>=20
> siw_recv_mpa_rr() rejects an MPA reply with a private data length above
> MPA_MAX_PRIVDATA before it allocates cep->mpa.pdata. siw_proc_mpareply()
> then reports the failure with an IW_CM_EVENT_CONNECT_REPLY event, and
> siw_cm_upcall() takes the length from the rejected header. The event has a
> length but no data, and the IWCM copies from the NULL pointer:
>=20
>   BUG: kernel NULL pointer dereference, address: 0000000000000004
>   Workqueue: siw_cm_wq siw_cm_work_handler
>   RIP: 0010:memcpy_orig+0x16/0x140
>    kmemdup_noprof+0x36/0x50
>    cm_event_handler+0x129/0x180
>    siw_cm_upcall+0x104/0x160
>    siw_cm_work_handler+0x578/0xb30
>=20
> The server that a client connects to can trigger this with one 20 byte
> reply. The worker dies with cm_id_priv->lock held and interrupts disabled.
>=20
> Pass private data on only if there is a buffer for it.
>=20
> The bug was found, and the fix and this text were written, with AI
> assistance (Claude). The fix was tested in a VM.
>=20
> Fixes: 6c52fdc244b5 ("rdma/siw: connection management")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-siw-mpa-re=
ply-v1-1-cba8f4dc3941@jamessawyer.co.uk?part=3D1
