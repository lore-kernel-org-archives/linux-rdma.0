Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982931;
	b=TajBLqwIFIZq5yVlXHji4IwT6UcqBofidBYHjzJvypuyLDXDJZy/9Kt0S11Oqud54NWw
	 otJvcXbiPcMDKNHqRcRIsdOkJDBjsJLoq0Dy1evHCs3XYQOnF3FtPP9qabrxEdUAWUyHw
	 tuEGe7ab6cw/OrEoltueqKsy1MeTqIL9GsjKifPzverKHt4FXvbmFoLQnzEm4KNmCkLdE
	 Y6B4ZwVgkUllnRQft23X9smFs/4WEEVUhf8l5MaY5TC7HVW1nqAQEQ8s50V5ovhjCpPqw
	 bu2co5bhp4h20HG0lQBIOP6GtszQDqk4BWN6tChFUwIoZxUaxUDrerb+6uTTEAeGfDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982931;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=baFJlY82lhuOaSo45dTLqOOxzoUPiRss488p5Zia8rM=;
	b=VvSIniV5q63LIlaxBa8DLA7sblVvUyGl7D4IRG7iG+JFGMEBdMoVLlm1Q5jjhrn9t4Mb
	 aLF+oON1CJdVokE7keBwzejfk4N1rY/xBSjIv4MmzjvZlKjFKB0c6jMkvarZ1CGV3BKtD
	 HQEN9zxyXanB0AtL189/p4ykG+XrtW65RVaStgos4cyKtk8X+/BcDxvbDGTvpRErBpPO9
	 pFj7qsNmJ6e5d82w7146SNjjsfhlko2B9/SjzPxKV4wmFCIyY4KS6h64BdKDUeE7Lhygv
	 g3RJXsL8R5WLko5+8uW0paITZSktPkl6nMlCdZ6sdCGbg9S15gebL8yPrCNTIHcvTTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HimN8NaU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B67606A32F;
	Fri, 11 Dec 2026 09:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HimN8NaU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FEB71F0092B;
	Fri, 11 Dec 2026 09:55:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796982930;
	bh=baFJlY82lhuOaSo45dTLqOOxzoUPiRss488p5Zia8rM=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=HimN8NaUh5GEzSzy+MPOibD/C7xiGwjiQd3zr8XoyBEJeVf+OXeS3ozGMcqd6+sIy
	 GlOuuQY/R0Sq9jRVwXt3ufXGtMfqvSf0n6eIBA7di9FPc6GjLO5VmeCuOf9kz58MT7
	 HQ9hDwe4aZrEEQ7rvYFHIWTXcvPZ62l5SyOl+8N4O7LSrhgkZ5BYnVy0p63SSfhLVt
	 buiCS5k7lixSCP7I+tZ00DPl8RgXUgaFbe17V8MV0thSVi+rf+qzKFO5+/L+HT7paZ
	 aU81y2tq50BRTfDslul68NILVn/xBJLhuMo030b868z8qQp3kIhrDjw8ps5tV+Dm5t
	 W/Ld9LX6pUJSw==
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
Subject: Re: [PATCH net-next v2 02/15] net: Add memory providers that only
 feed XDP
In-Reply-To: <CAHS8izPM+tEHrky642cavk6bFVfTks65-rES=1+SBcBjoERZcA@mail.gmail.com>
References: <20261204162723.755897-1-bjorn@kernel.org>
 <20261204162723.755897-3-bjorn@kernel.org>
 <CAHS8izPM+tEHrky642cavk6bFVfTks65-rES=1+SBcBjoERZcA@mail.gmail.com>
Date: Fri, 11 Dec 2026 10:55:28 +0100
Message-ID: <87ik10p2en.fsf@all.your.base.are.belong.to.us>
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

