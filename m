Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911468;
	b=bEbci/fEXG3vblGoyKnLrSJj0nsjxRcFujivRrXkRS3OzMDvKAvZHAn75DF/MNohAwD/
	 9sbHXfGG1nVQMopizKNWloB80LfSexBO14WCfq+vAKNwodwhsyF0sPU8QtTVtY+aALSy/
	 VdwkO6HxkdR5cLX+p6pWgYwHf7rvec4U78TUikWBYJcWhD+zAOSuNG69RCtgOqPDQ4a20
	 px6c9AW5A3NfHJY7EP+yU22YnB9BimGIvZqt5YVcZKT2WEVjc7duxuQzddiQhqidRHzCv
	 6Oj2qoqLd3+XKNFbfPxv+KnblxR0j/3Owex9naJOgDOFleloj1G4rArhaUmdCfanc4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jcO7ilu2zmEnkU8TjUqV2QFg/KfTku4v5rRPTj3CyE0=;
	b=dQ1oHdShpzz46bBht7kI7fA343taj9xcGWh/1hRu7HzYoTmhPjsGStHDDEz7qhTRzD4E
	 yqb66JB24hJtuQMyP8Tv5SRW/H535tQP/B4YWGjX5763QLgbSRFK39u56lz43ISocyNZZ
	 ZbqOUiWha3G65lIoYbjqWcPgwihjYr0+mN/2WGyneF+8G8blzYXXXCHABstJJTenfs6Dl
	 V0wftJcPI/x2zkygofhUJPTiKeZTJs3FHWyfGVqVmfVhe/Jj7sXc4EXHZsci5Jv/cab06
	 pakjXC9lKatvGZYyanYDyaK1vmK6dZZIhUdyaXXLdIhb12vtPFKKMifZCO5PuFrK7/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="h5k/RXcN";
	arc=none smtp.remote-ip=74.125.230.197
