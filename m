Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981990;
	b=Epe4BbtuJEVS8okz/8TWMXbsjNL31TmxbIy1jAYZXMZNNHIU8oF26aNQWxU7FBZQ32OO
	 qAm9IOqZpAzqStbS7EJQL6+ralUoT+0x+4yux4HjKFApHEW4r7piQ8yK8ArGq8IBTVqUm
	 y669l7dBcwFf58iNn/Ak6cSKjDny0jfgM/QoX19srW+hB7DJar9/zbwWrhXwnwhb/ZOcC
	 KhAsW8KAvhvawCCrs2bPxMFy4iOZ0BfEZUW89K4dN0sOjj4wm4ebGNPutOBQ7iaPE3A0a
	 MvD9XJuXcswWfLq/101U9RmcLJN8q4SpJ1Eil5lp1XUSXjDtcJFqA70CEoMFQ5kwRgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981990;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Lx1vxdmVzuFwBQSiR6JEGV9FexZtlaG7oj8I8jhTyvk=;
	b=WG7EhR3EknBsbb2v8+L0efcOBJOwvjnTMh03Ot6nghvSRC7VsQ8ReJvaDeXGsBhVKa0V
	 zYaLqvswYqrs3J0IKiUgpDfGzCghKV2gynk7L5nVVPkYKrdTB9SFfbQPBRPk3/dn9lrqn
	 PrY1Tu/qCldEjUXp6rS13OqdLF/IJlboOVz2/Za2hzwpa8hmik2NgQXYEzvFHPrauE1O5
	 +e792+vY+vUzMuczj7oNd3c/W1dy3fB8CX+ps8lmHbq8laQWl+UcIiPYfMIqf0k6BAQ/3
	 SZs6RnwFGHlqksjGAimuI5N3dikiZyDhIStNm31gqyuXBlW+KkVfD0kndFWUNt6EyuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b="D5zS/HFH";
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=aYLWv3Ge;
	arc=none smtp.remote-ip=104.30.0.229
Received: from a-ccj.cloudflare-email.net (a-ccj.cloudflare-email.net [104.30.0.229])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B053606A32F
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 09:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B053606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=D5zS/HFH;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=aYLWv3Ge
DKIM2-Signature: i=1; m=1; t=1796981989; d=talkjune.com; mf=PGIxYXVqNnBv
	NDR4bDZ3d3MyemN0eWdsMmkzcHEyeDZldGVkNXdrdmE3amhqbGJiN3F0d3FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LXJkbWFAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:FLtAZ2o8r3OhKlgp+SbSZiSO1Ccja8o96idLOBHBEsenmL45emOQ
	2/GZieipDzBXl9k0/roQmg9fh4nQPhvt6CUbjNzhjZnFfZcSU0APfxQDtUuI+za+2wD/w2iR
	3qFXT3rdqWLskpI1OctY3+npNCHsuvrhnSpy636Flx5VjwqWLla2BIqAKtB51JMA7ZL3dHbL
	hIEZwIIZ/uZi2ZhGVLSbnwTvWWy+6lfN8uUxHQ8tn0gu2Z8FWncVWA+pEFMpRkuCDgb1Z/Au
	GG2x80tHI8kLBlw5MRE3uDySYJKSxaTIVXafca/f0KNs3Yi306IIp8oUdsQNY0SBTk2ivCV4
	gg==;
Message-Instance: m=1; h=sha256:R6Zca+2wb3SBEcDabrWfpJjIrouZXyQePK3enU0a
	kVE=:lkZlKEDEMfz6bAHMT5OkcDvn4qcRyCNCMQnJoWH3AOE=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796981989; x=1797586789; bh=
	Lx1vxdmVzuFwBQSiR6JEGV9FexZtlaG7oj8I8jhTyvk=; b=D5zS/HFHr+/965ALclbcuk9M1gV
	BE/8jw0vVfUPsUbvmc1YT7o3Vc1Vu6z2Lcjw23SwvsPfhv/bvVSP6WP9a6nVJ7w9JhXVYWcCd+N
	LeGqIsKDF5BXQthbUAJOvh9UCyGsGuCl7ETQQPlRZnFL+8GE1XByRUtdC53jCvVmEnszCeS6La3
	Fd8H1zD3/EQl/bJmOV8Qrx5Q+V0F3QgXD+Mcttmv/rcyq7Dnh7YNkMcZ/hoG0WIWMBix0LjmmMt
	4bLs8+aY7a8FUcCvOu4PxjcXxJbfinhXXNIJ6z299wa/WSUeHVIAJo9zHs9tTK1CYGzHj5NfwVq
	1PW77jnDgmyaq/A==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796981989; x=1797586789; bh=
	Lx1vxdmVzuFwBQSiR6JEGV9FexZtlaG7oj8I8jhTyvk=; b=aYLWv3GeTT6FIoaeCRaSSYzTa2l
	9KiVcMW+V7hSvvevgCRSkT4G+iW7T8v2hmyy5XtuzUDm76aIv4uMZBUeF5ILw9yI4HcuX0yZY5j
	3igX9S3JnykPkxmccqIeb57glZUAUMXX3ehafspWF6MXxBMUYBoNP/WBYtAcVns1kPieiUkuPRy
	+zvQaqcJhedVFChmv2+ByrxSN/2vs8/dXXd5ihYvuG0X1iWmFZOYoA6e/oNNEzn2T5tVMXoft0q
	4h7lDttAO46twP+iFwTh8YBYJ4WVOGENNtokawZWNO9LdnsMMUS+ncdWk+pPk3g4brQPt/2ygi9
	H4P4Xh46nDFH0uQ==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <BTmlMatr7Tz0CB9etjux0P7CuAlQtiNocWpr@talkjune.com>
Date: Fri, 11 Dec 2026 09:39:44 +0000
Subject: [PATCH v3 3/5] RDMA/rtrs-srv: zero the chunks when allocating them
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, "Jack Wang" <jinpu.wang@ionos.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
References: <gHnUN3E8fESRXieaRIS32bg0oviaKyD8GSyB@talkjune.com>
In-Reply-To: <gHnUN3E8fESRXieaRIS32bg0oviaKyD8GSyB@talkjune.com>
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
index 46d3d53169..e4c7bb101b 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -1487,7 +1487,7 @@ static struct rtrs_srv_sess *get_or_create_srv(struct=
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