> On Fri, Dec 4, 2026 at 8:28=E2=80=AFAM Bj=C3=B6rn T=C3=B6pel <bjorn@kerne=
l.org> wrote:
>>
>> So far, the core requires header split for memory providers and
>> refuses native XDP next to them, as they serve payload to the stack.
>> The AF_XDP provider later in this series feeds only XDP.
>>
>> Let a provider declare itself XDP-only with MP_XDP_ONLY, which lifts
>> both rules. Drivers opt in with PP_FLAG_ALLOW_XDP_ONLY_NETMEM, and the
>> install fails on others.
>>
>> The provider takes no lock. With the flag, the driver lets one context
>> at a time use the queue's buffers, its NAPI or an operation that runs
>> only while that NAPI cannot use the rings. It runs that NAPI once
>> after the queue starts, so that a queue that starts with FILL empty
>> asks for a wakeup, and passes the buffers only to the queue's AF_XDP
>> socket.
>>
>> Add netif_rxq_has_xdp_only_mp() for drivers that size a queue before
>> its page pools exist.
>>
>> Until now, classic zero copy could not bind next to any provider of
>> the device. Refuse it only next to providers that block native XDP.
>>
>> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
>> ---
>>
>> Notes (v2changes):
>>     Changes in v2:
>>     - Fold in v1 patch 11, netif_rxq_has_xdp_only_mp(), which drivers
>>       call before the page pools of a queue exist.
>>     - Refuse classic zero copy, also through netkit, only next to
>>       providers that block native XDP, so that it binds next to an
>>       XDP-only provider on another queue of the device, in either order
>>       (Sashiko).
>>     - Say that the private data of such a provider starts with its
>>       net_iov area, and that a driver that sets the flag lets one context
>>       at a time use the buffers of the queue and runs its NAPI once after
>>       a start, as the provider takes no lock.
>>     - Say in a comment that the core counts an XDP-only provider as
>>       unreadable.
>>
>>  drivers/net/netkit.c                    |  2 +-
>>  include/linux/netdevice.h               |  1 +
>>  include/net/netdev_queues.h             |  1 +
>>  include/net/page_pool/helpers.h         |  4 +-
>>  include/net/page_pool/memory_provider.h | 19 +++++++++
>>  include/net/page_pool/types.h           | 23 ++++++++++-
>>  net/core/dev.c                          | 21 +++++++++-
>>  net/core/netdev_rx_queue.c              | 51 +++++++++++++++++++++----
>>  net/core/page_pool.c                    | 16 ++++++--
>>  net/ethtool/rings.c                     |  5 ++-
>>  net/xdp/xsk_buff_pool.c                 |  2 +-
>>  11 files changed, 126 insertions(+), 19 deletions(-)
>>
>> diff --git a/drivers/net/netkit.c b/drivers/net/netkit.c
>> index 82e608e733d9..b1f8e3b9292a 100644
>> --- a/drivers/net/netkit.c
>> +++ b/drivers/net/netkit.c
>> @@ -289,7 +289,7 @@ static int netkit_xsk(struct net_device *dev, struct=
 netdev_bpf *xdp)
