Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798759687;
	b=mK3a3/dIA+RMQMXjCyfi1n+szMTpZIN4Lg93uA3QwaBnf3wlVeQJHeO3n5La3IDiZwtz
	 cgTZYR/fBeNflBSYRJlUGe2QfTcP72SDdNsStyNvukLddPZNS9hzabOeUrwBG5FVeW61j
	 ZIiLh+JKefLZvZT3m5ajBAZ3UHpFaC9wC7YEgUpFYCGW4Y/Xk+JSQInmCcNEJgmLeyGWS
	 040aI0zr5bYTQM8QS5U1CtubbL2+KkF3PO3ug2dIL41I8NzTEKE0197sKmtcXJRsskbju
	 zlRSuelHyXlnlBRi03emoR0S8xSAuDr4m37nAgbsGgBahhp3f7+Rg7m0fxRGwGKEXwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798759687;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mfpBQhhE7S38ZGp36b83m5YSYcyDkn+rkegU+jmBd+Q=;
	b=ys425dw+smBwIRabqyYIRxHSynGioZh6V5I26wRhDm3SdhYKP3iTrRg2ladcb6ffbcXM
	 FAlxIrxK+Slo+riIZ2bJncZX2D8QiWAyo5A+psiCNdiQMhQSWzeoPtO/+X/C7V6rAcBRP
	 8Vuv+JPv8DZ7moBCuvjlloNQV3zGaryGlq5aWmQM571CQiAhjV7ML2k/wH5qu8MRKVV+m
	 TFhyD7m9TpJL07iwsGJb0RaDmb87shTk327srcujr6esWY/XW8aVUT/pH0BxJ4b4DDVup
	 iCfBklbSkvuCkyj9qwNyY55sQ+Z14lXs6DcElBN3VEiuyv0JZiSvm1RPVg5CTAphdFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYKO9rIL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74EE1606A31F;
	Thu, 31 Dec 2026 23:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYKO9rIL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798759687;
	b=I+QG2p3lwgW5iaJ78yjhlKVgGrqjEM9hbuLKaNs9jwyM/nTUjYVnC656F+PAJKGBbYvy
	 Dwr58zd026zI2MDmpzLFYvDUado2QEmLGr2eVSkj6I8WacGsFIHoVqlRb2BC9ZzeSPvHN
	 OGFIzor5Gx76fotqfcv+2fIN+cH90M/DnCdi4mtxwTzEK1bC5ekW/IAilQudEDoAikcnP
	 uoRZN3/yP8BRsBUGAIGwRHnv6kDEdG/ArxL/n+XTzJXWsCA3e8q3f6bNkxvQcVVAQo2N8
	 Ny7DzJ9fAaFqyF4QWdOL7v2sesAq+fTiCl7NON2NY0r78B/yVgabuAOIt6DucqokEhQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798759687;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mfpBQhhE7S38ZGp36b83m5YSYcyDkn+rkegU+jmBd+Q=;
	b=WHi9FvqNYLi/+32ev6wd/3OuE579+IGbbCEMNVMWUOOdFDFB+adu343rzFA7rfP/9I98
	 5qzY3iEZfavdEFCdkA2d43WNPWOc7L6PV7wxbaZqLH02Hfw+hV+gg/V+vzFkAZ6ENXY4K
	 992FjBahDbNRX+h6BnMYjoDr3o7QoKU1P+G/mJkiYwBBmQjHB3PJOYDfDASdKbnH/a5eh
	 gw6Ltit/0ay89IkdF4GzRkervpDuR8yq81M04TnPYKsRTjNDgQDn+b6TegeOReII3jurn
	 0h5DhVXZunsUSaz9tVuB+ThDPCLCZMKnqLJbUJLWN9ExyXOIH80tTcd2mGTyrMsstxg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 843B11F000C4;
	Thu, 31 Dec 2026 23:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798759686;
	bh=mfpBQhhE7S38ZGp36b83m5YSYcyDkn+rkegU+jmBd+Q=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=PYKO9rILT/BT3fVn9RCJ/oQdwRmQLfL2iVJwgUqnWYUJUccM5Gc06p4q9H1ZpEAXZ
	 KmuCcmL6YElMkTgl6I82FHVcguXdpP1RwhCmclDuzwrPBm8YNTatm3t2IyBTbfOpTM
	 33buPplnTnDyFnbhnB/FxoRFJOmnA43pRnTGGGy0KJu9HJnat8YtNBaM10IqV5Aol8
	 VtIm/x/NDLTtnl3Q413CMXh+1NF0c4qEpSSbLRqa1PIAdkE/hfzwiowxagAxkGFTV8
	 /m8LiVX7J3X2GnG0Q20eLySA3b1ucGh9nnQT26EPwzehIPbLEtLlLkfh3YIUGesMFx
	 hKtnmJU3I34fQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D997B54F18;
	Thu, 31 Dec 2026 23:28:05 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Thu, 31 Dec 2026 23:28:01 +0000
