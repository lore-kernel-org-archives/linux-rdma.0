Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325100;
	b=KKVJrldEPij2W7fuyRlUL0T8TR7MnnP8w0YomXLLvcnvCu1heSbuE2gEGbvWGzyMt3vz
	 n7CSkgzNvhjF+LSzoc8/85no3uiPet5p9jAzexWxCAX7HP4cSUFr59wBkGxl6PUjcQ8W7
	 APygvDvnPv32qPRIi2dGQOlCMq6ErEq0rn/9GJdO71rRlc3lldHFQ2LGWzmi6QsbFWwbv
	 uQFfooUiGAjhbWtkdJR3N+CnHhmSHwJWeWVgEnX8jbdDOV3VKDEYpDgAzfRWGdjX4sU89
	 UdpjWhiBgolyEEeCdhyo5p+TqhbwodDUfAThAwbNAKXhsf+MD7lb0K96xgtxEnPt9Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n3XsyWxBrC4QRIgRsjxK0mxa6iYV8x+WdpJHqHxwlJ4=;
	b=djzkmylPBHUPSlML7Po7F1QYzDXCQVZMNEZ25+rhgvbYpvFJP9D0OIpvIBBvfO/iOcj1
	 sQL/rDbbBj+4FSpsY+cRWVDgTnKSfD9MIuv8Xf1ue0eEqbm1sNMuaqkXeMle1e5/IFXDO
	 wrMmD5KTDWZtq1Fnso6+uyC4pYod31elkquZab+CZD2S/N6tAuBHDzJ+D9GChuvEL6WdD
	 Iw+C0OFGZaBavEQPp2Vzo/YYRa1oUEzg8AE/HNIxFmoZLAopWjcYdXTulJOZZ956CW/lO
	 nEBrbVUxIYEHrdgSpgMISSmJ0Vm8fx29iaWnD+E5qSjs1Ix5NtDPaOjgyD/MDJ0cEXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PsSJSVFp;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E9660A2612
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 19:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E9660A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PsSJSVFp
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b403511a3eso22138a91.1
        for <linux-rdma@vger.kernel.org>; Thu, 03 Dec 2026 11:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796325099; x=1796929899; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3XsyWxBrC4QRIgRsjxK0mxa6iYV8x+WdpJHqHxwlJ4=;
        b=PsSJSVFpmnEkNoAn3UXKlNW+i9gh1Ns70G7gufHpG+ZqBt/ApoBg/2ZQs0A0i3VYJD
         3k3zI6RNM3S62YXeBNuduBD+FnU/L9C9KQYKW1AbZOIM6uLTK83YSHVbv0W4meU+9+fy
         dEphAsXxHUWSW49BcoFMdLPjPV8W/bKQEHqeY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325099; x=1796929899;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n3XsyWxBrC4QRIgRsjxK0mxa6iYV8x+WdpJHqHxwlJ4=;
        b=VRuoNBacgwSWPMyGBib5H4ePF28TgH8KEXPDCenEYZEqz8Js6AMIq6Cjyy1XH8zYlU
         tLMOsP1aR3EXN4Ireqv62u9wzazLt0ZW+dYbfqhl9CY7L64YFDuQmaUtIM6qBbiG+enX
         hF97BRHtA3uPAGia9RwbmLK/PUdFAMPz5M6nT2S5/oOi7j8Mlvz5vQnSY8bMukRY3VLJ
         9uu/WiA74Ts4rfiN3KOWVokUSErVg3yE4PmVaQm0ShUq3opnF+wfVakMjwLnYhAl3Ylr
         M6dsBUFlZq+uefzBrVAVvG725/am7W0sowHmGZYqr/m6bVBoJ06JiHRBlhUarD8cYS3R
         vROw==
X-Forwarded-Encrypted: i=1; AL+hErGLG+JSwr5RA5weryN64EkS7trXJsBcjI0vKaWNiqF+qnmWhwKsXIHtAWNCJtw0EQHO0QcXHEDY2y78@vger.kernel.org
X-Gm-Message-State: APuU4Z8IUtBK/I5M93o3G9BlHI6gMM6LYqkIH/dxxKtTEzdbR/DoaybM
	HQO6XGyAr0YPVrGqHj88JambeQR73fXxZ1Bw3HAjjUprtsJzfGt93IaPkABNWZ/A2w==
