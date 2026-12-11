Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948439;
	b=F2h7UqOcsOlD3fsBHO7bSSsW9+fYmoEPCq8mfSxc43tJpPkBGzbPm2UhjvfSLd0GQRIK
	 yE6/DFC9Jh3epBUKpBy3L+3SZp9hE/mvK1jAa9g7oPKqx8LJ5ca+8o07NWBaK8hhjhd+E
	 ugcBYNQfYNsA072jRmkQ2l7VtJPUdzAvUVf5uAxftHg0s13gCc2k9EZq8HNomzwRgNljZ
	 2CwpPEXu42GdeGe61vjBR8WHDMFCLrQpyWUztCNnfixJ8huFD5VMWz12RepqKn1r46zBd
	 PHeTpQu5oJXnpXMiEYD1+cT+TjfeRsw1cRZgexjtGFPfAFpB+DUBNANFpFyR0fQ9WUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XC86t6QIv+YhQB5tWPYTyZc/a8QGwOyuyvposE07fXY=;
	b=We5HFq+9v/AIVSoCoT2FAIJ+ROxaKzTVXaYiYj8YH+Vts82ITRunARzr5Q1mj/gx2kr5
	 8dFNFIAWzMqoL2vfDBF2M9p2upXdLJBhqVJ5zTh/7+cQwodGSpqhC1QT8EAarV/aoEcoa
	 YCgy1/tQBl4Fcebpa0rTSdxooO3tV15GIkIAlYTz4nk2qd13Sd6ZkS2EYVqYvzkCBPyvO
	 JOaQSiRKVN2LwQCMxMpvytktXI2483pQl/wtmluXxB/TlLRer9tj4M9ogJPv5qHvXpvqp
	 bZjqyHyAsgpe2eVWnv5n8kVVsrNZnZbd+gg+m9EBqels/IxwoS+RZQBSIsD6mSBmJmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="Eqk8IJ/G";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4873606A32F
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 00:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4873606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Eqk8IJ/G
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f07de402dfso550875ad.3
        for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 16:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796948438; x=1797553238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XC86t6QIv+YhQB5tWPYTyZc/a8QGwOyuyvposE07fXY=;
        b=Eqk8IJ/Gozo8RFBg7Sxx0dmSipQhR5yLXU8Vmx6rXlCgxKUgi7c9DAPKihziwIelaS
         F6z+2BrZT5my8dkpH7GOETebdBPQlQAz1z+2tc35TDt85KuBy3/su5AIKoiCY8/6aQW0
         lTE8ovzWgYy2NqIyFIm/tdrW0OTaykHKaBBTE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948438; x=1797553238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XC86t6QIv+YhQB5tWPYTyZc/a8QGwOyuyvposE07fXY=;
        b=jUV/L6VseqI3pmwsF4zEHDcH8VRraJ/jBIlM88BoQh2Z7NrN7H0co7/6Wy9Ock/trk
         XPC1qWVf01GSXEVc9PjDg57Ll3gKWtAfSb77ZR3FnvIcJGXKecB0jfvr6VoaWipEwizD
         DPol03946hJ8zW+oGHrD4d4Q7Q4GcwDqpPwkpy8SKaDbhSXm6Cjm0u/ci14ZYFNP13ZR
         SdliHZcBbbytXqKrrzEuhH/qrV2DJOFc5utZ/a01MXBWA4M3/cWrRSZbWquE0pmu2XBV
         hGhd3UF62Ij9jwiZYVtLY14EEKsDlu5LrigOZ5Tjek7v5c2BOmSay5R4dyKqtQ71ZIP4
         6kog==
X-Forwarded-Encrypted: i=1; AL+hErHYKnlHVL3UmXO4hTycw3I7uV6f40Nh6OsNv8VS6qTLvw1ggkUhZFM2JnSoiaMPwKzRCrKchYhp6CDu@vger.kernel.org
X-Gm-Message-State: AB4q+uGFd6Ls5P2yvrp7HXmh7BV4WLa3K8Pttaz044ukszj8F7PjvW7X
	iiERN2zgrZfsVVsNsOZyIKw8U9ZTgqUcm1t57FBVtEdFXa1OfO6ci8DXRNfDKtsc8g==
