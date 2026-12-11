Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948434;
	b=H5j/xXlOeRzJcOHlZ3v2dUM7riPuPCbFoFlB6VuCSw+qXJWvqsVvsZ8ZYNQk57JB9LtW
	 PD3f0pZhSlW/iPT6uC0PW1WRJlKVcJftNVxWOhllZh4KcAIORVZh2ufqmp39JgZ0g7Wgz
	 hDk24kcXzyrcBXNLMHHzaBWbRWSuapcF3Sa2l2izTddPxJW8TurhxgyfLes3XRkW0g+Pb
	 nqMvC03MqQOvxYt1Bgrlmln/dDKFoyeDRHc29YLfrmR6JMcW1rLNe85K/yKi7tLzlTZlS
	 yk7bkw2pA7ET+vPso7kkUjsFk2u2wnxJZahGntYS/eiIkiEePo+e5eMIu56y8MaFR4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7kFn8BmdR3l37HbvdvWvbt8fDz4pT5FIcgANP4T7B6Y=;
	b=vlOZNFwp+vlsPlzwvn8sCr1F35DD0AVJxiQ2+qxefAa8idw94dYr8VyxPHXVs8z4S1NB
	 fy+IZfRZ6z4ORPCqxzsgx0Q8ZXK9Al/fXkt0iOtVqMi7jgA0iwrW8SSZ60iREjPszW1v6
	 zBtKp8tOA7Q66lACOzXLAcs362+JfGtrQTCb3aNeBn88ZjZo4UV+U3JHyDKgS1wUlUVjR
	 BeH/zchc3xYc43ovDoXz+51WD9PF8oZkGOw5VlmZatc1d07Mq+z9ZpWnFxY3kVaZKD/c9
	 VO3JqW//DPAjYsqj1cFNrJ0NMSABlZ+hTA3GDUt4SK9UBDv7l/rPHpktnZt/epGJibw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QaRybLvS;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9D6606A329
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 00:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E9D6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QaRybLvS
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f09190e85fso500445ad.3
        for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 16:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796948433; x=1797553233; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7kFn8BmdR3l37HbvdvWvbt8fDz4pT5FIcgANP4T7B6Y=;
        b=QaRybLvSO4oOIPEg//C8VnxulU/HxUx+yEctjk8DKoeouKxPAvoGlMR9YGwCGgceYI
         IVj/BJsuC19OFMGMKZWEILoegJJN0wr4m71WnMTOXY1WhmU3TnuqnbeZ28TwGlFzr9nc
         mKPqwZIwFpbPIPxUnXGiblwKw22XXrZdQ0KCY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948433; x=1797553233;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7kFn8BmdR3l37HbvdvWvbt8fDz4pT5FIcgANP4T7B6Y=;
        b=g9L8NwzVPhP98iSxhyUx67ax39r5YngekCsteQq9XnhVJN3KqyKjIAVHwHr5X6WflB
         id14g2zMsCtiymA/jw8boSSjN/PCPFVVENXUhXKfMqkDuoOrQWXx4VySyf4//ihGa0S1
         vTvxhqVcHXuq/dlpSXOMNa5/AbrAAoVUVD8de/Do1/vFt83g//0vtVdJ8T6PZOIYoSbU
         2ckIOw3OyYg4KgKct1ncLbIm441CN5y5L2MvFixA9C+hIz99ttGT2aJKb6P11YlZEdqO
         8/zCqGpo9BnCrxFahs3r0fR0IpmrUkDScOosSZLu29dqSuvv0WZZaawe40uwlW8A8J6E
         a+Rw==
X-Forwarded-Encrypted: i=1; AL+hErGz+kI1B5nhKU16DJKRkf7P59Ufm9J7jUGMh3HKV3jMYFSMh+KburCDLbj2JxNdgGDW68LqS9t+tnHe@vger.kernel.org
X-Gm-Message-State: AB4q+uEIFlI9BzQ+jSIP0AqCvzwX1vOTWMHO5JzvOkbMxWNh7OilqGC8
	KA7kbxa6WW+NZoeQ33Myc1O73RLANyrPDIycEc/GVP6NjvhCLaJo3IBra/C8j9V7ow==
X-Gm-Gg: AZFdTZeg2DWT4ZT4Gbs0OwC39dcZ1lZatHkpzwi0iv/VBoRYleS9zU8L1BwPlClzCOp
	DyctvQeUNQp2ROKzpSSzehQHmXBljJN3B8+pc8eSHF0oUDWWjmPGlikNWZq/PWweBm3d05xc5hi
	qIw0YQZ5RhZ6tWoeR31pwumcdwW0H0lofu92IFjXD9P0dc07/y4+GF7r7e+pH0CO/XaFjbBc1Rr
	BHYZlRKqD54t4+75egDyRELydPjUQpeVHmpJBhB/SkLArX5Rd3DcP/LffGRFeHywAm4ce5sQSbi
	cg9zX1sL6vZDc7sVZPNKfQSrVL1hzmYpJ9tKTf30jL3uRs7FlEyluuMiAh9//BXuxBno1zug8Y2
	Qmo6VQVZlF7VSUL+8kfbdd72q0lN05DpYbbTPul+wl8nANUZ1/NYsZvcllxu4yjEzW5gEvu2eOe
	s8MKef3gr775FSB4nnIPWRBtRse9dw6/G2UDtXLlZhh+YZEG+YgIjYDLcPdas+rLaZ0p8HQx7ex
	3sKPgqwU27FwQR3NXddB+geysivfAzv7KeSxceuYoDrywMVx0ZmoQLAjYMLs18IO7opvsCdU12E
	+YN8txYlRdZY7xkLS6QISRdc6qEwOWgoaXNyCTYEbeTQL756hJF+MVsQ3i4nDvsw0to7TA==
