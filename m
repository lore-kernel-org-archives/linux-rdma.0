Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796771464;
	b=Oxbbw3MUggCuHsTFhuTaVYcng8ASTQGR7w+3ppmDZu/OKUG8m3Cekbq1kZRoNRCb972j
	 LlyfKT2Fw/ba4q38ixfpUe9KDFgBkNHsKY2minF81rpL8iflqQ+Ip1i7iFifM3ihmLdsj
	 PRXSREFrwS9KZbx6NeUQ7wTKikewOPUseOBOl/9isZKODgSBM3O5DuX7t22GOB8Ro14lH
	 MABF3P1xkhEcwmohpxjzWiRwTyIylEu2Rs/wMGkYqxTOU5bv+fRoO+JOv7bgnY0rIAab6
	 EbnNXBNK2TKf6L0lUfk1zPMfNC5y7ih4DfW/hK5QkzDHgud+7dXnlJTwnDQrritxYGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
	b=aav0Xo8d3Z2bl//44Na/dthylyh8GZpJcHXfVEUVSEXQFTa0t12jscEwIYTyp/Hh7ih2
	 7O+0TnL2cdmH5gUrZO/rr4HJWIGq/2liROpF6W2/PFZPT6mP3/8zRcrMvCaXn7OzJL6l7
	 ++fUFCwB/A3zBeLkPai6cCaZctbch8FoKAOYgsbtihlBWCdjE/o5W9xrbpXNEhrKwRxRB
	 6a6SXS8JDt3Kw/BSOe1fYcXfDSHvvI2hgPLdMw/goX0uUUAa3UiDlI5PQdJwW5+uJMm9v
	 l6ahauecGEdcj/tjIYJ83tIMdpcQrTkocW2+45skQvdvIfws6sbcSfcE1cD4VQzcNoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bwwn2M86;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFB3606A32F
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 23:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECFB3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bwwn2M86
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-677d9c68d09so54286d50.1
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 15:11:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796771463; cv=none;
        d=google.com; s=arc-20260327;
        b=rv1kL7b197hsmhnH9UdbbAAijjgN3QdKDxFSZpAr85q1l6kvW2x72Vz+wBuJwjv3Yq
         XqABPo0+bdeG5PsnvQf5extT0SxXiADWiWig7HnZW8GBFsnvL6yMkX1MHW82DtScGglW
         qfIukMSq1crAovExTDOXqp16Rzmkt6ZVN/ucj06hC4TMvp5LGhrNCMKSCCnzecrM7ZYQ
         agbopQxqanFPGPryeaMP75+8z9W5fRSGv1+cBEOgUXSNw8aEOxwCVLuI26DJMYvs73dj
         hD+5v4xDrggds8XsiVjuQEewQPwnydRsbnO1D2EAJsd+rbcLSsz7AhPUXvm5iFGeBmMu
         QssQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        fh=smFU3qB9h9SS6qJPzl5roBuRusXZ0LVPzhpEgypwlBw=;
        b=op++yLvHJOzkTUGVJQVGYMFRkHvFH1bzpqNhhZJJuBGJwOMAQL8jkOdwRo1bwyaa6H
         G12/FYKw89tc61YgoHG2RGbI938Xd5BiF5n2PyDPqq1rPnWi9pCaN7joQH3+Bjb7zCOG
         VTIITOxxQ3i6x66Hmr1FgVS23wci7+PK8R07RqiruNokBFf2EeEOjwfrI9fc6Z1sfiOp
         NCYwykjhK7oMgPrx9Oft+uXQCAR9iS4zrPCREibgjvVVbYCoi6nWV9gF73+wks519f9T
         EvjfQlyMvmKt9HF9G4AU5LQ86wae8uxEYNqc84uGiL3Ayjo2VRhK3a9ULgvn19WGIJet
         atzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796771463; x=1797376263; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        b=bwwn2M86vSDCvQh/3jE/+M7LWr9EEZlolExBtSE+1Xx43mqtdMHhPKcudBx1I3qWEI
         LwzjbGcnkf65MDvmdglil5/Qs5enUXZlq63NrpwxyKNJVlNvj+l5fMfqS8d8YQs7GuGy
         a9JHoV1WeQzn3hAkvSIkyC181S+IMSe+jY8N4iBSEXxR/RhL/vzP5sY3o4hyyLN8aHkC
         qYPeUiuA49Pp675zfKB+sJZVNHoCNtU7of5lydd6C4isQKOcgU0CnYNsP/OvCm9qdRb4
         2UmThBlmlDD16AKOhHMqtjz4XnpslisxS40V5P9d9z24hhm/Imf3W3cdPMusk2IB/7ub
         NJHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771463; x=1797376263;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        b=i14jcsxlio5Qe75gCNNzztEOuHYOyYELxtCkdLRuswjdFpzfYfxgYxmhvPBzKDPnKk
         SDYNTm/k+GZjvV0MRBIoSZMz16L+1JjqK9LefREWOM///A+cKhjfaAp5NFkqNAjuD4d7
         gSvchZH3IMjsARwdGY2P/eAgPg+CIHJBkCAXkA0ML2ibQy329qfzxTlbnKtW4fRgR5C+
         kdCX93yMUH1jtqccg8x67EkEGbHi9YuY0QIm0ECKL1vAdGJN425G28t+NpTb1MeKJ8LQ
         Gi6BiMiJnTbMegVOznKmgPAwrTVzlA85wrX6AGXe2N7jO4i6hwVbMr1+5dNgaw56+RgX
         1/Vw==
