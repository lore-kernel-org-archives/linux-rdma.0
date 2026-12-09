Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838970;
	b=xm+zcH/VtsFTK+vaO4D343IIEwMF/JNhUGHgx5mNVwg6KiajyV7QDL4FD8gLgavvHQHa
	 vnaT9XwCzX+oOJX1RZ4kbgPmDQ9lPpVtm4pjxp2Ri9PJ4bnEzYOKP7OolKw2COhBmq2bH
	 inzaLxjBR1/S2ODGN/oGflmdciQlp0l85sFnT3ztccTM+tDEkWpOCwNriMTFMx5psyyIn
	 eTJ+l7bnr0GRcNkZiF1QulNWIUZ+ahQGKlCeolBvc//U+VbksNiKeUJfnoxHGBX1Sd7xs
	 8zzw+QEHRbFS8C6nTYsH5TAGzvoq0jF58XqbN9xDRjSpXJfnNvkZ9ZPPk3Kl18VzoWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838970;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sB4WAQYXsZfDqIhXIHacmQP61P4+XT3V/pREuwbfCHw=;
	b=Vhg8LXI4vKP+9UVizc1w9IGIn5mvTxynX7uwdgPElvCmvytReeDay6VuZa5944FbQe0p
	 m9XElln+W95JkdC6bqxXiYi+bXKdNCkbTXp7ur+UrEkE3Ui0cB/7JZsjmSVu8sNIa8lxE
	 9/a08w67/637Y7+e5QwZalzsbzQfc2y61rp++2yXx8TYWkPZoAXGn0+eBSQo3dLJqDDvD
	 cpYGO2vh07W+z5H/tgYSkv6B8ID9piirjwALQKWXnEyFDQx63IYjSjxn234LAy5I695q1
	 BeS/97tYgdw3NGX5SaF7FU60pclzVBXzyjxtD/tm/z8WQcX32IJ7d/C0v1d8SitjLRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+MfiANV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868D2606A31D;
	Wed,  9 Dec 2026 17:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+MfiANV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 656471F0092B;
	Wed,  9 Dec 2026 17:56:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838970;
	bh=sB4WAQYXsZfDqIhXIHacmQP61P4+XT3V/pREuwbfCHw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=V+MfiANVcqdmRCMhnv/D9h1etxc3H3F79K28PgUlUIu74UrXehI9oDf9+cKaYx+I8
	 MQQ0VdqAaABy8irlfbQABdEcpffCpEbnRsjBu2z0uFNkv0FvrpakVgrbXaAgJDEM/a
	 qTdzOxfWk902VKCsUB3BvmPBSGGze/GtJfkbEbMs8ItuLIl1e2bkTCiHzGJYm+RglJ
	 J1C4UMBaxuy2XW0dIG56gXtW5Mai5xyQTgPGGwXCj3iq+MkmSomL2CmSf5huxHBQjS
	 bOsXs8NIMmOXPw8TocZVJcs3XWvpmTURdYNld4rzkyiIP/69LzQVvfwPb4ZgKE4zfO
	 4vxyv9Ah+h/fw==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Dragos Tatulea <dtatulea@nvidia.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, John
 Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi
 <memxor@gmail.com>, Nikolay Aleksandrov <razor@blackwall.org>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>, Maciej Fijalkowski
 <maciej.fijalkowski@intel.com>, Donald Hunter <donald.hunter@gmail.com>,
 Alexander Duyck <alexanderduyck@fb.com>, Saeed Mahameed
 <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>, Mark Bloch
 <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>, Shuah Khan
 <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 netdev@vger.kernel.org, bpf@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, David Wei <dw@davidwei.uk>, Tao Cui
 <cuitao@kylinos.cn>, linux-kernel@vger.kernel.org, kernel-team@meta.com,
 "Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>,
 linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH net-next v2 12/15] net/mlx5e: Release XDP-only pages
 earlier
In-Reply-To: <709aed45-9040-465c-9626-e3522038a385@nvidia.com>
References: <20261204162723.755897-1-bjorn@kernel.org>
 <20261204162723.755897-13-bjorn@kernel.org>
 <709aed45-9040-465c-9626-e3522038a385@nvidia.com>
Date: Wed, 09 Dec 2026 18:56:07 +0100
Message-ID: <87mrqewd6w.fsf@all.your.base.are.belong.to.us>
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

Dragos Tatulea <dtatulea@nvidia.com> writes:

