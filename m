Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034859;
	b=3oQz1lWuyYTCeCIWhkZIAiMvWBOgfwQCmLTBXJtagb9AWvXkOQJF795UtPNhfkP3Od2z
	 SpxVke5/r6NuhmBpTyNhBDTJks9m50CxrYsdaJP5gVrQV2pmqcxenN8sApctlwulcQfEz
	 DApyrPWdhzGxJkltZfiEHYC7lS1GCfNBF8VxLLLS9ZudPKEFxlLMLXaHgivAMfbhbWBoW
	 6wrHPyLIUud7PPSh9fIoDnJR3KwH7+9uZVc0Rd84SfFNcA64wD07FWVoColya2wU0483i
	 DA5ly2i6jxyHEhHK5nfAF5XSKj1dtsyfrrWpKNcATH4fA0VpkL/2mIAF+M0EJq5YjoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034859;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xxa3uKFffAZ34v03yKbvN3UcW/ioKxiXU/YQay9MooY=;
	b=CYXEW5kkag8yUAcpeSTTyofdOYtzclV4BXjKdOJnOiAhxfCvzrP1UMtP9yjHW9CRt2iO
	 G9eLza48EfnGFb88wXUe7tCgLjyjD88/nZMfhQnFy0tvBDFu7+tJ1SEACuCXtmLc2De76
	 YBfyD6y1hZ/CSmxThhcJmZfYeEwdvpT3k2PmeaKc9ctug1EEvc7utRwiB/f86Zeyegy/Z
	 V/TBNGXmaAxyjmyvNN+eQiyrQO+CRJ0ZFRcUVKIZbPX5k+7Uc1ThlD5a7Xr0EtiO1SbYu
	 OgVWQbSaZKNywwZHaKEGetc/39jd1HdczKzvF58tIU2Q0VUNv/ZJZHzHBxkMyy2xC6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl+Tm4yb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC11606A31A
	for <linux-rdma@vger.kernel.org>; Sat, 12 Dec 2026 00:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl+Tm4yb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 827FE1F01565;
	Sat, 12 Dec 2026 00:20:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797034859;
	bh=xxa3uKFffAZ34v03yKbvN3UcW/ioKxiXU/YQay9MooY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jl+Tm4ybfJmgk+6sUz3bcR4eE/Gz04I2bNNWenjYC6Ad689hVIjCN2N2ea1KIkNfZ
	 ZH05uE+NTEbkT9FoNhuJ05p/303AB6CEWZy6H/AZSYqXKOFeha/HjBTdly6JMg6K01
	 Kg7qbR+tK/1g35ZcLLRyezPDZ6Z/GrYStdQGt+MDbv2QWqIz2fXUKQ75Q7uz/7mzuM
	 5rnRwQFrdp78aroABXyKPaOca4izRXkV/JvP09eQuYhK+4eqkUIScJPKUtSgzWdmdT
	 AwCBGllUcGb9N7qgbXBW6t+O2PXj6U/PsNzyIG5C+BhTzysFWDwr3E5hCLVHq2Wmdq
	 fVKtdd37FPJrg==
Message-ID: <sashiko-outbox-264783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] mm: kasan: skip KASAN for GFP_HIGHUSER
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jeff Xu" <jeffxu@chromium.org>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>
Cc: "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Alexander Potapenko" <glider@google.com>, "Andrey
 Konovalov" <andreyknvl@gmail.com>, "Dmitry Vyukov" <dvyukov@google.com>, "Vincenzo
 Frascino" <vincenzo.frascino@arm.com>, "Marco Elver" <elver@google.com>, "Boris
 Brezillon" <boris.brezillon@collabora.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Chia-I
 Wu" <olvaffe@gmail.com>, "Dev Jain" <dev.jain@arm.com>, "Ian Rickards" <ian.rickards@arm.com>, "Jann
 Horn" <jannh@google.com>, "Jeff Vander Stoep" <jeffv@google.com>, "Jeff Xu" <jeffxu@google.com>, "Kees
 Cook" <kees@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Peter
 Collingbourne" <peter@pcc.me.uk>, =?utf-8?b?UGllcnJlLUNsw6ltZW50IFRvc2k=?= <ptosi@google.com>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Tomasz Figa" <tfiga@chromium.org>, "Will
 Deacon" <will@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Christian
 Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>, "Miklos Szeredi" <miklos@szeredi.hu>, "Baoquan
 He" <baoquan.he@linux.dev>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Allison Henderson" <achender@kernel.org>, "David
 S . Miller" <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Simon
 Horman" <horms@kernel.org>, kasan-dev@googlegroups.com, kexec@lists.infradead.org, linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com
In-Reply-To: <20261211002027.1385448-1-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 00:20:57 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("mm/kasan/kunit: add page_alloc_skip_kasan test"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211002027.1385=
448-1-jeffxu@chromium.org
