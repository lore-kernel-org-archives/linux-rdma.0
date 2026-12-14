Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241735;
	b=pG4s7mnWS1nyqlm8SjBMR4UUP35Gf8m4HBa1vUcdncPWL5ZfPm6LRgHuyoTKOR1rdKJ/
	 PLOv7QFt9H/3u0ejU9ymv4enk4MX/ZnQY6CYCHe1qkqXye0KItSSZyXn0B/U0F2h13s7s
	 gwyM9nYh1gXzs5LpAcjzJesgdHCp/dWljm02WL56/65qfs2mGqK7XWTHIY4m5Ld+qyTOh
	 9CD1MufvNDrxIYq92mqJDAVi/IUF9fgv3jNVukARubl/tiU1b6qvf4nKfN9L31HtKk1rR
	 q4hSoZsK6lKJqwsVufiGNE8C8HEmTIhQ0TVMiJUdZtgXfRjmteSn+PKzo8nR3wJu0GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241735;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=s7bNT3KgS57JAFKS2nUCJ0+k26zqQkPrDmPimj3nuw8=;
	b=E7yjE55KJ+Gw7sB8DkxZOUa6jZLOFCJXRcclxoeoR5aP0aj+n9IqpVKAMI65SyfOAzYd
	 9LUiQqrJmjbf/P/AIQtSOKsIAyeBoY4HiXSehuix3ciQJZDTRNJQUdnLCJJZ9dcmNA8VT
	 kxPW1BGrAwct90Pw0wx5GlamFd4BqRtkCeRrEx2g/gaixGMP/FJPiCVswbFKRX51uAyTH
	 T1UhGAHxBDDo4OdFZxbi0gr5KNvjTt0HqZSoyvhy7U00lQnEm28tTHgR1EHg3BAl3AhnN
	 gbfnP6z3GvhjK5jcDYjEzXm8MW5J8y0Ft0RVgVPfbDjLaQ970qsM2xhki22tPq/7INQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=aXZK+bHo;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=JEpHwxhK;
	arc=none smtp.remote-ip=104.30.0.229
Received: from a-ccj.cloudflare-email.net (a-ccj.cloudflare-email.net [104.30.0.229])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269EF606A327
	for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 09:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 269EF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=aXZK+bHo;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=JEpHwxhK
DKIM2-Signature: i=1; m=1; t=1797241734; d=talkjune.com; mf=PGIxYXVrYmhx
	ZGVxYmc1NWwzc3huZ241NXd0bmJ1aGZ5dHVuNW5vM2ZjZWpqNG5wbWprcGFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LXJkbWFAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:L3Hy9hiao308yFysd97952iXpScZD3NrAxlxNGB5e6fnXsxeD72p
	sIEsw1wWh0S/IyiYh89Vbih+VaP5JWRDLYYAijKu9cjp3rwUrFESl9NRTsSeOtf55OMXO5a/
	N9yqIsG65IeOyZtXx1qWFmec5cSw23hAuN6T5tiGlR8Sh6PYjxEYk33F4c/ehDcLmXOi5JEF
	TreEVPk3Q9yJ733MKkIWB+onuXq1rhhJ3kTSOZ2C6ewJCTCBfS49qmiBzBNr4dty6Io2eMr/
	eMd8UZEWAfLFUeZGBY5dBRip1w3nFkeJTFRpjW4kPUGwgysBCPfqF2iqZAGGbLaZ7YuWSlof
	1g==;
Message-Instance: m=1; h=sha256:tFWrxkbKHov3NJjUbTqlrvqOfCDIjihb+UQ1SZ2F
	5D4=:Yz8QJq784//Aoi/0DuLCMBgaMsbiGHWrdRY+A74Iu9Y=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797241734; x=1797846534; bh=
	s7bNT3KgS57JAFKS2nUCJ0+k26zqQkPrDmPimj3nuw8=; b=aXZK+bHoRas4fWSgCC6rd+PzlTQ
	wdgFa7gW2y5q48Gnh9fxEqC2ZwX7crXsd21L6zutBEy9k6XV0Yf7YtgbQquta4M8kLAOaoVomWs
	OtM6TJB+GS3+9vkwambxnvCQLd5fm3vle5Y9Yw9a0fCEF1ws1gYumYKMFQQq/+MuODB84Cii8hA
	kV3XkPmGl/mNkQfEzK4M42A69Prq3Gg7BgLR/5z84uYALkD6W1eyTjp1+c3i585kxa6UNHac6jq
	1490W9sfdTavsWleXNl6n7dviYweey3s4tzTAQ3Wvbh3eueQDcTHFtSfc1ZwAz+JxloGNsv3m4S
	reSOpeKbr1+V76A==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797241734; x=1797846534; bh=
	s7bNT3KgS57JAFKS2nUCJ0+k26zqQkPrDmPimj3nuw8=; b=JEpHwxhK/1oapl7OblNFnrnSG4X
	uHSEDKjloZbYejdpulQSevnhXa9UOQu7iXaz/YrRFHttAo8KzwVuZFJ/4mfPxdpfXo7K6TrcJNg
	d65El9KdguMtVYBI6jwIbPdZ4s/Ca9oaNEdfv2QckFRYij/fRd5d7zcXzDEyv8K4HA3SsrWP2Kq
	zZjkgPAUuk897juDnFm2Gw+QaPqOiKdvyqFy63BGoVt8yrYm5vVLq6dMxFvJSAu5sLUHxeNVgI1
	IX8TOA4scd3wnyMBo1WFe5vhEPE2F/0VF7hBwVTGY3/5NyX1Ujc0Zi1kzLKSk2ZBn5OyrlfzmMr
	vri1yqQNni3nwLQ==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <nuisk1s7VzNwHiE3VZ2Vk1FpLShzLsYOs47p@talkjune.com>
Date: Mon, 14 Dec 2026 09:48:49 +0000
Subject: [PATCH v4 4/5] RDMA/rtrs-srv: do not send more than the read data
 to the client
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, "Jack Wang" <jinpu.wang@ionos.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
References: <zmpgofQkCOtOIrcT7sR8l11xAqG8ktqrwjRI@talkjune.com>
In-Reply-To: <zmpgofQkCOtOIrcT7sR8l11xAqG8ktqrwjRI@talkjune.com>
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
index ba8bbe0d65..26657bdfe1 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -1086,6 +1086,14 @@ static void process_read(struct rtrs_srv_con *con,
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
@@ -1095,7 +1103,6 @@ static void process_read(struct rtrs_srv_con *con,
 	id->sg_cnt	=3D sg_cnt;
 	id->need_inval	=3D need_inval;
 	id->desc	=3D desc;
-	data_len =3D off - usr_len;
 	data =3D page_address(srv->chunks[buf_id]);
 	ret =3D ctx->ops.rdma_ev(srv->priv, id, data, data_len,
 			   data + data_len, usr_len);
--=20
2.53.0


