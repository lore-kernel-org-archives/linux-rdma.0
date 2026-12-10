Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891246;
	b=DTTFmqzySTjUpRyFqwUy6SYPBHWSPKoz5qgX3kYzmyhkhXII1m3+qrc+poajwfxws3aw
	 wmQn7HwM/xvkoGeX1Yh/giyoLt/1JKq9rf0ZvusjqetoCt2trD9ie6qk63sxrX1c11XCO
	 3aWvuk24xdA3G7NmNiifuBaJeEuTAIxoZaO/vXN39qHoGyI375N8IPTg8q5jx4bcscAuJ
	 3lGtI8hlCHdsEvFAK624QIgXvvlAltvoUy5Q5xn9e4YIkavfjGfGGxrt9Ckkog6Kpn3UC
	 yWZRqRp7rN0CDbcE9hdd+ReYvsIY91Dv/SYCXPgeYgE8W9F8whwhJlDhJimgoHYUk4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891246;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KxgKXGtyj/c8tTO1VCtc5HiQmYbyb/k0sLVbSvu24/Q=;
	b=wNfdt8aRaHP5w0Hw5fJ0ZF1Yxt2VYq8ka9cI1AvaulgUN0AgZRC6cZeOBMLcx61Pi4MV
	 W48k3mVXb06eFUVdOlhPNW0U9zB05Dlud+rf4p/9f84d4EYMdi13CN3aINFVD1FK2YrYW
	 PfM7KCCqUWw2nouoVRNMyYjqX3oKPykPO67fRUJtgPevTebeEPbvxofMCOB/nSFDi9wXG
	 N1oR1i61EhSt7rGv5odmClsTDa4Ko9Qw3BRDwpztG09X88GsWpslG89fxtiN3EhMoSmNM
	 Ji4aTc1vxzmK31WnS7/aHPLSoIGJA3BSNkxsGUsmmnInJ9T1pJ8XFETT5yi31EBoOqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=GJHjahKc;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b="JClyiUz/";
	arc=none smtp.remote-ip=104.30.0.68