X-Gm-Gg: AZFdTZegzWjcbRfg6vH2GYcn16SKFnUviPJmAHyCIKzYJVGEalV5bxU9imcMbKkigjJ
	3iQsCxPY1XCHO6Jb2fZQvv8QFrFy9GaVirYu5YbxC49RnmiuZJ7ATgMKB6hX6wsM1BfFQ+WklVQ
	UVbg1EgXBz5NMoxoVJE+sZtjwxDA9Sj9lZw1zZiy5eqGTm6s4+yrlENsBgLUZFTu1zMyw75S/3I
	oChxAEtZl/LBjw5raYMS5+YprUQZBFb7kK+WQiBR2+eAqSNUpRRtQI2b1BmIHzQ9aEj26DFPwvi
	gfMq+MoO9y82qFTiWtClksnMKZE8jx4roo6Hx5WYLb/Ji6ujEyx3RDPwOLD539SedQgF3FjTpdV
	K9omVhTA0IW/LcdiG/sw+WHop3Ilcfx33Od3UvXOLqe5EfHgGMuthOtiPr0uVJpfeluvnCxvPI8
	goCPOIoibd/FXM6gxTsmiYQRm84rsPEQIy0xxI/R5C5xiN8SwvUsz1n0f94f0UzVrCwfUCkY14A
	eOdNwahp2AtoliqQeqyp8TJ0JH0Zg3VpLFIL/9GI939hSvAtIo8XVM6roDOdZsk2v4j67jkQAeX
	6julEYW7LAOR/POXiet/oM6KaoRzeVm0pqR4jt8otr3Y/Md3UiK+gELM+Bjk9fcw52Zhuw==
X-Received: by 2002:a17:90a:dfc7:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b5ce128adcmr4517988a91.2.1796325098852;
        Thu, 03 Dec 2026 11:11:38 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b44b73b2b3sm34571305a91.2.2026.12.03.11.11.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:11:37 -0800 (PST)
From: Jeff Xu <jeffxu@chromium.org>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Jeff Xu <jeffxu@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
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
Date: Thu,  3 Dec 2026 11:11:31 -0800
Message-ID: <20261203191131.329097-1-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org> <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com>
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

On Tue, Dec 01, 2026 at 12:33:56PM -0600, Andrey Ryabinin wrote:
> Jeff Xu <jeffxu@chromium.org> writes:
>
> > On an Armv9.2-A device (6.12 kernel, kasan.mode=sync), this reduces
> > 32 MB /dev/dma_heap/system alloc+free latency by ~80% (~59% alloc, ~98%
> > close) and improves an app-loading OpenGL benchmark by 15-23%.
> >
>
> The changelog describes this as a performance change, however for at least the
> HugeTLB allocated with GFP_HIGHUSER case this looks like a fix for a
> false positive.
>
> Since the 25c17c4b55de ("hugetlb: arm64: add mte support") can be
> mapped with PROT_MTE.
> Anything that can be mapped with userspace tags shouldn't have
> in-kernel KASAN tags,
> otherwise it would lead to false positive.

Good catch, I agree with you. I'll update the commit message in v3 to
describe this PROT_MTE false positive fix (referencing 25c17c4b55de)
alongside the DMA-BUF/GPU performance numbers.

Should I also add Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
for stable backporting?

> > Callers that access GFP_HIGHUSER pages through kmap_local_page() or
> > page_address() (such as ramfs, pipe/FUSE buffers, kexec, and RDS) lose
> > HW_TAGS checking on those pages. None of them store kernel structs
> > there; this matches the trade-off already made for GFP_HIGHUSER_MOVABLE.
>
> I think the main reason GFP_HIGHUSER_MOVABLE skips KASAN tags today is that is
> because userspace might use tags and has nothing to do with not storing kernel
> structs there.

Fair point. I'll reword the commit message in v3 so the PROT_MTE
requirement is stated as the main reason, with the per-granule tagging
overhead as the additional performance benefit.

Thanks,
Jeff
