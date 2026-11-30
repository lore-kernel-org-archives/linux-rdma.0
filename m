Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057252;
	b=ZjINefw52DzPcQarFlbNPZdtdrZpzryfMv2q6Wz1pxbzGzR9UhYD7M5Md8XapGvzvggU
	 Nv3hkGPH4OJDvooeiuZ4pjXIlIHyFxyFWbmtjwl3CkBBb+BuQS+bYmAVxlzCHkYTqSYFg
	 WKTvchbyYulZB2kz3ONu3j/pfKSG1VJeFR/+tULrD4lUkJgysckXvcNqk/zbvUtY6sxCH
	 vbRfBJkvXwTG70gE/xsSebWDMnc0L8MiEBoNM2USZ1jqGsFOeIIYwXuUwa6pSEAhg1syB
	 WjRU3d/Rvquqjv6vii42Sf9erRCGuu8ZHqkU1EYEi5I3wvh8SCDPQGNxkwOmV+UlJSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=vfOghSkVN9GzLmPzqqC0UiLuuLXiDN4hhFJDkHLuXvY=;
	b=xYAC3WAd1cMlFZJD54DwGgqaQgO6f+ckpVQV+Gl54yYi2iK/t0EHguhIQ34Usza1SK71
	 o/2RvGBFYeqsMPB+gjwbUPUVzVc6PXRsHsKHYfeMBp7nIFK84tNG/b8Y6PY00VW9sK/HU
	 lrDYlc8sKpCVjbM8ZJ3VYtPnz99WrUkIvsJEZUQwlOhkR1sGFyvX8gLiSsJ0UKcaENzLe
	 EMzFdH0tVtfpiE5o12J/TguyEE4C+l+jW7mqYBLFQcN+vyQBSU+igb3WiDaZ2NT0D8Poi
	 mR6PhzEher/ao5h4flBvKN5sDzz8BHF8qabGff9/aPGO941axMmDuubPKxp/WbINjnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sh7x0J3Z;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE73606A682
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 16:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE73606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sh7x0J3Z
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2ee2d612733so80608545ad.0
        for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 08:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796057251; x=1796662051; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vfOghSkVN9GzLmPzqqC0UiLuuLXiDN4hhFJDkHLuXvY=;
        b=Sh7x0J3Zabd6/kIIJJP5/ts2u5aJPl+2/HmCu6FhciJIApq2y8X77jhebkLLIZnHxc
         FrzNdmC7Xz5ZhP8U6Aws6dL+fuqJRj4emWH44wJSUB+3EYySpj2NpdFX/P5+TiPtDwgY
         M6QcZQxrcShPWylp0PQ85KYJxCCPl2aYT0c0NRQN0Z48AdUjbHWP8BLTQUiJfp4Ylgoj
         whTgi3HGnjdELknUqnz983wTpL550dywTNsGggrIuLHXAZvVcyarBPB4WmhZCiMvsJFJ
         Xt15rbuMq6hOHWnFgiE0eCXiNCFsuwswUBm8RBCjAUWkz2XU5OqDs2gSd9YX6fogA8WO
         gnxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057251; x=1796662051;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vfOghSkVN9GzLmPzqqC0UiLuuLXiDN4hhFJDkHLuXvY=;
        b=veRZ1TjOiENDW97d7uwReBNZFnuMdHinVjCpHFASWFqDsF1PCBleJ0HqLYO0t9izJp
         25oD/EdNRldpg/3GVDMtz2lZtO8UadRZXbmT1f4UOdp5572puJrQLUhGaYkrFWE//1In
         p90EMKSYlTr6IEvTnDlHNUxEaWkb4ufkLd2yAiqx3iZZqkhNgjli1nejFb86YPMP6hJx
         f63fxJHkiiwH1Ydx9aKwiMnWEjKVvtFOHwnje9yPJMDi85ATTZDagFN3QL4l5zTtXqmh
         GymJPoZcfeFEOi3vF4kkA+Scf9LrJloq0nuJ0HF8eMoomVnLkBxJPq8g7PFybEC/qPu5
         ERwQ==
X-Forwarded-Encrypted: i=1; AL+hErHnI+60LNf2BtK4l2NxP3cbDPchKRjQGpDhAAYbFiBjdFzb0+68oU3Q2PfO7w4YsnG41EnY5LPYMteG@vger.kernel.org
X-Gm-Message-State: APuU4Z80ZJhiwAGoG3KgjvSKpBLl4tcnuOTYGgNhZfFvtmu8MtopD/03
	UoSdyWGeup5QKYC1pipWZqMob7hpswux0F5wmPvgrab70pPWWH1DzRWWUrqgg3fLtKi1KdHbng6
	1ZKoC0acNuT8hzqqQB9/K81jJ1e5Rhg==
X-Received: from plbks11.prod.google.com ([2002:a17:903:84b:b0:2eb:162b:6e4])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:c40e:b0:2ef:f6dd:8807 with SMTP id d9443c01a7336-2f03f246ddbmr305469445ad.40.1796057250815;
 Mon, 30 Nov 2026 08:47:30 -0800 (PST)
Date: Mon, 30 Nov 2026 16:47:29 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130164729.981519-1-zhenwenliang@google.com>
Subject: [PATCH net] net/rds: use wq_has_sleeper() in rds_transition_frwr_state()
From: Zhenwen Liang <zhenwenliang@google.com>
To: Allison Henderson <achender@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com
Content-Type: text/plain; charset="UTF-8"

rds_transition_frwr_state() decrements i_fastreg_inuse_count with
atomic_dec() and then checks waitqueue_active(). Nothing orders the
decrement before the wait queue load, so on arm64 or powerpc
rds_ib_conn_path_shutdown() can miss the wakeup and sleep until its
1 s timeout. Use wq_has_sleeper(), which adds the missing full barrier.

Allison Henderson pointed out that the sashiko review of a similar fix
flagged this site. The analysis was checked, and this patch prepared,
with the help of a formal analysis tool we are developing that uses AI
assistance; I have reviewed the analysis and the patch.

Fixes: 3a2886cca703 ("net/rds: Keep track of and wait for FRWR segments in use upon shutdown")
Suggested-by: Allison Henderson <achender@kernel.org>
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
Compile-tested only (arm64).
Allison's comment: https://lore.kernel.org/r/604973ba164734511b6d50e61451032d5a27489a.camel@kernel.org/

 net/rds/ib_frmr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
index 8397aa4a17ac..9a9424a499a3 100644
--- a/net/rds/ib_frmr.c
+++ b/net/rds/ib_frmr.c
@@ -45,7 +45,7 @@ rds_transition_frwr_state(struct rds_ib_mr *ibmr,
 		 */
 		smp_mb__before_atomic();
 		atomic_dec(&ibmr->ic->i_fastreg_inuse_count);
-		if (waitqueue_active(&rds_ib_ring_empty_wait))
+		if (wq_has_sleeper(&rds_ib_ring_empty_wait))
 			wake_up(&rds_ib_ring_empty_wait);
 	}
 }
-- 
2.56.1.839.g22a8290db9-goog

