Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839062;
	b=Ot+DFH8KPVFrWDFwGOlUIvI1HI56jK6q5Y5qSLbYMNpSK5l2LPHcqxRGLYAdfG83OWWZ
	 6nnEDzOKnMhj1NwmZeo+2+92w8Nfo/5580C3eIEYT/8oJ4paZojiaTeUjV0pw1xkpsO/e
	 K18tNMrIBpv3xhrGHNNoGrKgeOczHmfBI8RmE4stNs+bKnDLzpdKh2Yyq8qKpeUH0fEmF
	 GcWrP/X2eAZuC3pD9l4Me65quFPUYRL1K10B55u1DvzUQc7jWd+axeKUBcdHn3QNrXy4d
	 taVJf+kaXZkMv4P3LWUqfNlFHXFjpLPhzSCswtyRrDtOV7iKCJ0JR3650caZRP+OTeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839062;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MxYFM1W0NFaEc/9WI2GFR27beWvHqkLL0jVE9jOfK3I=;
	b=kfEoTSa/tZa3v6r4GDP9x8tvtMJIjFDAbOIcajDF7wL5b9ByoKJcSWcYIrAQ1mDfOBfn
	 I/YVylz0Lqf73HN9xWc43FPMJovxDD5z3B8kjqWwwefmOTOWytr0yi/fz4eipJF6PPJfm
	 YirTEBPkDAidrwpNSoAAHWG7nFiCn1ZFJfibcuXdyxXsMhY2/GUKcftKZVfuyVUau9uey
	 iWBTcw9JoalC32AJkKxsacnBu/C3YelAcil/9uWd+Yb54bPjkQfoVa2YbEd/D96vqVQUq
	 /c6sGImq/NQEGgpXtv49b4E1NhQK4xMbU4Ez8puuxG34dk7lhTLHPJRpeGyJq6aTxOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNXO4yAw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C69F2606A31A;
	Wed,  9 Dec 2026 17:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNXO4yAw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE7C11F0092B;
	Wed,  9 Dec 2026 17:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839062;
	bh=MxYFM1W0NFaEc/9WI2GFR27beWvHqkLL0jVE9jOfK3I=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=lNXO4yAwpy4+xFNPEqoqi1GXNiG3qSSkTP4OR+mLJfbJnLTf5PT3OUiiBUgGeImWw
	 rjKpJp6yJML4N6XQWV+dOL5i8bELQV5yhjGAmocEorG4VtZ4def191JEAh9NIgj1Qu
	 nyuAFZTGD1kfXSI7+v8AsDi4yk1MTHTTvcavkp6jQtcTerD0T45kWjGnfFG/0PRPJt
	 ryfYSThorzKqNlI7riw0UJEmC9NoNiiyJ8HhYjG7c7vHeAj0fgO05udz10E74HUKSt
	 it8/zRqjFsaP0Bw+5f+8yYzQ/DOpMJw+panNBTnmI5wbdlaGVOdSt+OBop4iWMNj/X
	 NMuj+cMmw8Fiw==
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
Subject: Re: [PATCH net-next v2 13/15] net/mlx5e: Test for XDP-only pages
 per RQ
In-Reply-To: <e930eb81-f215-4ab4-ad3e-8ae1c67a66b2@nvidia.com>
References: <20261204162723.755897-1-bjorn@kernel.org>
 <20261204162723.755897-14-bjorn@kernel.org>
 <e930eb81-f215-4ab4-ad3e-8ae1c67a66b2@nvidia.com>
Date: Wed, 09 Dec 2026 18:57:39 +0100
Message-ID: <87fqw6wd4c.fsf@all.your.base.are.belong.to.us>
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
>> Before this patch, the linear striding RQ handler tested every page
>> for a net_iov, to skip the prefetches of XDP-only pages and to release
>> them after their last stride. RQs of system pages never get a net_iov,
>> yet the test, and the values it keeps live across the program call,
>> cost native XDP 7 instructions per packet on every RQ.
>>=20
>> An RQ gets an XDP-only provider only through a queue restart, which
>> allocates new RQs, so whether an RQ receives into net_iovs is fixed
>> when its page pool is created. Make the choice once per RQ. Build the
>> linear handler in two variants and give an RQ the XDP-only one when
>> its pool has such a provider. RQs of system pages then run the code
>> they ran before XDP-only providers existed, and provider RQs skip the
>> test as well.
>>=20
>> Binding or unbinding a provider restarts the queue and so picks the
>> handler again. Swapping the program keeps the RQs, and a provider
>> needs a program throughout.
>>=20
>> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
>> ---
>> [...]
>>  static struct sk_buff *
>>  mlx5e_skb_from_cqe_shampo(struct mlx5e_rq *rq, struct mlx5e_mpw_info *w=
i,
>>  			  struct mlx5_cqe64 *cqe, u16 header_index)
>> @@ -2398,10 +2437,11 @@ static void mlx5e_handle_rx_cqe_mpwrq(struct mlx=
5e_rq *rq, struct mlx5_cqe64 *cq
>>=20=20
>>  	cqe_bcnt =3D mpwrq_get_cqe_byte_cnt(cqe);
>>=20=20
>> -	skb =3D INDIRECT_CALL_3(rq->mpwqe.skb_from_cqe_mpwrq,
>> +	skb =3D INDIRECT_CALL_4(rq->mpwqe.skb_from_cqe_mpwrq,
>>  			      mlx5e_skb_from_cqe_mpwrq_linear,
>>  			      mlx5e_skb_from_cqe_mpwrq_nonlinear,
>>  			      mlx5e_xsk_skb_from_cqe_mpwrq_linear,
>> +			      mlx5e_skb_from_cqe_mpwrq_linear_xo,
>>  			      rq, wi, cqe, cqe_bcnt, head_offset,
>>  			      page_idx);
>>  	if (!skb)
> Is this really worth it? You are trading code size + retpoline overhead
> for normal code paths for a small optimization.
>
> If you really want the optimization, a helper with static_unlikely
> would seem better...

Yeah, agreed. The core already has a static key for XDP-only providers,
xdp_only_mp_key. I'll drop this patch and gate the test with that key.
Hosts without a provider then pay nothing, and with one bound, plain XDP
RQs pay the net_iov test.


Bj=C3=B6rn
