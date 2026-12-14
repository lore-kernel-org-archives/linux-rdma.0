Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272703;
	b=IF9SlDmv0jXNdljwqQj/+hsnYTXpVEXi9rMMxWwSrZH/TWm7W1dQyOlBNXVW9jy9jwbP
	 mpzq2b0YIj0NLgIt7Wb88Zr6zCTed/FDxkxg5xhwRz7T97MAUrLdHbpYMTI7AA6DHWidr
	 Om+MMwVE4NJOmSS07sR5Gx8E01a6Ho3j05AIP6OtH9Ig1pOwSLLPXP5D6SBDLbC4Vh8vJ
	 fSjn2YFyjHWSbTkOlEt3U64BTdYM9Q6MiaIne3t3TAH3ZiL7pWbVs1rRXTB0iqT1fMz8d
	 +9k1QLLYoulEs3t645tnzjYNWePOV+r/tR5FTzwmdhM8lA3dzgVXE0fr8nzr98x0rOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272703;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PEFyWvO57iSmcbnYnPgtgqgIcRSuyHylSQXaiZm6yF4=;
	b=QiA8NgdHLjvHW7GJ3pb1Gxg5ENKT844woMWOBTrZXy9DFqTbpgqncupFrdjv6E4avzXS
	 Fr9X99gdpGrQVGzVnJ+4sbc74BamhlsLyxMl7no/v1pK9H8/wleo+6JkH75I0eWCOvLe9
	 V+ktiMQe1IjCABb/BPY2+JbOkOMFB7Hnd4hZBe7GooxJT4JOr5eTL++f3/xqPraLj16I1
	 fphxPZEIPUoBr+hX6GU8FS/tGT32Ptt00HFZlt1tZnzhAi4OHgHjgOBz2RHAdCxSRZj3z
	 Gv4ZJZ0Y7zfuFP8R5E2QdqAQFEXgu65ZKG0r573OqV89HXyicxoUo8R+sDWP1mWK+VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvW5Wp7u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD91D606A31F;
	Mon, 14 Dec 2026 18:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvW5Wp7u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B77C91F00936;
	Mon, 14 Dec 2026 18:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797272703;
	bh=PEFyWvO57iSmcbnYnPgtgqgIcRSuyHylSQXaiZm6yF4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=FvW5Wp7urrhxY81nbECY56k9dzH7h+/+yJAr217/DJJT6eVQJsZXKIJG4bHevSz1a
	 0YMTgY2akqY0r2C9/ARRDBj8vPAvZMCfNguPTHjkd1bf47IvNBcDag4R+T7d5yDlVg
	 mYBCHNLH8cqK1GAd1eUbjZR+55tCiWnhQo8Uhcrd+O8vgJ2884fgGrzJ7IO+hXHxl9
	 gaesd5Nsl9bfsjB1g0ipVRaxBvp3OOrqlb5/PmZc70SPEEfOy6Ujy3Qm1OoBdGjSe6
	 w//MLG/YPg5NhrU3eRfXomsIqITJNB2Ek+U8pVr1j0t+1+RMp/yiE4YrZXfqZQ9N4d
	 EsqCBtNYXYhNg==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Richard Patel <ripatel@wii.dev>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Alexei
 Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend
 <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Nikolay Aleksandrov <razor@blackwall.org>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>, Maciej Fijalkowski
 <maciej.fijalkowski@intel.com>, Donald Hunter <donald.hunter@gmail.com>,
 Alexander Duyck <alexanderduyck@fb.com>, Saeed Mahameed
 <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>, Mark Bloch
 <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>, Shuah Khan
 <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 netdev@vger.kernel.org, bpf@vger.kernel.org, Simon Horman
 <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau
 <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song
 <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis
 <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, David Wei
 <dw@davidwei.uk>, Tao Cui <cuitao@kylinos.cn>,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, "Mike Marciniszyn
 (Meta)" <mike.marciniszyn@gmail.com>, linux-rdma@vger.kernel.org,
 linux-kselftest@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org
Subject: Re: [PATCH net-next v2 00/15] xsk: Return UMEM chunks explicitly
In-Reply-To: <ayAreyBHhk0UDj3O@wii.dev>
References: <20261204162723.755897-1-bjorn@kernel.org>
 <ayAreyBHhk0UDj3O@wii.dev>
Date: Mon, 14 Dec 2026 19:24:59 +0100
Message-ID: <87fqvzsosk.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Richard Patel <ripatel@wii.dev> writes:

> On Fri, Dec 04, 2026 at 05:27:05PM +0100, Bj=C3=B6rn T=C3=B6pel wrote:
>> This series transmits in copy mode; the full branch, with bnxt,
>> zero-copy TX and the follow-up optimizations, and its numbers are at
>> https://github.com/fb-bjorn/linux/tree/xsk-explicit-return-v2.
>
> Awesome, tested this on bnxt and mlx5 last week.

Thank you! Much appreciated!=20

> Sadly, the BCM57414 bnxt NIC does not support zero-copy on your branch
> because the P4 chip does not support bnxt_queue_mgmt_ops
> (BNXT_SUPPORTS_QUEUE_API requires CFA_RFS_RING_TBL_IDX_V3 which my P4
> doesn't have.)
>
> It should be pretty easy to add support for the older bnxt NIC too.
> Unless you want to do this, maybe I can submit it after your series
> lands?

Oh, noes. Right, it's Thor and later. Maybe Michael or Pavan knows if
it's possible to work around (New FW? A more instrusive reset when a
provider is reset?)

> Funnily, the legacy copy path sped up a ton (25% faster, -25% p50
> latency) for me because I was running bnxt in a KVM guest with PCIe
> passthru. The "net: Keep the busy-poll timer armed" massively reduces
> VMEXITs on Intel when busy polling (VMEXIT happens every time
> napi_timer_start() is called on my host)

Yeah, there are some nice optimizations in there. Another reason why
we'd like the UMEM provider upstream -- optimizations benefit more users
than XSK.

I have v3 around the corner!


Bj=C3=B6rn
