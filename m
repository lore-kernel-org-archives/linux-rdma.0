Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101437;
	b=lySAUtFhncFPrXspiNx1i0OWb6zMhm6uVCDfyU+AXF/pKWtXMgbHycmd/wEcVAev+1TG
	 1c/6P00+ZRTYyZ11vZOP1aFKx1PWyTuL0Ta9TR/YJ/Ykex0FUS2+v0cs2BN8HHzh8Wkdi
	 OIguB1W/ed6ezGQgbdDcXzOr79dw7KQUo5cfW13zWDVZVZJwVB0WNR37BxpyYSkXNiP7X
	 Acrc6BNCbsTr1ZB1AffQVg3H9U7jQI0p3V4icC1o+q/Qxc0LbuHBLv2uaxyMhnmrg4+Jj
	 6FU1OWJGBuAtdWhfTZp4jVVF2KVtomHeA3CEmLeYrhYJ8lXWkN9VmAI07iOF2ZlrPTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101437;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5UrPf6WPoD33YGrd6w4HToxfGSObSpQq9CEo5SYlbGE=;
	b=ZbyeWy2Pv9P4scLwlzOjhDNw6oCg20O0RZKzYdb5GdOLccpd0XPzYIsJojaKCd4gbKuE
	 5M4irtxsETHhpHvP6FEvxNpBTJ8ZrnhP1r9PIKpDd38RZD3YOUchGIFBlT+QRLNf7omS0
	 oe5axwQq1YXTgAt+x4rOXzXHJwTbmJnm1+ThNnoVuAqhfPmIfC3YfZYQUehKl3WAE4xvK
	 vpoVs1me2ebFWOVOJvNC669Wma78FGJhIcMkl4HvIzGV80P7Z09LCDiRzLMKUjQRXgqBp
	 GonC8ASlH6JdXEm6lR1riB5wVQdxXd+Pn3CoeGp3a52Q0NQf/MxPg/gxG1LyR3yJkMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kd+Momss;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24BC606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 08:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kd+Momss
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 370E81F000D9;
	Thu, 24 Dec 2026 08:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798101437;
	bh=5UrPf6WPoD33YGrd6w4HToxfGSObSpQq9CEo5SYlbGE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kd+MomssnA2Jsl0KvYlNNwOhf9hwQYLLcUd68KfAepIwrcM7En9K6rPxaHzSG2fs8
	 p7Rg9NC8DeRsTULxkg74oRFENZmMT+JjkoZJz4as7x4xD5tGHknUgRVew6UeD2/SFk
	 WfEmbaGPx0bhvF6bxKPL+0+dZ9o16yjMp5G2TzdB+T/HZA9xc9IMosAcb4d2tk5x4z
	 U497pxRZD2yM1KWJGXoQW4SJo2Q27sf8yCqJVW5juYV565NWYmPVnAiSBmnRhpx+L/
	 ZouFtNxs441q4Qrj4BfT+7oOvWpdqifM3D/0V7W/MMnLYRlmfNttv75HFB9JdMPDJo
	 IN+OhNZxSaDbQ==
Message-ID: <sashiko-outbox-287071@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] RDS: IB: fix missed wakeup in
 rds_ib_flush_mr_pool()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Wang" <wangyang25@otcaix.iscas.ac.cn>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <179810094455.2581819.15978526428757422545@otcaix.iscas.ac.cn>
References: <179810094455.2581819.15978526428757422545@otcaix.iscas.ac.cn>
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
Date: Thu, 24 Dec 2026 08:37:16 +0000

> In rds_ib_flush_mr_pool(), a caller with a non-NULL ibmr_ret retries
> mutex_trylock(&pool->flush_lock) in a loop and sleeps on
> pool->flush_wait when another task holds the lock. However, after
> prepare_to_wait(&pool->flush_wait, &wait, TASK_UNINTERRUPTIBLE), the
> waiter only checks llist_empty(&pool->clean_list) before calling
> schedule(), and never re-checks pool->flush_lock.
>=20
> Several paths holding pool->flush_lock release it and jump to out
> without adding anything to pool->clean_list (e.g., an early
> rds_ib_reuse_mr() hit, an empty unmap_list, rds_ib_unreg_frmr()
> freeing all entries, or a single flushed entry returned directly in
> *ibmr_ret). This allows a missed wakeup even under sequential
> consistency:
>=20
>   Task A (waiter)                      Task B (flusher)
> [ ... ]
> mutex_unlock()). Not tested on real RDMA hardware. AI assistance was
> used for review triage and drafting.
>=20
> Fixes: 6fa70da6081b ("rds: recycle FMRs through lockless lists")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179810094455.258181=
9.15978526428757422545@otcaix.iscas.ac.cn?part=3D1
