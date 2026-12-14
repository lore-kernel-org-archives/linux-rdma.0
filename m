Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274581;
	b=LBEcY4ODm2kiZIkCCrLA21T7EeSoif1Y+jdFMU1pLlR1GVdD43fes2VLcyB7H77d61Po
	 Z0qm6xw8uiBtb1sX+VbUUpnJMqvRccdSFq701JHN62XAQP2weSddsMlUaPFQKzTR7nOEP
	 R7AAkaKRdyNERtgtCLDMWGIqy89YxpPQXXSttWmJyNt6JaRNheVb6YI8NmHvicfAqfG4K
	 G4Djhx1Um4mW/4rQi0lyDk5chVkNiSgYOZXU5tNNpdurnqwtd6lzk8BWWxMOQu+3MG9wq
	 jYCicJnIbv/qlSF3zZlr+A0V6LfObHG3WAAR2ezFNPcSG1YNlzVDD0Ip5S8sc/QshEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
	b=3U44ajpugbt6FLnZmEUKYOjqBVfInVYNbORcePAsqUuWOn9CUSBncuzPREOIUXieYHcl
	 IZ0W9LLzkPg+O6KXtVNvY8DVAdM2t5RuX/MocA6+JCYos7oQSGLb+QXJ0rp6BgZ2rHbjJ
	 dF8IJbCLoJ6rbh/h8N5VB0H8trKJH3iWL/JrOmRXpcQwwiiB4A+nI0Axmkri+GLIka7Rf
	 PQFUYNY8OopEMOaC5QmLAgVzGMC2/rLrumGGHpqMUsbOJXgNeogyCLVhbms2gZrKOGW6x
	 LT2gZ13TWa5s6vDmyrEy2L4CI9HZx2O7yBkcYK4q9IK/KnMFhukZz2xi1V47H/6wXFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PkXEbNt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E603606A33D
	for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 18:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E603606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PkXEbNt
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67e722a6200so179d50.0
        for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 10:56:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274576; cv=none;
        d=google.com; s=arc-20260327;
        b=TzZcv6l4QZpC7dzzf/gh2FppHAn8RQsJPlAlkL3T99NadRE21f7hxdKv/TRLVG4/1S
         B3bMYw4Im9uDDhGKIm8okznKC5qRPGF+ruduPvnviT2OvZlnvH4lLIu2W76V1laWw8Ay
         G4jIblSVdn3wVBG9zjfNwgEHuz4SoMxF5Rt0m4Xi5htfBLp5QLrOnusCSSRubbvVGfFz
         vrK3aVLJnTszZdXjtwO2b4mfQ+SvfEaknqomacXhZqnUKWwXFRexhFoBNw5nQx5IXsoY
         qhpwtPL3GBOru2+jNQP06uB+IZRmgSi7GLyPJjIoMGz0ZrK+zP7hZLP0jdqr0pZ1IBw8
         GdvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        fh=uENhcmmhg0TgSXKx9CNNGiw0Qlao7drbR1ppE7TAzUU=;
        b=rVMTGK/ervgHYbLKlXGmnXguZ/aSKzph81Qdq8sU3FFR34BLzMh1ns0snGLfj/zHHv
         mhgQntDPkejqtONjpmjIDr6VNFS2ttc9YOsbK2rVLN5X/ofPoN1Y/N2NFkju74Ai80yT
         ma9mT42IEnYlPg45psWtyvDyM/HtVpRDho+b5pEXYCx5FtQrGm0q8CNo6hvmR4EEfjpO
         60MXvwnDDGeXYo0x0w1twDRdzU439m5jTpj92bu47Oa8iQUPH+zV/R0B/YlH2lDIFdvP
         35HoVLkSuTiqqZLzoq3hmKfapvmpYa6WlXbr1BR+Zk9w7Hu12juaVnrCvw05w3Rcy5ab
         z7Dg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274576; x=1797879376; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        b=0PkXEbNtxnKpCYi2d5tPCF+J0D6KlQkE1wB727U94EoDUn4evhKMVbeERAv7TGF+WN
         2RI+6haUoFxWi2VaAlgQzxwZnNWgyiCvicBJvi4oQBWrKsR+cmSNcGHNZ+NJ5NwvMZsI
         RY++3j3zK+1LriwIPTF+QlTO4bdpyPQmCuEP/L4oNpTOZoLHO9b1olQ5MXnmxGGlKi/J
         W7l9CPHnLNrCYGjl4wLXwoQNkV2N2PbLo+NteosfaHIF97XA0e7RHH23Y4r+9x0VMKcR
         Ii61NNIdZ2FtrPvxkyKVVRE+RrUoYOLseQ99ZsSlwEgXKBcIog6fedmVP6vTM3FGlFag
         ucfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274576; x=1797879376;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        b=eChDckKpJRtrD9l6MWwIya0GJTqCvNTP/ah68tuboz5z07KISYHPexsFsh/iRib5yg
         REoqS0NgpzBtz6emInpt7u9HzN2Gjs4lIqRiFXFbeeKJYYMhIPEywQY5nuDVpkDMcdnj
         oNwKda9MdK+rvY67IT6eIuycj3HJT21kFh9DgBoiv9F5oLww6a5lWmaGsreo8QgINSbt
         mjgg4T/LO8f6nGt8dTWfPLcvya7yTwu/t5IpaLZtk1nxqf80d/ig9m7mL469sKYv+OXf
         HE6dQie3jiR60jttX5SmOCYtAmpbDjdHkCM3Lcht38QRdbW9hc8aTasSAorz8ywRgSGi
         P9RA==