X-Forwarded-Encrypted: i=1; AL+hErG5VvbFFRmVcvpPnSiW6shjWHtd5Ckk2RD1jhNO/I82+NRV08QbodTms+maBuqA61VGJHuWK+Eulhi0@vger.kernel.org
X-Gm-Message-State: AB4q+uGvGVR5dv8Ui0rwO20u6FQLMJJ88aMveSclMGPKXp/Gb761tn9y
	nshxBsIfNZ3Xza+xSChhn3foxeoznTvKwsLSy4lpKuMMoY85fdWjPgpeW40xGxprob/qJsfE0ws
	R3fE2SK6CJqTvQ1sLjc2kz5bpI65a3/A=
X-Gm-Gg: AZFdTZeVkshoMPn5miissI+wlllECEcbofQspTKRt5A27CiSlxWPeQCacSwqRqTeIew
	/OySs+nRBfM2fA06oebEq8sL0x0vo4Lg5ss6iUn36NSF/38DVr13dIccC2q2AIBUPVJbrSNCcHq
	AF13MHybbIy56D0nIHvVgi7icZ/B5S3aEMP7QRb0lzRPDXC6Ln427yQ5N66uuGu8GdwY+npCyLo
	LhymvERL+8yfB8gCdrDAHxxtuTfJbR72fVWz8Ex5Dxd1X8VZsYPYXPthtggPUUCRMJLxAbxasi9
	cqMZUcLSunF/WkWgjkLsU0fLO526DZOw/R45p6Wq4VJDZ1qx9LyoRxfylfqDMzCSJ1UTxa6PGaX
	p1I/zyDm9aZuo+xFsausSCYlS/G51GfnEdoAn
X-Received: by 2002:a05:690e:1389:b0:67d:b1bf:c41a with SMTP id
 956f58d0204a3-6802da88a6fmr652754d50.3.1796771462871; Tue, 08 Dec 2026
 15:11:02 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 15:11:01 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261203191131.329097-1-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
 <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com> <20261203191131.329097-1-jeffxu@chromium.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 8 Dec 2026 15:11:01 -0800
X-Gm-Features: Aa3M54rfVO0mWUrlSnRprW3KC0qCsK2Vg0fBzCWBJxV3znL3p5bdPwnKkgTBaho
Message-ID: <CAPAsAGy_yvpv2+qZw6ezV4f95b-JdrcbW51=hHRe17+UBTOq5g@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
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

> On Tue, Dec 01, 2026 at 12:33:56PM -0600, Andrey Ryabinin wrote:
>> Jeff Xu <jeffxu@chromium.org> writes:
>>
>> > On an Armv9.2-A device (6.12 kernel, kasan.mode=sync), this reduces
>> > 32 MB /dev/dma_heap/system alloc+free latency by ~80% (~59% alloc, ~98%
>> > close) and improves an app-loading OpenGL benchmark by 15-23%.
>> >
>>
>> The changelog describes this as a performance change, however for at least the
>> HugeTLB allocated with GFP_HIGHUSER case this looks like a fix for a
>> false positive.
>>
>> Since the 25c17c4b55de ("hugetlb: arm64: add mte support") can be
>> mapped with PROT_MTE.
>> Anything that can be mapped with userspace tags shouldn't have
>> in-kernel KASAN tags,
>> otherwise it would lead to false positive.
>
> Good catch, I agree with you. I'll update the commit message in v3 to
> describe this PROT_MTE false positive fix (referencing 25c17c4b55de)
> alongside the DMA-BUF/GPU performance numbers.
>
> Should I also add Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
> for stable backporting?
>

Yes please, add CC stable and add Fixes tag.

>> > Callers that access GFP_HIGHUSER pages through kmap_local_page() or
>> > page_address() (such as ramfs, pipe/FUSE buffers, kexec, and RDS) lose
>> > HW_TAGS checking on those pages. None of them store kernel structs
>> > there; this matches the trade-off already made for GFP_HIGHUSER_MOVABLE.
>>
>> I think the main reason GFP_HIGHUSER_MOVABLE skips KASAN tags today is that is
>> because userspace might use tags and has nothing to do with not storing kernel
>> structs there.
>
> Fair point. I'll reword the commit message in v3 so the PROT_MTE
> requirement is stated as the main reason, with the per-granule tagging
> overhead as the additional performance benefit.
>
> Thanks,
> Jeff
