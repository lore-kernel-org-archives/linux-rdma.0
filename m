Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982911;
	b=duNcQyXraSKpO5Gg7hOCUHYtRwtfvsutNtUxfR8IQdZgOKZnz8B52q6PDSseqGXV2Qq/
	 iNy+RMhcDqJ3p9Tohw+Lu1i+EmWhb9EI3EAjOkDl2h9gyTf+xj8AP0VvREjqXk8rbFRI3
	 Yqxbt/eC5rNxyh/lvtGQVwpxyJUeOLN4yX84vlddt0F3PSbvsPExZn6mDDkIw11Oj6qw5
	 uWj4TUAYpnpTBBSxwisnkgGx5MdZB+EH3CbER/qC03WtMqrePg///WFOntvWMM+9gwJwW
	 pvEVrk1SP7lRXzHstXHAcZmMqod0ocHMUzP0WK1RJC+UaiGd9Lgi5M4gxaG81Yne3Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982911;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0O+6SIH3IJWAFv5s5uqhEBcO1lC9HEOOrUgsevr9SXI=;
	b=LalEofILvtJiDbdFi7dA6r8M4Bf4JHK4UfU/ggxp8tTOYRvp8ei4BhnZHxz57egNYkfo
	 /XAKJrb3TBxswuw74XhBIXN+2GXhlafFbm6P7l0zdeLArgfZm0r9eH42Nu6sYqRc6VOVJ
	 WI4c41Rvbx/avMuD9fAFTnLnZz86PtjGXIFiJJb45dMfpv9AxU6IlIEHBYD8hSNE9xdJ+
	 Fn8BvtRBBBZjjzwIcy+R3Wkht2Szeld3ufNq520de3w7IIjQsTAotckJbEMNVr2EHLHAe
	 WPP+JybrUQAlLQDx29/OIsbNaduztihxCce+blA2zcOnxmzMOUCUJRgj8YUytmytyTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Alu8QekF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEB3606A680;
	Fri, 11 Dec 2026 09:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Alu8QekF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3D311F0092B;
	Fri, 11 Dec 2026 09:55:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796982911;
	bh=0O+6SIH3IJWAFv5s5uqhEBcO1lC9HEOOrUgsevr9SXI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Alu8QekF7EF5/kBaR5yESdo1UbErNk9r6IUomEw0cSOR4xhMR2SK1tuWm4rWthClq
	 BVxq8YYLlnjLBwgDFoqml+u3NnW0K9e0XOnA1gUnQ+FDKQwGYwke1SbSSxjUtuCufV
	 3FX79PKW7AJCnOEfSxPP8seacC8IK2xfJGv23iDaSv3+oQRzDVcpog8WUnTaJ/Iv81
	 oU3WqBp01i7e5YkKm+ICLdcwhN351eg+uXuI4UKS+1UQA+BSumH9ZMS8SVT9wjjEjJ
	 Mxyvev0nNcpfXEMUUzdgdZSW8m4zicnFa/+YB3VQm5KhZROOlwXNTXZmqf+OnFEm2j
	 qX7bi2/+3nJzg==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Mina Almasry <almasrymina@google.com>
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
Subject: Re: [PATCH net-next v2 01/15] xdp: Let memory providers expose
 net_iovs to XDP
In-Reply-To: <CAHS8izMHSyiaxtvqz++x4QixJOuxz-nzmK34nq90=wXKQi59rA@mail.gmail.com>
References: <20261204162723.755897-1-bjorn@kernel.org>
 <20261204162723.755897-2-bjorn@kernel.org>
 <CAHS8izMHSyiaxtvqz++x4QixJOuxz-nzmK34nq90=wXKQi59rA@mail.gmail.com>
Date: Fri, 11 Dec 2026 10:55:07 +0100
Message-ID: <87ld5wp2f8.fsf@all.your.base.are.belong.to.us>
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

Mina Almasry <almasrymina@google.com> writes:

