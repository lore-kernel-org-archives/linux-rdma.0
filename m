Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706870;
	b=w8AsMLaiSsJfK80HId0+c8sAfzEFpIEJz+vUYkCEr3CpfqGjAFKdLrBqcNapXXu6Shzi
	 rD0nFpC4Tbfsi3ieRmoW53VXbW0QKdcR51+/25uDZ0zmLbo4PcVhPxQzinEAZsR/q2zPR
	 7Pv4YisoFLYsgMEblteGXmYCRcwzvItpVMEps7QVuDWILFThV5JIpfTFPzujQnuluiCXx
	 NfQ27C+G8pESd7DRk2Km8UnKArGYeGqT9zYikRlYic+L9z3YwS8cRf70hYfrRFmVjvYPI
	 aK3DbkZhLpPifFpA9LkezGCmzDYQKd38X5nLoDeXY6x+z46DUf+F9YHhqCdOtCwhoVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0HVJM4I0SdMoudqRhVD5A5Szv2xRrXXNCYOihvc5ObQ=;
	b=A9JmqLkSQCiUuwbygN2V3TtSv1PbrWdEZ/MUsNC+H5HKXLBfSYk2+v4ATucv1PjDbhRb
	 m20PYVwdm8g31rQbSDdc34OY7Gp0yJvI9mJ5zgG69IhMEdlaeOktw4PuadpPc5dGdhdVi
	 mVyAKVAYvNgE5i5VdGYomqkFs6fcX9ArcpXahFpTyCqiSOhjUX2FXUXY543pKdOAQxG4I
	 mN8uM6XdAKrisUimptD5McmlTkuZDy7a582IYPh4yKvkqyXOWKcwIYsNWgk+RGGXQ4ae9
	 JYV5ip9f1s4vwZ9e0cOx+oZWboSGw+UamH8Ik5tpKSwVdAjNPQ+VyxihoRycOYDt7gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tasoulas.net;
	spf=none smtp.mailfrom=tasoulas.net;
	dkim=pass header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mwua5DE+;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429C4606A32F
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 19:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 429C4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mwua5DE+
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef558eee88so208956f8f.0
        for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 11:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tasoulas-net.20260707.gappssmtp.com; s=20260707; t=1797706869; x=1798311669; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0HVJM4I0SdMoudqRhVD5A5Szv2xRrXXNCYOihvc5ObQ=;
        b=mwua5DE+snTddrxFr09rSBuN8URWiTORNbkIDG/YpBh+5fM9oHe5qKH2iLVdqh5PoA
         zg/E9uf2A1EDFHA8zZSry6yG8uz5NPb7pne2M522RO1b88XOIgmjmSgmNdEJG/vMrK0G
         JWF16KkAtc2Zj7WQJtZ9KSxOfiBQTpm8GnjhcXzhCehFhPBbTQb17fKrnV+5InF2WV5M
         3D/Y7BTfVJ+9+nR7sw/3x54t7/nd4bkWo46u4ZZuCw/Ph4ZcCzir9ydAHkGY58GBDUHs
         yt4RfSFHg6YvIL6PSrBcw4sX0EYeJzk0BJHn96O0Sdhm4NJn8Z5FdTM1nh+htZZ8mugu
         v13Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706869; x=1798311669;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0HVJM4I0SdMoudqRhVD5A5Szv2xRrXXNCYOihvc5ObQ=;
        b=AlZWMOetMCLHLedDE0KWqv09RHUEwX7bEIvLh2SdqZjY92ahrI2NNyx/Jm7vqkDuk+
         6A20J17k5HsMj+Vnzt+6CCDkTsXCUmbxAan6OhNRlPjRHBxA/ofNmB/f1etKO5IOrtlS
         dm+VrZCz9NUBLYSYgRa6yRE+iWbZbQtyn3Osu4ZS5KMtUzAk/6aCfHhMwNNasqsknGzz
         DxvwJi1RKMd2Ane8kizO1yMAK6tTMx353/4lMTVao7Syh1EIGpAbqR1qFW1lHshHALVU
         NE62u0cMh8O2itKyQTN55nfDaKkI53reAeEHnS2kkvKlQmYCs6KbPRlRhsl2v6nNSvvI
         azEA==
X-Gm-Message-State: AB4q+uGXlCw8vUgbE/Sqzd0bxuApY9OhBsXKLf2fvWnwMRTklGNGVPIV
	9hLCuqFnNHquh0nNo0XntHs3fCQCmKU2EyOFHLf8+jQhT+3+i2DeCeeASUPZOaPouBzre6wIBL8
	Lelne/N2QUaKD
