Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325114;
	b=RcWeld/Qx3Zc8gjfvgtkAeKkM8EtbPa2JjCMQ02FtvXfMqMEgM7JsSV6EUafMV1Kmird
	 NlYLPNh05Eq7xqgVrJLszqrcmfo3OgkPzzXKA1GbsA3M1PkCflPLqcWhZiOcDHL+7TrrO
	 lErC3OJyat4yfS9C4Gb3ZhElr/HLsyvZWqcrilRO5dOXMmV1CN8Q1iK2M73qfvU80DmWv
	 Po9+Yd9e+vsqVATcHASYSTdogdGIvDmCYWzCnod3Y8FXBvZO30AtYqZE0PKscab2GI9Yr
	 pwkJCVh4PsmdgQK7PRydXSgnKTwYa9PGIDSfeA1bliRAvcLdeiDsLtQ5iFQWQjPDsMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=;
	b=c5YsFTfp8sYtHqHak9LZQNLnXpBAcx0tbEYWFjJmE/jSlRA1rzvi4QDDU/hLFrAwsnkR
	 Ehzy1x/w0n8GS+EOS1jp7IP1Olsmw6sogEhWltDOwbtcEvkBYd2YL8gJbNUoAHCgXz0rC
	 CAEeqpJwZEnvaGnVsw61xHtvJ3y+y36sk2I3S4edqwQ02imwtw8tVDC0LAOcUZozF4lU+
	 77YWoiMmBtvW5htZd04qwFbBVMW7KQv/B0V1Vw6QgiKn0XbnpeciF421C7AG2eUcf0BJs
	 X4AWWjiJFh/vFq60Sfvdz2CXDtOybQAv7eF0aMWxdfPjbL42vEg6cX395Fb60MxRj/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=OJHQi1v9;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66E560A261C
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 19:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C66E560A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=OJHQi1v9
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b43d6c3485so17592a91.1
        for <linux-rdma@vger.kernel.org>; Thu, 03 Dec 2026 11:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796325113; x=1796929913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=;
        b=OJHQi1v97yujZTcwcQ/6C7KQWQJFyb616QGWH9S8KlTseqv3h/2WM8VkiluXszzrWY
         g83w2uPfCouuiqEY7TDo22ER/z/RxpHg7SZhu2teQcGt288dO0Ar8fvs+iutYz0HYFu6
         V0QNvOdeZ7VrNLlpMtu1LeaimQONuzyMoisyo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325113; x=1796929913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=;
        b=I9KNV7+jd62LvFqR9nd2G0xPMxgXdbjus9awHX8S5mL9Q94tTNGVDX7QIx2wv0/fdn
         OaLAxTjyuY1RgmEAWhUKES5Xab8bR7CCHH/AzqIDTsbusEdWIKoXyRa1S4pX3RIXVhzE
         1OZQdz/XOgQQ+BC68dtEGkv1KuzmBC5ZD48AgDcqnHCLvAkwftVX2mVpWMzul8eAuFtf
         I1AaMk3p/dooz2oL7Mq4IOHPS7dq5ui0aHItJbCPEAZe92FJsVLQLWfIWfGkDKv+o4Bs
         zPSG+1yxz4t+mdVZ5enp019IOUTUBgNTbBuxCNmG404nwLmG+zMIAAX42EJDfuON5BHm
         hp3A==
X-Forwarded-Encrypted: i=1; AL+hErE6Ysa4cFVmtutCnOM3mUnHKJehUQH6zuz4eb6jqU5aCq+t7tz78AxaUMW1cfynXA3FF8WEBAk6Qif2@vger.kernel.org
X-Gm-Message-State: APuU4Z/wKOiBxHvLsWE9Z0HsRvFtScXssXMt4xWK5JEn+smGFmbxJxVm
	6IC1sYZNnQUjY/zQz3JhKaJsLuahK/s26QgmpXJuLwfPp8QAicTvUOpgvVnLpKr2Xg==