> On Fri, Dec 4, 2026 at 8:27=E2=80=AFAM Bj=C3=B6rn T=C3=B6pel <bjorn@kerne=
l.org> wrote:
>>
>> Currently, the address helpers give NULL for net_iovs, so XDP cannot
>> read them. The AF_XDP provider later in this series backs net_iovs
>> with UMEM chunks that XDP must read. As for io_uring zcrx, these are
>> user pages pinned with GUP, whose struct page fields mm owns, so they
>> cannot be page_pool pages.
>>
>> Let a net_iov area offer an XDP view, an address per net_iov that XDP
>> may read and write. Add xdp_netmem_address() and xdp_frag_address()
>> for drivers and the BPF helpers. They give NULL for a net_iov without
>> a view.
>>
>> The stack still treats every net_iov as unreadable, so other readers
>> get NULL and fail closed. Such buffers must never become skb frags or
>> xdp_frames.
>>
>> Providers still block native XDP and need header split until the next
>> patch adds MP_XDP_ONLY.
>>
>> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
>> ---
>>
>> Notes (v2changes):
>>     Changes in v2:
>>     - Rename from "xdp: Let memory providers offer XDP a view of their
>>       net_iovs".
>>     - Name the provider by what it does, AF_XDP with explicit chunk
>>       return, and say that MP_XDP_ONLY comes with the next patch.
>>     - Bring the comment on unreadable XDP frags up to date, as XDP reads
>>       such frags through the view of their provider (Sashiko).
>>
>>  include/net/netmem.h |  8 ++++++++
>>  include/net/xdp.h    | 47 +++++++++++++++++++++++++++++++++++++++++---
>>  net/core/filter.c    |  8 ++++----
>>  3 files changed, 56 insertions(+), 7 deletions(-)
>>
>> diff --git a/include/net/netmem.h b/include/net/netmem.h
>> index fb693bc1702a..4cf4ee1cd55d 100644
>> --- a/include/net/netmem.h
>> +++ b/include/net/netmem.h
>> @@ -104,6 +104,14 @@ struct net_iov_area {
>>         /* Array of net_iovs for this area. */
>>         struct net_iov *niovs;
>>         size_t num_niovs;
>> +       /* XDP view, see xdp_netmem_address(): XDP may read and write ne=
t_iov i
>> +        * at xdp_vaddr + (i << xdp_shift), xdp_vsize bytes in all. NULL=
 if the
>> +        * provider offers none. The core and the stack take every net_i=
ov as
>> +        * unreadable either way.
>> +        */
>> +       void *xdp_vaddr;
>> +       size_t xdp_vsize;
>> +       unsigned int xdp_shift;
>>  };
>>
>
> I have to say I don't entirely like this, and I don't understand how
> this came to be in v2. In v1 jakub commented that readable net_iovs
> shouldn't exist. I responded that maybe they should, and he didn't
> respond. I'm not sure I convinced him.
>
> But then this patchset comes with the really weird concept of a
> net_iov that is only readable from xdp point of view. The rest of the
> stack thinks its unreadable. The cover letter alludes to the design
> being discussed offline. Was this discussed with Jakub and he's fine
> with __this__? If so, why?=20

Thanks for taking a look, Mina. At the AF_XDP office hours [1], Jakub
suggested letting the driver keep its RX buffer layout. That's what the
cover letter was referring to, not agreement on the net_iov or page_pool
implementation. Let's work that out here.

> net_iov_address() returns NULL but
> xdp_net_iov_address() returns a readable address on the exact same
> net-iov? Seems like a mess to me.

xdp_net_iov_address() gives XDP access to the UMEM bytes.
netmem_address() still returns NULL; this series doesn't change what
ordinary stack callers can read. I'll address where the original buffer
can go in my reply to patch 2.

> Either it's not readable and
> everywhere is not reading it, or it's readable and all the call sites
> read it except for the ones that chose not to read it.

Classic AF_XDP zero copy already makes a similar distinction -- XDP
reads packets in UMEM even though userspace can write it. On XDP_PASS,
the stack gets a copy, not the original UMEM buffers.

The new part is where the RX buffers come from. page_pool supplies UMEM,
so the driver can keep its normal RX path and buffer layout.

> And net_iov_area s meant to be exactly a common struct between all mp
> agnostic net-iov data. Putting xdp specific data there is not great.

I'll try keeping the mapping in XSK and leaving net_iov_area unchanged.
We already have the owner pointer, so that may not need another load.
I'll measure it against the posted version. If the change has a material
RX cost, I'll bring back numbers so we can decide where the mapping
belongs.

> If this was discussed off-list, it would be nice to do so on-list and
> include me. I'm curious why this direction. net-iovs maintainence is
> complicated enough, and I don't like the idea of these
> sometimes-readable netiovs.

io_uring ZC Rx is a useful comparison. Its user-backed buffers are
pinned pages that userspace can write. Like devmem payload, they can be
attached to an skb, but the stack treats them as unreadable.

Running XDP on those queues doesn't have to change that. With devmem,
XDP could inspect the host-memory head while the payload stays
unreadable. With user-backed io_uring, we could look at letting XDP read
the payload as it already reads UMEM. Neither is part of this series.
AF_XDP is the first user here. io_uring could reuse the XDP access part
later without adopting the AF_XDP queue policy.

We don't need to make net_iovs generally readable for this series. XDP
needs access to the UMEM bytes, and the ordinary stack accessors can
stay unchanged.

> Also my naive understanding of XDP is that on XDP_PASS the frags will
> be passed to the stack. Are you doing a copy or net-iov to mem
> conversion?
>
> Or these become unreadable net-iovs on the stack and things like csum
> and loopbacking will not work on them?

Neither in this version. XDP_PASS drops these packets. No original UMEM
buffer becomes an skb head or frag. I'd leave PASS for a follow-up to
keep this series small. Like classic AF_XDP zero copy, that follow-up
would give the stack a copy, so checksum and loopback would operate on
the copy, not on UMEM.


Bj=C3=B6rn


[1] https://lore.kernel.org/netdev/aqPxxX9MeGmAqGy6@boxer/
