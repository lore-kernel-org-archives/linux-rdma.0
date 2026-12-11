Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982151;
	b=1wmQxK5AfAP3eqO5eedlxSAVnH5TJdgLwYLsf7RYKKJ0UvQORYu+l4Xa+eZ0QjCM1McM
	 UCRPLol6ruN+cRilsah0njPI+ZRvCqlmQYMtXgWnsIOjc/Q8Y3jnyhjRTU6NGgYLmk16v
	 BXR5UUWNtBkUqkscYn/Ba1p/7gmjsuNii6KFDAbLUsx7YtVV1HHupTPYhWi+1rw4cAbbh
	 vxFWRzaAq+Tzbhp0xixGXUUUefUYRjp9SLmc6d+zKg5CLAsYbikBpKrBdm3ksCFke9N3y
	 x2fDO9HUeKBX1j0eK/nRL6tcihn95aXCs0L5lOybZAEfzSVDHSpC0vV2VzY6i/X8ZFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982151;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZHvOu7nIumAwKLgSIH5/3UaFZ2EJNSMxqPMxc3Cw/zM=;
	b=GGIbsx+Ryc1ZEwn1+leDeqLQ1IVIEanwcAa/TO68RLvuFOOnGFf12DD5tm8hYDb6bkK/
	 sM2hniFsrJHxYGE6cjJagHq9YIoVrqb2ZbAVMHhGAgOFxo2OKOy26Cw2ie/aRZPq0CGUQ
	 CFzRTHcWwFFUuC6tFxBw4D+f9zU91F0FjBuD9NdD55RM8JTEaGRadEhiEugA62iYaKKRH
	 5ui/kA1fisaY/EsZYx/VCrYTVQJQQvLYrkI6Z2CjRCNA4r6/WuA8aL5C1HZ1MzExyEPKM
	 9olr3RB89H3l325fhCaSguo4Ywq3hNlajJEv7/MTDPZaYyx7KKRA64mZwyrD7ex5kuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=T0dlIvUo;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=iit6EuWY;
	arc=none smtp.remote-ip=104.30.0.203
Received: from a-cad.cloudflare-email.net (a-cad.cloudflare-email.net [104.30.0.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 990CB606A6A5
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 09:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 990CB606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=T0dlIvUo;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=iit6EuWY
DKIM2-Signature: i=1; m=1; t=1796982145; d=talkjune.com; mf=PGIxYXVqNmVt
	NTRnZ3c3eG82eXg2dTN5MnRseGpoZno0eXk3M25mM3FsZHV3dm1qbWRueXFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LXJkbWFAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:K60lmM5jCijYMFC0GOo2o2SYxIIHJ5jRB8mYRTrteNtX1w0ALNxk
	LjJorVz2VprymYagsaK1OHP/z30DgVhd4mv7ZjbGmVUMJpKx9aO7pYEfXrbvRLD8gE+QdyjQ
	7U5Otmmc8IovXgtv0ywCZcExOyf4+fRNyCh/Dr7Of8l2zOhNIG8/G5i2KzMdUYRC4AFFsuEy
	aDnxT/ll8ZOO2Lg8jlT7+DrBIaiyl2CxJLrd1QJRQvwzmEZStL8uLdHlNL2QpFe6sGKfwo1a
	qSDylKRh2awxQLClt8yDfUQsDWJ5Htt5ZTNlLom0f+OzqG72KVRqODb3sxzHQ8Dz8mT3Q58K
	ww==;
Message-Instance: m=1; h=sha256:6c0HPx89VSFRHO/Kg/e9j6Wv2KY+MFYT+E5iQ1qI
	Ut4=:SQujMCFBY1gTJcOc1JDXt2sihbZEMdPf7kcLs/k9zIc=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796982145; x=1797586945; bh=
	ZHvOu7nIumAwKLgSIH5/3UaFZ2EJNSMxqPMxc3Cw/zM=; b=T0dlIvUosAcG7qinbyZ4karYjUI
	VIwFQSavMsUYo3+F/v3xY24luKUfsqVF96VKB1yYBHrKpbeQ+avUilyTjytQu7AjpivHjjqsSvm
	oG5v6IWRMcZmfgTtHM7jxJ5nkpyTOZtMTQBLsmECKrIT8KBHZ4W0TenNgIk2I46FgKKiPQQlrFk
	J1eSpqoj1WyV8KuuX1WJUkgifhFNNG6MZp76fClTJCk+cEfvlVrQPqYwCbtbESUTiH/HJCUJYEz
	WXJ9S5TjPjkVOhTf2wlhhicG2nut8ROgPPt278rHzhkKtw7wjJttV/gjv9uzDitxeAO4qGqMXYV
	PasikcUZsBRYXqQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796982145; x=1797586945; bh=
	ZHvOu7nIumAwKLgSIH5/3UaFZ2EJNSMxqPMxc3Cw/zM=; b=iit6EuWYVZyzdh0+Zt7Pkd/sr4k
	E40c33NfgSOUMUFlSxj/SfvmReN77aPrKIERZcxWbEZfUHDombX1xWmfdSMG00/SAmPj7qE0pDY
	tr9sG87/YGJh4As5qonrKdZ3lbsOxV8Gl0Qz30p45JAGpUzcRi7CU0+rbLiYmctK5bG626qVM+L
	eljRtLQosjZtW7RGfZNTs3YtAO7vIZCnm9uLYFAtouP5P0o45yeQu9W6a6clWgl5tjOCYBeBMKI
	yBqyZOVv4EH6IPjlTsnwhjLOYNSX7eNAEBq4JLZHLdDMRAkeYiHQqa1CejdJuxYuBBMO+LZA5+P
	cbmMF+5jj2XxxRQ==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <31FYvLTao1cy7yLgk932kOVwgx9viTRp4VnM@talkjune.com>
Date: Fri, 11 Dec 2026 09:42:23 +0000
Subject: [PATCH v3 4/5] RDMA/rtrs-srv: do not send more than the read data
 to the client
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, "Jack Wang" <jinpu.wang@ionos.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <gHnUN3E8fESRXieaRIS32bg0oviaKyD8GSyB@talkjune.com>
References: <gHnUN3E8fESRXieaRIS32bg0oviaKyD8GSyB@talkjune.com>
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
index e4c7bb101b..0980682cfa 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -1080,6 +1080,14 @@ static void process_read(struct rtrs_srv_con *con,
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
@@ -1089,7 +1097,6 @@ static void process_read(struct rtrs_srv_con *con,
 	id->sg_cnt	=3D sg_cnt;
 	id->need_inval	=3D need_inval;
 	id->desc	=3D desc;
-	data_len =3D off - usr_len;
 	data =3D page_address(srv->chunks[buf_id]);
 	ret =3D ctx->ops.rdma_ev(srv->priv, id, data, data_len,
 			   data + data_len, usr_len);
--=20
2.53.0


