Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150040;
	b=SdnAVLHO9DYD1/mwm/DntoefztPfXnZQ0NgvPrgOepmO/MqjYfuK5/NyYgKVKXZaPqP7
	 mgpnXHTHUtkTaFr+cV5i+jhrNIpoXt07kvppjIr6lj049DtAYiLMHDck8bHwIgNBMZ0at
	 AEaWSHa2L76wJetb0UuHEIttInN80cWb7YhzEgjJIdud2gYF4RKsBGZRlKjRy6b7h0w2S
	 gwjqqWrkVRY6Gmrr5r6HZ59NJ3XSkkisne6DF2j0isQrpOJLG7nvwrdg3ny8zBXTBQDyz
	 yqhCyeEBC80VpCL/ETX7EUFuhueKZ6SqZicdQ3zx6qsZ4yzbF5id0AMQSsuK/dpZKcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
	b=v6qdjAEKbi4fibQl8Icl+JOdqgNUGEwUuQeJawj5pBlNoCAGNuQT+/IkxNlGGrzvI5pM
	 hRuH0NBo51AK81ShJtNuLLZVO5+q2VVgyqVK75PduIjrTlEcMjwiHbsttVrx4ZIS21xOJ
	 hBRCZe00xgprpye7Uay6t+xelhcrmFDwYgNwprHIhUafThotjEBg2VXrZM7WZqBHoY4R7
	 RMRZMsWdLFJF+DA8MABqqDuBzXFVwPcQYelMdkvimN+2sh4k9P03rrOr5cqFxD6/YzSf4
	 tDeq09hcbSRmAWggv1IO3qJly6JOyZG5b9r818ZViwLoQeByJVyRtgK/7NK3V4tOJug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lwlSuF4Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE162606A32E
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 18:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE162606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lwlSuF4Y
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4b71baeb6so4350307b3.0
        for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 10:33:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150038; cv=none;
        d=google.com; s=arc-20260327;
        b=J3oVRIYps73ROs8G8cp+Gk4RoDWbbLSA3QEpnmM7TO+qab8YXYjy+T6B5SsdEdRLSW
         FcGLTpKjxp69YbPQGQiUbr0YwNZsr526X13zrddPbsraPeio1W5JBCUc24cfA8s7DMv/
         MSLWoX3y5oK/5tmyBfeWQSHaEu/Wr3fjdfKCw0Nau0eB2U0YybKDJXdZ3bNgfwE/5BV2
         Dp6ymyqed/H+aGtpljUIyQnFL5qxpVVB8z0Ro/9HMAu1Wm//2VZfEaJd2dAstIOjtiEi
         Bjxgoymttht8Kb64t5zXNqKmlT2y4NG+ygzex4xU0eRcG+vEJP5ce1IHIZmpkQnmtDzC
         2Npw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
        fh=SktOLVlpUM9dt6G+b63+iPyvDHU2Kle1gWpsw8O3L50=;
        b=b9K4giiHoHolt1+LlW0GuviBoshnVwp/GfgUK/PjsFfRYee4gkW/zAwGSVeHAP+ID6
         asx5t0SlX0MBdu2X4lXjwh62O9aRgod6MTMW0T/Y8lksb8/haTAYlKFyWu6ZJCE2ESxb
         PPfqHKwLXECSTXEqt2C7ag+9byFBlEh6xxd1Ro+dUsSzZs/57MoJ/TU8hL6MUoaGvqnK
         pEYL/jmylc/uBOmVC19qdMvcAU+RctHSzFxOvSi5HWtCyDTlZu9MqYYKwbK0kVkt+jB/
         k3d87UyGxcDfDSTWRd2vJhQiGbT/UKGBzx7ESGLKgCuS4T0THzjh4RGCtSH/4zFqARZq
         +phg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796150038; x=1796754838; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
        b=lwlSuF4Yr3CBt3G2IqezRpgMbSMb4M2E+sYgy2ujLZMpqeLIPvh44TO95W/R/qUgD0
         sq2h0ZxAKLjPmTP04x8itu0izmae4r3H79gEay5PP54vxWTglfOgcZQhYS+F7T7ExjDm
         +UnlhqSCXzpi1wHS7+lbqUg7yQ/0ycgdbPkTWfHWIErVFytxatZyeKTh9Rq1NiV5MuSF
         02C3GHL3RA3BZQ5dfcv3ODzV6s7C5XZiylEXRtqR2VegPZiYrSGQupQeQJAbQzD5R0ND
         +MDa4kFmxuO4syC2ol490Q+j0NnXw2r/aQt2KvOUIGP1FdNt9JUFNdsrHc0q9vtet1jm
         rlXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150038; x=1796754838;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
        b=JrZ1xmmFq0U/HJ0qV/vTEi3ZQaKA66YUqCV7EA0QIuhx/6wx7o0VO79RdhmlROm0R6
         fE11P4CbVcW/ij3vVFXWirmBgWU+72RDzM7yi7ex0Cw9lzuLGEX/UvsSaU3mt/5aUv/2
         d8Z41K8PiJgoDGBF0poOZ0/yctk6YTWJdOWEQnChq0tRmeQ0QommI2fSX+kwMK0W+BH5
         4gjjbmgOMdrr1pmyP10CI8xw084UkiLezlcby2aBdqQ1AJjUgydM/+4Xzq2CTdFGKu/X
         BNnrqFGJVL2hjAmmuJH2E0oNS5thvXHXCVzgx/CYhf4xVpe+NLdq6Hq7Jk1GHQoA0nny
         E28Q==
