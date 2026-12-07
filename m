Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653133;
	b=NZupComno2SfMb+5OMtmmMKRU0fc4Eq4cBsbhuUJxMPb27232zYgSfu/kQQ9nq3bR1aR
	 HJNwlfvR048XhY9uLgfUpIQTVDwE1vUTVNbypYdrs2r7LV7ut/xQYKGRZxQbRvyInoupK
	 LqZQcjlT03nPzvGBKXZo2fmGuB5sT/Q92OkxmPKSBFQvdIvMjqjzdmWf1qqqfNRcMiMUB
	 0S3HGE8dpOlA9aiKjIRc0er0xq0/Fpac0aqr2tqvyfActYGxA7dcksr2V0T/XEhsDmtoZ
	 ow/aaqn6nY/9r16nJYX1ejmCHmyDyBfP38W+HRPdW3vuZJfKsUg96j/I0w+g7wjeQmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653133;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=I9w7sGs7C3PPgUlxZNUsUWcHp6F9A1Eys55k+baiDPE=;
	b=3tMqaphaTta1PF4CQBdvyJxGnqdIqttHEAOMf9E+Gks/O3F5zenTLj20URvEJiH8VE2I
	 mO+rICQUf7TWHwJ1BSTH2E43zEEqrydl5Gyt+61593wQOQN3/ifDbQLHF9ZUXoBBlm198
	 wJkK3E2HL8qv64NFQrGQJWlRsPLSevGoYjLMXrfntMp9TVW+SjbGB8TCKUIuMX+9XbE8x
	 ICryACmiQ07icgOVqmAPZv/60xEG4uZDoTBqMRcwQ+ZdVGMmIHO3onnvO+VZX0+DHLHGd
	 3rMPhs+JlAF4cq42Krbj/59gPh9C1FLrlUPdkbyDmKgFa7HVusOifSnjcrht43lK3ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVGbdyc1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E964C606A31D;
	Mon,  7 Dec 2026 14:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVGbdyc1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7C7F1F0093B;
	Mon,  7 Dec 2026 14:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653132;
	bh=I9w7sGs7C3PPgUlxZNUsUWcHp6F9A1Eys55k+baiDPE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=AVGbdyc1t7q47t5gqwJzirE/pPY3h24XbexF6iaVhN/29ke/SOt58eeF1nnD4eUwU
	 eSmCh0TqAgrL9GkIR29r289fg+j3FakdPbzhF8K5ScB/SaJkB2kXJXn8eBumR3BzJX
	 RgP8TRwEGdyeIp9UVHkIi1Z239BJWH7KJtKdq6DnbVuN7PPhf9tDpq3jnQzmEO188N
	 JO6lrrZUvP1Y6XFYzaB+igXbLUCyVmyzv+UjHmWv9UmdVsUDm04vxPe0omexlBNBxa
	 TEilGrO3TmWp+majKVG7nF49GSsF0YQyjTV7x3qISUgD1Jq9RYNOt9B2G0Bi+peuRz
	 NFXSbN2z1/JDA==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@gmail.com>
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
Subject: Re: [PATCH net-next v2 05/15] xsk: Back a queue's page pools with
 UMEM chunks
In-Reply-To: <CAJ8uoz2-DN_O1pX8ANmf=Rjpvi3e_s6WdDexeqynPxAxbpsGZQ@mail.gmail.com>
References: <20261204162723.755897-1-bjorn@kernel.org>
 <20261204162723.755897-6-bjorn@kernel.org>
 <CAJ8uoz2-DN_O1pX8ANmf=Rjpvi3e_s6WdDexeqynPxAxbpsGZQ@mail.gmail.com>
Date: Mon, 07 Dec 2026 15:18:49 +0100
Message-ID: <87o6axxjg6.fsf@all.your.base.are.belong.to.us>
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

Magnus Karlsson <magnus.karlsson@gmail.com> writes:

> On Fri, 4 Dec 2026 at 17:29, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> wro=
te:
>> diff --git a/net/xdp/Makefile b/net/xdp/Makefile
>> index 30cdc4315f42..add6c7a7dec4 100644
>> --- a/net/xdp/Makefile
>> +++ b/net/xdp/Makefile
>> @@ -189,6 +193,12 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
>>         if (force_zc && force_copy)
>>                 return -EINVAL;
>>
>> +       /* Explicit return lets the kernel place the packets, which is
>> +        * neither of the classic modes
>> +        */
>> +       if (umem_flags & XDP_UMEM_EXPLICIT_RETURN && (force_zc || force_=
copy))
>> +               return -EOPNOTSUPP;
>
> Just some food for thought and not something to address for this patch
> set: would it make sense to have an "emulated" copy mode for your new
> mode at some point in time, or could we just defer any copy use-case
> to the legacy mode that exists today? Is there a use case for it
> except "nice to have the exactly the same programming model for both
> modes"? We do not want to add pointless code. The complexity seems to
> be significant, but I have not looked into this at all.

Looking back, copy mode was mostly introduced because implementing full
XSK zero-copy support in drivers was so much work. Since ER already
reduces that driver effort to a minimum, a copy mode for it feels
redundant. It would essentially just be reinventing AF_PACKET. It could
theoretically be added later if a strong use case emerges, but we'd need
to think it through carefully, and definitely not now.


Bj=C3=B6rn
