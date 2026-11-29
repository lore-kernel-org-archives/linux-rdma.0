Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960384;
	b=NRIkZEXnKRHvV3K/tYOsARylg9jhbCFZzVH5VA/U7S1Cgnyi2SIIWCW0vNcQ3GCN2BWM
	 KRAbeJOe+tA4k6gUAqRSbLIHRkpSeNX4wgQFYWlvUmlsFD7lWDV6/R9tvVmwIkvCKjMdt
	 ExYg7MHKDwZ19vO/R+3T+P/xTtBxkOBjE4saD50FjzkPj9O0rJ3fP2QG1YNHjN61AlisS
	 IohglZsY98WNbvbity7P9x4/QHruEATTx74mBZw6TtVoVjHUUkiOGPsdYFMHhFn1GKGtf
	 UNt8nMaWRdNlXp2KXi6gK4gBHM5hrluwypCUpOFckkrBLyn4cs4VHCdskDNrfqpDpjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3CvyVVdbDdEsnPILUCl/hUEPkUhbilg0nsWMGfr4owU=;
	b=gekAqpXeq/EPGRpwvL0GtZKfVdFw4DuoIlfDDNMnVVoaCKULedTAu9UqysDwEfQilqmY
	 gxefpS9QYc0GcSrvRoZdv02b+SaKJkJ1TOLs/e6nGIycYR4pSu4Qe0TG6sDy1VoWtg9Si
	 46FSn3tzez0f6z3xCjcAmx55rbG3iXSQLFf8c9pUj1VcKOrbhpooC63BwSaoiORoKmesC
	 Npe+N+spWhJF1P4bDu0fV6afwDMyPkD27eKFnlRx3RofESoFZAUChbPsik6KSpdazj0HU
	 UuzQd7JavG6JmDmGvYUy2aZBl6ebIgtVGsm1Cu0hZ6A40PRnmftw3bzFppDIFHfkbUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HjxjYMHr;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A20F2606A32D
	for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 13:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A20F2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HjxjYMHr
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55ade1de0b4so110127171cf.3
        for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 05:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795960382; x=1796565182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3CvyVVdbDdEsnPILUCl/hUEPkUhbilg0nsWMGfr4owU=;
        b=HjxjYMHrGOOo1Xppyb1BsCgtPVm7ufBweMHo52gJ12ZN07EkqxwplGZ16Vd1IgrHTL
         XF3SiyvbEMjD8nIhsw/iepkg/BbLeH0u2g090hijIOsJNxokxiy/Vs76DvSaK5zCm28K
         CDePHYpRCJ72EUgyo/FZT5dXUscfcvMRESwPuMkjqZ7f97iMN0niTlG3yGQ0LgA89GKD
         h+mOR3DT8RA3SR8w4XkJa3GW9k61ApU5MbIvsLfPVUnF//m8ecmA3qn0XiQmk99YjYWW
         VEu76D6ObIfuDMxxx4dLmo6H0dgo2U1UZyV1QKtVaEN6JEuWDxD83642zyk9IPy5iUqR
         ZwSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960382; x=1796565182;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3CvyVVdbDdEsnPILUCl/hUEPkUhbilg0nsWMGfr4owU=;
        b=RZftdzrzwre0+A4os49jNFVSDkSGGhSpwbf62ZFUrxbEHaTLDkGIThUeqP1l/q6k9T
         Lz584sARNmqq6X7rhlPiBmssd540oJs/Zw0C/lJtJDkFxdNaOUP3PUQdIbnnyzWGLCWn
         hQ2L5x6Lkhx6559NlgzHWTP1d9PXwSMwXcUMdtvb2yw5Y6uj4jxN3DSo9g53hBNe+XXd
         yOyoTI+Dfqew5rXRF3SYdJqsfj2gyw3c22lMOMeGYnAfxgHLriMRhZ2ophFEFI4HWP0r
         9ZbO9i0qhmVNVbb5xjM2uRZXGEyX9QibWIdvyWyVuZonzldgtyvrrtqo9KvoiUXDrOfr
         NDxg==
X-Forwarded-Encrypted: i=1; AL+hErEtL1V/VkTlp+EI1BQegQEaweIoafK8M5UlqNwS64L2gGQ2KiX7PlzunY12xc9aiXTQohnVgvtmm0dX@vger.kernel.org
X-Gm-Message-State: APuU4Z/eodNuLknq3D2mcBlTBln3f1q1WsKlxZtGLUEUsZO4MX1pYO9f
	dKGJk0Fj6ESfLf0q7OMkJ33d2iOF2h7Yi5KkN2EKJkU02OgJ2KtDAtouVOjX7QTNJBk=
