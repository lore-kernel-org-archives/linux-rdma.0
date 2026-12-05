Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796482353;
	b=tnOLF8xK88HcQR1UEaskv/Ea3usmUg9ropTidix1AAEz4GohOZ4H/V5EHjNOctJGcK13
	 a7gNUYzr1S4VkKdVHGyQ5fS+ygy3sblJ3Uez4Ujr/+K6CV9YdjrQO3FQ0mF35uMO00EC8
	 AuG2skoxOGSwPp+xakNWjpbYhH0iBhNr/QNjOWpxFbWLjBL/VGd8v8lJ8XLepatRbM0rx
	 Fy2uQUinGgQ0JxAEr3U/N7P5eQsmiuUviGPq1J08+iPf5lenT1DFrKh5YCqbOe28L2pRd
	 HzWKdshOUZ4GPgpJNwXedUP2pneJClkGQiMb4k/frYvQ3h9JP6jKmpPJ0WzGtmTm0mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796482353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TcH4JiGsolz2iaBgHHXip085RjEpNdSHulDXw6QCOZ4=;
	b=gyWqBsfUleHHgiQL3JqBUY9V/6Lj14GLIO2+OfWF7HCAwmdAO8qOSHEE1X57eI8E2owZ
	 uQ45ETzNO7InLptsyCZ22jz1pV2OZ5xgdVWmkzSsGrHV3iF83lY48nFceaVyC2Wob2mcL
	 /TjtCMI8XOZ4Aq3XSdvXrHFQ12mMUbVF868sxn5lPqA35/o3tAbI++29ekK72QZDK52Ot
	 gUwntzThLjpaBi8F+EG5hHYoIbcKA2o4aKjkTQsAZwjPdd7huuT8VvruIOYgZmHxaVte+
	 X369JcdGrT7Vtwk1WX5DGmRQrRAIw9JzNGzkuAW90j3qTKbh2zT1FnF4ehQggFy10Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zq5RLKtg;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC20606A330
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 14:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC20606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zq5RLKtg
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so948461a12.0
        for <linux-rdma@vger.kernel.org>; Sat, 05 Dec 2026 06:52:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796482352; x=1797087152; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TcH4JiGsolz2iaBgHHXip085RjEpNdSHulDXw6QCOZ4=;
        b=zq5RLKtgJg8frXSkndL9sMSrbF6F1m2QHrks+CQmsIlaTs8tyPkApjrTJOLA8Jp19X
         eoPpZsFcUHSswmgAmg7H60y+TCNxK2RT8scoT7Grn4ee+w+WEFJ1vBo+/nij/sTpahWN
         tzOkuemNi4q26LCwmBMaNS4rjgEh/NzokUEw1Z7GaOVRx+HrtWcQxfazNgtAjiB/mYRj
         NOY5KW7CtGVCQVYttLNqY8j4JZCxC3kPmvVy9ARdj0NpNLktL0xQ+DHMvRc8FLf9FaD5
         zm1TeFCh2R0OftWV39PY3IhGsDA8R+ZPpvT2ncQS8Thzg4zUt2mh4u9f7QQfHMEqCXiT
         9Psw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796482352; x=1797087152;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TcH4JiGsolz2iaBgHHXip085RjEpNdSHulDXw6QCOZ4=;
        b=y3oSH/26llk3Y4mQLxTLxj/ZzF5hmVOTVjMqL/1vGjZ5KCjaJRXInZvwhIvfiukLfD
         E8F1wDqDriECQaN3ZCfmKTUlaKU9LKgLLPd7TSdlZlG1izO5heBYlKGUybcaOEW+RBEs
         Xn2aZtRDx/pYv/Cd/PBnnScH9pGLuXob1IXzmsPUOd+Uracl3wmDPMwlUf87AfOosLna
         oryOO+zZBJiwWShHC4vHnnuwn6MSOrtb/Ea79Io0XGh+4fTqwJlhI7g1QFKnt4vy9uoU
         zc3RC1/GInF1Y16cyw6tN/GfOvWjlaPMbK9cB/TD9lpv5ZgdUFIEnLVKogKY5FTW8jN9
         gbBg==
X-Gm-Message-State: APuU4Z+HBqkckr3QdlbMnwQBb6+Sj+ZagDMOBECZ3sH1QzA4kb3wnROR
	+W841TzZ91GLnm/rax+ZfSnEmIsVrSW6fuEFzmEIvY0JO+fMiIIBDF3Q
