Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796478445;
	b=gAmem8F23VwVh+WcRl5CCCxVEoBCnEd1ofFIoEdAsG9VgIHZUCStyUp8jyzKWixz+5GI
	 59cmMpxxdBGA0tq/Wd/chVJ+/w8+ADwzy3RyX5J+j7u5SpYrrVrYB8y4Pb5QWindwbrfR
	 og1ckQ+uAGrPrWcnfbI/Qmr0/mmcECik1wbJAnfDUJQbyUIEUagkSKlPgyIXZNONDsZ1Y
	 5jBfj1uUN9C916mvZ1sXE0Zt15TrpnjSu7tHVn3krhF0uxMQW265UA/UtYUv72CyKVOBd
	 GRmYEkJWHwvcXcKAh+ttc/ZtKz0bbAWVsMFWBfqW4zMwa2aIJa015Plp8L5tNRyzSUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796478445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AEggRkQFlB6onXuU+VhV7HkxfOGRhhkWpW6rKcUzaqc=;
	b=LEstmQZgpp9oZPNAgFwQ7eO0DwV9l8eqPynvJy30eT7THAIGI+Bulxz+w4uLrqSWEzmO
	 oeUrgcUED+OPRMdfUdZo6RlWbxk4xZnQWYbUq1rQ5ixc7KLmFse04cCWpVcWwIW7QNTOe
	 WLhxyxeuSrPSqCxXfXjsm22CRrX+M4buSD3IgjMm0kv1kAJMt12h02KPBimLkLMurvYxZ
	 +jEEKkXXe88i0iUPifszlIoinwSv9LMN24+LmEkH1PeKlLLf+/FOvxw6TqRLOUwxfmn8s
	 irKBYAazh5Aqhc+zmTSx3wKtc2BNgTmN5c/ZnSF+/S6XSxv3BrFCsRNeqwLl9vJ9Pqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b+rO7i7A;
	arc=none smtp.remote-ip=74.125.225.72
