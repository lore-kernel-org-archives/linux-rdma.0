Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576570;
	b=N57l1fBl2xS1PJDvOtGrFrgL3g/BRrSr8pFSFO+prBhRuCDkXpgEWyhMDVQ1qPbtX1hb
	 S9CnVqhc1k9SlUPyltmvKnrDSjkBhfs4XuomY+4PYc3KXC1CL584eLHLBmwUnKs7/HGXg
	 i3LE4FRTRedzG/7YFUXigSYQ4yrjHdsAhCPKx0KijnsyRWskqf+utfFlZ3Y6K9LTnv6X+
	 IdES0/7Qlv7DLxDtrJ3g7x9ynd7Q9An2dIhSA5b66wCzOTzU64Us+QdU/8/etdWpv/eXd
	 ZMt+Gi5KGww36ILpsXVw5BHVHfsch/7ZCL5Jbywb9f41F6Wu7xFY6qVo/nMGqn8BTPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1EVGL5iY9GhVYiJUmkVvaCo534z8BLYnH2XpKmo4R+0=;
	b=R8zw//C+QC2qNRe0dOPADqatQAmmHAitq7cxtwevAqkOuAyTBt6JweThRwXxA25B8Zfh
	 XODGgRqb/Fe56pccHJvcN94s2RSeg6t4fc3QIZbTfjYkwf77441gYEkixjdSJwlQWZAl0
	 54uWQ7MqOCiUmvWig0h9MAkFyYpgeX/SyFCBv7sXmw7MKbbSaE/W+Xa4RKD0gWBIeGPOY
	 pLZudlJdMHRjDJ2pFPcHYfDVKneptxYK5UCmfa2XhXCDkYWcLxoTr9yfNdZ7but9Zah1w
	 kd57bakde719nbKb+Aze3U3GS5f+HuIzMDtJ0gGbEsw4sRItVjCdqFZhbLo/WjfNxfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LDeX0ji7;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A479606A32D
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 06:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A479606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LDeX0ji7
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b877050391so187718a91.0
        for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 22:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576569; x=1798181369; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1EVGL5iY9GhVYiJUmkVvaCo534z8BLYnH2XpKmo4R+0=;
        b=LDeX0ji76wzUxWpP11I/xU/gJIGHb0sSjbjsceFByJuUhdVxdrRDJaWET/xzY2m1xz
         wDq+wIGRTgqaL0GxJCVZ9aTGqPPpDbWXjAMBlrjOdItnaznTLjTYZrEh8TV8yS3wxtOe
         cAG1p8YuUUp107pu0MeYIoqiM80zjjj3Qn5sxeVVCxOkFufphtuUQKsv4kYqiKYUYdut
         xxiJW9u4o70tmR28gUrDCt/T0GHOy9sVYmKRAW2mXWKe+92+wwxBem46DmCklmy5kNm3
         cxl4ltpiTTsKfJJdMNipcuLntz6SV16Yt4IJ+EtgEIL0sXqLLXFS8i/LnN4alptf6Odt
         KfAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576569; x=1798181369;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1EVGL5iY9GhVYiJUmkVvaCo534z8BLYnH2XpKmo4R+0=;
        b=H85IUTH9WUFGGP7WoG5Wp64iU/yrzYtD7Pd6li6ZzNR/lSszx6J2I6jA8k56t35qdm
         ZiXbax/q1thwss/+7dBF7agdTLB3VekW8s780/gxddbl58iVKXsFJWX4A9FqE2fpWrat
         rMBoRZ7TsJdHvR4GUqkUjgEKvhiiEFJDUYyo5eLHqdBLr9qQUi29z3Mc0Wgp4QXEIjBx
         96L4lnDXPfqDzXWuMu1sT8Vzj7ZptSa7w1HhE9z3mKQ2JPGrCIypFFcWszHl85otK3HO
         oarZ2Cd8Nwk20/dSHVQ/qX4KPzn5O3a4b1h9NtgoCJrr5lQ0MOJhE6lmTNo8W0RxT5JY
         izcw==
X-Forwarded-Encrypted: i=1; AL+hErH+VxOU3PO3Qq795w43QmdjCfi7vk5/6GgDyovOdWLbHJDu036ya3b63+JSW2T3sO9hiqLII8cooUn7@vger.kernel.org
X-Gm-Message-State: AB4q+uEsvb97QOSSsqpsk0vSmTDD1CsS6o5jArEZ696c2AAg6J6C2h++
	NoMD++V46ARKpJ334F93kRae8f5nV5dP0XoApiq903aN3TN7NfIZoVui
