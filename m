Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887332;
	b=q3Mf5ViDH0TDVcmgpPKHT3lW0zR3W42HbksRQ8/asNppVfFnoxD5XAA7aGn/Gx+QAKuk
	 f8nU09jJ63cLEjCRhrvzpawETyBMLRLPlOShyqQ8F3pIWr735aHBOxgLWAIcDT3ximncy
	 +NmtmnKyfUr+mOGYIBtDDfeVPPLePlh3IqUAJFfiRHEM6FV8dv+/SR07AGF8KKpI9vWXq
	 5q6BXAtSGGgDP7gUGqRxpLvQia0nWGdumZdxPltYplxjY+Dc5PclPlIEGyr94OiOeCXhT
	 6AIMYc29XpM58lH8axRjzDDCDJVbEV+5KM5JiXf5dLGAcKN3TCKAGHcCSKrhtje21RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887332;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Bc8lzs/DsWp5WO2urQpkL7/wkLe65UJerjGCCYDvMHI=;
	b=OC+ywIKdezHnRqtTzpWFNp8q6vzljQ5+CmEJNZLkcj/tuuMhu9AyLRnu0rXTZPf6BhhQ
	 OJOQxWVilgk4ATWVwgGkcn/gggDv5VzBVSQ29Sn6O/etplN9MIqOHSParvX1Myeww6Vlb
	 JFCSGSDMsXFVIYbhxffq7atRCA/H2dxaGIoHOidMs2cB+8h3NbY43bm7q0lUPyfeLmAzj
	 +vjhjtn8VpyM8izv6FfgmioXYzHLWP4ULc8+485Nn9Ht0DCocfKPAYJzm8Dc4R9jNiS5A
	 ZmfFdV7hTAi1fT0dnFW04sheCFDSil/cHNQyuuUbIn9RsDpmCCJEzjsn7RlOzT9FV6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=L5xW64uH;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=GA87CcFp;
	arc=none smtp.remote-ip=104.30.0.68