X-Forwarded-Encrypted: i=1; AL+hErGwPRcqI6T4F5ArJzPAZGcZepZZ9rDkId03reCfDE3xGH0W3M/HQx17zrn8Inn8rCfRYtD5op+H+J+7@vger.kernel.org
X-Gm-Message-State: AB4q+uHREUZYMWN+GZY+JzzCRLWgAS7h3q0W5yE0FC3X1qzZdGwL83N5
	d2X7BDRvuOqFnU4MlZPtO7xLm8kL+IGjzen2D0rE5C6w9WBP00lyVwN8K4kW/Efa7ozg/t0RV3E
	U3CvFg4sTgPpsEcSB04geqUoHi4wixEY=
X-Gm-Gg: AZFdTZewgbIZ7XMQ3z+WidT3Y5CNfhvmVKF1J1j6S9GSDFx9ZSK+ctPKBdchXJNOlfV
	CCNzgCvY8GaWaWPf+/8sI9whbn1kvBBrcVwAZZVkHsvgQjo/ajHsTXmFJ831xsfPla8HgsufugG
	ZeoGP/MoYzNPSA6AFEqi6DfvCRj2Cqjh+F/iMh8sUnv/vjY8vLlft+V7D9w8m2XL6Y5mD2l0hPj
	nLcvlVoNLc67mumkO6iF8rRmK3IFa8TYX3kjXjI5mCt1WgUr3FeoIkfqdSmu5n0w5OnAZLdEbvO
	mR9rVHck4WvqdCCeHMUiBwb94ENyi2Sth6IRLrv97MP9xC1EyXZD0RAHWd7vJzIqoyKIgdKcTdr
	tRJKPQ9JD6Qhje4cjMS9L1aD0IzNTu7R1MjqnHmRxtJJhJDaNLMQYy0HS
X-Received: by 2002:a05:690e:12cd:b0:67d:a798:40af with SMTP id
 956f58d0204a3-6805e8e2d7bmr7642148d50.4.1797274576460; Mon, 14 Dec 2026
 10:56:16 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:56:15 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261211002027.1385448-2-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org> <20261211002027.1385448-2-jeffxu@chromium.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:56:15 -0800
X-Gm-Features: Aa3M54pmmB64jaw7QtmlDkni1TNsxGezhpAc15IBuPKS9tP0HRr4SAGS6zLVZco
Message-ID: <CAPAsAGzhyOjUVRqAOCs3tB=+LKY3NVt8jD1KQ5UnKEF4jSY0Cg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Alexander Potapenko <glider@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Marco Elver <elver@google.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Chia-I Wu <olvaffe@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Ian Rickards <ian.rickards@arm.com>, Jann Horn <jannh@google.com>, 
	Jeff Vander Stoep <jeffv@google.com>, Jeff Xu <jeffxu@google.com>, Kees Cook <kees@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Collingbourne <peter@pcc.me.uk>, 
	=?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Tomasz Figa <tfiga@chromium.org>, Will Deacon <will@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Miklos Szeredi <miklos@szeredi.hu>, Baoquan He <baoquan.he@linux.dev>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Allison Henderson <achender@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, linux-mm@kvack.org, kasan-dev@googlegroups.com, 
	linux-arm-kernel@lists.infradead.org, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, kexec@lists.infradead.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Jeff Xu <jeffxu@chromium.org> writes:

> Move __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to GFP_HIGHUSER so
> non-movable user pages also skip tagging on allocation and poisoning on
> free under CONFIG_KASAN_HW_TAGS.
>
> Pages that userspace can map with PROT_MTE must not carry an in-kernel
> KASAN tag. Otherwise, tags cleared or written for userspace mismatch
> page->flags and trigger false positives when the kernel accesses the
> page through page_address().
>
> GFP_HIGHUSER_MOVABLE already sets __GFP_SKIP_KASAN, and arm64's PROT_MTE
> paths rely on it. However, since commit 25c17c4b55de ("hugetlb: arm64:
> add mte support"), HugeTLB pages can also be mapped with PROT_MTE while
> htlb_alloc_mask() still uses GFP_HIGHUSER for non-movable hugepages
> (runtime gigantic hugepages by default, or any buddy hugepage when
> CONFIG_MIGRATION=n). Moving __GFP_SKIP_KASAN to GFP_HIGHUSER fixes those
> false positives, as well as the same mismatch on GFP_HIGHUSER shmem
> mappings.
>
> This also speeds up non-movable user buffers such as DMA-BUF and DRM/GPU
> allocations by skipping per-granule tagging and poisoning. On an
> Armv9.2-A device (6.12 kernel, kasan.mode=sync), 32 MB
> /dev/dma_heap/system alloc+free latency drops by ~80% (~59% alloc, ~98%
> close), and an app-loading OpenGL benchmark improves by 15-23%.
>
> Trade-off: callers that access GFP_HIGHUSER pages through
> kmap_local_page() or page_address() (such as ramfs, pipe/FUSE buffers,
> kexec, and RDS) lose HW_TAGS checking on those pages. None store kernel
> structs there, matching the existing trade-off for GFP_HIGHUSER_MOVABLE.
> Generic and SW_TAGS KASAN are unaffected.
>
> Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
> Cc: stable@vger.kernel.org
> Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>
> ---

Reviewed-by: Andrey Ryabinin <ryabinin.a.a@gmail.com>