X-Gm-Gg: AZFdTZdtJ10Ufu7y87s9b4+PeWgyDWoYlN36oS1N6qWKYFfBlYnCckesdusp7vcAkZe
	ADJtXbIM72AJKb2BC+CNyYogcWyVNAXktNXA9ilinAs029CXXIza7sgFRg21dXB2dzVqFqKYClf
	H/vCoanJGQEXi0t1jN9aFEZIKEqXqJLpbvrDXSFJhRHUKSygKjgE/ixlUZcYQxp8Pqr9w2c5P6A
	VPBWqW1b3l3MGQeX+x8rQlTcdDNFl5SXiGox1gJg4VzkrQwcAM/9fKuGRflMS1bUYJmdbL4QU0p
	VNntIyF794pWCgZYULzBpD8+pEX6mU9vQIIudus6AZJ1pGfeRvSbNMZZihC0gxhZBj/9lpF22lR
	pRw798Ds51nJ/4w5vuesUlL96LipviMZv0P7PLC03blBnsqVwl6W5ZOyuyIYX50kHMTFFSB6Bun
	a/HF4SSes4x/9vfA/KQmr4LEEFASLf8j280p3KcEdXLMKeltILcpmLs2DPWD1Obt9H5BS1uCw6+
	FxrTvujkPKnX/u0rRpSby2dYx+b5p/benGQmPdn2gu7DCcPqANEg6qh5BIgU3gn0hJbdKOWkEAi
	FzMZbRIupNspZyKbOicRiEUSNRlCZ096i2q7OperzB7iAeMV8jh4Jw5zJ4jcsu5pRHLZHG2FnCQ
	gacjDJ7x1YgOEn5wW0qcP/n80UAaF1jz0t6ZT7CGRj4OWhZC4zpl2emCUL1wsq2kUzzhDlPgY
X-Received: by 2002:a17:90a:fc4c:b0:3a4:b509:88bd with SMTP id 98e67ed59e1d1-3b96fac1b69mr2444078a91.2.1797576569167;
        Thu, 17 Dec 2026 22:49:29 -0800 (PST)
Received: from localhost.localdomain ([2409:40f0:102e:8543:af9b:e65e:5f52:824c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd5csm20382040a91.8.2026.12.17.22.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:49:28 -0800 (PST)
From: Torra Sowmya <sowmyatorra@gmail.com>
To: dennis.dalessandro@cornelisnetworks.com,
	jgg@ziepe.ca,
	leon@kernel.org,
	linux-rdma@vger.kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: [PATCH] IB/hfi1: Guard SDMA sequence trace events
Date: Fri, 18 Dec 2026 12:19:08 +0530
Message-ID: <20261218064908.5448-1-sowmyatorra@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Commit 7724105686e7 ("IB/hfi1: add driver files") added the SDMA
sequence trace events without the CONFIG_HFI1_DEBUG_SDMA_ORDER guard
used by their callers. This leaves the events defined when the option
is disabled.

Guard the event class and its two instances with the same option.

With the tested x86-64 configuration and
CONFIG_HFI1_DEBUG_SDMA_ORDER disabled, size reports a reduction of
2425 bytes in trace.o: 1449 bytes in text and 976 bytes in data.

Fixes: 7724105686e7 ("IB/hfi1: add driver files")
Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
---
 drivers/infiniband/hw/hfi1/trace_tx.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/infiniband/hw/hfi1/trace_tx.h b/drivers/infiniband/hw/hfi1/trace_tx.h
index d88a65d143bf..8e3b6d7059a7 100644
--- a/drivers/infiniband/hw/hfi1/trace_tx.h
+++ b/drivers/infiniband/hw/hfi1/trace_tx.h
@@ -428,6 +428,7 @@ TRACE_EVENT(hfi1_sdma_progress,
 );
 #endif
 
+#ifdef CONFIG_HFI1_DEBUG_SDMA_ORDER
 DECLARE_EVENT_CLASS(hfi1_sdma_sn,
 		    TP_PROTO(struct sdma_engine *sde, u64 sn),
 		    TP_ARGS(sde, sn),
@@ -458,6 +459,7 @@ DEFINE_EVENT(hfi1_sdma_sn, hfi1_sdma_in_sn,
 	     TP_PROTO(struct sdma_engine *sde, u64 sn),
 	     TP_ARGS(sde, sn)
 );
+#endif /* CONFIG_HFI1_DEBUG_SDMA_ORDER */
 
 #define USDMA_HDR_FORMAT \
 	"[%s:%u:%u:%u] PBC=(0x%x 0x%x) LRH=(0x%x 0x%x) BTH=(0x%x 0x%x 0x%x) KDETH=(0x%x 0x%x 0x%x 0x%x 0x%x 0x%x 0x%x 0x%x 0x%x) TIDVal=0x%x"
-- 
2.47.3