X-Gm-Gg: AZFdTZdu372+w7ZuCEAtj8reDnWsS6hxHim8yz1cZ4HCYrHHFGcb3mFJKxRLVRCuV1u
	CzH8cF7wxitkUa2WlQBDE+s5qaD0sjdjOYA971h25avergEizA4AZ4AfVM+9Y6i7FBkP0GRpeo1
	4o2r+cF5uj1xC8esXSorNS06Oalqa7TkBIWejEthy3cEBltERy4E9xRMTsRDJSNG6T+1wWGFxPq
	FQ3ws67+hOAF9wvJ8fP4ONna8N3LKFLV+Mgvyh6e1kd5r5FItKncrGJ8SPcOuY3uSE/KdSvodoh
	IiFAhOu2UBrdCatTCa7xp664dGN7WJbl2rAWZ8FKZx6pmLxoEivCvC6zV87Oisa2yDIvAs0mlOy
	mqMYJ15jsN0HQj7R0rP6Z1IK4lrPGQck0g+Y2z1cC5XY/gSzj2I0674BGvoAV+1lHIgvLWGyFJj
	Mc1NbGnqLfmavqdU3h4CJplGJtFHV6248svmvL87IAP+hqBom6B1joDuln7KpvKpdC6tKeVYS49
	Eh+WpuH8x7+SrzY9K2BmYur/4IZGluZYPtqVUSe2bCcat+aSyybNuhSMReSuGk++kDfo/0AupmC
	HVSDDMs25gN0GcqFcVU4JIqv4SuOyjLX8WR2/3Z4o/YuPfCIR42DJc+DKV37JjqGHW+1aA==
X-Received: by 2002:a17:90b:5244:b0:3b5:29e:11bc with SMTP id 98e67ed59e1d1-3b8ba9d72afmr1035928a91.6.1796948438163;
        Thu, 10 Dec 2026 16:20:38 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bf05aa10sm345246a91.10.2026.12.10.16.20.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:20:37 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] mm/kasan/kunit: add page_alloc_skip_kasan test
Date: Thu, 10 Dec 2026 16:20:27 -0800
Message-ID: <20261211002027.1385448-3-jeffxu@chromium.org>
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

Add a KUnit test (page_alloc_skip_kasan) to verify that multi-page
allocations using __GFP_SKIP_KASAN (GFP_KERNEL | __GFP_SKIP_KASAN,
GFP_HIGHUSER, and GFP_HIGHUSER_MOVABLE) under CONFIG_KASAN_HW_TAGS:

1. Reset page_kasan_tag() to KASAN_TAG_KERNEL (0xff) across all sub-pages,
   and
2. Return a match-all (0xff) linear-map pointer from page_address().

Tested on arm64 with CONFIG_KASAN_HW_TAGS under QEMU (virt,mte=on) with
kasan.mode=sync, async and asymm.

Signed-off-by: Jeff Xu <jeffxu@chromium.org>
---
 mm/kasan/kasan_test_c.c | 39 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/mm/kasan/kasan_test_c.c b/mm/kasan/kasan_test_c.c
index f34163e19bd6..7a19e8b82587 100644
--- a/mm/kasan/kasan_test_c.c
+++ b/mm/kasan/kasan_test_c.c
@@ -380,6 +380,44 @@ static void page_alloc_uaf(struct kunit *test)
 	KUNIT_EXPECT_KASAN_FAIL_READ(test, ((volatile char *)ptr)[0]);
 }
 
+static void page_alloc_skip_kasan_helper(struct kunit *test, gfp_t gfp)
+{
+	/*
+	 * Allocate multiple pages (order > 0) so we verify tag resets on
+	 * sub-pages as well as the head page.
+	 */
+	const unsigned int order = 2;
+	struct page *pages;
+	int i;
+
+	pages = alloc_pages(gfp, order);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, pages);
+
+	for (i = 0; i < (1 << order); i++) {
+		/*
+		 * __GFP_SKIP_KASAN allocations must carry the match-all tag
+		 * in page->flags, and so in page_address(), not a random tag.
+		 */
+		KUNIT_EXPECT_EQ(test, page_kasan_tag(pages + i), (u8)KASAN_TAG_KERNEL);
+		KUNIT_EXPECT_EQ(test, (u8)get_tag(page_address(pages + i)), (u8)KASAN_TAG_KERNEL);
+	}
+
+	__free_pages(pages, order);
+}
+
+static void page_alloc_skip_kasan(struct kunit *test)
+{
+	/*
+	 * On non-MTE hardware or with kasan=off, kasan_suite_init() aborts
+	 * the suite before any test runs because kasan_enabled() is false.
+	 */
+	KASAN_TEST_NEEDS_CONFIG_ON(test, CONFIG_KASAN_HW_TAGS);
+
+	page_alloc_skip_kasan_helper(test, GFP_KERNEL | __GFP_SKIP_KASAN);
+	page_alloc_skip_kasan_helper(test, GFP_HIGHUSER);
+	page_alloc_skip_kasan_helper(test, GFP_HIGHUSER_MOVABLE);
+}
+
 static void krealloc_more_oob_helper(struct kunit *test,
 					size_t size1, size_t size2)
 {
@@ -2369,6 +2407,7 @@ static struct kunit_case kasan_kunit_test_cases[] = {
 	KUNIT_CASE(kmalloc_large_invalid_free),
 	KUNIT_CASE(page_alloc_oob_right),
 	KUNIT_CASE(page_alloc_uaf),
+	KUNIT_CASE(page_alloc_skip_kasan),
 	KUNIT_CASE(krealloc_more_oob),
 	KUNIT_CASE(krealloc_less_oob),
 	KUNIT_CASE(krealloc_large_more_oob),
-- 
2.56.1.987.g2ec0ab4260-goog

