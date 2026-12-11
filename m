Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982280;
	b=iUEBiaEanTSDsYI02jCGpVHfRpVl+7AVdtqAVKWK0fU5Q5hdWtMf2tmrBRNStvuHU40R
	 lgbLw59XpaYb0kphoX/9bNeVVEu+sywhFKc6GSJr7eWygabsTU0cfUiCUaSWZ4ov5byfU
	 +leBadvcCjSfXp+Q7yOr1Of85VqGiOQVMEWG/2pT3+rIeNBdS9HMXNxKSspIb3a3NvN9h
	 hvYc4qgWUSq+V4mV0Ab470sIsZnzSO7SWDze9A35PhPShaA34pRrP6wXYfBMCwYJ08gL/
	 9rAAUptrTaxGo+WiPFV1FYlQaZVV9R0oifmSJJlBpJf1pwPQ4desfecqpynOcK1xRzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982280;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oqFT0rAdMmJjW4shrwRXDxBHsW2TYfHS/D5ikCBvL4o=;
	b=4qie2PnC3jnSwg7O5JZFG7s7uHAb2MYnaudoJuLFStBkJNrXVjdoyXJrQ17fMQoCeM/E
	 T+lI5hX26Q+mB28IQtzpixh83fhHdniPOW8mnpFy9cL7IX9zoG0fcIPOw9m+nJVQWRjUR
	 +I2x+N44SOkp4w0MgEPt2P9P6DQ/oOChZWdv8PSPB8TGJoeTwD2iNpwSLobhzA8yD1Q3u
	 X3KrUIFYAjmW//Ez4dimap4+MHRkuOxpwaPMoOfY7nPUt/4ZNJMrCj0aVGj/V9Rk7yapT
	 qjo1DBwHIk16hDjFwJqBSw89pJL4AOyzpG++IojMcUo+YUPn/+B97+c4b0WJid9eHgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=S4nK3dw0;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=C+GBcgaU;
	arc=none smtp.remote-ip=104.30.0.68
