Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654811;
	b=xklOLQ4YxcncH5/S0oYfwojAEfs8Kz2Fzp1MTDy7//UeftggTwtTLiPbyYBRaqRaEGmx
	 Ht7sge24MmvdizWd/4rrKdWeLMoM7tSQMcjFgWp/ZctPaDl3eiwp7DK3K1otVQgmdqfNz
	 HGl2x63p2R0JiWRZqppANIsfJJC+X7I7mUltGe66xpAFY0PSsrb00yLlohJv1vD/O9Npp
	 +5ZDPTt/UyfYniarx59Hv0tw1Wc+uo10rSHrJLuNPnn2JCDW1x1eZiyBnEVMyIT+HrfuQ
	 wFkpk1ZQfTq6S17LruBqrdWV7Td657sOxbvEOpI4cQzsKfqlkZtBpe9aCDpFi7X586g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654811;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sO1QDBXHWYLyvc5LVeZatPn2MhyELNsI+VQ93SSYvVU=;
	b=LceBlTQ9+LK4JqQ5lk4gvbwABDOCMh28UcW8ZZvp/4RAGIco3LlXUrdZmNpQsJdFsiAW
	 LxDZirrxnqoW5LbUtDbEUF5FneJ2krUsGmRTkNwh9x8b7JUuQcGAONnaZ81alulOLPvZk
	 0SXsDkgqgsL5geHTSZLP8xBxJoJNWrEbbIpPKhhYzkDzS5sfm9H6RR/pzRIWbkWs21Fqs
	 GJKYnm3A+EwJEc9WH7I47FLM+kUhEKVMyGMdrPuvWRI3YRPfUHMIu/CXGLlK7hVohqMnP
	 c9qxz5NwHOFeQDdrYBn1J3SdcnVwFvmgbyQeNrE8n36riswrAl9IzuJ65uaP6mHRfKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dR7tmZrj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F144606A31D;
	Mon,  7 Dec 2026 14:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dR7tmZrj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1313F1F00A14;
	Mon,  7 Dec 2026 14:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654810;
	bh=sO1QDBXHWYLyvc5LVeZatPn2MhyELNsI+VQ93SSYvVU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=dR7tmZrjdhtwBoVnwiBidJOjCxNuXqtT6Amzkw7wO++gkUwvvUEXtIi5Jg4aSMd9x
	 tEV2Lo0CMk4ytmcxxj2h1R6WEAwq3wKMnqtmDdO8uHhMPZYHaIhyvp1uKK0ARs+Po1
	 MzBoj8fZ3VF7XuPXr3RPYuXAxJQ0vCN6RPkV7actZdB6/Lph1D0pDhE4/ZmVaUaqBu
	 sQYV0z2G29TG93CPX/EgE3HIkzQM6bSB2or9oUf2n22HG+voc0Yf0FAuWWC9D3igD6
	 dqWAdrTtIcEE/2JLJlGCdU8RKHqCgaAv9eq1mJNGKcy30OzqvB+RBtodpyHYRVKS+w
	 kZV5qoC4a/OWg==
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
Subject: Re: [PATCH net-next v2 07/15] xsk: Receive with explicit chunk return
In-Reply-To: <CAJ8uoz1PrNomaVevscobj_0TiK473JiQR0eL14bvyhQy9fODTQ@mail.gmail.com>
References: <20261204162723.755897-1-bjorn@kernel.org>
 <20261204162723.755897-8-bjorn@kernel.org>
 <CAJ8uoz1PrNomaVevscobj_0TiK473JiQR0eL14bvyhQy9fODTQ@mail.gmail.com>
Date: Mon, 07 Dec 2026 15:46:47 +0100
Message-ID: <87wlplw3l4.fsf@all.your.base.are.belong.to.us>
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

> On Fri, 4 Dec 2026 at 17:30, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> wro=
te:

>> diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
>> index 482bb2cd94bf..33d4cbee658d 100644
>> --- a/net/xdp/xsk.c
>> +++ b/net/xdp/xsk.c
>> @@ -1475,13 +1489,20 @@ static __poll_t xsk_poll(struct file *file, stru=
ct socket *sock,
>>                 goto out;
>>
>>         pool =3D xs->pool;
>> +       /* Drivers change it from their NAPI */
>> +       need_wakeup =3D READ_ONCE(pool->cached_need_wakeup);
>>
>> -       if (pool->cached_need_wakeup) {
>> -               if (xs->zc)
>> -                       xsk_wakeup(xs, pool->cached_need_wakeup);
>> -               else if (xs->tx)
>> -                       /* Poll needs to drive Tx also in copy mode */
>> -                       xsk_generic_xmit(sk);
>> +       if (need_wakeup) {
>> +               if (xs->zc) {
>> +                       xsk_wakeup(xs, need_wakeup);
>> +               } else {
>> +                       if (xsk_explicit_return(xs) &&
>> +                           need_wakeup & XDP_WAKEUP_RX)
>> +                               xsk_wakeup(xs, XDP_WAKEUP_RX);
>> +                       if (xs->tx)
>> +                               /* Poll needs to drive Tx also in copy m=
ode */
>> +                               xsk_generic_xmit(sk);
>> +               }
>
> Should this be a fix to net? Without the READ_ONCE in the beginning we
> could have been reading cached_need_wakeup twice in this routine.

It's a data race today, yes. The second read can only differ if the
driver changed the flags from its NAPI in between, and if it cleared
them, the NAPI is running anyway. So I don't think it can lose a
wakeup...

I'll split the annotations out of this patch, and send them to net if
KCSAN complains, or else put them first in this series.

[...]

>> @@ -1744,6 +1788,18 @@ static int xsk_bind(struct socket *sock, struct s=
ockaddr_unsized *addr, int addr
>>                                 goto out_unlock;
>>                         }
>>
>> +                       /* A queue with explicit return has one
>> +                        * receiving socket, and none once that one went
>> +                        */
>> +                       if (xs->rx &&
>> +                           umem_xs->umem->flags & XDP_UMEM_EXPLICIT_RET=
URN &&
>> +                           (!umem_xs->pool->mp ||
>> +                            xsk_mp_rx_taken(umem_xs->pool->mp))) {
>
> Do you really need to test for !umem_xs->pool->mp here? Should it not
> always be true when you get here with the RTNL lock held?

You're right. Dead code -- I'll drop the test!

[...]

>> diff --git a/net/xdp/xsk_mp.c b/net/xdp/xsk_mp.c
>> index f7db0d6f788a..fa5e715233ad 100644
>> --- a/net/xdp/xsk_mp.c
>> +++ b/net/xdp/xsk_mp.c
>> @@ -93,8 +93,10 @@ struct xsk_mp {
>>          * for, see xsk_mp_rcv()
>>          */
>>         u32 owed;
>> -       /* Set once: see xsk_mp_add_sock() */
>> +       /* The receiving socket, see xsk_mp_add_sock() */
>>         struct xdp_sock *xs;
>> +       /* A socket received on the queue, so no other may */
>> +       u8 rx_taken;
>
> Nit: should be a bool.

I'd rather keep the u8. coding-style.rst asks for a fixed width type
over bool in structs, as the size of bool varies by arch.


Bj=C3=B6rn
