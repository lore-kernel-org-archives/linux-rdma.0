Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796151357;
	b=YLzfl9bXzfcUTshsCeooYQm+rKBRVDNs38ywD8Xg2fqr/QGEMmgktw8CcpioR6ndYn+K
	 CJHw2nwv5xoXZafzcn1/QwJV2yNBMC/txZfI8QbzM/0Q3H4NwQQRKxyp/2csz6n2jfVHB
	 PddB4cG51On0jvJT+D9+xT54ZMF56g/nZSZreJvHZklfDgMRIgGj1OW8EkUHua4kQ3MRR
	 TH4DLqUS0Mp87OTOfA7McAOm55WsHP/tcIXmjSUgieL4gj0bSGngW1eW7C0RjaMXvR+5i
	 MPNzBIxLqiZShLmHqqSSYJ0k3sGzgxAVqvYCfFCzEuvF6xiz2RDybVgTKOvc98VTWRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
	b=ccTwbHwVoFJ33DQYUxtePF/04KAXQ77pfqNd5NvT242CjaixYkL8skQxlcuAT5i+X598
	 BSq/gg+mxS6JWUZyMjRoYEF3EAq6noArd8Np8IEBDb93oNEhaoArZHr5itgYqzhwiuDYp
	 SKRGlcbMtk9G8tgxpcU/ZTwlurzKwduoNpFCrhKXmGtT6NHsTwgyfb9IDKi9f4v94Jcuz
	 6/mHKpWLeCIt73ucImdvrajXosbCxH3ky+Lgg9BmQODv4vQuek8fZL4Gj5oO8KrxiXBkz
	 bxJrKtJvAPDiK8V6Btvc/Xx5d+Jmayn4ch1dWp4LW7HDOmpRQ1UieFhz6o2VX+IORMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7hAqk3W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AEB1606A320
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 18:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AEB1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7hAqk3W
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-6de0079fe11so693108eaf.3
        for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 10:55:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796151356; cv=none;
        d=google.com; s=arc-20260327;
        b=DwknAds7uSBYDdBCmqSM0X+zi97Ifq72FM6c5ynB5Db7QJH/NeAT0tUz1yH6JiMB/A
         kadyrqehqFk+BA/j/93Q/6XkS9dOHmFyTQXqyg5gGM8Mtqg/uxtNyC0oKHspwCpfZ470
         wbyFMsyxGOhgA6V82HpjLHbkXvIWTw/eQjxouxA3vdtQgl7IExUrQZ7lE5bcgBAgeEbA
         y3LLG3vfWw1gOKezrt2+Skmuj577mq6NF0ty+3+Y6gjGItjlI2M8TJaVsGVu3BAazuTh
         GJYn6ssGAcBweo4D7QtpydWVpOE5mJxg16qCnY4FpiOQQyzxc2qJQgSy/iRRFQ2UDOf0
         xU8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        fh=brt77yKs7uQ32mOAwutQ9KPkiYxqVq2oDXPLWjX5tQg=;
        b=kdH81L/MCXp0rgz8MIC3GqXZrBpZ+VARwtrQ2X2JrnM2bV4lB4OQOu5M/RC7S7cShx
         j6YUC6kgkPuZvMLg+AcWRpfihg46yT9EFkt/KDhdbbXyTpKSeycbPq2CgilIARmiXKWE
         cVi6PyD88ybdicu0O1kk+FqHOS2DrJZY+hastdUfoypAs65oolE1HfqfQ6M3jatuK1R/
         7SJYrH/nSj+R8hNdRqva6ydL+3jULSydyg4EAJpgGL+9h7LDVdQNtjU/ePLzqU4C90sL
         G/bxAA97mNtryhyQdrxxob0ErdigF6Qc8CcBGFoWyQ5GgbTGNaxQtrPzxQaJ5OMzFapm
         SbKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796151356; x=1796756156; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        b=T7hAqk3W7e8zQVM10weiOwgHnsmJWCv0rNtvMAhE3ql9Md5BjgAEXca0+xkcGZippr
         oRR1GeV7mSvWK7tm8Q0r14ROyYptK500PAw8qNRB0TUoC6x9oJKIkJfu92VRqobnJee+
         /9f8aodJw/IwA7cbOf2O+fpybX+5QuI1J1gRhcOADQxT2BNO/sREYqS4Y/J54IlrEjnM
         drt2YwcKxrkKUuT+CLAki+O8Faz9NSsUoXsJikUyWbd6Nt0dp6gEDuU4jeGngUvmknLc
         0S3xjJJufAPTCaT+82S0GImrr12jU6KE238PEVfyZyfKFndSQQ2U97Mw9CFYp+iwJSI5
         e15g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151356; x=1796756156;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        b=U34WGO4Xj2Gl6/SADT4wi7m0opdmq5uVLI1d5fPWLsq/hEiwK0ahHjhnqceicQGWNm
         2dp8oKNCyiBAdKNk7CKFc/G4DErvfKqRpGIFWMcfqKoOksWkdLGHNyi6rmW9dIzRN0/R
         0pKejYpRO3lEJdfOZsq+ynvD7RwPjRXQNP/irIlV7kj4YnI1mcTnAla98B8uSXyUZpbG
         bOCjFCVPbCdQfDzTT7fjJJsAe/2Sq1zKU8iS3INyBtomO/MiXFOjgwf+wvr0nptWvz93
         E3jd5Dw2QGoaDSpjnY3fvXjkQzBGQIJrZQ2m4YCK2KEB/KWKlqG7B2QKHtSZ0tdYUB9w
         qhLA==