Received: from a-gi.cloudflare-email.net (a-gi.cloudflare-email.net [104.30.0.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759E5606A331
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 07:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 759E5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=L5xW64uH;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=GA87CcFp
DKIM2-Signature: i=1; m=1; t=1796887331; d=talkjune.com; mf=PGIxYXVqNW83
	M2Nwa2Nxa3h4Zm1sZnZyM2VicDN6eHl1NGFwNjZzdGNqa29rN3B5bnplZWFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LXJkbWFAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:CwHC84+MoFQj/wLMUz57sXG/mIJIyV7tZdOr/nihQ0yKJA6OR3NW
	a0HBYQGx6Mu+gp2ONmEiBvOFi5+ps/MLU9IzubflHMZk4j2cGV2dgOH49UGRI0PvwPYGRdxM
	qan0/2jxEmJxp2e+T4CeLKO3TzX9v7wjZQcbN32Ii3nS4HtmFW0yv4B4t+oqYxZ9nn92QiOG
	DqFMD0vNmhDJlbpAOViqfsmBE0tc3vbAqtpq/RgU4oG6X+Ad4wK9M3yhspHeW80ISd7zgF0q
	wOdteIc0tyuFZeKL+2cKuz3D/vcjUwZ2kMOOR6cp3tVlycippgTrsJ+f/6PvksenjkuCqcCY
	EA==;
Message-Instance: m=1; h=sha256:MnyMwOtTRFFP4wyRsTrFYlmKqVY0/DQtXsbvB75R
	ZKo=:DkKlwb+BuE0djwVLVvMJxqM2z2sQ30DVQke/KSmP75A=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796887331; x=1797492131; bh=
	Bc8lzs/DsWp5WO2urQpkL7/wkLe65UJerjGCCYDvMHI=; b=L5xW64uHwfG0pzC41OsX2/QdBB2
	9VU6TSMK/nLzq0A2NaxAKAt3wHP6f3bC+oiYIYthY6sooY2MbshtwHQTjluMPp9Xnb76V+T7uKs
	zkXW8/4ppbgHbK/TLdRdU7gQZEEHLxBEYU/Gf3ar32SSM9VGDYXvLI0Wp/UNVmzrmaP1iSxs3CE
	Da9bBK21wk6CIKp51CYC88A6MVndjxNkWqc2YMMgN+SnAGBygSehhHCa375q4xaEI3/i58D0ylt
	x+z6K6Iq+JHUdW4ixFUHMHrsxoB+FDPEzikVGBdzSlTASRNn9fnnDVYy06Fb2wDhCDEYHiWtsgH
	qZPZP10Z0TfqGPQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796887331; x=1797492131; bh=
	Bc8lzs/DsWp5WO2urQpkL7/wkLe65UJerjGCCYDvMHI=; b=GA87CcFplODjwq/1rvHOUQhWmTZ
	tHUStuR34d+bjzkm3ABqrR27a3k4xNikWi5RYYzJu9flzTSg2W9HS5u5ztK/cNIQbLZ/RxNG783
	PX1U9R4iaBrioP0Mz6CXUMKvSGO4a6ajBtxHefED2eeudk6Zw0RkA7TvHYL5u+pZszlkSMdAEUU
	63TvFHUkw1Wx7P8x6BadZbB+6O9pJEY28O5Ms8sb32EbIxWI66tO2PpLm6V0H4DhQ1n0DEVH+w1
	wdmt4q4WmACzQlnzLB2qgmfA+3AOVYpgpGHZjF2KmMQME1p+v51Ro/Bdd/NC0W4v5fv8AH1aSXL
	QBFGRej2+9E4ARw==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <ilhVMdotg795EWB1Di8RD58qCYJTTUpnPs4l@talkjune.com>
Date: Thu, 10 Dec 2026 07:22:08 +0000
Subject: [PATCH 3/3] RDMA/rtrs-srv: do not send more than the read data to
 the client
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, "Jack Wang" <jinpu.wang@ionos.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <ADQwIcKbGOIdusHYunhWcRwvX5hHsbq2Nj8H@talkjune.com>
References: <ADQwIcKbGOIdusHYunhWcRwvX5hHsbq2Nj8H@talkjune.com>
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

process_read() reads data_len =3D off - usr_len bytes into the start of
the chunk, and rdma_write_sg() then writes desc[0].len bytes from the
start of the chunk to the client. desc[0].len is only checked against
max_chunk_size, so a READ that asks for a few bytes but gives a long
descriptor gets back the rest of the chunk as well: its own request
headers and whatever earlier requests of the session left there.

A client sets desc[0].len to the length of the buffer it registered for
the data, which is data_len (rtrs_clt_read_req()). Reject a READ whose
descriptor is longer than the data the server reads for it.

Tested with a KUnit test (x86_64, stand-in ib_device): a 512-byte READ
with desc[0].len 131072 made the server post an RDMA write of 131072
bytes, 130520 of them a marker the test had left in the chunk before
the request. With this patch the request is rejected. Not tested on
RDMA hardware or with rxe.

Sashiko's AI review of an earlier rtrs-srv patch had already described
this case:

Link: https://sashiko.dev/#/patchset/20260612-master-v1-1-70cde5c6fdc9@gmai=
l.com

Found and written with an LLM coding assistant.

Fixes: 9cb837480424 ("RDMA/rtrs: server: main functionality")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 drivers/infiniband/ulp/rtrs/rtrs-srv.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.c b/drivers/infiniband/ul=
p/rtrs/rtrs-srv.c
index 096c619f1..197276c2e 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -1071,6 +1071,14 @@ static void process_read(struct rtrs_srv_con *con,
 		pr_debug("rtrs-srv: Invalid usr_len %zu > off %u\n", usr_len, off);
 		return;
 	}
+	data_len =3D off - usr_len;
+	if (le16_to_cpu(msg->sg_cnt) &&
+	    le32_to_cpu(msg->desc[0].len) > data_len) {
+		rtrs_err_rl(s,
+			    "Processing read request failed, descriptor length %u exceeds data =
length %zu\n",
+			    le32_to_cpu(msg->desc[0].len), data_len);
+		return;
+	}
 	rtrs_srv_get_ops_ids(srv_path);
 	rtrs_srv_update_rdma_stats(srv_path->stats, off, READ);
 	id =3D srv_path->ops_ids[buf_id];
@@ -1078,7 +1086,6 @@ static void process_read(struct rtrs_srv_con *con,
 	id->dir		=3D READ;
 	id->msg_id	=3D buf_id;
 	id->rd_msg	=3D msg;
-	data_len =3D off - usr_len;
 	data =3D page_address(srv->chunks[buf_id]);
 	ret =3D ctx->ops.rdma_ev(srv->priv, id, data, data_len,
 			   data + data_len, usr_len);
--=20
2.53.0