X-Gm-Gg: AZFdTZd86zeWogJhpMCSI5MtAX0wiKf48wB/1vwB2JvTMNdzYSVBP8l9MpaSEL0xLpC
	yPESvCucENdBE4WzmK669PdxmmxPIrPnIhougVe1Q+bMSqIGSxe16N8Rg421oN4lYlLdLpvXtRm
	N364ltAouHR17E6MOb8eFTSfW27bqxaURTocDmasvj2xzrOD3D0B09SUHCUL9Tg0o5i2wtxPN3i
	LEjLtnr+3P8BKuub+AV6NFKDpcDPYsOTSUEB0kdCp6Pv2qbDP/Z7BOpGJ+VL7MyevlwPQszLNll
	v02zclidLhDiDPiVDx1YdPRvpdKL7vF5GpHIhPh8I0hHeX/a2oqMBX7X/Gj+gxuU2LF8Z6u62QT
	WoBhCBaCefjW34BunjBICvM8+9R/92/xEOTDSlh/ELWeknCUWekY3g3/lzzCN4jnTl6+mu8QuYH
	JfgU736nQ8UF+BNyD8p1OmlGLmeCFDpFo+6nEcSlQLCUcaE9o9+p6kux+lECXqvRRnRvZzLYFqh
	zNv1h8ODr/nZSaYAxF+GzUrueAvEBJuW490/J9VOSELKZdJ2pqCRCUEBlFBqXYMGsJGDRoEdsif
	9GXA+N87i3u0tMm2NKjKAIyPKFJUUjFFpUrsM6ktmZuWE63jLa/AbkMwN/3GZCKmfTatudWR7rg
	=
X-Received: by 2002:a05:6a21:8801:b0:3e2:47cf:17f1 with SMTP id adf61e73a8af0-4156241cc53mr4453595637.51.1796482352438;
        Sat, 05 Dec 2026 06:52:32 -0800 (PST)
Received: from dell (pdf8686c5.kngwnt01.ap.so-net.ne.jp. [223.134.134.197])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e1730sm3010036a12.23.2026.12.05.06.52.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:52:32 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Selvin Xavier <selvin.xavier@broadcom.com>,
	Kalesh AP <kalesh-anakkur.purayil@broadcom.com>
Cc: linux-rdma@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] RDMA/bnxt_re: clear sq->swq pointer on error in bnxt_re_setup_qp_swqs()
Date: Sat,  5 Dec 2026 22:52:20 +0800
Message-ID: <20261205145220.1712012-1-0xbeac@gmail.com>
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

In bnxt_re_setup_qp_swqs(), which only runs for kernel QPs
(!qplqp->is_user; user QPs return early at the top of the function), if
rq->swq allocation fails when !qplqp->srq after sq->swq has already been
allocated, the error path frees sq->swq via kfree(sq->swq) without
resetting sq->swq to NULL.

Both callers, bnxt_qplib_create_qp1() and bnxt_qplib_create_qp(), destroy
the firmware QP and propagate the error back to bnxt_re_create_qp(),
whose free_hwq unwind label calls bnxt_qplib_free_qp_res(). Because
qp->sq.swq is still non-NULL, bnxt_qplib_free_qp_res() calls
kfree(qp->sq.swq) a second time on the already-freed buffer:

  BUG: KASAN: double-free in bnxt_qplib_free_qp_res
  Call Trace:
   kfree
   bnxt_qplib_free_qp_res
   bnxt_re_create_qp

Clear sq->swq to NULL after freeing it in bnxt_re_setup_qp_swqs() so
subsequent cleanup via bnxt_qplib_free_qp_res() is safe.

Fixes: 13f9a813eee5 ("RDMA/bnxt_re: Refactor bnxt_qplib_create_qp() function")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compiled drivers/infiniband/hw/bnxt_re/qplib_fp.o with W=1 on x86_64
(0 warnings, 0 errors) and verified on v7.4-rc5 in an x86_64 KASAN QEMU
guest via bnxt_qplib_create_qp() failing on rq->swq allocation followed
by bnxt_qplib_free_qp_res(): before this fix, KASAN reports a
double-free in bnxt_qplib_free_qp_res(); after this fix, 10/10
iterations unwind cleanly with qp->sq.swq == NULL and 0 KASAN, BUG, or
WARNING diagnostics.

 drivers/infiniband/hw/bnxt_re/qplib_fp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/infiniband/hw/bnxt_re/qplib_fp.c b/drivers/infiniband/hw/bnxt_re/qplib_fp.c
index 5301e4f21..aee7407dc 100644
--- a/drivers/infiniband/hw/bnxt_re/qplib_fp.c
+++ b/drivers/infiniband/hw/bnxt_re/qplib_fp.c
@@ -832,6 +832,7 @@ static int bnxt_re_setup_qp_swqs(struct bnxt_qplib_qp *qplqp)
 	return 0;
 free_sq_swq:
 	kfree(sq->swq);
+	sq->swq = NULL;
 	return rc;
 }
 
-- 
2.53.0
