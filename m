Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447472;
	b=aZEB7pxn6hKTpTBCpfHg9ZSuWp0PPDGccE10+IWB1/YsiciaGgVwYRhIjZsAULmjuoFp
	 nWZmGtQufAE7vZCBt1yps15XCUV9mjsHOxLoES78hfRbdTl53pkpH51Gxt4pjIOy4u8U3
	 +VZQjOaaaV3s2kH7Sspigudf0Hb+7AUrAOf78bX8Uv7lD+3Tf6c+UcAWVzSwgAw4HsAnW
	 Sf8VKg+OAzvGNYLgKxnGLwcFHMF/ct8+50/BjzNwgB4eW2GQ6pnD58EBlad2LgjJLnbXG
	 uFSFyE80h9X2cbYNqK25OOqo8EzwuXgF8N5doS/m6pGVnQ1UdwH+SMQJ/TuZxjcaXVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447472;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UeRkovLjfcH0QGnF33BUkG1mn+rCWHMI0WNLHjlPLgE=;
	b=z0dQ/3wqAft886m8ePxvg2AW1pSna/PSAdkN6xZ04dNoKucZwqEEJAvzW3DJmFH6SClZ
	 jJp0MnQcuup1OvfPbj43KhRjr6Wc0YLn6PK8ZLILw32xhNhaZ0wtxuc+qZkqNBKpwsnxc
	 Az64hFVC/s2X4+j6JZYNcCfA1gPBxYNVF7uItSQnuFhFuW3FT2TvhlI0E7I3T4t76rZOo
	 TdEaKfSqhvx2nXDOOsZi3SZ1tKSB+QagHHqVrKDXdDjLoMuBRiTyes4MRoVtljimGwWUv
	 vBwcLPIglljOEtHgBdHxuD439TLplqRb+x02dAt41iiGP+fFEEZLuhYSa8h4i1HV8+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qf3X8Gc3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A8D606A326
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 18:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qf3X8Gc3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC2051F00936;
	Wed, 16 Dec 2026 18:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447471;
	bh=UeRkovLjfcH0QGnF33BUkG1mn+rCWHMI0WNLHjlPLgE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qf3X8Gc3yU494ooN4H8A3OH+GaJDycFPcaPYVASOkjhVJeWj7Q5u4707XEf8UTY2F
	 uS9FcpM590DoHfgwieoBbHREYKE4NnljS1mUyL/mIrYNumBVpGDzsBLj8GL/gMdZ1y
	 py+7MYKGZFWPH0ofDZmkjJBaIb3tnBwfuc1PqrHjlW7Bbv7tUA5eyEXMapX+MFAiUj
	 DzC4vqRBlyN+b0h/ECzmfsJqeEEOn/qT83aQF2D2VKUg1I9MQ6rIrHoHOWrQiTrLxP
	 tmTqkX47wBEPqRO3EGAaz2xJJw9zx7tMrODSkdQ44z+k8P428/2t4L2eene7aK3Y7g
	 jHtLfTwm33dEQ==
Message-ID: <sashiko-outbox-273676@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/iwcm: Prevent re-entry in iw_cm_accept and
 iw_cm_reject
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peiyang He" <peiyang_he@smail.nju.edu.cn>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <15D94B22E270AD79+20261216184238.867556-1-peiyang_he@smail.nju.edu.cn>
References: <15D94B22E270AD79+20261216184238.867556-1-peiyang_he@smail.nju.edu.cn>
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
Date: Wed, 16 Dec 2026 18:57:51 +0000

> iw_cm_accept() leaves cm_id_priv->state in IW_CM_STATE_CONN_RECV until
> cm_conn_est_handler() asynchronously processes IW_CM_EVENT_ESTABLISHED,
> and both iw_cm_accept() and iw_cm_reject() set IWCM_F_CONNECT_WAIT
> before taking cm_id_priv->lock without checking whether an accept is
> already in flight. A second iw_cm_accept() or a subsequent
> iw_cm_reject() triggered from userspace (via ucma) before ESTABLISHED is
> handled passes the state check and invokes the provider's iw_accept() or
> iw_reject() on the already accepted connection. In siw, re-entering
> siw_accept() or calling siw_reject() after the CEP has moved out of
> SIW_EPSTATE_RECVD_MPAREQ drops two extra CEP references, causing
> siw_qp_cm_drop() to free the CEP and then write cep->state, resulting in
> a slab-use-after-free
> (found by our research tool built on top of Syzkaller):
>=20
>   BUG: KASAN: slab-use-after-free in siw_qp_cm_drop+0x589/0x630
> [ ... ]
> calling the provider's iw_reject().
>=20
> Fixes: 922a8e9fb2e0 ("RDMA: iWARP Connection Manager.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/15D94B22E270AD79+20=
261216184238.867556-1-peiyang_he@smail.nju.edu.cn?part=3D1
