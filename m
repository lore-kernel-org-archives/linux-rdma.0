Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948436;
	b=h0NOO6mzFK+N/n4Eps/UJaJLXJbfnVxnujs+ag8HNNu6H+lZTSs00Vf312PH1crHScQq
	 A3w2TrRqnVh7Hy1kOOezq/VMuJThfVH+VpqIbDGSNukMG8WqICxnXQJO1gvz9sDNbAXYt
	 ePOrMuxmHwygvDrfwssSFUfcLDrXR8qZJKDiJM/oSsZ5raDyrsfX0eyMm0YAVi2VLIZ+Q
	 iXV/Sz3vJsddhO9ELHY+OTLW6PC2z1zHHN1iRS4klBYsUA+/q2tUAn2PUrPIsZq46U7/P
	 VFC779H/6o7jkymZdj5qoIXu2OcqIxtJCPVceKBiKdDHtEFcTfM2GsUuK4K9NwI0wAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cXSKNU9760GAWrkRmmkvNqUHZBGSAFhfEqfuUmW3BzM=;
	b=qRpNhKqWjM4qJmFZDaQmkxt9LRWGIZUEWx7qKPiYLDCboELj2HaU0js+MICpx19i5f1Q
	 1PwocHsGZUF0X+j7LwV2p4R1h2rG1YghL0t5e/C4UYNiiXsFJ5I4Uq8o6hHF9YSDGXwwh
	 pXHqBoU3WXhidgDiR+jPekcl7Iqro13QPcUGOfDcMRZobf19dJMtlRSTF0JkmzkWHSuey
	 ylWhEOnpZ20XJfROoS1kEGgXhGCBiX4ch8Mt/2SBu20IWoJL5sq4qRucXcxR5+vPqRAoD
	 k4+QI+ampHmNulp75ZGGwW2z39LEN6g5AlSbHzx38q/RFI3WhA4aM5N21aTYmxWB6qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Y7RABQOk;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141AB606A693
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 00:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 141AB606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Y7RABQOk
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0d6a9e664so509955ad.1
        for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 16:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796948435; x=1797553235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXSKNU9760GAWrkRmmkvNqUHZBGSAFhfEqfuUmW3BzM=;
        b=Y7RABQOkGamyFs5x6emCqexRwN7pAWXNEwhyodpwUU5IFKkOpR7xYfPGxAdqumUyTU
         IYmXGfd/TooD0Gf6yBVz1AR/BaeFMOqLZVSSrwpdq/bgTLmpNQsS9JptYUIFCCzCRLha
         4FS2nyuvuNlfpun0RFtKJoAi6QeOsQKM+vc94=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948435; x=1797553235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cXSKNU9760GAWrkRmmkvNqUHZBGSAFhfEqfuUmW3BzM=;
        b=haaXVsFIIX/MgSIlWeX8YDF1HONW6vK1dz0Mkt/LcQ6PLWWw2Ah66i1CnItMog49aE
         EVB9ZbDWlMsR2oRPgZ7af91hg5MTCvtPQaH4FiV6CS17QHWG1L5amUtusIHTajB9Aoy8
         QNfAIvJ5b91SycFjfVUhPmrhcQslxyYDEJF1CvIHSXmH+Ni7DfG/5A+erjPhmc2zoSrE
         HrhycO4dsvKBx0FL6tzEanCYfh7qmcHNfdDmpM1Od374n70ICreW51GQvSNiEZKZxUJi
         yhKph5xzrD6aBN9bEcJsZ3PIGX6MmyzYwHhn8VGWb9hQqUmCcRlZyZEt2wf73Qh5eKpm
         arlQ==
X-Forwarded-Encrypted: i=1; AL+hErGQOG+NhdXsjKhReiJKtHLUwd+V/12CB5Q6p4VDVOFuplui03djdMWLAP3iJKabk094tnSV3fqCzihB@vger.kernel.org
X-Gm-Message-State: AB4q+uH44QxPtCAIoHalFLO/B86CRX5DM6cgUYdkpj2Wr2fygzrvp6xS
	pao8fbY60rW22PTJ1bReu02Cr97YSHVubO8VvCv5xIyK3U4q7HnmY5GwUovYgMSISA==
X-Gm-Gg: AZFdTZe97cGjUI+Z5q2taQNhWpNLNA4O6j736SEnhq/FdFt1wG8IFL5xwBkfsrZx5gl
	bPKeD1nBu7POeUE31202/2qwU6P083AJhlhXz9bZCagNDM2lwdu7xV72kQyglDIn65btUvmtAF4
	tu23dhtrj+EEdG2G4SqNG8NDmLEjoNhixLNHYmFMOANUNjz/zoLo3xq0zCORTmIVm71S6NBf6HJ
	e9lsu9q8kCIQyXcMDEO5P3igvzzcF9lROpY2CB+50fMDh8SjvBV7dwq40skua5wheMatgtHze5P
	pmNYKjTgr23jD2FotU1d8S18izf0N1p0LFbb7ME02HSsLLvjsocyU4RbprLBUSQXMpkufOJ138B
	6AhZWzdg1lL23YerWqkT+YKGsGbVh0GL9o7dhCYZyskHSOSNoruYANYcW5llk/VFOusialAIyhK
	5dp+rxGnPON2ZYLs+zzgoc+iFl0GZBE6tPHq5/UKU4K5v+qE1obUxmcNKR8EkJcKNSUbU2grMTP
	jX4r7bTTnpPBnTvldnYDk54dF9ktuiJPWYVpXJqMeIYIWD4yoZygXJDSB21voSguXlDLDbeROhI
	a9pRdSlLanstDGvkOT/yMxp2cAT6d0p4NkL6VtTB/b3x2gHZtdUhOQhs8J501QdJpBROX1nCjLv
	tFEry2A1Teco96DM=