X-Forwarded-Encrypted: i=1; AL+hErHAk8TXi5gvy1MNgbtq8Tt8VXjMjsXtbugB8Qe8vQZ/FSYd6oC8jm8aod6yth56J53XS5VCVnNl9I66@vger.kernel.org
X-Gm-Message-State: APuU4Z/dxTsEO8lBGPl6rTLiWhI86GjKS9k1h6UCR8ASxXj4NLmlqKlL
	SQqu8273MMz+sw3N3y97u4SHc/gHX5IB5xRVAVdmIXq74gYD0mrSK3lJ81JGnCOHXgmwYvch6HY
	lc3Gx9u0e5SZ8rmX60F0AAkwJaRp3HEI=
X-Gm-Gg: AZFdTZfFnsZPvwUTzPHGN5/3baFBWaEqRiFWaW1BXbF3axLB9AHyFKdtnQy9zO/f+eo
	e653oR8Rj/C6QLBv90PbGU9h5h2/dBntJExLSMIB52vnzPaE2k7DIUL7Xqz02VoSj5yO3Y74Bz+
	katdvc/PuUDu2ysk1YdMJimziuehXuPG+JPGI/d7C36nKF70MPeZQfg0++KRxWODxTpInOf4zIL
	SEiry25d4BCdtE00uvrFjpXEgPTNvHx+HTTofdR5e+hOi+T9OfRMhiyZwflZNmHA/Tchy+RxtX9
	Pe3klorD0SG26Wk11lvMHlWjymVxcIkkO1HtdP4woYS22zLOg7ga7iJfYJII89HnTnZOxAmbLID
	HGWsLT2Xll+jFPB64vlitwmiyaLNgu+IAKHk=
X-Received: by 2002:a05:690c:e1d2:10b0:8b5:35e0:62f4 with SMTP id
 00721157ae682-8b5d1dd6f08mr21146217b3.3.1796150037624; Tue, 01 Dec 2026
 10:33:57 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 12:33:56 -0600
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261123033111.2349160-2-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 1 Dec 2026 12:33:56 -0600
X-Gm-Features: Aa3M54p9br_xuffLYcZkUrnlvOgLyTJH_Cfg95cLx74BsMwT563Q-xAgLwfuMK4
Message-ID: <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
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
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Jeff Xu <jeffxu@chromium.org> writes:

> Move __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to GFP_HIGHUSER so
> non-movable userspace page allocations also skip KASAN tagging on
> allocation and poisoning on free under CONFIG_KASAN_HW_TAGS.
>
> GFP_HIGHUSER_MOVABLE already skips KASAN because user pages do not hold
> kernel data structures and tagging every 16-byte MTE granule on
> allocation and free is expensive. GFP_HIGHUSER has the same contract and
> differs only in being non-movable, used mainly by DMA-BUF, DRM/GPU
> buffers, and non-movable HugeTLB.
>
> On an Armv9.2-A device (6.12 kernel, kasan.mode=sync), this reduces
> 32 MB /dev/dma_heap/system alloc+free latency by ~80% (~59% alloc, ~98%
> close) and improves an app-loading OpenGL benchmark by 15-23%.
>

The changelog describes this as a performance change, however for at least the
HugeTLB allocated with GFP_HIGHUSER case this looks like a fix for a
false positive.

Since the 25c17c4b55de ("hugetlb: arm64: add mte support") can be
mapped with PROT_MTE.
Anything that can be mapped with userspace tags shouldn't have
in-kernel KASAN tags,
otherwise it would lead to false positive.


> Callers that access GFP_HIGHUSER pages through kmap_local_page() or
> page_address() (such as ramfs, pipe/FUSE buffers, kexec, and RDS) lose
> HW_TAGS checking on those pages. None of them store kernel structs
> there; this matches the trade-off already made for GFP_HIGHUSER_MOVABLE.

I think the main reason GFP_HIGHUSER_MOVABLE skips KASAN tags today is that is
because userspace might use tags and has nothing to do with not storing kernel
structs there.

> Generic and SW_TAGS KASAN are unaffected.
>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>
> ---
>  include/linux/gfp_types.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/include/linux/gfp_types.h b/include/linux/gfp_types.h
> index c1331bf0b239..bb54c7abfb02 100644
> --- a/include/linux/gfp_types.h
> +++ b/include/linux/gfp_types.h
> @@ -376,8 +376,8 @@ enum {
>  #define GFP_USER	(__GFP_RECLAIM | __GFP_IO | __GFP_FS | __GFP_HARDWALL)
>  #define GFP_DMA		__GFP_DMA
>  #define GFP_DMA32	__GFP_DMA32
> -#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM)
> -#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE | __GFP_SKIP_KASAN)
> +#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM | __GFP_SKIP_KASAN)
> +#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE)
>  #define GFP_TRANSHUGE_LIGHT	((GFP_HIGHUSER_MOVABLE | __GFP_COMP | \
>  			 __GFP_NOMEMALLOC | __GFP_NOWARN) & ~__GFP_RECLAIM)
>  #define GFP_TRANSHUGE	(GFP_TRANSHUGE_LIGHT | __GFP_DIRECT_RECLAIM)
>
> base-commit: d12eccbcb79a4fa35c3aa588eb79056af62eb859
> --
> 2.56.1.750.gf70dc682cf-goog