Received: from mail-qk2-f5.google.com (mail-qk2-f5.google.com [74.125.230.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB3B606A325
	for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 00:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB3B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=h5k/RXcN
Received: by mail-qk2-f5.google.com with SMTP id af79cd13be357-94964904dafso419566385a.1
        for <linux-rdma@vger.kernel.org>; Sat, 28 Nov 2026 16:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795911467; x=1796516267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jcO7ilu2zmEnkU8TjUqV2QFg/KfTku4v5rRPTj3CyE0=;
        b=h5k/RXcNj5A4fF6BsPS+fpwrGZjIFw7J15dNw4gNDw2RmsmVu2BFxU19H1Gi5UuGZ+
         GQBMMgqTSTFnGaYI1zW2MKUtYJkpRIhbAiA7jwZTdxw653/6BZLcjs4s3FfLeTveI+In
         n7Ar/Jz06DqEelq4Iy/iy7XxCwBckYGvI5NwyBwLPy4eLUOjwd0+TSxQUMsq+YCxTeJi
         XGozMyMUoCaROOdo7bRJwUedPfGC1qBW9u51CGZr/KkC5/DDeJwDBsjHPC1vq3+MLUTF
         zHg1uvH5uMwy9Pyf53OQ+AkHiXLP5BOyyTOSk0/cZPXkJokfRMDtOmGvc0UWp/oFn3TN
         Qoyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911467; x=1796516267;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jcO7ilu2zmEnkU8TjUqV2QFg/KfTku4v5rRPTj3CyE0=;
        b=NKwfHep35Q+8l6IvRHQKWY5J7UOKcgKExA20VlioS7MNxYH44gXEDS6J7HvaQWDFHC
         LijgcRA0P5NGU8CisFhQ49fRdUJZWhQVDcVupsO9loE+LgtQPfnHq2M56oqndMa4aghN
         wXXdanzOw/BFxjQO/WPoMfiiGK9ZEbrnILIhvBHGIyDsc93kQmClOTmCnVGeliZANeqa
         IY6Tvu+ayYUMnfWaP/iFDl1ML3McPIaYW/6pnJ76M6LnsRaBI2C7xy8N/4Hm771t1WpG
         YplKmjA2TBwhoPH+lLV5qzzpTBZfVgiyXMZPpSvbTgT6aPyRCsJk+e0gxa8upLyqTIaW
         M/3Q==
X-Forwarded-Encrypted: i=1; AL+hErE6RM7qgfxiat7tVoTIj7R9/CoYyW29syw8XtBqYC+9rmHbwtmRbqr4pkRcmIi821RTCY5cxnZGuvnY@vger.kernel.org
X-Gm-Message-State: APuU4Z/vHwoFXNcpM27W+0gWo7PaTd4CXR3txa8JKf76uX5RP96ICyV/
	MQjxWyDudIIz0AFE9a/iWkDxKNEKNGyS2DiQt3OJMONTKAxBuS19+yCfKCj6dyS/Cpc=
X-Gm-Gg: AZFdTZdSl0m6nYGQVq+4tvuItMIWBHyWD2jY4iKiDpe0zgo2RQmS7MdJLBs1N3oTgaJ
	GMivfFn9iJj6J7S5OILGhr7grubcnFS8eMwiCGC2ZJYfmfEnOA+u4KqH6vUpfHZadLZ7zinKgrV
	chmMgRxQaVPCDh8hZs2ikSmSVlL6sOqVTp1w3WNoqQ7BZE7pQbjazx+pOe5q3xriadJC0eD8kA1
	Ic/uwA7LxMllXBkD2GRMondNFsbM5vfGFHqrNX4Y9BYkz13TsSxmwPF7TrSFib2SzJ8Hv8UF0CD
	/6K5480P3saF7gx3T+npxxW3wKe/YXVQwd8qOrVKJ+cLME9AmL+fyD6ILnwxdvqbGqawdqaeiRJ
	lPqsHmBCIy29ga+4N5zAEeC2E1m05+ms///hmovOlOykfY6L85LtctO1qzweCGDFG9RytxfWesW
	JU7VJHgNH05FK2shq+BSJXFAaRd44iPFYj3JiS9jfdnysVX2S6hp+ZJg/TW3MLgAil2GxmyINdz
	rVeuCF744ZVlxetGl9p4KVlZ6A/a/hotROl6kiXsxDqcixo0eMr4VcCOgcX6E0KNgtriwfG+uol
	EkR8eMuqblDSO2vHeVVdEuC+nM3SyKBRrOgKVbgDgwmMP84tImYFsJzcbkCE8VtBoesuKFnOOBb
	OLw==
X-Received: by 2002:a05:620a:700e:b0:949:735c:90c4 with SMTP id af79cd13be357-949bab1df97mr5066552385a.70.1795911466698;
        Sat, 28 Nov 2026 16:17:46 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3c29:a645:a023:b4a7])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3ba04bsm2206516185a.24.2026.11.28.16.17.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 16:17:46 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Bernard Metzler <bernard.metzler@linux.dev>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rdma-rc] RDMA/iwcm: Handle CLOSE before passive establishment
Date: Sat, 28 Nov 2026 19:17:45 -0500
Message-ID: <20261129001745.78689-1-bugs@stellman-greene.com>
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