X-Gm-Gg: AZFdTZdYUeDiCofmIi8SmQnRNE62AwR0uMsWOW4nmEDUY8hLzQMEsUtruPf6kW8zWnS
	PlxqP3lEEK2AgrpYQyXrKOh9B+7xR8PAtfPm8dgewqT/SaI7R4SzoAG4uTo1bhjX2z2a4MwcxAq
	0orlhIe+WVZGpqqh3n/sL29RFej/BW2JiduWqk/4OyPq9Q66SKg5sSbtIWjNyZuApQFBgUD1tpk
	X2w0zdbfuE8GS0Pl2QFfBCVgvdmegW45YYvJa9vK/A22j1FcRSqdks9ocreifcm7YIeEetu4nrC
	zoFVeG5q7LrrBAabVouDAJytC3Mdukf3M7YvOJlvhB6e5P6xY+3YUuJFsJuLjKGdxU3/ZqzT8wZ
	TmFNmrws8r3ClPzlsUHzRArUesUx67D4NxW7UHm+p78soQekPuFvrbB7jPwv9zH9AVJb6WTIBLy
	GX94DKqhn4bevYw9nE+EoBU0UsPh/XL4ChxTjtv70dbAMGzPO7OvD9iPdVRyhHGWSyqXXZlUmL5
	I2ZSGxRvyWtmZSW2wvnkw8nsjfjVaF83S9q8muXEIVeCH3ubD5jGFQX6zJATR8oM2AEitsa/Tel
	gTCzuphv510q0LGvoAvKiiWnSWJ1MOoqGmmlyo/jH688x+q0Ie9dOesizHUpAi3oiMuf2Q==
X-Received: by 2002:a17:90b:1b02:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b5ce2acb97mr3990474a91.5.1796325112897;
        Thu, 03 Dec 2026 11:11:52 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5ddc732b1sm92256a91.16.2026.12.03.11.11.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:11:52 -0800 (PST)
From: Jeff Xu <jeffxu@chromium.org>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Jeff Xu <jeffxu@chromium.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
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
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
Date: Thu,  3 Dec 2026 11:11:48 -0800
Message-ID: <20261203191148.331955-1-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org> <7ed1f755-5759-4b5b-ae00-a814f16b7903@kernel.org> <20261124195455.164425-1-jeffxu@chromium.org> <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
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

On Tue, Dec 01, 2026 at 12:55:53PM -0600, Andrey Ryabinin wrote:
> Jeff Xu <jeffxu@chromium.org> writes:
>
> > /*
> >  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
> >  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
> >  * free. These pages are meant for userspace data (e.g. anonymous and page
> >  * cache pages, DMA-BUF, GPU/DRM buffers) rather than kernel data structures,
> >  * and tagging every granule on allocation and free is expensive.
>
> I think the comment should say that pages which user space
> can map with PROT_MTE must not have a KASAN tag, and that __GFP_SKIP_KASAN
> is what guarantees it for these allocations.

Makes sense. How does this updated comment look for v3?

/*
 * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
 * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
 * free. Pages that userspace can map with PROT_MTE (such as anonymous,
 * shmem, and HugeTLB pages) must not carry an in-kernel KASAN tag,
 * otherwise userspace tags will mismatch page->flags and cause KASAN false
 * positives; __GFP_SKIP_KASAN guarantees the match-all tag (0xff) for these
 * allocations. Skipping tagging also avoids expensive per-granule MTE
 * tagging on large userspace buffers (e.g. DMA-BUF and GPU/DRM buffers).
 *
 * Security impact: under CONFIG_KASAN_HW_TAGS, kernel accesses to these
 * pages via page_address() or kmap_local_page() use the match-all tag
 * (0xff) and lose HW_TAGS out-of-bounds and use-after-free detection.
 * Callers that store kernel data structures in these pages should not use
 * GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
 */

Thanks,
Jeff
