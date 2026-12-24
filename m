Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798116638;
	b=4BAKUZPHG5AnwM4BSj8DGFIZwRcev3IGzaqwnDP/+Bi1SpyF5bKQEO4VuPkiAnDXSVzJ
	 KzjB9Cduq3QVnsrElw9oFNUfmqxqiegEBac0ObhfQXZ41WrTQQqVKPL7wI67FSpozdwqH
	 llE3stPV4tjxCMbjtzUxhN3+GDSDYCjRefVmm+VgmxgZ3o6891BUPxXNcLTojPlqtcItv
	 8eQ7mZKhRjO6dUVUwU50U/7q0RDaPr+dHeUX9yNwcgHQYGIKdgYWk3/D9KuiIIBzARpKY
	 WvQ/H0BqSTWfLF+bBVGI7i0f63IQPxjt4qD3kw8nToILG3RIM4WjvKxE1wcjEK6dNDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116638;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j/NTNa/y6nKIFkAClDnK5D0DcLQ2c71nEnO/JdHpma8=;
	b=PJFASMTX/Nm3RsRfBPvapB/YsUfjnVkXYwDE+m2TtDsYZL53uIoVLFXVPdkR6yI+sow9
	 uneQsM97bYmVe8DIZSIi9djUorde+QRbS7UfhbkgfdUCiOqQoR7VMLKnqLE88O2Iapjc+
	 t3qVrdBQIWqsDmqi8IrDvMBcTsVXyQN98HsjY1w+J3zLznq8tut8n24qBvfd6qHfkQ7Kk
	 o3APMS18G6gjp1Q+c786yf1mI3HapOAsAzO1Z9cyzKg6aBsukEvfbamedRy2X8SY8fXEk
	 5bWP3lxgDRML4KTv0iktFe/rQ1r19QP2kg908A18/7CJ7QI52R+siNrdycnrqBDhCNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JmOrNHv0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E5E3606A324;
	Thu, 24 Dec 2026 12:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JmOrNHv0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798116637;
	b=YLrFoJTEqJCnL/0lroTeND3PRIefOEiDdGntR4lEDd/nF3w8UhjOHcbPpyDVauH5wo9+
	 bKBqDjtjO3i6r/QPE5z1dHEvMqiDuLravqIh8lc7HzN2JYMMW5vfZogPTCjyoFZ2RU7Q0
	 f97JL/nYqwIfAcSHfIVXGPrgStdcedHO7SOCWyiJkmEgGUCDjTHh1LItV+y0QZh4UojZM
	 ryk3VrMFjo4HC/jDFd9hyfwYhICBv83P1K9hiM7YcPTFnWS3b8DF0ir+fnk5ixRQcLEOm
	 099L3ciO4XI+9dBeNJixw0KD2aAn654vi6k6Phfu4cILpaoPsKbFuaLzW0ZMUGS3lzQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798116637;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j/NTNa/y6nKIFkAClDnK5D0DcLQ2c71nEnO/JdHpma8=;
	b=vYb3Ox3IZWiwdIkU3qhRACJdVx5PuNIkr9NFOa39ShgYb4gBjj6DSfpyFd7WVsJfEOtQ
	 9wllP+Nc1N7am4Xlog1ytOgi2Qr/ksG269hgsavsz+OeKE6KrPZT7ebXxD3zseZFGokKy
	 KC2E1ufrv3BMV8uZHynfLFdMTUyBKFouops7BJuCLnrwNQXbwXf0lq8xVt0Ti+4Nws/Lu
	 RgERuxm+nx2F4HfYMiRve09ZaujherwcUqka+g8OfUoegcEYP//UtwurUhkjcMtAapp2G
	 Mlxcrs2sPbhhI18tYzjDL83wVLvH0oznJYkwdDqSb9SmP28y4NA/0ENlwIU1B/l5lTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 63C181F000DD;
	Thu, 24 Dec 2026 12:50:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116637;
	bh=j/NTNa/y6nKIFkAClDnK5D0DcLQ2c71nEnO/JdHpma8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JmOrNHv0hJ9nT/ZgCBLo+dKCHjl/QbIDxwcTFJcoiUf89R/+drwLspmYKd1absTl8
	 eBjyqmcgsC0oD58P0fDGxiyMPkmq03HkrJnaspmnphLmN7UyDQQ/T/aFeDsafDydX5
	 S5iVPH+CqRRX8xE2njJIu8C7S7ofXW2xqHQML2d6ViglAzFlh9I7E+VnmEhOOQe1aG
	 Pe1349kDTn26H4h7f6hOJyGnCL5CMAh92qi2WGn/EcmjIuui6FpCdTswzaW1s4pA87
	 YAmARkcoRbk3kvGbfghVWxg9KJ4NyRoqQkiM8E3fft4Wor0IxC5acLsR5Ac0Ht8eLg
	 05QWDhIoQmQtA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E1A885753D;
	Thu, 24 Dec 2026 12:50:36 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Thu, 24 Dec 2026 12:50:32 +0000