Received: from a-gi.cloudflare-email.net (a-gi.cloudflare-email.net [104.30.0.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BCE606A323
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 08:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5BCE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=GJHjahKc;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=JClyiUz/
DKIM2-Signature: i=1; m=1; t=1796891245; d=talkjune.com; mf=PGIxYXVqNWhm
	bWt4NzJmbnl5bXl4enlsZ2N3YW9kZG5xZHVoeGhkZHBtcnk2bmE1amZjdnFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LXJkbWFAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:HPIM1PkzZXhY9hy6t+tKzYR8cyKWvwOD9vfBKAshO6YBUm/7g4jq
	rC4L7962GRsSaeRGbf+WnB+vrsSXPGS0Z0iLTvEPI3mQGupn2pBuVWoswppa+G/T4eQyiLAM
	dH3lVhN3vUNdaRhFqQcNiurFEtaBHxv5Mv1vWEPGZkbGi/kzibgb0SQdcMWLgU+bRn9dp087
	j83/mFUqxoJ7BOSNpWeghpWbmpVe3cUPwdPOFpGee3Yi/83evAYm5UVbe9vOJTNShGPGhNtc
	0oyWeHVdftYqSLy9AFaVNZcDy2Qo2AmNIfPdX1qoJzSZvuQtp/vBsqEuDZRPdoS3yapayI3T
	Zg==;
Message-Instance: m=1; h=sha256:fBkc9Nr8bI5Wrp61mcc1VNFo24LzQU7mA3mnsnVl
	mss=:DRJakoSznvVXcUYtteXHi5uGVij487lh65YIXnJTfZo=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796891245; x=1797496045; bh=
	KxgKXGtyj/c8tTO1VCtc5HiQmYbyb/k0sLVbSvu24/Q=; b=GJHjahKcS6vOgUqwuXreXo3taQ1
	moczMDHw1mA0U5n9w+lKYHEq3EAq9kcu4Nu0NTiC9Eb0obH2XqfdtpXf8zZ4Kh6LF9up7q2gwWa
	9rlGW8LxsecqMIasJCTFwuQ6YK0FztT1kdjm1YKNDjryDIu/VVqVYcOsHJjUOBrlrMkyN841IFe
	XtO0RdYZM9G81TK+FWJpw1xyoXix+Y3UbYWO8JqLOLd1XJwkBjuokEcyKB0hdZgh9CUSHwBkx+q
	/LziQ9UDLPrSv5svC/Fj+GxabSBthjqvJb+7cgvseN0TN/G2Mxu1nv57LBYa+JGFCYswY0rYhAZ
	YrjuCn2ADgeMARA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796891245; x=1797496045; bh=
	KxgKXGtyj/c8tTO1VCtc5HiQmYbyb/k0sLVbSvu24/Q=; b=JClyiUz/F0nK6rsuEgT0E2P7OS0
	8sk+s0aZkkiv27OxpI73vVG3vIz7Dzu7TNih2BJlnpt6W/jSESUE0m6zYiPatEyF8UsPD4Hufv8
	HnFCGpznFgqqUOTS6BTUvKrJAAEkEwaihO5FvPgyK+qpkwPiS6792+qSPyabb5zinwZ+h7w9K5m
	eAL5Do0gEv19Bl3sePjpurJcYUtKM1j40BK4NZf6NX9QmjbRaJOy8H8QVfz80rY4tx3iRWQ6587
	CKSHAIB24T9Olmfntgj3o+XSor5Zx6RYnFefYs2lF+HVTlhJq6c9tDOnDo9XzhPOiMHOFTkrg/u
	IOFcWDIim04U4aA==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <9Qw3fsM4ez7engIHq0t6JPrgM5U6ZDw2QXzI@talkjune.com>
Date: Thu, 10 Dec 2026 08:27:21 +0000
Subject: [PATCH v2 3/4] RDMA/rtrs-srv: zero the chunks when allocating them
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, "Jack Wang" <jinpu.wang@ionos.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <AeNKJ93rUEoOmlxAbrw4ZjRHl8Zxomz2sPw7@talkjune.com>
References: <AeNKJ93rUEoOmlxAbrw4ZjRHl8Zxomz2sPw7@talkjune.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

get_or_create_srv() allocates the chunks of a new session with
alloc_pages(GFP_KERNEL), so they start out with whatever the previous
owners of those pages left in them. A client writes only the part of a
chunk that holds its request, but rdma_write_sg() answers a READ with
desc[0].len bytes from the start of the chunk, and that length comes
from the client: up to max_chunk_size bytes of a chunk the session has
not written yet can be sent to the client.

Allocate the chunks zeroed, so that a chunk only ever holds data of its
own session. This costs one memset per chunk when the session is
created, 64 MiB with the default queue depth and chunk size. Kernels
booted with init_on_alloc=3D1 already get zeroed pages, but that is not
the default.

Tested with a KUnit test that frees pages filled with a marker and then
calls get_or_create_srv() (x86_64, stand-in ib_device, init_on_alloc=3D0):
both chunks of the new session held 131072 bytes of the marker before
the patch and none after it. Not tested on RDMA hardware or with rxe.

Sashiko's AI review of an earlier rtrs-srv patch had already asked
whether the unzeroed chunks leak to the client through desc[0].len:

Link: https://sashiko.dev/#/patchset/20260612-master-v1-1-70cde5c6fdc9@gmai=
l.com

Found and written with an LLM coding assistant.

Fixes: 9cb837480424 ("RDMA/rtrs: server: main functionality")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 drivers/infiniband/ulp/rtrs/rtrs-srv.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.c b/drivers/infiniband/ul=
p/rtrs/rtrs-srv.c
index 100db932e..6d10bf874 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -1484,7 +1484,7 @@ static struct rtrs_srv_sess *get_or_create_srv(struct=
 rtrs_srv_ctx *ctx,
 		goto err_free_srv;
=20
 	for (i =3D 0; i < srv->queue_depth; i++) {
-		srv->chunks[i] =3D alloc_pages(GFP_KERNEL,
+		srv->chunks[i] =3D alloc_pages(GFP_KERNEL | __GFP_ZERO,
 					     get_order(max_chunk_size));
 		if (!srv->chunks[i])
 			goto err_free_chunks;
--=20
2.53.0