>>                 ret =3D -EOPNOTSUPP;
>>                 goto out;
>>         }
>> -       if (!create || !dev_get_min_mp_channel_count(phys))
>> +       if (!create || !dev_mp_blocks_xdp(phys))
>>                 ret =3D phys->netdev_ops->ndo_bpf(phys, &xdp_lower);
>>  out:
>>         netdev_unlock(phys);
>> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
>> index 694b6d29f680..9e542d793df7 100644
>> --- a/include/linux/netdevice.h
>> +++ b/include/linux/netdevice.h
>> @@ -4459,6 +4459,7 @@ u8 dev_xdp_sb_prog_count(struct net_device *dev);
>>  u32 dev_xdp_prog_id(struct net_device *dev, enum bpf_xdp_mode mode);
>>
>>  u32 dev_get_min_mp_channel_count(const struct net_device *dev);
>> +bool dev_mp_blocks_xdp(const struct net_device *dev);
>>
>>  int __dev_forward_skb(struct net_device *dev, struct sk_buff *skb);
>>  int dev_forward_skb(struct net_device *dev, struct sk_buff *skb);
>> diff --git a/include/net/netdev_queues.h b/include/net/netdev_queues.h
>> index c5335e935b7d..813388778797 100644
>> --- a/include/net/netdev_queues.h
>> +++ b/include/net/netdev_queues.h
>> @@ -235,6 +235,7 @@ void netdev_queue_config(struct net_device *dev, int=
 rxq,
>>                          struct netdev_queue_config *qcfg);
>>
>>  bool netif_rxq_has_unreadable_mp(struct net_device *dev, unsigned int r=
xq_idx);
>> +bool netif_rxq_has_xdp_only_mp(struct net_device *dev, unsigned int rxq=
_idx);
>>
>>  /**
>>   * DOC: Lockless queue stopping / waking helpers.
>> diff --git a/include/net/page_pool/helpers.h b/include/net/page_pool/hel=
pers.h
>> index 28635ce9454e..e3cca0a8efa1 100644
>> --- a/include/net/page_pool/helpers.h
>> +++ b/include/net/page_pool/helpers.h
>> @@ -513,7 +513,9 @@ static inline void page_pool_nid_changed(struct page=
_pool *pool, int new_nid)
>>   * kernel. This will only be the case if user space bound a memory prov=
ider (mp)
>>   * which returns unreadable memory to the queue served by the page pool.
>>   * If %PP_FLAG_ALLOW_UNREADABLE_NETMEM was set but there is no mp bound
>> - * this helper will return false. See also netif_rxq_has_unreadable_mp(=
).
>> + * this helper will return false. An XDP-only mp is unreadable here too,
>> + * though netif_rxq_has_unreadable_mp() leaves it out, as its queue nee=
ds
>> + * no header split.
>>   *
>>   * Return: true if memory allocated by the page pool may be unreadable
>>   */
>> diff --git a/include/net/page_pool/memory_provider.h b/include/net/page_=
pool/memory_provider.h
>> index bceb5f7740e2..ae300f9504d0 100644
>> --- a/include/net/page_pool/memory_provider.h
>> +++ b/include/net/page_pool/memory_provider.h
>> @@ -19,6 +19,24 @@ struct sk_buff;
>>   * Per-provider custom logic must be delegated to memory_provider_ops r=
ather
>>   * than handled directly in page_pool core code.
>>   */
>> +
>> +/**
>> + * enum mp_flags - how a memory provider differs from the default
>> + * @MP_XDP_ONLY: Only XDP consumes the buffers: they never reach the st=
ack.
>> + *     They back the RX page pools of the queue that set
>> + *     %PP_FLAG_ALLOW_XDP_ONLY_NETMEM, so header split is not needed, a=
nd
>> + *     native XDP may run next to them.
>> + *     XDP may read them, but userspace may write them at any time,
>> + *     so the kernel must keep its own data out of them.
>> + *     The core finds the &net_iov_area of such a provider at the start
>> + *     of &page_pool.mp_priv, which must point to a struct that begins
>> + *     with one. The driver uses the buffers of the queue from one
>> + *     context at a time, see %PP_FLAG_ALLOW_XDP_ONLY_NETMEM.
>> + */
>> +enum mp_flags {
>> +       MP_XDP_ONLY             =3D BIT(0),
>> +};
>> +
>
> My gut feeling is that this is a bad violation of layering and
> separation of concerns. mp's are meant to be (and should be) dumb
> memory providers. Even the pp - a higher level allocator - never puts
> restrictions on where the mem allocated from it goes :(

The provider supplies and recycles the buffers. It doesn't decide where
a packet goes. The reason to use page_pool is to let the driver fill its
normal RX ring from UMEM without a second AF_XDP receive path.

You're right that this series does put the restriction in the provider
ops as MP_XDP_ONLY. Queue setup uses it to allow native XDP without
requiring header split, and XDP uses it to enforce where the buffers can
go.

I'll try putting the "destination rule" on the XSK binding instead.
Then, only the queue's receiving XSK can take the original UMEM buffers.
That way, if devmem or io_uring gains XDP support later, letting XDP
read the bytes doesn't also impose AF_XDP's redirect rule.

> And what does 'they never reach the stack' concretely mean? Will these
> net-iovs never be part of an sk_buff? How are we going to make sure
> that never happens in posterity? Add checks to every callsite that
> adds a frag to an skb that it's one that can be added? Or is there an
> easily-maintainable way to do this I'm not aware of?

It means the original UMEM buffer doesn't become an skb head or frag.
The bind requires a native XDP program, which can't be detached while
the queue uses UMEM. XDP turns PASS and TX into drops, and redirect can
only hand the buffer to the queue's own XSK. The common skb and
xdp_frame conversion helpers also reject it.

I'd keep those checks where the buffer leaves XDP, rather than add one
to every skb frag caller. If we add PASS later, the stack gets a copy,
not the original buffer.


Bj=C3=B6rn
