Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798220101;
	b=Pa7PsezhfIcxHRjzn3FXhXL0gnO1G8ISal29bWqC0YWgrSpzEYFgqgMXPVo8RAAiTgHD
	 lY1oZNYomxZq69HRqbLAAED1cg9DOuk1lQ2jjywKb7RyTiniDAb5p2ATIvL72GiFL+QaH
	 5/4P97310B15H7JUMNknGErR4r80Aw/9zR9Y1xq4n/wuZBvC2f1xbMtR09LsnFR6H7ANp
	 nWfxlKg8uyuIKh+MnbBZ6m8iAcMp6h6uzEJJCU7EpSnZg93Wnuns3cow4QqpQ8R3aV5VO
	 irLkPtJOWIOs/mv/hecCPXKPO1JMXEb/R0y8/zH4KEdMY0M42f+3fi/oHNbGBL1F09A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220101;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j/NTNa/y6nKIFkAClDnK5D0DcLQ2c71nEnO/JdHpma8=;
	b=StOHg0HDqleKwvjsH1YaJU6VyT7MoyBb63VXZvQr9pXrOuWnLvHPHTbf8eRiUghz75pS
	 t+wpSWWBUHowYkCthfo5rG9D/+Hol1YNVErJoIqrbWRMXxyVzFXmqBYi/ddU7U1rWXqzo
	 1zY00I/dhW13bqS34r6FqG93HVdMzZOaEGit2Z4etezQ1DzuSZSEG+F0XD0kYl1DRx/RU
	 zsjb5hg2oXK9vR21qiQ3eDILsxNHk8IE4Yb3PuP0ZSGaOUnZYIje68Oj2WdnR4stHcaws
	 5CFFjh7RLoJw1zN/C3chdoGbRyjChw22e3gYbIi3EwOo1jjc75dtUaZ8YB1erJbczNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0o3ugFn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3BE606A333;
	Fri, 25 Dec 2026 17:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0o3ugFn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798220101;
	b=N9JcIN5/HPGEXrroAv3mLPEEukjF45MvugRkO3rbYXj+grqP4YQbHYl0rcg1evWDD5jP
	 90QT9QaFUbV89NqeoZhDSuOsycEbsl5l1Di0+/ScOZlkmAh2dW9QcohawYtzIVmvakKk4
	 JJcK9oEWwli4ibm8OwwhPJ486h2u5S4pauUfUOWygKXlvcfnA5rbcoJESu9PhTmEYVyuP
	 jM6dkx9MkB8TdpGkR5QDx3wOnpRRXP7y8ONwleYeVocRP34byKi2jWepbRNJP5GGOMBzr
	 FAmDFQh8ETluKMZv6jLcK5A15xfgnD7/F6UbO1Fo0/8j8njejBSzh6OaM9blOi1XVZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220101;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j/NTNa/y6nKIFkAClDnK5D0DcLQ2c71nEnO/JdHpma8=;
	b=UqeFH0LjpQw88JAzuiuwPbrPaoujkmPv9ifgODTnZQxgiPsqKSw9DfjssGFyFozkNOmr
	 lBa9PgjqmWE4do1yR1t1Er2q0XMrv0AUAAsK2rhQZ6Vjm6TStK7Mtsf4jT63iYpxwlKQy
	 bm7QIKYf6HGSmNoXcuW9sAUtBcBX50Z3HK6H4TnWC/F4G+6YxsPFUAzxSk9RTq6fCGmiP
	 fHTSdjG5KTzKhdpUSBHmcph3p6RKYZJilhGTOVBM4He/HOc/UZR36jANFmBpUcmbPDA0f
	 +xFjUNMIgkqC150Ceda9GtGhpvAgJEkOWZMsO9TwVky3YzBIRYEzsfKVvSBypcpalsg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 314321F000D9;
	Fri, 25 Dec 2026 17:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798220101;
	bh=j/NTNa/y6nKIFkAClDnK5D0DcLQ2c71nEnO/JdHpma8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=o0o3ugFnqYfxSM200nRJAaZg24EYRu1KJzpWOIopOc9VKF8RaoWM5JqnFK+AUeNSE
	 U9GsBZj7Tk3z2yje/aEwnJRpOotu4U/zwduo+b6XuGnDE8BC19NDPZVpn5r/BdKD9C
	 /kPGp9TIrifWyiNZJwyT4ZWKEAX0MryKq/TRY9BbB6tTO6/DUI8qXKQDB667zAGmVB
	 sBmVuzDh/WEum61sl2VbbbWOjggSHlOsdIvD8BteU6hciyHcLQYo8OIQ6a/VvWlutq
	 sRDPlKrq1DjJVI1FCcas0NbydWaGHx1GlB/hu6i3vKLn6x76yXhvRo1Qc1mIc1SDCC
	 vliDShtF9KGbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B178F57A07;
	Fri, 25 Dec 2026 17:34:59 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Fri, 25 Dec 2026 17:34:57 +0000
Subject: [PATCH rdma-next v2 2/4] RDMA/siw: Check mpa_len before switching
 the receive context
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
Message-Id: <20261225-siw-reject-hdr-v2-2-f1aee2357498@jamessawyer.co.uk>
References: <20261225-siw-reject-hdr-v2-0-f1aee2357498@jamessawyer.co.uk>
In-Reply-To: <20261225-siw-reject-hdr-v2-0-f1aee2357498@jamessawyer.co.uk>
To: Bernard Metzler <bernard.metzler@linux.dev>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Michael Bommarito <michael.bommarito@gmail.com>, 
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798220098; l=3089;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=KcyQoUADkHREuMxZHv6WskfmhxHPYFWIAVip8+rvS6U=;
 b=epDLeip8AfFG1kBb3/prmP79ghv+r5b86ZIKaBQA586U4u+SZwOOLCXo0Ig3sBIqobVHhv38r
 UG7DAZ2cGOaCkHAWJLGf9cnaSbmNhWwOWU1j/6xkMUGXJwuRBGBUox5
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


