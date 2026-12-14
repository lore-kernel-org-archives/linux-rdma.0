Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274590;
	b=AgzJSr3dLn1t1JI7TV7HJSFz+T9eq8u2F/5LD4T/XQc84a+EhuDTBRlMbOArNEIZ0sri
	 OCHeGynId7GfOueNBlF9kZA1ualOLvSVZfw0rthovzNfvuaMj1QAWxMLow+jUeimbgbAx
	 dq1yg9F6zzeEhp7FXm0q2VpK7+/EPURF1C+UczsYbcPleAWQ2g16UKvAja12WxImj39+G
	 8KWvvg3x7ea1BiwXhIrdQKQQFPfZknADDtVYN2naX37Vp6CAnIKmP2c4COtXsUu9eKBBD
	 Z1G/NFnG/N1OAX3/NVD5UeXwAOiIXdUOUz9HsJMv+i32lHneNUgZQEH6VlRrLb0awJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
	b=eGmCf1ACsCsrnFqghOFDjsDSd4qn8Jk3GaZzXmstGS5lslqUJ5vVnIPAEivVtctPizZn
	 MGxA7iBgPxLVZ2KzScp3LkzxQncLeyF6Les0pNgoaePOzy9Bw+VkbpfOthr9lM5eZIx0E
	 mbem7NKrWV67qGyJRYQDoDYZQ+We8JYRG+Bsfs9uKzG8Pn92Vu6JcdA6sh3SpNDbiFxOE
	 dN6CguWqMjXjvEY22oSBT81rBcIHU/4m1yQdL1MbsfwCOD+QY23FCTybQVqQbIrghAwdp
	 ic5NIsopRK0gINfJqVaiJn73J1xCDjY4cX8u+7jPl9I3N8tGH694/kiov7xMrftSjGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QW4F8EHp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6951E606A68A
	for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 18:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6951E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QW4F8EHp
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b522b07010so1249507b3.0
        for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 10:56:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274589; cv=none;
        d=google.com; s=arc-20260327;
        b=nalLeORoZh4jzHKRCkH23vzjPd0DxtTwUdD9GLOFVAX6JjIq14mptlwEOHPS3kJeDc
         a9Cv+H6iNPbgT/vJka/SYrXQRWRMfleZpVJBIeN+Td0wDWk2IwPHpvDYP1UhqYfgkUmG
         eeBeS9gA9y8pdl62+9tmg+ucPYPoofAbN5a37SWkVt7JCj8JKTTXC4dOWcMNFKqTYX2f
         iAptskKKhqOiOluULLsx+yVx5f7N9wvu8k+680KEYIQerG3AsGxxdrx5400y+8R/QuJf
         xhkbvFobSDk7/hEXnQj15tMnvV/rgkHgsiB2jBt5mIlNSYs7AGpApGbG9G3M0/FKyQIw
         mmBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        fh=qz0bjRhbPqCent1DOWbSYhqQSMsS+gkxTDgn853QUtg=;
        b=buJqpOBOW4bOtcfc/HLGd7vs87px4rlkFxrmy9xHkIwLl0HDLSYxeoTszPh0oh276W
         4KobgbsyGPUFzgl5BuNSMTKw8GGdP6w0K17T6RGMuXqeEteKSeZDIuXrZlCdS07hBBRH
         UjNZfcOfwp2gvIc7XY1MXAGI+GlWrsqf3+vlnm1335ksCksKUCI6d6t3eyhSD7aLYB8/
         ic8E66/E4TaLq3SDA/roQMqzzIilDX5oc7ogNPBS9zFcMd49R6dlCT8C9EydVv628Imr
         IusM9xTNmnSSEeOsV70txB4E+FWbt38I+oFFhkZiyRn49JqlPQu626za0IbHhuZ1UbAM
         7HlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274589; x=1797879389; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        b=QW4F8EHprh6uyWJcKORGorxEUKm/GG5UuuHPqVEZSJZach8BqY2sVKT8BKm73IyYPC
         4bB64DPnyb/oQHO0cwu26lr0CE6UX38G0i9XsY321IFbyMsHbPAiJTnuFIvxxfv7qj4+
         SiVe75OjyyZU7CMwbdzgCx4+gNs2ddkMaxASg6YIXXyFx6evpPnolJn/goB8kVClcvxM
         UFGf+eZN5Dxel+jcpXhhgwHo7xrRBN1JtFeYozfeZiH391YCkiiUDG9hqvCXQ4O9qbTr
         yJIymutat1uCGbQgoxecLL27m2boZD05M4j3iyQWYq8w000AkGxAOQKEpKeqUkipvk31
         VGaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274589; x=1797879389;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        b=NI1faYbufjfTtgpv1/mYc12rtAwWwsXPbrmCW9gZx4o+jFIfaTmmOBLD7KMpEtL/br
         ke4g6WEOfdNs+FS67MoEe9NTjeox/LxNWguNC8S1D9kLRTt6RwZv3926YpK9glsBERyt
         dQ+06psxl2dzN2p8O53W+Mn7GhKoczjP+QP22E3jtqPX/Tg74aGKlagMJbcjTAArlaY1
         ApBFbcszGfKx8PmzRtKoEb7Nq0oPaIrI+Cl1HtUHwg46oVZEYfrgQuMLRIzFxTb03qmg
         nTmNBbdSLiY4rLv0xDRKqyu1RgHmfNRTjIx5hPbpqLOLT3gKDl4ocrJWI3OkHouwmwfz
         fTYw==
