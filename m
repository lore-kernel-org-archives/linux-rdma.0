Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891380;
	b=fnJHuIYpiOdiWsb4VN7p1MKJrybz9E8HvtTfb05TsXWuX3fhW9KIe3hKMDRSdK9015kk
	 4UHnSefxP1//NYuWvY2aFsFKWtkboxU/44J866QBZ122XU/It5L8fSwt+KG3YO/2sQzMu
	 fbAgbs94NYG38rUTmbRqf3FLnnVPOJ8PotsYvmcvJvxhKYtIvoFocta4NcEnrTj5WgDdb
	 ++nKrPdtkDBxXJgTYLVpH8t866jRHYrkBpgUp+qUjyGlL1IXdVbE0ckNAHJMLXzMoLDgs
	 ElqsPGHKIjsH+AHEzyO5AIt1bS9M0QMSnc3kpAyzkepbzNBeUWk6IFLfuv0jXxv07cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891380;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bsKf8mvn5mwUXG8GMkm77y4WxyzNACHNWTuR058orQI=;
	b=OW4ma6pGXyG/FVl+iYJ9pgt+Xbj2i7VWkioqfAK+4fdSKRhMUAMcGTGO6rP4nh6G0Vag
	 cRWM+faIdiHCkaAxe23etFWIEPdSaRTQ9GWAytD2Rn6mVJIQpMHL0tvJZ3hhLasQO1oLS
	 pA4MVr9G8JFfOUkKNTwrHSkKvdZtsJNOsxt72AdiJHUZ+OlYhpMlnL/Nrh2d8CDOFfEM7
	 cN0cE1eeBVTu35UBqoPSAr8/uCRQzjMgu7MB8d90TqpPwq2cgAJA7Xmf2hBhvj88eOfge
	 8lAZHDVLXdcfSuTawKp7g6oKXmhG7QYenp57IqAIPC8Uol3jrbjQtbuxvhjh0O0v5fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b="h6eI/DPT";
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=V5cQ5gMu;
	arc=none smtp.remote-ip=104.30.0.203
