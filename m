Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855027;
	b=lfQdD+Z0dGzc2qjVyaSxOw6JcXGTu1kUHO/sInL0JLz4irNiifIedsG8nWZQXu/COlil
	 UB9XlttRsoxeb1Z9DggFg3ruTmmCm5400IQwY76HuPGMBebfuBH8u9LtvK4Yt70VQVsYo
	 JNx+OkOOv7K8kb0bBRLXEJypTUHj+LEtC0SCcdY9eNn9rDh/I4TBV0Gm6qgtWtIQ64eE2
	 y+Qjmf3D7UtSQSCJ6UfYgHnJO6OmtQEOm4pRB8bwbXN9IAB533XELA1ZkLOOdEXpLJBZz
	 mMf1LlcnTV6hDmwN3X79GzaGW0XG8VrVYzQzqBDo4+Z9eomxrGpc4KuGyJ/vYRe68tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855027;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tP9lTRKOTt3pQFT1wHUzNrx4iJkfYoBYgHv0t/8z4Jg=;
	b=m8NqPnms1vAhhQYluCHX6uA9os0qlnw1tP7bmkeAVGk/wyUvqxZPZBIHoBD/Muh9aU8u
	 Lw0Wnogvf2x+DV0WtV6iVLQRdSnzy7zC/hdHdLPkbUQ/LIbOoPqPydbjvfIQChc00wovi
	 AOtBRGo8B+OjpAVLf3AORYA1I6Wj7GWD6FF6WP9PgnhxkfQRHBwwD/8YfrZrZZ//DhKrF
	 1Sf2Z2odSxsB4bzLwQNs4AhoYwdQp64MTtSrAG/9RwGU5gZ1nXFGCGSXn/YcclWvc7I1r
	 ruXnFjD5UJMg02/psgerY4IioqSmfkMYUo4fRou/e7ZwOzI1y/ZOROJLnriL0q3PtNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FktIklQO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2038606A31A
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 22:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FktIklQO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB4CD1F0092B;
	Wed,  9 Dec 2026 22:23:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855027;
	bh=tP9lTRKOTt3pQFT1wHUzNrx4iJkfYoBYgHv0t/8z4Jg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FktIklQOsynWre6Zb/B5q/vdud/6lWDgPCirGWaPp8pw9O0DkffpcqNTnqgLEfKWv
	 vjiFpknNOy5vmhbZ5RIAxDZKmyUZ2mDPc2CkklJBC8S8Ao4nFN2FQ6mVM6XOhljHBB
	 2XaOfesdZH2ej9ABT7r/wIW6r8oBr2XomKwBYN3wLbOLElYC/pYBPTwnn9DyGh9dp+
	 TaCnZMhiWoevs51EjJOdQ2/AJqcChLkgTbCN6TMzibccLnQoIVOAgL2CKgUInQC13u
	 /alv+0W1/bD67m5DIU4mAqoIvBbp5whciprSJVKCQHr4Q315B18WcBaFDdsEEtQPH0
	 25EKalS6NK/bQ==
Message-ID: <sashiko-outbox-259789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] svcrdma: Sync Receive buffers for the device before
 posting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chuck Lever" <cel@kernel.org>
Cc: linux-rdma@vger.kernel.org, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261209220607.708220-1-cel@kernel.org>
References: <20261209220607.708220-1-cel@kernel.org>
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
Date: Wed, 09 Dec 2026 22:23:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] svcrdma: full-buffer DMA sync in svc_rdma_refresh_recvs() on
  CQ thread
--

commit af71096a9606fd27394a2f41e987f77a48b9a5f2
Author: Chuck Lever <cel@kernel.org>

svcrdma: Sync Receive buffers for the device before posting

This commit adds an ib_dma_sync_single_for_device() call in
svc_rdma_refresh_recvs() before posting each Receive WR so dirty cache
lines from in-place upper-layer writes are flushed on non-coherent DMA
platforms.

> diff --git a/net/sunrpc/xprtrdma/svc_rdma_recvfrom.c b/net/sunrpc/xprtrdm=
a/svc_rdma_recvfrom.c
> index 0cdc994e037c0..38c2f21154846 100644
> --- a/net/sunrpc/xprtrdma/svc_rdma_recvfrom.c
> +++ b/net/sunrpc/xprtrdma/svc_rdma_recvfrom.c
> @@ -294,6 +294,13 @@ static bool svc_rdma_refresh_recvs(struct svcxprt_rd=
ma *rdma,
>  		if (!ctxt)
>  			break;
> =20
> +		/* Upper layers can write a Receive buffer in place, as krb5p
> +		 * unwrap does.
> +		 */
> +		ib_dma_sync_single_for_device(rdma->sc_cm_id->device,
> +					      ctxt->rc_recv_sge.addr,
> +					      ctxt->rc_recv_sge.length,
> +					      DMA_FROM_DEVICE);
>  		trace_svcrdma_post_recv(&ctxt->rc_cid);
>  		ctxt->rc_recv_wr.next =3D recv_chain;
>  		recv_chain =3D &ctxt->rc_recv_wr;

[Severity: Medium]
Should this sync only ctxt->rc_byte_len bytes from svc_rdma_recv_ctxt_put()
instead of syncing the full ctxt->rc_recv_sge.length in
svc_rdma_refresh_recvs()?

svc_rdma_refresh_recvs() runs from svc_rdma_wc_receive() on the
single-threaded Receive CQ worker, refilling sc_recv_batch WRs at a time.
On non-coherent DMA platforms, syncing the full sc_max_req_size (4 KiB to
64 KiB) per WR serializes full-buffer cache maintenance on that CQ thread.

The paired ib_dma_sync_single_for_cpu() in svc_rdma_recvfrom() was moved
out of the Receive CQ handler in dd2d055b278b ("svcrdma: DMA-sync the
receive buffer in svc_rdma_recvfrom()") for scalability, and
svc_rdma_build_arg_xdr() only exposes ctxt->rc_byte_len bytes.

Syncing ctxt->rc_byte_len (when non-zero, then resetting it) in
svc_rdma_recv_ctxt_put() would run in parallel across nfsd threads via
svc_rdma_release_ctxt() and skip freshly mapped buffers in
svc_rdma_post_recvs().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209220607.7082=
20-1-cel@kernel.org?part=3D1
