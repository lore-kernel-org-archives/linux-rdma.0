Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796771906;
	b=0+Bp1FodqOAwq8eKff/L8+kVX4K0DMEUhhB96Jd9HVpkPvFgVMybPl3VSPCkX24/iWSY
	 zh0REW0DtM3h6seZhVWOBATwenpZl6h2h6haz3uCnWbdPXd0EqiW3Sw7A7RABekcyFeHy
	 ETvRAKsRLjWjxnoiKI4g30kWFD3fXX/yZMTlifjpPPbl+xn6zu8MfUDBQ/B61ZnOj/dMe
	 UZrxVr9rKoMCM7ZAH503CZJkBsnyv4WX8489F552NJlYvaAbAujGrhkXjBRoZW9LucxIL
	 8Q6G+lKUXl0mijNCVKVNpLMxU64R1EUjdIeuWZDoRZyR7Oe6Mkiuv4T/Cm/TFy3gCfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
	b=Z5/lx8mCUTdi7JY21b0LL1o7TDv2C77PL9oc9/y66jZV2rS5gmDX4D9GGYrk6X7MYPtn
	 GBjmdeT7cRlo9DU0HwCCQkehOSsaGORMTHOLRo8rFm1YBnFHP3rH4gxLwzVR3oEIgzulR
	 Qxbd47v2hK2/mzZ95+HlPayf09NcutXlgQuzUslH5tK9xWFTNCY1SWYvuXvgyAsGZONkd
	 5D89Kjfx5ggDRgN8m6v0dJjailWJHXrvc/uPKeemzbtN4KUaHregd5b/2jQlTbCY4ergE
	 a3s8ev8cL3DHwyb4FWHqYeitETF7iiu8qSfqKG/naNx+/tEllKgAUICCC1URF+C/vtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bOQJSXXP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE5D4606A334
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 23:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE5D4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bOQJSXXP
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67da2dd63ebso54935d50.2
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 15:18:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796771905; cv=none;
        d=google.com; s=arc-20260327;
        b=Yi88asWTb9nZSlk3w1TGcMIDZcFjKN1GorB7Epyu00kkwILLz3GmsWxc8sGF4lN/jx
         8pE1KKP8akPo4i4Leo8MF3noPyCE9oTrfsdzhClKdKjspaoGx/be7DBN1+h4WRjaEnMT
         V9QZAGgiTWCpW8+ZrYy7SF5LKQiZ1de/yFdHEVyoOTWZA0YlSxgh7GoDuOcUgPPYJsX1
         QVgFx/QgA6SwzPsUDLSa+Eumu9cyLzyfCLAUXRygv3V+Io78Ufz3bqb24mlTtevvss3N
         Wx0rssEuiaJg12PiKcws3fivJWgPCVWtVlncNAfIHrIbH3SJcuPu+fS6xTa6ZOndEbV7
         d66g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
        fh=u/qoJ+xUbcHL0clDjZcrcH4pc6TgqI7ZWiShMCTc4R4=;
        b=LxD+GxNcXiCxA9IN0Ev8oN6pe8nXxYBEkyLbIkuZJ9kcmS6MBK49HfidEAQKUbxyhQ
         RfDT9VG4cgmuzKQDeC/kb23v0Vpe9fZBWhyM2xJuabN1+3j2E1PPMVjyzGU43yTOgJ+4
         1XowE68VJHH44PvQXgrHmTfDmlYGPenbtmiXaxhrknTnRnJtK5XlErkAaYnROmMWCUeU
         m3oe3oY0Yiug0ujdG4mr9MLXn9IoDKyCe+8cKea43ATACO+pmRXPwgrHOwxgOE9yOsX4
         hWJZukspLb0zNj3PAbWj4OKS23BwQkAoaVB2C2pPugWYJdnKWgvNenKN0pJb/VXeqqVd
         CNwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796771905; x=1797376705; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
        b=bOQJSXXPumQANtXyBB2VUPsE4sCnISkFr4bZdqpvCC3ekKfrM1grShGrA1EhQB9/P7
         oaM9yDvMaQyDHRUrLfCCPbqvNfVnhzb0Oy3ixseHk0/VyPpBQEeGggqYctszKQhoVclr
         qL4AFmmlz6YhB7ryi+DSAPd7H/uJ3B5Ss2w2nxYpCbpgEtfWA/U3+dSlH+hy5liLbkzW
         Ryf5JQmNYQzrT5xfE6GX60mwV7IrZAGL2LTQntVqpvTAExLaDkapiWCD+uEJEicSP0w6
         KGIV/OYd+KY07u1Jj9n/E6WQODGLMXbZtgNnXwBUPyolXSAMdLCPlDDaCZRuzPWK3YFK
         OMBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771905; x=1797376705;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
        b=1rh9GdU+wMtOQ3krP7GgHU5uW8WGCJtT4QDi8dB1wbpqTXPgDM/U1GSEsKSHMkMZzd
         pZo/GEIub+XvSU97TmJ83VSS66yx8xvejUjB0iatF6FEnUH7McuxO7VGlr96QQYQ1otI
         +5dPA1Rotal+IKTf/dYQDlD637y1njuo8g2mU/JdE1WpdPXNGCqj0hfenJdtQ/+YCq1s
         /KXo3dgtyyedhaaWMcZU4/Cd/9qi9CgWlSLj3vE03JWBSmPqeG6B7Ny4wjO/940AJUnD
         1gW+x3Hp2vSOl43EZkd5rJbkrfCpCU4p+8k6tnvbuzs/I7zyG0HXrAhBWOfSggKca6sf
         KP7A==