X-Gm-Gg: AZFdTZfs471y8UPsMQQOiqrfg6v3SjuzgsTjrlieTTFs/NoMMpZvj8DJw+6dtQZfZfH
	fjZFyxEjuYGAuGMI7NkjGsWnct2d+KZjqnieIw1gTPOuh5ijFYawetf2zBfXO93y1+hpZSeU2Rx
	WTsnvwmsZbuqNIBaqpq1r0BLNalDFYZpJsZxgXRdcVFaSjTTZRTjSfICHFvJ6tvap2tQJkykQfU
	16Cb6qFeprJ9FxObw0YGv/e590JVX3DkddAYZ8BkWmyf1X1QspNf7ow+ZeYddFkj8cPOBY4q5PI
	J+fQDr7ir8UxSkjLxYjBFUzCbolOtEgOtu8VWG0k5C7KLQIs9YOlKvC61Syt6q4YTiSUNxVpreJ
	hl1OqEusY4ETd26HYnI8g6ycQh1+Za/qllQFLKe4pv9NYiErPeyX3VB+ijNqXZlrdkg2S2+Quv4
	vglKEGgBHiHaXJE8h3QW4QFwPna2T63NzEbt7ca6NTfiKDv+/YmnTalfwMxJGed39achSXouNGL
	/XStmvOcH7qXNycAGoxIUcFX37NKRVs2nqR44rhaTn61G/CjStoUFyKPznepkixIpZnXvZiHvvU
	2PsSPr30X/UGhUvhE3AMa3vTWr/j58MCsJ8jw+Aq9e6OyTUV2VBcnXVfFb/MVQ==
X-Received: by 2002:a05:6000:2009:b0:4e3:4950:313 with SMTP id ffacd0b85a97d-4eef5e2db6fmr3860436f8f.31.1797706868819;
        Sat, 19 Dec 2026 11:01:08 -0800 (PST)
Received: from aurora.localdomain ([194.154.40.91])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4634bsm5881616f8f.19.2026.12.19.11.01.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:01:08 -0800 (PST)
From: Vangelis Tasoulas <vangelis@tasoulas.net>
To: linux-rdma@vger.kernel.org
Cc: zyjzyj2000@gmail.com,
	jgg@ziepe.ca,
	leon@kernel.org,
	vangelis@tasoulas.net,
	vangelis@meta.com,
	wguay@meta.com,
	dagmoxnes@meta.com
Subject: [PATCH 2/3] RDMA/rxe: Return -EFAULT for an invalid MR lookup in copy_data()
Date: Sat, 19 Dec 2026 21:00:32 +0200
Message-ID: <20261219190033.1659786-3-vangelis@tasoulas.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219190033.1659786-1-vangelis@tasoulas.net>
References: <20261219190033.1659786-1-vangelis@tasoulas.net>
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

An lkey that does not reference a memory region valid for the
operation is a Local Protection Error (IBTA spec 11.6.2), and
must be completed with IB_WC_LOC_PROT_ERR. rxe_requester()
already handles this by expecting finish_packet() to return
-EFAULT, but copy_data() returns -EINVAL for an invalid MR
lookup. This sets the WQE error status to IB_WC_LOC_QP_OP_ERR
instead of the expected IB_WC_LOC_PROT_ERR.

Signed-off-by: Vangelis Tasoulas <vangelis@tasoulas.net>
---
 drivers/infiniband/sw/rxe/rxe_mr.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_mr.c b/drivers/infiniband/sw/rxe/rxe_mr.c
index 4b111aad4f4d..f84a1a27a9eb 100644
--- a/drivers/infiniband/sw/rxe/rxe_mr.c
+++ b/drivers/infiniband/sw/rxe/rxe_mr.c
@@ -442,7 +442,12 @@ int copy_data(
 	if (sge->length && (offset < sge->length)) {
 		mr = lookup_mr(pd, access, sge->lkey, RXE_LOOKUP_LOCAL);
 		if (!mr) {
-			err = -EINVAL;
+			/* IBTA spec 11.6.2: an lkey that does not reference a
+			 * memory region valid for the operation is a local
+			 * protection error; rxe_requester() maps -EFAULT to
+			 * IB_WC_LOC_PROT_ERR.
+			 */
+			err = -EFAULT;
 			goto err1;
 		}
 	}
@@ -468,7 +473,7 @@ int copy_data(
 				mr = lookup_mr(pd, access, sge->lkey,
 					       RXE_LOOKUP_LOCAL);
 				if (!mr) {
-					err = -EINVAL;
+					err = -EFAULT;
 					goto err1;
 				}
 			} else {
-- 
2.43.0