An accepted siw MPA v2 connection enters RDMA mode before receiving the
peer's RTR frame. If the peer resets TCP or sends a malformed RTR frame,
siw reports CLOSE while the passive IWCM ID is still in CONN_RECV.
cm_close_handler() treats that state as impossible and hits BUG():

  kernel BUG at drivers/infiniband/core/iwcm.c:966!
  Internal error: Oops - BUG: 00000000f2000800 [#1]  SMP
  Workqueue: iw_cm_wq cm_work_handler
  pc : cm_work_handler+0xf40/0x1098
  Call trace:
   cm_work_handler+0xf40/0x1098 (P)
   process_one_work+0x5f0/0xcb8
   worker_thread+0x3ac/0xaa0
   kthread+0x36c/0x420
   ret_from_fork+0x10/0x20

The fix belongs in the IWCM core rather than siw, because siw can't
report this as ESTABLISHED with an error status: cm_conn_est_handler()
moves CONN_RECV to ESTABLISHED regardless of status, and the CMA turns
it into RDMA_CM_EVENT_ESTABLISHED.

Handle CLOSE in CONN_RECV as a failed passive connection. Move the ID to
IDLE, clear the connect wait flag, notify the consumer with
-ECONNRESET if the provider gave status zero, and wake waiters. The
existing exit path drops the QP reference. The consumer now gets a
disconnect event for this case instead of the BUG().

Tested in QEMU (arm64) on mainline as of 2026-11-28 with KASAN. A peer
running as uid 1000 with no capabilities that sent a malformed RTR
frame, or reset TCP after the MPA reply, hit the BUG() without the
patch. With the patch, the server got RDMA_CM_EVENT_DISCONNECTED with
status -104 and no BUG(). rping and a valid RTR connection behaved the
same with and without the patch.

The issue was found by OpenAI GPT-6 (Codex) while reproducing another
siw bug. The fix was drafted with OpenAI GPT-6 (Codex) and this
changelog with Claude Opus 5.5, and both were reviewed by me.

Fixes: 6c52fdc244b5 ("rdma/siw: connection management")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
A reproducer is available on request.

 drivers/infiniband/core/iwcm.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/infiniband/core/iwcm.c b/drivers/infiniband/core/iwcm.c
index 4b05867dad895a..60579e2a0999a3 100644
--- a/drivers/infiniband/core/iwcm.c
+++ b/drivers/infiniband/core/iwcm.c
@@ -843,9 +843,10 @@ static void cm_conn_req_handler(struct iwcm_id_private *listen_id_priv,
  * FPDU mode.
  *
  * This event can only be received in the CONN_RECV state. If the
- * remote peer closed, the ESTABLISHED event would be received followed
- * by the CLOSE event. If the app closes, it will block until we wake
- * it up after processing this event.
+ * remote peer closes after establishment, ESTABLISHED is followed by
+ * CLOSE. If it closes before establishment, CLOSE can arrive first.
+ * If the app closes, it will block until we wake it up after processing
+ * this event.
  */
 static int cm_conn_est_handler(struct iwcm_id_private *cm_id_priv,
 			       struct iw_cm_event *iw_event)
@@ -950,6 +951,8 @@ static int cm_close_handler(struct iwcm_id_private *cm_id_priv,
 	struct ib_qp *qp;
 	unsigned long flags;
 	int ret = 0, notify_event = 0;
+	bool wake_connect = false;
+
 	spin_lock_irqsave(&cm_id_priv->lock, flags);
 	qp = cm_id_priv->qp;
 	cm_id_priv->qp = NULL;
@@ -960,6 +963,15 @@ static int cm_close_handler(struct iwcm_id_private *cm_id_priv,
 		cm_id_priv->state = IW_CM_STATE_IDLE;
 		notify_event = 1;
 		break;
+	case IW_CM_STATE_CONN_RECV:
+		/* The accepted connection closed before establishment. */
+		cm_id_priv->state = IW_CM_STATE_IDLE;
+		clear_bit(IWCM_F_CONNECT_WAIT, &cm_id_priv->flags);
+		if (!iw_event->status)
+			iw_event->status = -ECONNRESET;
+		notify_event = 1;
+		wake_connect = true;
+		break;
 	case IW_CM_STATE_DESTROYING:
 		break;
 	default:
@@ -971,6 +983,8 @@ static int cm_close_handler(struct iwcm_id_private *cm_id_priv,
 		cm_id_priv->id.device->ops.iw_rem_ref(qp);
 	if (notify_event)
 		ret = cm_id_priv->id.cm_handler(&cm_id_priv->id, iw_event);
+	if (wake_connect)
+		wake_up_all(&cm_id_priv->connect_wait);
 	return ret;
 }
 
-- 
2.53.0