Subject: [PATCH rdma-next 2/2] RDMA/siw: Check mpa_len before switching the
 receive context
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-siw-reject-hdr-v1-2-98df58bda6af@jamessawyer.co.uk>
References: <20261224-siw-reject-hdr-v1-0-98df58bda6af@jamessawyer.co.uk>
In-Reply-To: <20261224-siw-reject-hdr-v1-0-98df58bda6af@jamessawyer.co.uk>
To: Bernard Metzler <bernard.metzler@linux.dev>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Michael Bommarito <michael.bommarito@gmail.com>, 
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798116635; l=3089;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=KcyQoUADkHREuMxZHv6WskfmhxHPYFWIAVip8+rvS6U=;
 b=K847C3/wwjA+Gr6O9oZJwt7bbSvEM+BQzxU2LYdhJ22QrWAe1EzE+pPKo3+XSJ99wxAJkWRbE
 5Q3tk4ij96kC2B5013DXuJ4gu4QUb9K9QjcBoXSgNMcZLVLEqWRa2EQ
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

siw_get_hdr() rejects a too short mpa_len after set_rx_fpdu_context()
but before the check for intersecting messages. An unfinished message
of the same type is then completed with the opcode of the rejected
header.

A peer can complete one RDMA READ, send two WRITE segments without the
LAST flag to the sink of another READ, then a READ RESPONSE header with
a short mpa_len. siw_rdmap_complete() handles the WRITE as a READ and
completes the stale SQE of the first READ again. With nvmet-rdma this
is a use-after-free and a double free under KASAN, also with the
previous patch applied.

Do the check with the other header checks, before the receive context
changes. The opcode and mpa_len are already present at that point.

This issue was found and the fix written with AI assistance (Claude).

Fixes: 0ce1bc9e46ec ("RDMA/siw: Reject MPA FPDU length underflow before signed receive math")
Cc: stable@vger.kernel.org
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 drivers/infiniband/sw/siw/siw_qp_rx.c | 29 ++++++++++++++---------------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/drivers/infiniband/sw/siw/siw_qp_rx.c b/drivers/infiniband/sw/siw/siw_qp_rx.c
index d4a680322471..2aba075d70d1 100644
--- a/drivers/infiniband/sw/siw/siw_qp_rx.c
+++ b/drivers/infiniband/sw/siw/siw_qp_rx.c
@@ -1072,6 +1072,20 @@ static int siw_get_hdr(struct siw_rx_stream *srx)
 					   RDMAP_ECODE_OPCODE, 0);
 			return -EINVAL;
 		}
+		/*
+		 * Peer-controlled mpa_len must not underflow srx->fpdu_part_rem
+		 * in siw_tcp_rx_data(); a negative value flows as a signed copy
+		 * length into siw_check_mem() and skb_copy_bits().
+		 */
+		if (unlikely(be16_to_cpu(c_hdr->mpa_len) + MPA_HDR_SIZE <
+			     iwarp_pktinfo[opcode].hdr_len)) {
+			pr_warn_ratelimited("siw: short mpa_len %u for opcode %u (hdr_len %u)\n",
+					    be16_to_cpu(c_hdr->mpa_len), opcode,
+					    iwarp_pktinfo[opcode].hdr_len);
+			siw_init_terminate(rx_qp(srx), TERM_ERROR_LAYER_LLP,
+					   LLP_ETYPE_MPA, LLP_ECODE_FPDU_START, 0);
+			return -EINVAL;
+		}
 		siw_dbg_qp(rx_qp(srx), "new header, opcode %u\n", opcode);
 	} else {
 		opcode = __rdmap_get_opcode(c_hdr);
@@ -1099,21 +1113,6 @@ static int siw_get_hdr(struct siw_rx_stream *srx)
 			return -EAGAIN;
 	}
 
-	/*
-	 * Peer-controlled mpa_len must not underflow srx->fpdu_part_rem
-	 * in siw_tcp_rx_data(); a negative value flows as a signed copy
-	 * length into siw_check_mem() and skb_copy_bits().
-	 */
-	if (unlikely(be16_to_cpu(c_hdr->mpa_len) + MPA_HDR_SIZE <
-		     iwarp_pktinfo[opcode].hdr_len)) {
-		pr_warn_ratelimited("siw: short mpa_len %u for opcode %u (hdr_len %u)\n",
-				    be16_to_cpu(c_hdr->mpa_len), opcode,
-				    iwarp_pktinfo[opcode].hdr_len);
-		siw_init_terminate(rx_qp(srx), TERM_ERROR_LAYER_LLP,
-				   LLP_ETYPE_MPA, LLP_ECODE_FPDU_START, 0);
-		return -EINVAL;
-	}
-
 	/*
 	 * DDP/RDMAP header receive completed. Check if the current
 	 * DDP segment starts a new RDMAP message or continues a previously

-- 
2.98.0