> On 04.12.26 17:27, Bj=C3=B6rn T=C3=B6pel wrote:
>> Before this patch, a striding RQ released pages only when reposting
>> their WQE, so a provider page returned its chunk late, on an extra
>> empty descriptor. The chunks come back without this patch; it only
>> saves that descriptor.
>>=20
>> On the linear path, release a provider page once XDP took the buffer
>> in its last stride, and let the WQE skip it, also at close. The chunk
>> then comes back on the packet's descriptor, as the socket drops its
>> references last. The device writes nothing to a page after its last
>> stride, so this cannot race with DMA.
>>=20
>> Also skip the head and xdp_frame prefetches of XDP-only pages. Only
>> the program reads them, and after the early release each packet lands
>> in an untouched page, where a prefetch may cost a page walk.
>>=20
> The prefetch optimization seems to belong in patch 13.

Agreed, it's a separate change. I'll measure it on its own and either
give it its own patch or drop it.

>> On ConnectX-7, one core, 66-byte frames offered at 61 Mpps, a program
>> that parses headers and an application that reads the payload, this
>> and the batched reference drops took a 4 KiB-chunk queue from
>> 12.40-12.66 to 15.65-15.92 Mpps.
>>=20
> Could you measure the benefit of each please?

Will do! I'll measure the batched reference drops, the early release and
the prefetch skip, each on its own, with the same setup.

>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/n=
et/ethernet/mellanox/mlx5/core/en_rx.c
>> index 43a382fcd3ad..a93eefa581c0 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
>> @@ -2121,18 +2122,36 @@ mlx5e_skb_from_cqe_mpwrq_linear(struct mlx5e_rq =
*rq, struct mlx5e_mpw_info *wi,
>>  	addr =3D page_pool_get_dma_addr_netmem(frag_page->netmem);
>>  	dma_sync_single_range_for_cpu(rq->pdev, addr, head_offset,
>>  				      frag_size, rq->buff.map_dir);
>> -	net_prefetch(data);
>> +	/* The kernel reads an XDP-only head only if the program does, and a
>> +	 * prefetch may cost a page walk
>> +	 */
>> +	xdp_only =3D netmem_is_net_iov(frag_page->netmem);
>> +	if (!xdp_only)
>> +		net_prefetch(data);
>>=20=20
> The xdp_only seems to indicate that it is a generic XDP optimization,
> when it is actually for XSK. In plain XDP it is quite useful to prefetch
> the header for processing (except for plain XDP_DROP, which I consider
> the exception).

It only covers net_iovs, and in this path only an XDP-only provider,
i.e. AF_XDP, gives the RQ those. System pages never are, so plain XDP
keeps both prefetches. The name says less than it should, and I'll
rename it.

Programs on provider memory parse headers too, though. So the skip has
to show a gain on its own, with a program that reads the packet, as
above.

> Also note this upcoming change:
> https://lore.kernel.org/all/20261104195241.1883539-1-antonio@mandelbit.co=
m/

Thanks. If it lands first, I'll rebase on it and measure provider RQs
with it. Prefetching a few strides ahead may make the skip moot.

>>  	prog =3D rcu_dereference(rq->xdp_prog);
>>  	if (prog) {
>>  		struct mlx5e_xdp_buff *mxbuf =3D &rq->mxbuf;
>>=20=20
>> -		net_prefetchw(va); /* xdp_frame data area */
>> +		if (!xdp_only)
>> +			net_prefetchw(va); /* xdp_frame data area */
>>  		mlx5e_fill_mxbuf(rq, cqe, va, rx_headroom, rq->buff.frame0_sz,
>>  				 cqe_bcnt, mxbuf);
>>  		if (mlx5e_xdp_handle(rq, prog, mxbuf)) {
>>  			if (__test_and_clear_bit(MLX5E_RQ_FLAG_XDP_XMIT, rq->flags))
>>  				frag_page->frags++;
>> +			/* The device is done with a provider page after its
>> +			 * last stride. Letting go of it now, before the socket
>> +			 * drops its references, gives the chunk back on the
>> +			 * packet's descriptor rather than an empty one.
>> +			 */
>> +			if (xdp_only &&
> I think this could apply also without xdp_only.

It could. For system pages nothing waits for the page, so the gain would
be fewer pages in flight, and it changes the path every XDP RQ takes.
I'd rather keep it to provider pages here and look at the general case
separately, with numbers.


Bj=C3=B6rn