X-Gm-Gg: AZFdTZc2JUQfHCJlQme67J+IF/YyRw2C+kNrPTTS/TRXPuQR45oeVBAi7CFj472v+Pk
	wV/n1TLL/C/MtRRO6eKt9c4D3NGsMsMcM1vr5S0E+KKVgHDSqRYz3AlO0A6pUphvEhBN6k6QMSB
	d/SMn3wReVw8EvGRzp+Pl4pnZ3VBO1TuqDzs9z6S2OB3ekGIlj0zyBunZIVseynSzfPCiV+dfKv
	nWvakKXAQHsKhdkteInyTpqFGZPDhxE+o+rufBpbkgZhDbsJHG3fCN8l6YqACepvoiCOq+l+BZZ
	buUhtNsLqp62GuLQznfZMhdCAuC/vkbUTbeeEt4izSEL/JI9EpBcE++UHhDG3VWFTr46sQdhuEG
	EebR2zLeeBtDiDBs78+UoMYSHDvUdbKlUSNCTC3lYmRH3crmF3lQSvM4PlwQaRG9CZbPmY6MVqo
	ZZ5LpZdB//hZLSzHdQ4QDcyCyMgurvzE0u25YYtfmMaSELVk1RIBzN2T9RjdOueOE+GXNpY+R9p
	tBXfOGSStfCunauCdSApJBWZEbX/IsNAeTPZeIlFk9yl8ZbIxwYpJWlWXQGx37jeLvMiR7EBU/D
	CjZtMbxIGX+pRVxrb/S0czF2k5w5vUFirxMh69f4U7+rQCgyyhqKIR2tGZI1hOTtNngwFXn8C1r
	ozw==
X-Received: by 2002:a05:622a:2592:b0:536:3fa7:2c39 with SMTP id d75a77b69052e-55d76a6e9cdmr545963341cf.20.1795960382559;
        Sun, 29 Nov 2026 05:53:02 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3c29:a645:a023:b4a7])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217c38f19csm120833956d6.26.2026.11.29.05.53.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 05:53:02 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Bernard Metzler <bernard.metzler@linux.dev>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rdma-rc] RDMA/siw: Flush the ORQ when CLOSING or TERMINATE moves to ERROR
Date: Sun, 29 Nov 2026 08:53:01 -0500
Message-ID: <20261129135301.80788-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Andrew Stellman <astellman@stellman-greene.com>

A sent RDMA READ stays in the ORQ until its Read Response arrives,
while its TX WQE goes back to SIW_WR_IDLE. On the move to ERROR,
siw_qp_nextstate_from_close() and siw_qp_nextstate_from_term() call
siw_sq_flush() only if the TX WQE is not idle. That guard treats an
idle TX WQE as nothing to flush and ignores the ORQ, so the READ gets
no flush completion from that transition.

Call siw_sq_flush() unconditionally in both paths, as the RTS to ERROR
path already does. siw_sq_flush() flushes the ORQ first and skips an
idle TX WQE. From reading the source (not tested), it then also
flushes any SQ entries not yet sent and raises IB_EVENT_SQ_DRAINED if
there were any, which these two paths skipped when the TX WQE was
idle.

On v7.4-rc4 with KASAN in arm64 QEMU, with a test-only two-second
delay before the responder sends the Read Response, an unprivileged
client posted one READ and moved its QP to SQD or SQE (CLOSING or
TERMINATE in siw), then to ERR. Without this change, no CQE arrived
in a one-second poll after the move to ERR. With it, one WR_FLUSH_ERR
CQE arrived. A READ without a state change completed normally on both
kernels.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: f29dd55b0236 ("rdma/siw: queue pair methods")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
The test-only delay was an msleep(2000) in siw_qp_sq_proc_tx() before
a queued Read Response is sent. It is not part of this patch.

This applies with or without Cygnus Qiu's pending "RDMA/siw: don't
complete a fenced READ twice on flush" (v2), which changes the TX WQE
branch of siw_sq_flush(). From reading the source, that branch isn't
reached in these two paths when the TX WQE is idle.

A reproducer is available on request.

 drivers/infiniband/sw/siw/siw_qp.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/infiniband/sw/siw/siw_qp.c b/drivers/infiniband/sw/siw/siw_qp.c
index bb780e3904a21..9bf4e81d86636 100644
--- a/drivers/infiniband/sw/siw/siw_qp.c
+++ b/drivers/infiniband/sw/siw/siw_qp.c
@@ -740,8 +740,7 @@ static void siw_qp_nextstate_from_term(struct siw_qp *qp,
 		siw_rq_flush(qp);
 		qp->attrs.state = SIW_QP_STATE_ERROR;
 
-		if (tx_wqe(qp)->wr_status != SIW_WR_IDLE)
-			siw_sq_flush(qp);
+		siw_sq_flush(qp);
 		break;
 
 	default:
@@ -774,8 +773,7 @@ static int siw_qp_nextstate_from_close(struct siw_qp *qp,
 		 */
 		qp->attrs.state = SIW_QP_STATE_ERROR;
 
-		if (tx_wqe(qp)->wr_status != SIW_WR_IDLE)
-			siw_sq_flush(qp);
+		siw_sq_flush(qp);
 
 		siw_rq_flush(qp);
 		break;
-- 
2.53.0