Subject: [PATCH rdma-next] RDMA/siw: Don't report private data that was
 never received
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
Message-Id: <20261231-siw-mpa-reply-v1-1-cba8f4dc3941@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBAFf6W8swtJhAr+iniIzUZXbAy7VSul/
 27U4zDMLDBWYcO+W6D8FJN7aeA3HYZLLGcmSY0RXOh92HoyedFYIynX25tC77JLO+dTjmhNVc4
 y/34HaBojFZ4nHP/KHqcrD9P3h3X9AEHpvVd8AAAA
X-Change-ID: 20261231-siw-mpa-reply-260f0d701dfa
To: Bernard Metzler <bernard.metzler@linux.dev>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798759685; l=2563;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=MY2UknnWHmAyh7T5bETTYQOMo6FfuGkSAJkY8E5/jqw=;
 b=ic8zqFMRHznVPbmqju7FHLKy7xQJBFqHSigVycshoBA9xfPWTKiEjI+3yhp/Abw/IJY/UxRBq
 egG0HjipkYgC/itNVKWCg2iyuq1dJIkkTJTsJIVzgIY8UTGJfqEWGjS
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

siw_recv_mpa_rr() rejects an MPA reply with a private data length above
MPA_MAX_PRIVDATA before it allocates cep->mpa.pdata. siw_proc_mpareply()
then reports the failure with an IW_CM_EVENT_CONNECT_REPLY event, and
siw_cm_upcall() takes the length from the rejected header. The event has a
length but no data, and the IWCM copies from the NULL pointer:

  BUG: kernel NULL pointer dereference, address: 0000000000000004
  Workqueue: siw_cm_wq siw_cm_work_handler
  RIP: 0010:memcpy_orig+0x16/0x140
   kmemdup_noprof+0x36/0x50
   cm_event_handler+0x129/0x180
   siw_cm_upcall+0x104/0x160
   siw_cm_work_handler+0x578/0xb30

The server that a client connects to can trigger this with one 20 byte
reply. The worker dies with cm_id_priv->lock held and interrupts disabled.

Pass private data on only if there is a buffer for it.

The bug was found, and the fix and this text were written, with AI
assistance (Claude). The fix was tested in a VM.

Fixes: 6c52fdc244b5 ("rdma/siw: connection management")
Cc: stable@vger.kernel.org
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Tested in a VM on mainline f69035c81d74, with an NVMe/RDMA host connecting
over siw to a test server. siw_cm.c is the same there and in for-next. A
reply with a private data length of 513 oopses the unpatched kernel. With
the patch the connect fails with -ECONNRESET and the kernel keeps running.
A reply with a length of 4 does not crash either kernel. Not tested with
other consumers or with a real iWARP peer.

Commit d0249cf2185a ("RDMA/siw: Reject an MPA reply too short for the
IRD/ORD block") fixed the other end of the range, lengths 0 to 3. It does
not cover lengths above MPA_MAX_PRIVDATA.

I have a reproducer and can send it privately.
---
 drivers/infiniband/sw/siw/siw_cm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/infiniband/sw/siw/siw_cm.c b/drivers/infiniband/sw/siw/siw_cm.c
index 0fe1d16f291c..9fbf01d7b89b 100644
--- a/drivers/infiniband/sw/siw/siw_cm.c
+++ b/drivers/infiniband/sw/siw/siw_cm.c
@@ -391,7 +391,7 @@ static int siw_cm_upcall(struct siw_cep *cep, enum iw_cm_event_type reason,
 	    reason == IW_CM_EVENT_CONNECT_REPLY) {
 		u16 pd_len = be16_to_cpu(cep->mpa.hdr.params.pd_len);
 
-		if (pd_len) {
+		if (pd_len && cep->mpa.pdata) {
 			/*
 			 * hand over MPA private data
 			 */

---
base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
change-id: 20261231-siw-mpa-reply-260f0d701dfa

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


