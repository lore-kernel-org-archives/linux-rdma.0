Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017696;
	b=mjJeaH9PHMoyvdjHxQkgIC9q+umcePDyTDNH//d2tuCOIzjjmKvQE9WH0cDqqgH05yCf
	 EdrkJPrmjB9HP4TDc9BYtqG/ceTyz+8kGEJKwfu8wVBZOlbgNlR1XVer5Tl8q3aPOex1V
	 Kggr47a91O3wyzVchnVtcRWFF1h8zxq3ZaaZFdvkXd/GpdiE1nwFIuGG+rofVQAHU6yQs
	 GB4fwvkwvFlvzVJepl0KBf12uVUiatZmE94C3kd6cUXl+I5M0PH0c63SPzcMC8EDeSUvU
	 U/8CGf8rYQna76QA4xsRpMWosKJZn+aonYVZif0Ew3tazTGdZHM39HfhTc1bBSkyYpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5/AMwsd6ZT3UiDr9YKO0ioRlBWRttq8sVIYX+r55X5c=;
	b=yQAHFdx/AfZfSkBQ6BHuYj33YxyXGBtlnngYZtMx0jikqzDomKhQCNUQf5xxq3xw5tES
	 gtbJys25ontSvferraWOj6SeIOQueLcNNjZlCNlNMixJv+y7ovDlLysooiMixegTXUWot
	 R1xBJxXn6ogv7V8F3LGuCtkCJtHHT+tjaZYH129cF0aAVyH5KLq9D7L/+Q685I0elXVX1
	 HVH57sGmmZoHajWBMMcWqJ+R4oRWUySGBgfiU84pwXQ0aHboIDJRhyieBuesMVPsVsvKV
	 MqTS3u+RkYbRt6m2wTKJjcbufdwgvSlqQS99Zs4XDKTsmynWX+E5Px6PMZlulKn1CYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ncU9CgWM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972A9606A31D
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 19:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ncU9CgWM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 172361F01562;
	Fri, 11 Dec 2026 19:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017696;
	bh=5/AMwsd6ZT3UiDr9YKO0ioRlBWRttq8sVIYX+r55X5c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ncU9CgWMCS4pl6cCW7jQinE1KpPo2sGimJNrYm1vgcqisokWN6Ez5j0qWbc7a3ORJ
	 cEUGq0F4o8PNvTNJgzHJmP+QnIv2qob0lKU4hknGvIJcaSZz/b+SORj1cnaSilZiEN
	 L+CIhlIL8Q32n6UOYZzjxoFBo1bfcrt9SSRcSnoMJXrL6zeRNCq3HRApQ1fVVEKhSv
	 uSmvmvb1se7gYrkc+HlKUrafkcpUVJkRXeHX/Fu9YJelRgVMBljxghWLDhuICCtM6s
	 yM6c8EkV8HQPUMhFLNJLk6jCeyQpMQnrwpQvT1Pn75TF4utO6o8wRqE+CL9sZiKWjS
	 CSlrNJZIE8T/w==
Message-ID: <sashiko-outbox-264423@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] svcrdma: Sync Receive buffers for the device before
 posting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chuck Lever" <cel@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261211192453.1114773-1-cel@kernel.org>
References: <20261211192453.1114773-1-cel@kernel.org>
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
Date: Fri, 11 Dec 2026 19:34:55 +0000

> Since commit 3316f0631139 ("svcrdma: Persistently allocate and
> DMA-map Receive buffers"), each Receive buffer stays DMA-mapped for
> the life of the connection. svc_rdma_recvfrom() syncs the buffer for
> the CPU before decoding it, but svc_rdma_refresh_recvs() posts it
> again without syncing it back for the device. The buffer can be
> dirty at that point: svcauth_gss_unwrap_priv() decrypts a krb5p Call
> in place in rq_arg.head[0], which is the Receive buffer when the
> Call arrives inline. On a platform without cache-coherent DMA, cache
> lines left dirty by the unwrap can be written back over a later
> message that the device has placed in the same buffer.
>=20
> Sync each Receive buffer for the device in svc_rdma_recv_ctxt_put(),
> before the buffer returns to the free list. Upper layers see only
> the rc_byte_len bytes the device wrote, so only those bytes are
> synced. svc_rdma_recv_ctxt_put() normally runs in nfsd thread
> context. Syncing there keeps the work off the single-threaded
> Receive completion handler, as commit dd2d055b278b ("svcrdma:
> DMA-sync the receive buffer in svc_rdma_recvfrom()") did for the
> sync to the CPU.
>=20
> Fixes: 3316f0631139 ("svcrdma: Persistently allocate and DMA-map Receive =
buffers")
> Signed-off-by: Chuck Lever <cel@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211192453.1114=
773-1-cel@kernel.org?part=3D1
