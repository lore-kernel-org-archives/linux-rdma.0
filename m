Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797701047;
	b=LooSyUvWJSLNx/uixQKqe6RiZ6m1GznhslJtEm7o8PSQQelnDwPnd6clP8AVPJVvDxJU
	 +P+fDt31efKQaUnJB3hBBJ1x5BXbk7d5+/5hTJALw83f3B5ugyyobH/FH1IZafT4M0iA5
	 BITZELtHTmMmOmqT+OkYHtDj23DwhBO8rb9FjAPplpP7kkTERsgtV3BhVtZo+vo+Jq2zP
	 C5RLoe6/Yu0qCzId1KkIyJD8k1e0G5eoGDZ44yT/46RMmLiBC9tHsFPgS/quzJD0VE4qd
	 RFyCVgHuV6urO/VrWiJ1yZu9v2uvNVrf6Lzhy9i7htZDlVUSYAy1en83ojynjeaumpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797701047;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nTM6W4C2ts+k15I68gBXgZBHhNPwn9PXO1IKc/0BoEs=;
	b=UYeqA/5imnaYvyyJ9mio9aX9Es8i+u3gfs99atPay74JcGVWuyM6EXXcdg1YKVRM3haK
	 OfZbnZsK1cnXiEuP7cvKnPEySyvpy1nqQqDszT4GHE4BH3nnMMjhfR8lojaAqF+WILtj9
	 8N8JF3lBh/n4uc6sGgmDKsHrd44ICPoYZeaUBMlRhz03dBFhwnKpgbXbxa0X1dF3bU08i
	 HAhlsQXE7rpujPM8woaTL4FyjK49TdU4nB6pngb3dbrAYFPdeALpqMRmHYTSXAYY+ikjr
	 4b86v8JCuBkHbJ822lWFy/j1Fc8If7Vfmodf4BRX3I8QAg0ggIkTtekpENRcsPAlWUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5EynVd3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E18606A32F;
	Sat, 19 Dec 2026 17:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5EynVd3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B0351F000D9;
	Sat, 19 Dec 2026 17:24:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797701046;
	bh=nTM6W4C2ts+k15I68gBXgZBHhNPwn9PXO1IKc/0BoEs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=k5EynVd3WKcdcgRt+P2nsdVWf3D+i2h0W89uHI6lWIyexO2HV77mk38s2xhucqqFU
	 ZLHiSwldaabbcH+Ek90D0WRgd3imH4kBr+0zwM8LiuBxsLp2Edmh07H7DPPg1aOFxb
	 PMy4bnNiiW0KC+V+RtC+Br36AoQJ97AEuzobuD9eOE43DbtdQaxEdb0iwstouUch0W
	 /Bi7pHH/vHWsoOHAQKpvEsuKuuDiyDG5zUtDUXuwvYOMA+MyTY3MWTqGiA7DdKA7nJ
	 vaQehrjBEthoEwCvBM1aWJ37w36A9saSR5DEYqRhirj2ZpiWK3W6A2q8qPkLB0H96q
	 171RsJFsn53Pw==
Date: Sat, 19 Dec 2026 09:24:04 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Donald Hunter <donald.hunter@gmail.com>, Magnus
 Karlsson <magnus.karlsson@intel.com>, Maciej Fijalkowski
 <maciej.fijalkowski@intel.com>, Jonathan Corbet <corbet@lwn.net>, Saeed
 Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>, Tariq
 Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Alexander Duyck <alexanderduyck@fb.com>, Daniel
 Borkmann <daniel@iogearbox.net>, Nikolay Aleksandrov <razor@blackwall.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, Alexei Starovoitov <ast@kernel.org>, John
 Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi
 <memxor@gmail.com>, netdev@vger.kernel.org, bpf@vger.kernel.org, Stuart
 Clark <stuclar@meta.com>, Richard Patel <ripatel@wii.dev>, Simon Horman
 <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Mina Almasry
 <almasrymina@google.com>, Dragos Tatulea <dtatulea@nvidia.com>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 kernel-team@meta.com, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu
 <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa
 <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, "Mike Marciniszyn (Meta)"
 <mike.marciniszyn@gmail.com>, David Wei <dw@davidwei.uk>, Tao Cui
 <cuitao@kylinos.cn>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v3 00/15] xsk: Return UMEM chunks explicitly
Message-ID: <20261219092404.75a02257@kernel.org>
In-Reply-To: <20261218133846.1145413-1-bjorn@kernel.org>
References: <20261218133846.1145413-1-bjorn@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 18 Dec 2026 14:38:25 +0100 Bj=C3=B6rn T=C3=B6pel wrote:
> This series adds explicit chunk return. With XDP_UMEM_EXPLICIT_RETURN,
> the device lays out buffers in the chunks as it does in pages, so a
> chunk may hold several buffers and a packet may span chunks. A chunk
> comes back on a descriptor with XDP_RX_CHUNK_RETURNED, or without one
> once the UMEM stops backing the queue.

It's a bit too close to the 7.5 PR to review and merge this right now.
Let's revisit for the next release.
--=20
pw-bot: defer