X-Forwarded-Encrypted: i=1; AL+hErGH1GJEqd4b0nGH+5wcQ0wDDMLNp53yxUSGIAJZFN1F6OFIhIKLNpChJUkG8TlRqDtbggYeeEzP2ptl@vger.kernel.org
X-Gm-Message-State: AB4q+uF03049qljSaKPRMa8LZjFHH/2+eWPYrDq2hAo0nCsDf6JkpaYA
	k1ut9gq54k/LUuovBn/6APg9REI5ZefeoaiidxbQBLiax/4DmFT3XGBhdpiWPjZJaiJ7uLHd0GE
	dqRLQKtJNaaENRkAFYo934Qz1+560MxQ=
X-Gm-Gg: AZFdTZf1zRV/YtZ0R/GuCkkVlC2bKdNAe4sHcTYeW5Px4dLBtbmog1m08+2I0abz8RM
	ukItHM+rFc/xyhyfNgYwP4aMHK4pgZqSxXjvSfKDe24BdwOAnKE30eWLjk1jMQBXryQV6QB5c24
	KVaTHGwu0s4WQ5cPRZWBx1wYDcYnWDxHuvtGckG+StjF6FiHukkUqD/sqQKseKXz6Rvcl6sX38K
	xNh8GM5oBq24tg9JNoYYkUCN8yKwvQ0Z63qziab1BprLy5nN5pWPJfxI7pbJq63l20rR/5SMvKc
	lu5w19C3sM5eRCSaIMlP5kVvotgqo18TsB/q6xSIMSEE7wL0iWC7huR3rhmSHqIbuchoEYzm/NL
	NK8vzQskqL2bpjy3bY2UTwMu4PbwjeWSEYFGqv8ZKeMnmbqdIKNxUcoGfHA==
X-Received: by 2002:a05:690e:bc2:b0:67e:47eb:8f80 with SMTP id
 956f58d0204a3-6805e9607c9mr7487332d50.5.1797274589346; Mon, 14 Dec 2026
 10:56:29 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:56:28 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261211002027.1385448-3-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org> <20261211002027.1385448-3-jeffxu@chromium.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:56:28 -0800
X-Gm-Features: Aa3M54ottWS4ln7uNnKfaxbNYfScjK14xgZzL7w5X2EacduPwBbG7hHt0cdHwTg
Message-ID: <CAPAsAGxRY=DWhN4aNE_WVrO0N583VMd8QNFuNXgTkvZ9WQCbTw@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] mm/kasan/kunit: add page_alloc_skip_kasan test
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

> Add a KUnit test (page_alloc_skip_kasan) to verify that multi-page
> allocations using __GFP_SKIP_KASAN (GFP_KERNEL | __GFP_SKIP_KASAN,
> GFP_HIGHUSER, and GFP_HIGHUSER_MOVABLE) under CONFIG_KASAN_HW_TAGS:
>
> 1. Reset page_kasan_tag() to KASAN_TAG_KERNEL (0xff) across all sub-pages,
>    and
> 2. Return a match-all (0xff) linear-map pointer from page_address().
>
> Tested on arm64 with CONFIG_KASAN_HW_TAGS under QEMU (virt,mte=on) with
> kasan.mode=sync, async and asymm.
>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>

Reviewed-by: Andrey Ryabinin <ryabinin.a.a@gmail.com>