X-Forwarded-Encrypted: i=1; AL+hErGyb8LxZQJgSMvLsV89uXFvg4apR8MAPvn2iJ01PAemHNg1ull1KcOQLw11VBVEGVGaX0GSORfprMu5@vger.kernel.org
X-Gm-Message-State: AB4q+uFNcC8HgqId4meejxxyAF+6LfRsSgKa7Akul8pwxarZcvQIvLqH
	KJtf1TokSVdj7Ere0I9A66M9JCEsVYFtN67psutPm3husKfaBQgaXCnuzH/eM2CG0NXm0WMymw+
	F+nr0MqcwHjzcS4wlApPdNYB2GyyMPw4=
X-Gm-Gg: AZFdTZerZ8D4XJyeEqgX76NPwJMg5EDcNp0nVmR0TYb0VpTL5rKzWm1ytnoz6N+IWA2
	RZnvbAQpBXjST3E0VrDLzAgBhfuL5aftcgr7EUaHWYiupthriSi1Phd4dZ2ceg5o51kQgP75j+T
	Nq5ATCJsrD3URqrvCWLar5M+gQL6zo9bEcvU/dGMpcMVvMrdBb8RgyIuhlM2Gb4c3NMlmskD+Kj
	NX4Drb9e5FHOAmuPmbKXrpawcSWsmpsaYM+CRJ/kCUk/tUe9YC9wblta8aE9xDxan0VkihNF1A2
	zUAQHsJ9ND11UrOCN6o99iWu98C1XZ3K8Y8HWiUvTUNyd9iweGwyLE5TfvcFKbb4l51ZKi3As3i
	nVCcVFuZAKXFt+LZyodclUlMfOn08cSKN+t/F
X-Received: by 2002:a05:690e:1186:b0:67c:f0d:82e1 with SMTP id
 956f58d0204a3-6802d96dd96mr588522d50.2.1796771904935; Tue, 08 Dec 2026
 15:18:24 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 15:18:23 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261203191148.331955-1-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
 <7ed1f755-5759-4b5b-ae00-a814f16b7903@kernel.org> <20261124195455.164425-1-jeffxu@chromium.org>
 <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com> <20261203191148.331955-1-jeffxu@chromium.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 8 Dec 2026 15:18:23 -0800
X-Gm-Features: Aa3M54rgXZqU3r1vnCrzkbIXyTbw1_U3lJQuBL0evADN8uNMTIFPgVuqEJZMkK8
Message-ID: <CAPAsAGym1iLFMyBw=RMvdTOa3qUYrf9spYB=1uvL+LUHa9PT2A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>
Cc: David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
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
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Jeff Xu <jeffxu@chromium.org> writes:

> On Tue, Dec 01, 2026 at 12:55:53PM -0600, Andrey Ryabinin wrote:
>> Jeff Xu <jeffxu@chromium.org> writes:
>>
>> > /*
>> >  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
>> >  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
>> >  * free. These pages are meant for userspace data (e.g. anonymous and page
>> >  * cache pages, DMA-BUF, GPU/DRM buffers) rather than kernel data structures,
>> >  * and tagging every granule on allocation and free is expensive.
>>
>> I think the comment should say that pages which user space
>> can map with PROT_MTE must not have a KASAN tag, and that __GFP_SKIP_KASAN
>> is what guarantees it for these allocations.
>
> Makes sense. How does this updated comment look for v3?
>
> /*
>  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
>  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
>  * free. Pages that userspace can map with PROT_MTE (such as anonymous,
>  * shmem, and HugeTLB pages) must not carry an in-kernel KASAN tag,
>  * otherwise userspace tags will mismatch page->flags and cause KASAN false
>  * positives; __GFP_SKIP_KASAN guarantees the match-all tag (0xff) for these
>  * allocations. Skipping tagging also avoids expensive per-granule MTE
>  * tagging on large userspace buffers (e.g. DMA-BUF and GPU/DRM buffers).

I'm not sure that the last sentence here is needed. It's rather obvious that
without KASAN it's faster. Otherwise looks good to me.

>  * Security impact: under CONFIG_KASAN_HW_TAGS, kernel accesses to these
>  * pages via page_address() or kmap_local_page() use the match-all tag
>  * (0xff) and lose HW_TAGS out-of-bounds and use-after-free detection.
>  * Callers that store kernel data structures in these pages should not use
>  * GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
>  */
>
> Thanks,
> Jeff