Received: from a-gi.cloudflare-email.net (a-gi.cloudflare-email.net [104.30.0.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE46606A695
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 09:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE46606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=S4nK3dw0;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=C+GBcgaU
DKIM2-Signature: i=1; m=1; t=1796982271; d=talkjune.com; mf=PGIxYXVqNnJl
	ZmpzNnF1YjNwZHd3bG83em8yNHY1d25lZWw0Ym9hNHZ0NGl0NTZvYnhpd3FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LXJkbWFAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:fwRCIibnSHkoSxONLc8akhdibpVrUJXwpJbobAQh5SS+wpUoxvYO
	Kn0zJpI4jn8Ilj4fYFvyydchPWL4uCe3aXQhHBieRKGfcdsL9+XcQ4cbC1VGfgWvZwcM0nz2
	ZwAVYEoH6Gu405I7r/kHynZCfq4t9u5Wb7nFYZ2Db9NcH/N4shD+4hHDfCKIX6ZhRDTKjefX
	GEVALcs/xhMIcRA2+OQzuHPlrD8/kqmXs6BWdWBssD9RZLM2ClrQHN6o1+4NTS7S8Ofk20Vx
	wwKreUCt9ojt1VCWx8NktXd6+wKD676jJJbwSpEtV/zzHNoSDBaE18rSnF3cgFcHNaUOO8Aa
	6g==;
Message-Instance: m=1; h=sha256:V8/+YoxJ524idNuf8ksl70ONFCox2a5y5xxJ7faJ
	hUc=:Dng3vBSHltiuCNAY3TJFTqlDxj8q3zABYZxVa1pa7yg=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796982271; x=1797587071; bh=
	oqFT0rAdMmJjW4shrwRXDxBHsW2TYfHS/D5ikCBvL4o=; b=S4nK3dw0ip+Oo9bfRmJW0yrUP6Z
	NoAphabQDjZdUOjtv5gTAHx57zt9YRu1VaizLbCev45LuMvCJHZHWyA8+MfKPn9I11//ogCHgZB
	iWvyAh19D3V4Kp4uVAJUlsvb4OT7l0jUpNPncxHA+Rk8aAL3BMJhZL1g8YkA2AN8ddf94ai3XtQ
	dTy84Wmu3JQRXYTaJkP4NXWhdiz2WLnutXJLzV2xBf+SOII/jCbWM1+8leM2Xmui+T1zmLeXl6S
	uZdvMJhH1L9VBesBCcBREeVz9W7gKfrnEcDIh7OXspv5eOHhn8S0PtZfHOxlA2I76EWQYn4Xzxa
	1hPIDc+O45vY0Yw==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796982271; x=1797587071; bh=
	oqFT0rAdMmJjW4shrwRXDxBHsW2TYfHS/D5ikCBvL4o=; b=C+GBcgaUed9uVGQL0GYUnul49/U
	xoaTk8YbLlgIs+4Lw1Q+jqOEHL6uggdMAXF3GjEcJLdLI1/0Vz+i8/B2LvR1BWt5v9UJHFRmkOE
	qM27XVn1B9QaStHTqGCKD7Z1Yrtsll2Pix+JD1HdV6P1OLO/knRT572at/01EuyNAU4aN1LxqoH
	if6ZHqOeDA2m4/XCMty5fR/piQG0422YJZQtqU4ER8tHV2nwen+HSP2oYXS59eGhXNbmBJtRrwv
	wS0DHjUDaedPxscBr95/ve6yktxexubgAgawJ3vwwK5tKjGdjQYK/4HYt2vyhQn7RmTNURV3/eE
	8MpV5N/DkYSm13A==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <AsDlfqoKXJ04NI07cQ1cBpkv1OwSVRh6FYkE@talkjune.com>
Date: Fri, 11 Dec 2026 09:44:28 +0000
Subject: [PATCH v3 5/5] RDMA/rtrs-srv: read the message type and usr_len of
 a request once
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

process_write() reads usr_len from the header of a WRITE in the chunk,
checks it against off, and then uses it again for data_len =3D off -
usr_len and for the pointer to the user data it passes to the user
module. process_io_req() reads the message type from the chunk and then
picks the handler, the length check for that handler, and the text of
the error message from it.

The chunk stays writable by the client while the request is processed
(every path of a session registers the same srv->chunks in an MR of its
own that allows remote writes, and with always_invalidate=3DN no MR is
invalidated), so these are not values the server can assume to stay the
same. As plain loads, the compiler may load them from the chunk again
instead of keeping them in a register, and a usr_len or type that has
changed since it was checked defeats the check: usr_len > off would then
make data_len wrap around and the user module would get a data pointer
and length outside the chunk.

Read both with READ_ONCE(), like process_read() reads the fields of a
READ header since the first patch of this series.

This is hardening: I have no test that fails without it. Built with W=3D1
and run with the KUnit tests of this series on x86_64, which do not
change the chunk between the two reads.

Found and written with an LLM coding assistant.

Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 drivers/infiniband/ulp/rtrs/rtrs-srv.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.c b/drivers/infiniband/ul=
p/rtrs/rtrs-srv.c
index 0980682cfa..b48bbd80e2 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -1141,7 +1141,7 @@ static void process_write(struct rtrs_srv_con *con,
 			     rtrs_srv_state_str(srv_path->state));
 		return;
 	}
-	usr_len =3D le16_to_cpu(req->usr_len);
+	usr_len =3D le16_to_cpu(READ_ONCE(req->usr_len));
 	if (usr_len > off) {
 		pr_debug("rtrs-srv: Invalid usr_len %zu > off %u\n", usr_len, off);
 		return;
@@ -1189,7 +1189,7 @@ static void process_io_req(struct rtrs_srv_con *con, =
void *msg,
 				   srv_path->dma_addr[id],
 				   max_chunk_size, DMA_BIDIRECTIONAL);
 	hdr =3D msg;
-	type =3D le16_to_cpu(hdr->type);
+	type =3D le16_to_cpu(READ_ONCE(hdr->type));
=20
 	switch (type) {
 	case RTRS_MSG_WRITE:
--=20
2.53.0