Received: from a-cad.cloudflare-email.net (a-cad.cloudflare-email.net [104.30.0.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C35A606A31D
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 08:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C35A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=h6eI/DPT;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=V5cQ5gMu
DKIM2-Signature: i=1; m=1; t=1796891379; d=talkjune.com; mf=PGIxYXVqNWN5
	amV3dDNqeHRkcDZ6emJwYXF1d2lzYmlxY2xwc2NnZzVvbXJocHJzNTRkY3FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LXJkbWFAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:TB4GqtM+GU7iwSAP+jSqe+wsIEs42Pf5TUCIugdcqnHBos6vTQT2
	hJtIims+Xux0FTHUWLJhcxL/4iX/k1pncmNd31goUy46vyRD7XRk3kVKe/mFZu2hvfqIGzBa
	axasViJI1pcA3DG0ZoMouHe+Dxj6ApDUeu5wPFCk73g7/5LXQ/ZTsIGshJhVzgG0T0uvBxNY
	jDMuhJtXePebuaT1b4/08EgbPYlI5lxJV0+2tvvD8M5kq85fnsgxRVXmvW3MjgpQ4BVV1pTm
	cnbl/G1G7+VUyEE25N4ISFe8TNJYLK07xxuNMjq6ZRjvm1L9YWtwpRwOqi6xqSrbeuPMZYqu
	jA==;
Message-Instance: m=1; h=sha256:zlNhmiIwG/jVaKjjT3pGGrc/KWakwGRPAFtC52W4
	jrg=:m0nnOqkqaM+cp5CegliOHH1LMnCbx4SWInhfEiAc1LI=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796891379; x=1797496179; bh=
	bsKf8mvn5mwUXG8GMkm77y4WxyzNACHNWTuR058orQI=; b=h6eI/DPTTGyTvvZgUt2YcB4bSll
	HxL0WPALsRp34R6ibprVeZdA/zRnw1YHligvsLN44J004zX1WuRBMGg5xycbsRd8BJkZC750upy
	LUAaYv6JP2kcGQEzGj85Of288xR7JYuRzaDMEruUxPwk7Yz9egp5zzBgDgu6PWLDj+tAHccMdgt
	B8n2hKJ9Wae/lX0MccXVGFebw25p3KyW5mgtYVFC9yEH3CnhLc1d8O5GTdL/hpEUeue+LxTdwY3
	M3NK0bqKNbjByys6jxuhNd39qgPN3GXIj64uPESe+ZlH80fn90eAR4OzyErhO/ErKdYDEJaEdDi
	7viTY+sdFRPijYg==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796891379; x=1797496179; bh=
	bsKf8mvn5mwUXG8GMkm77y4WxyzNACHNWTuR058orQI=; b=V5cQ5gMus5JXN7ziuuAlgMhC19n
	wqRDaDY0VL5FjtKZ+ZWuLhND6p07hIL4txz1LZ77LLdIhjf7e1Inv6AOrZmUR2PC2XA7o0sObr6
	ngx6yT7s7q1ZOdhsdNxIw4NanNrqsvtIggDxbIvSSMlO9uLPiucuFvZdxeUnfJGlVzufW6n3hwA
	xAKhr/VxL4cI6/jWLqw7Nt1yQJe58fh+kPl/M95gs/duMKNmkZSVorxIIkEAvPEFXv88+WqR3gt
	FStbzDAMFux8OvSHUVfWS1fZ60UTJ6ULelr6IrrZbP+j2HU8x/Yh5nW7D6QAowE/ghL+XADmLhx
	zyqjXUBRlrBa5kA==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <pK89RpZ84E3VVL8VA35PlKTf4tX9LKHiNkuW@talkjune.com>
Date: Thu, 10 Dec 2026 08:29:37 +0000
Subject: [PATCH v2 4/4] RDMA/rtrs-srv: do not send more than the read data
 to the client
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, "Jack Wang" <jinpu.wang@ionos.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
References: <AeNKJ93rUEoOmlxAbrw4ZjRHl8Zxomz2sPw7@talkjune.com>
In-Reply-To: <AeNKJ93rUEoOmlxAbrw4ZjRHl8Zxomz2sPw7@talkjune.com>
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
descriptor is longer than the data the server reads for it. The length
checked is the one in the copy of the descriptor that process_read()
keeps, which is the one the answer is built from.

A rejected READ closes the path. That is what already happened to a
descriptor longer than max_chunk_size, which rdma_write_sg() refused and
rtrs_srv_resp_rdma() answered by closing the path; and with
always_invalidate the MR of the chunk has been invalidated by now, so no
answer would follow a bare return.

Tested with a KUnit test (x86_64, stand-in ib_device): a 512-byte READ
with desc[0].len 131072 made the server post an RDMA write of 131072
bytes, 130520 of them a marker the test had left in the chunk before
the request. With this patch the request is rejected and the path is
closed. Not tested on RDMA hardware or with rxe.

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
index 6d10bf874..ee9d104a9 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -1077,6 +1077,14 @@ static void process_read(struct rtrs_srv_con *con,
 		pr_debug("rtrs-srv: Invalid usr_len %zu > off %u\n", usr_len, off);
 		return;
 	}
+	data_len =3D off - usr_len;
+	if (sg_cnt && le32_to_cpu(desc.len) > data_len) {
+		rtrs_err_rl(s,
+			    "Processing read request failed, descriptor length %u exceeds data =
length %zu\n",
+			    le32_to_cpu(desc.len), data_len);
+		close_path(srv_path);
+		return;
+	}
 	rtrs_srv_get_ops_ids(srv_path);
 	rtrs_srv_update_rdma_stats(srv_path->stats, off, READ);
 	id =3D srv_path->ops_ids[buf_id];
@@ -1086,7 +1094,6 @@ static void process_read(struct rtrs_srv_con *con,
 	id->sg_cnt	=3D sg_cnt;
 	id->need_inval	=3D need_inval;
 	id->desc	=3D desc;
-	data_len =3D off - usr_len;
 	data =3D page_address(srv->chunks[buf_id]);
 	ret =3D ctx->ops.rdma_ev(srv->priv, id, data, data_len,
 			   data + data_len, usr_len);
--=20
2.53.0