X-Received: by 2002:a17:90a:c2ce:b0:3ab:a188:b898 with SMTP id 98e67ed59e1d1-3b8bd529243mr680206a91.2.1796948432614;
        Thu, 10 Dec 2026 16:20:32 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bf0e7c80sm356398a91.0.2026.12.10.16.20.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:20:31 -0800 (PST)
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
Subject: [PATCH v3 0/2] mm: kasan: skip KASAN for GFP_HIGHUSER
Date: Thu, 10 Dec 2026 16:20:25 -0800
Message-ID: <20261211002027.1385448-1-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

Hi all,

This series moves __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to
GFP_HIGHUSER (patch 1) and adds a KUnit test for it (patch 2).

Under CONFIG_KASAN_HW_TAGS, pages that userspace can map with PROT_MTE
must not carry an in-kernel KASAN tag. Moving __GFP_SKIP_KASAN to
GFP_HIGHUSER fixes PROT_MTE tag-mismatch false positives on non-movable
HugeTLB pages and GFP_HIGHUSER shmem mappings (such as
drm_gem_shmem_helper / panthor [1, 2]; the general swap-in readahead
issue for other gfp masks remains separate). It also avoids per-granule
tagging on large non-movable buffers like DMA-BUF and GPU/DRM memory.

Changes since v2 [4]:
- Patch 1 (David Hildenbrand, Andrey Ryabinin):
  - Added a comment above GFP_HIGHUSER covering the PROT_MTE requirement
    and the HW_TAGS security impact.
  - Reframed the commit message around the PROT_MTE false positive fix
    while keeping the DMA-BUF/OpenGL performance numbers.
  - Added Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support") and
    Cc: stable@vger.kernel.org.
  - Kept Ryan Roberts's Reviewed-by tag (no code change since v2).
- Patch 2 (David Hildenbrand):
  - Made order "const unsigned int order = 2;" with a brief comment,
    changed "1UL << order" to "1 << order", and put KUNIT_EXPECT_EQ() on
    one line.
  - Removed the redundant hardware match-all check (already covered by
    match_all_ptr_tag()) and the now-unused local ptr variable.
  - Added a comment noting that non-MTE hardware and kasan=off already
    abort in kasan_suite_init().
  - Dropped Ryan Roberts's Reviewed-by tag since the test body changed.
- Rebased onto mm-unstable (bdfd83064546).

Changes since v1 [3]:
- Dropped GFP_HIGHUSER_KASAN, caller conversions, and the extra KUnit
  test (2 patches instead of 7) (David Hildenbrand, Tomasz Figa).
- Tightened patch 1's commit message and moved AI tooling disclosure to
  the cover letter (Lorenzo Stoakes).

Testing (QEMU virt,mte=on; KUnit tests were not run on real hardware):
- arm64 CONFIG_KASAN_HW_TAGS: page_alloc_skip_kasan passed 9/9 across
  kasan.mode=sync, async, and asymm; failed 3/3 as expected with patch 1
  reverted (next test still passed).
- arm64 CONFIG_KASAN_HW_TAGS with mte=off and kasan=off:
  kasan_suite_init() aborted before running any test case.
- W=1 builds passed with 0 warnings across arm64 (HW_TAGS, generic,
  SW_TAGS, no KASAN) and x86_64 (generic, no KASAN).

Tooling: an AI coding assistant was used under the author's direction to
audit GFP_HIGHUSER callers, draft the KUnit test helper and changelog
revisions, and run the QEMU/KUnit build and test matrix.

Link: https://lore.kernel.org/r/20260519-panthor-kasan-v2-1-b7384458f076@gmail.com/ [1]
Link: https://lore.kernel.org/r/20260521105148.5497c281@fedora/ [2]
Link: https://lore.kernel.org/all/20261116230627.3537051-1-jeffxu@chromium.org/ [3]
Link: https://lore.kernel.org/all/20261123033111.2349160-1-jeffxu@chromium.org/ [4]

Jeff Xu (2):
  mm: kasan: skip KASAN for GFP_HIGHUSER
  mm/kasan/kunit: add page_alloc_skip_kasan test

 include/linux/gfp_types.h | 19 +++++++++++++++++--
 mm/kasan/kasan_test_c.c   | 39 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 56 insertions(+), 2 deletions(-)

base-commit: bdfd830645466a1dce3e4e628132e6d3476bda08
-- 
2.56.1.750.gf70dc682cf-goog