X-Forwarded-Encrypted: i=1; AL+hErHsXtFOuiI86Stn3NCbTwgQVAsU4Dc/M4GbR8GvMIXxOqpfTDYr8uLmBgb5na/1Dry4A/sarF91avus@vger.kernel.org
X-Gm-Message-State: APuU4Z8yvFGRa8tmidJNHP8/iByGG4At+06HN7wHP72uB+d4WgwJh/oc
	hooQxxz/Hz4667fERw6Eq7b9jpdAiHF6r+YFEJpcymLwvw/r5t2r4yR1dPm8KyTVHsmm4Priw2M
	nMqfJF9u7ClIc7qcuq71ylHQAS4VubJE=
X-Gm-Gg: AZFdTZcY1ri5puSorSYN34X7vtqwFegJ3zwhOsPZgDlwIiF8SZYdoTmkTdnrmLrx/b1
	P+aCH9QIcio/lQGbuMJyaYLqji9SEhKQLWbpDayWrxrN+Not3Jx50upnO3adUtkIZ6NHEnKsBiQ
	HzJrNcgd4VjUbQfTinlVWbx0fZZr6x8Rtz8Way53CyPcYwxvKAKHOIGjGDk8Bq0izvyDcHM9i5X
	rqCCKfrU+XIL1cEDUAXTSOcgGOCQE1byCABnnUNCudV3K1jmKNJYVXilWq9gE0lra2ffaPMxovS
	qgF7dXqgFe0hD8erW2csUiVgSJTeOYcB0MR7nWhEQ32SquVFDrlru64GeApWrEZuyJJ7Z/pUOmF
	4+2GdEYWdbey9Lq2V2rDIhB0QU1abijSJoYU=
X-Received: by 2002:a05:6870:390c:b0:4ad:2118:4adb with SMTP id
 586e51a60fabf-4bc82489bbdmr54971669fac.4.1796151355939; Tue, 01 Dec 2026
 10:55:55 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 12:55:54 -0600
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261124195455.164425-1-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
 <7ed1f755-5759-4b5b-ae00-a814f16b7903@kernel.org> <20261124195455.164425-1-jeffxu@chromium.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 1 Dec 2026 12:55:53 -0600
X-Gm-Features: Aa3M54q9-3Xh4QgXuX7ZJImq0amEEH8cY-yf3T-XQ_XORccaZ2OgjpCL5nxaaO4
Message-ID: <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>, David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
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

> On Tue, Nov 24, 2026 at 09:10:53AM +0100, David Hildenbrand (Arm) wrote:
>> On 11/23/26 04:31, Jeff Xu wrote:
>> > -#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM)
>> > -#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE | __GFP_SKIP_KASAN)
>> > +#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM | __GFP_SKIP_KASAN)
>> > +#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE)
>>
>> Can we please add a big fat comment above GFP_HIGHUSER, explaining why we use
>> __GFP_SKIP_KASAN and which security impact this has?
>
> Sure, I'll add a comment above GFP_HIGHUSER in v3:
>
> /*
>  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
>  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
>  * free. These pages are meant for userspace data (e.g. anonymous and page
>  * cache pages, DMA-BUF, GPU/DRM buffers) rather than kernel data structures,
>  * and tagging every granule on allocation and free is expensive.

I think the comment should say that pages which user space
can map with PROT_MTE must not have a KASAN tag, and that __GFP_SKIP_KASAN
is what guarantees it for these allocations.

>  *
>  * Security impact: under CONFIG_KASAN_HW_TAGS, these pages carry the
>  * match-all tag (0xff), so kernel accesses via page_address() or
>  * kmap_local_page() lose HW_TAGS out-of-bounds and use-after-free
>  * detection. Callers that store kernel data structures in these pages
>  * should not use GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
>  */
>
> Thanks,
> Jeff