Received: from mail-wr2-f8.google.com (mail-wr2-f8.google.com [74.125.225.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12E1606A322
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 13:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A12E1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b+rO7i7A
Received: by mail-wr2-f8.google.com with SMTP id ffacd0b85a97d-48df4afd489so494905f8f.0
        for <linux-rdma@vger.kernel.org>; Sat, 05 Dec 2026 05:47:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796478443; x=1797083243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AEggRkQFlB6onXuU+VhV7HkxfOGRhhkWpW6rKcUzaqc=;
        b=b+rO7i7Am/hyRyhdE5biQrfigG5Em4ajA/G7lpnO6USVuifVnPRX8v0Y/60EycHm0B
         5wBP/oO/bFQgGa27ntCh9pC/l/joG6hBlSnbEMH3+08Rx4/es6rnA120sxZ2Qlfo7nHo
         KDnUWbidDvqkm++DVBKiGfJ7YCtAn4ndliwsta8d0VMLNoPFFhoxV6v8kWVN/5QyUVoQ
         ZuuvfGdN2jK79PBX2W2W/OzBnnEMSs+hoWYSB/pn9e7wjUsbYTXZFWGfpYfWyMA27eaF
         D6wQ0LMJCNbXB4X8rA8LO6npamlpn947hsMCL/Q8RysB9pfpRJaJpjrZMdmkNK39+A10
         7cBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796478443; x=1797083243;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AEggRkQFlB6onXuU+VhV7HkxfOGRhhkWpW6rKcUzaqc=;
        b=H1yowy3N5q7K+zYvRlM2k/4I03U5To0/vBgLKAjns8dUI/cqwOQ/2AkDxC23/2ni8z
         vSW90PZjkkSPQ+huFrk56zRf7foH9kyMoGvaXJ5RnST4T0NW1+Ud4M1gx/cYA9B6mDQR
         5MWdZeO8qBVfksu7PoqU2eJHsHWgsc7BFlKPh42DGx/w74sDVP6iuwWZG/12oNHIRfBU
         cvLfEOMOINsuwoYmTsxa23TFrs2Hfl/4rvizOVnNNzUkuydwowxOgUBTKIYEhjoiHKIs
         M1t2BKxTdmUw+SfEOZFIllK7vnVzXghn8jMm0KtEW9rgVoH5lSK6gFX6ro/pPF3aMj6F
         Y7oQ==
X-Forwarded-Encrypted: i=1; AL+hErGf3F2rXuf5ueCxtE7xbWNfHpAsMapJo53znOLYagOLgtOdLtaJ+8LbaGLEQ5MtxBld4OSDgzMcbfbY@vger.kernel.org
X-Gm-Message-State: APuU4Z8kmgBHu5Tv0VND2ZpTv7qLX8qSlRDa2C4OgqWUuL5nphox7F+F
	SWks1z0gcixoxbCbsggL8xRp3jtvALtkBMgmswqX7C9N9bea80R2Z1Lz
X-Gm-Gg: AZFdTZcTLk1PCS3EkWfQvAPmNaiom00AgI3Z9gjMF0Ak3JG+ulVU2KWlZlhy1kGTGgp
	wwjuaX9eIPOtXiIpODhFp17kWSdApQpUVQCdFhyIyWLn/2mvNgkaOKeNDtOs5baEMS5qaDZ7CWO
	OW4VY7v6FUOb/XMtYeJkrIjin2tsRywQs9LPU2CLCRCD1HlJVtFFUvs5uR8yZKkg858Vz6fvvBL
	u4JKswYTW4U00+j2pXPzEwsRbirmrVZ5R+CL2I+5v+PxUPkF7PNgqP5MXDEonwlCw+YD7Qr+rpC
	84OO8lPgi56lyyAPlH9qexEhLHhBBwhYQxT0gvZcErwDT7SCkB6w+e2BKyM0Qi3m2fOSieg6hWZ
	yHghruixbwzS2r0k7yCEb3/YjOuliNqa6WpcWFZBnV/xw3uNmibJBfB9iIPZsBmTiG/Dem75hmL
	d7pZd9kE2F7wvY7GNX0YWquqXvA3jTXmaBbw36UIdlUf6er72RO5RPkxxWBpbok7pKFszDddj8e
	lF584OjBfUHlh1yMiaWpCzXXxZtxu7xB/c8Mj+7qLxu09fBhQ/5hR+IyMyUoriCOx1/4FMX8cL4
	l0xzI51dtzRak+ijTpGdPafKhx5ONy2rpni75Cu8++NI
X-Received: by 2002:a05:600c:1d0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bbeb8e0cb7mr111439825e9.24.1796478442784;
        Sat, 05 Dec 2026 05:47:22 -0800 (PST)
Received: from serhat-ubuntu.home ([151.250.73.179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm231523385e9.10.2026.12.05.05.47.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 05:47:22 -0800 (PST)
From: Serhat Kumral <serhatkumral1@gmail.com>
To: Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	linux-rdma@vger.kernel.org
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Serhat Kumral <serhatkumral1@gmail.com>
Subject: [PATCH] RDMA/irdma: Clean up resources on cleanup_wq allocation failure
Date: Sat,  5 Dec 2026 16:47:00 +0300
Message-ID: <20261205134700.13799-1-serhatkumral1@gmail.com>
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

In irdma_rt_init_hw(), all error paths inside the do { ... } while (0)
block break out to invoke irdma_rt_deinit_hw(), except the
alloc_workqueue() failure for iwdev->cleanup_wq, which returns -ENOMEM
directly. This skips cleaning up previously initialized resources
and callers do not call irdma_rt_deinit_hw() when irdma_rt_init_hw() fails.

Set status to -ENOMEM and break out of the block so
irdma_rt_deinit_hw() runs properly on failure.

Fixes: 44d9e52977a1 ("RDMA/irdma: Implement device initialization definitions")
Signed-off-by: Serhat Kumral <serhatkumral1@gmail.com>
---
 drivers/infiniband/hw/irdma/hw.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/irdma/hw.c b/drivers/infiniband/hw/irdma/hw.c
index e71089fd5f56..675b8074928d 100644
--- a/drivers/infiniband/hw/irdma/hw.c
+++ b/drivers/infiniband/hw/irdma/hw.c
@@ -2025,8 +2025,10 @@ int irdma_rt_init_hw(struct irdma_device *iwdev,
 		 */
 		iwdev->cleanup_wq = alloc_workqueue("irdma-cleanup-wq",
 					WQ_UNBOUND, WQ_UNBOUND_MAX_ACTIVE);
-		if (!iwdev->cleanup_wq)
-			return -ENOMEM;
+		if (!iwdev->cleanup_wq) {
+			status = -ENOMEM;
+			break;
+		}
 		irdma_get_used_rsrc(iwdev);
 		init_waitqueue_head(&iwdev->suspend_wq);
 
-- 
2.53.0