X-Received: by 2002:a17:903:41cb:b0:2ef:c13f:5e78 with SMTP id d9443c01a7336-2f47d28632fmr12530575ad.4.1796948435379;
        Thu, 10 Dec 2026 16:20:35 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f47d99247bsm3259685ad.40.2026.12.10.16.20.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:20:34 -0800 (PST)
From: Jeff Xu <jeffxu@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Jeff Xu <jeffxu@chromium.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Marco Elver <elver@google.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chia-I Wu <olvaffe@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Ian Rickards <ian.rickards@arm.com>,
	Jann Horn <jannh@google.com>,
	Jeff Vander Stoep <jeffv@google.com>,
	Jeff Xu <jeffxu@google.com>,
	Kees Cook <kees@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Collingbourne <peter@pcc.me.uk>,
	=?UTF-8?q?Pierre-Cl=C3=A9ment=20Tosi?= <ptosi@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Tomasz Figa <tfiga@chromium.org>,
	Will Deacon <will@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Allison Henderson <achender@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-mm@kvack.org,
	kasan-dev@googlegroups.com,
	linux-arm-kernel@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	kexec@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	rds-devel@oss.oracle.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
Date: Thu, 10 Dec 2026 16:20:26 -0800
Message-ID: <20261211002027.1385448-2-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211002027.1385448-1-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org>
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

Move __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to GFP_HIGHUSER so
non-movable user pages also skip tagging on allocation and poisoning on
free under CONFIG_KASAN_HW_TAGS.

Pages that userspace can map with PROT_MTE must not carry an in-kernel
KASAN tag. Otherwise, tags cleared or written for userspace mismatch
page->flags and trigger false positives when the kernel accesses the
page through page_address().

GFP_HIGHUSER_MOVABLE already sets __GFP_SKIP_KASAN, and arm64's PROT_MTE
paths rely on it. However, since commit 25c17c4b55de ("hugetlb: arm64:
add mte support"), HugeTLB pages can also be mapped with PROT_MTE while
htlb_alloc_mask() still uses GFP_HIGHUSER for non-movable hugepages
(runtime gigantic hugepages by default, or any buddy hugepage when
CONFIG_MIGRATION=n). Moving __GFP_SKIP_KASAN to GFP_HIGHUSER fixes those
false positives, as well as the same mismatch on GFP_HIGHUSER shmem
mappings.

This also speeds up non-movable user buffers such as DMA-BUF and DRM/GPU
allocations by skipping per-granule tagging and poisoning. On an
Armv9.2-A device (6.12 kernel, kasan.mode=sync), 32 MB
/dev/dma_heap/system alloc+free latency drops by ~80% (~59% alloc, ~98%
close), and an app-loading OpenGL benchmark improves by 15-23%.

Trade-off: callers that access GFP_HIGHUSER pages through
kmap_local_page() or page_address() (such as ramfs, pipe/FUSE buffers,
kexec, and RDS) lose HW_TAGS checking on those pages. None store kernel
structs there, matching the existing trade-off for GFP_HIGHUSER_MOVABLE.
Generic and SW_TAGS KASAN are unaffected.

Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
Cc: stable@vger.kernel.org
Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Jeff Xu <jeffxu@chromium.org>
---
 include/linux/gfp_types.h | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/include/linux/gfp_types.h b/include/linux/gfp_types.h
index c1331bf0b239..f4c2a9f9cd89 100644
--- a/include/linux/gfp_types.h
+++ b/include/linux/gfp_types.h
@@ -376,8 +376,23 @@ enum {
 #define GFP_USER	(__GFP_RECLAIM | __GFP_IO | __GFP_FS | __GFP_HARDWALL)
 #define GFP_DMA		__GFP_DMA
 #define GFP_DMA32	__GFP_DMA32
-#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM)
-#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE | __GFP_SKIP_KASAN)
+/*
+ * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
+ * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
+ * free. Pages that userspace can map with PROT_MTE (such as anonymous,
+ * shmem, and HugeTLB pages) must not carry an in-kernel KASAN tag,
+ * otherwise userspace tags will mismatch page->flags and cause KASAN false
+ * positives; __GFP_SKIP_KASAN guarantees the match-all tag (0xff) for these
+ * allocations.
+ *
+ * Security impact: under CONFIG_KASAN_HW_TAGS, kernel accesses to these
+ * pages via page_address() or kmap_local_page() use the match-all tag
+ * (0xff) and lose HW_TAGS out-of-bounds and use-after-free detection.
+ * Callers that store kernel data structures in these pages should not use
+ * GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
+ */
+#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM | __GFP_SKIP_KASAN)
+#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE)
 #define GFP_TRANSHUGE_LIGHT	((GFP_HIGHUSER_MOVABLE | __GFP_COMP | \
 			 __GFP_NOMEMALLOC | __GFP_NOWARN) & ~__GFP_RECLAIM)
 #define GFP_TRANSHUGE	(GFP_TRANSHUGE_LIGHT | __GFP_DIRECT_RECLAIM)

base-commit: bdfd830645466a1dce3e4e628132e6d3476bda08
-- 
2.56.1.987.g2ec0ab4260-goog

