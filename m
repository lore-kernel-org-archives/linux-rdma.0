Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644683;
	b=YB3lw/tNRgPA93br60Vo8filgxQWmihd2k281dBOt4EAfCQlx4sE5L+y4dXR5MCjQJry
	 KvQ2WC6OtrpOcr4dMZtZAwTYRH/IVRUp75thN1h3Auro8Hr1eycZmWOcWT+7jkoDsDgkU
	 Ww34kcYq6nlCSdxU6p4zu2oIaBLRDGums6GjIx5fYHnVOjhqHwnC1zYNvKVlc9oOT8xZ5
	 mWARbriemzkGRJ8EZ8V63g0W7Byt4Ow23oNMlkbHQJKZJ2G8VE6sTJLwouiMpp+x2AZV6
	 pI9dZeIiMt8DNiPIKyCLLBr06eIVeLLFBpWzIIOLdruVp4Z7/uJ16VtGFBNC0EKteBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D3+9aUGT7PM22eukRcXXWpt+42hnFEe/xPs36VOt5Yw=;
	b=HcP6uIb6sK6U9RuX71saRHKDDGSFwppFc20VXjAlBe+XKP2/AI9fU1spJ/6Ldp1FCIS8
	 mxwn1j9hzdSRuZf/o/r44xI/tvMHpirO2eeztQPDFK8qhin8KZ2wdQyzeq2FEFvXJySiH
	 PheSrkmCn9LR6k47EJvD4vIfWyXF37QeDb/q28KpKiSmIVo+KRZpNepEb5ymljbwb8p3M
	 kKm2RSknW5WZV5qe5reQQvUotg3VE441Lo31Q0b2oJXzU/wEjD9BC/w3btVAGKP1qTQsH
	 WmLITpDwCM/Q6S1EiA1mQifrg2Puox7ouZo3OH4QeGUAcbWKPCbbRdBGWY2k1KSF4Qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ub1jLS3U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48823606AF35
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 11:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48823606AF35
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ub1jLS3U
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b2f59de176so2486754b3a.2
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 03:58:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796644681; cv=none;
        d=google.com; s=arc-20260327;
        b=Ou03S6UrDmO7UKbeIhOVgAJ8GHRyIy6k5MJCxV532ysB8kYyd19SgagbNzj52TfMpg
         978ouw/bqFzFRpKXfRsbvJG7PHe7j1FcY39ag5DLBHpwoD9NbJIqhzNSpXQFa9snrqlk
         c3B+5oRbpsQ5g+ShGIcy+SsSs+t7fIkQJQ/dwhKB7jfN3sufSi3VqJ1M1i3X11BEtnWA
         l+fMWVnSr1PpUrTpyxdWMQN1bXfE5hL7Xmi3jFxgz1DBwc3HkWe7svLZ7k5Q5uM+g8rX
         79rF2KoDiNFPmm5OEtGRSQTSE2msCLOs4q+xL7ZMsbtX7UR/gQk7InZMwhbMYfWaeoOV
         s0Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D3+9aUGT7PM22eukRcXXWpt+42hnFEe/xPs36VOt5Yw=;
        fh=OmapUTaAxYpUQbSzQsEnh3gm+C9ExOMQ9cmI8BxagUU=;
        b=QCYxlQ3uZrFEGQ/uIYOev3QDxdsKY1ZY75K4ljEF5qVkho8qMgN6DoOlqAJYHH2Ond
         2VygFugWzPqTxz4M94vmSAcKSJI/nFZiDRkoa8BoHVSf2Oa3vMYRtsGH8OM/m6w1vi8U
         Vvy2yrx8sMMCCsFAkBYKVNHUqAm5tJpc7EHdI66bcLN6nrF9k4CmXSqckmpIPT4Ii1JH
         WmkgFzJadoI1EfqqjN0RZ0S2tCcLV5nRKjdDcFC3aTsdj20zaeWSm6KZUD9DVZO9T1Z5
         HQUYyLNf70Cv1rgBciDyQO+l/OXb7r53R8ip/62MNZAeePJRVKIC1Esf1LiWsQDRO7fK
         odcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644681; x=1797249481; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D3+9aUGT7PM22eukRcXXWpt+42hnFEe/xPs36VOt5Yw=;
        b=ub1jLS3U82YuCcezbTZCHUwKcp2cMCbTxaSI2un8Mi/LGoJfvkuCvVRO3E0T0uCZqh
         JKSuQ+ic54Ji624XFscca3YgoI3A2LtVikne5uCODgusttIeefUiX/VQgJM80ODcQwce
         3PLMGBeshvIErNem/yzIzhw7xisRsSyD1JnGEcz8p6Q6AOMg2BYjfhXUoTN+lHGjkwsJ
         8lSovwvve5glyXETNCKzzRNzla8u77wSVzbKuzcCUAYVR5aR0Vs4kSRKsBZe1022ecez
         LBMm4yATQhhZtNGgGq9yWzjIEl3aRg3yWhuLNXIyGBzQKzkO9vWneGtHXBYRd6SX7rUR
         8Emw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644681; x=1797249481;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3+9aUGT7PM22eukRcXXWpt+42hnFEe/xPs36VOt5Yw=;
        b=VsAQi6T60qfZ02ZLxkx5cj7y8Xzqb/iS/cc+4F2KN/JIRCtFt5+Pebc4LO2KZecb87
         ldMchkwPM/Z8c10xQyaGjuX4nc5i1ARSAQLvKdGhfGTFEPjoS4Zu2X26g1yJ/z7d0hAX
         ObGfV1r0E4kGG4zyTlIhUEyuKuG2DPNFPFTTb1Je5bNeYAd92MVk2L2YTBtbBrrS+hid
         3dYevUhY36MWOqg/HndsgFjyFjvXJCeXT189BUuy1HSGmRDjdggTfAgxb9Xf1pi/ufi1
         64L8SxGIEuWExfK6Hk1ezSJbbVU/O9RHmYfpLbmIyjDH/l5W56d2BpT4WWPnn/+Zf/Af
         sDBg==
X-Forwarded-Encrypted: i=1; AL+hErFHY1ZERHuFNA5YMW7krNrPW1cKsSqPGvzRNjDYxZ14Hleeo7ltfs2nVVx7GfdFUl4wGOP7gF/ZuqIG@vger.kernel.org
X-Gm-Message-State: APuU4Z9xU/na1oLm2H4POxqVvVJ3AGJlT3G5xhny6bYzGuqCMsJiTqnI
	y5/Ib0yt++TLZ6xyyeEwIoFviNDHwICYMLZKsAJ5dJDuJhC/UET4F8LSdPZszip0yvXqXB/UduT
	p368bJXf1SviqreDGbN0sy1JUKImjTbQ=
X-Gm-Gg: AZFdTZc9gys6PsLWflG/z96F9egixPxW5OKHP780ZLu/P6ieI2ylkim7ui0AWzudYMw
	QA1cY9qax7zjfGtYXsWiQDRn4kr1jv7bm4GAdcq9VHe+qLw05xTRpnZVfRbYuqv4hdqGEpxttNp
	lkkqKPEIdn5nnvIwnjYehiNx3vHk/4cIrfTbxIgHBzlak96xnOKFe3v2dK3si2UVOi5+gaqbaSZ
	t8q+Amks/E9PYCcf9KSiB2nY9vi3o+bhjrJLG8NSqfQ6R3mAvNI2VzkcQ1v6wss9gMj2HUR8R6M
	e6aj8sBv8p6oC6xg0Rbi878p3Pw/P9tlDqI48V0CNrEJoi0pZvAhnKXfhx9gAXVgMCLxSlTiCRH
	Zrawzp3MkJHFq70NLSjup+j+HvILQkj+iCeMTAJU=
X-Received: by 2002:a05:6a00:4409:b0:89e:99a6:4673 with SMTP id
 d2e1a72fcca58-8de2edacb1amr8853246b3a.60.1796644681274; Mon, 07 Dec 2026
 03:58:01 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204162723.755897-1-bjorn@kernel.org> <20261204162723.755897-6-bjorn@kernel.org>
In-Reply-To: <20261204162723.755897-6-bjorn@kernel.org>
From: Magnus Karlsson <magnus.karlsson@gmail.com>
Date: Mon, 7 Dec 2026 12:57:49 +0100
X-Gm-Features: Aa3M54rxm2iS3n8eUT_e1kfR9yqS-OCtdI3Set92byf4VjfCeNGGIdwIpnKjcA4
Message-ID: <CAJ8uoz2-DN_O1pX8ANmf=Rjpvi3e_s6WdDexeqynPxAxbpsGZQ@mail.gmail.com>
Subject: Re: [PATCH net-next v2 05/15] xsk: Back a queue's page pools with
 UMEM chunks
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Nikolay Aleksandrov <razor@blackwall.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Magnus Karlsson <magnus.karlsson@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Donald Hunter <donald.hunter@gmail.com>, 
	Alexander Duyck <alexanderduyck@fb.com>, Saeed Mahameed <saeedm@nvidia.com>, 
	Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>, 
	Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, netdev@vger.kernel.org, 
	bpf@vger.kernel.org, Simon Horman <horms@kernel.org>, 
	Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Wei <dw@davidwei.uk>, Tao Cui <cuitao@kylinos.cn>, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, "Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>, 
	linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 4 Dec 2026 at 17:29, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> wrote=
:
>
> Currently, AF_XDP zero copy fills one chunk per buffer at the UMEM
> headroom, so drivers carry a second RX path and cannot use their own
> buffer layout.
>
> Add XDP_UMEM_EXPLICIT_RETURN, under which the device lays out buffers
> in chunks as in pages and chunks come back explicitly. Back the bound
> queue's RX page pools with the chunks through an AF_XDP memory
> provider, so drivers need no AF_XDP code.
>
> A chunk on FILL twice or outside the UMEM is an invalid entry. A chunk
> counts against the page pool that took it, and against none in
> userspace. FILL needs no lock, as only the queue's NAPI, or an
> operation that runs only while that NAPI cannot use the rings,
> refills.
>
> Binding needs:
> - a native XDP program attached through netlink (-ENOENT), which
>   cannot be detached, as drivers would build skbs on the buffers;
> - CAP_NET_ADMIN in the initial user namespace (-EPERM), as the
>   provider changes what the program does;
> - XDP_USE_NEED_WAKEUP (-EINVAL), as a queue that drained FILL needs a
>   wakeup.
>
> XDP_COPY or XDP_ZEROCOPY fails with -EOPNOTSUPP. Page pools whose ring
> and cache could hold every chunk fail with -ENOSPC.
>
> Unbind restarts the queue without the provider, or closes the device
> if that fails, as the old queue may still use the UMEM.
>
> UMEM registration accepts the flag two patches later.
>
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> ---
>
> Notes (v2changes):
>     Changes in v2:
>     - Rename from "xsk: Lend UMEM chunks to the page pools of a queue".
>     - Rename XDP_UMEM_DRV_LAYOUT to XDP_UMEM_EXPLICIT_RETURN, and the sin=
k
>       to the AF_XDP memory provider in xsk_mp.c, after what changes for
>       the application (Magnus).
>     - Require XDP_USE_NEED_WAKEUP here, where bind is added, and drop the
>       tests of whether a socket uses it (Magnus).
>     - Require CAP_NET_ADMIN in the initial user namespace, and fail
>       XDP_ZEROCOPY with -EOPNOTSUPP, as XDP_COPY already did. The check o=
f
>       both now sits next to the checks of the classic modes (Sashiko).
>     - Charge a FILL chunk to the page pool that takes it, so that a
>       restart while bound no longer leaves the new queue without buffers
>       (Sashiko).
>     - Refuse page pools with an init callback, as a chunk that a page poo=
l
>       takes back from FILL keeps its page pool info and would miss the
>       callback.
>     - Add the page-pool netlink attribute xsk, an empty nest that
>       page-pool dumps show for this provider (Sashiko).
>     - Keep the bind checks apart from those of classic zero copy, as
>       sharing them takes more lines than it saves (Magnus).
>     - Take FILL without a lock: only the owner of the queue, its NAPI or
>       an operation that runs only while that NAPI cannot use the rings,
>       refills, which the driver agrees to with
>       PP_FLAG_ALLOW_XDP_ONLY_NETMEM.
>
>  Documentation/netlink/specs/netdev.yaml |   8 +
>  include/linux/netdevice.h               |   1 +
>  include/net/xsk_buff_pool.h             |   3 +
>  include/uapi/linux/if_xdp.h             |   8 +
>  include/uapi/linux/netdev.h             |   1 +
>  net/core/dev.c                          |  32 ++
>  net/xdp/Kconfig                         |   1 +
>  net/xdp/Makefile                        |   2 +-
>  net/xdp/xsk_buff_pool.c                 |  36 +-
>  net/xdp/xsk_mp.c                        | 443 ++++++++++++++++++++++++
>  net/xdp/xsk_mp.h                        |  14 +
>  tools/include/uapi/linux/if_xdp.h       |   8 +
>  tools/include/uapi/linux/netdev.h       |   1 +
>  13 files changed, 551 insertions(+), 7 deletions(-)
>  create mode 100644 net/xdp/xsk_mp.c
>  create mode 100644 net/xdp/xsk_mp.h
>
> diff --git a/Documentation/netlink/specs/netdev.yaml b/Documentation/netl=
ink/specs/netdev.yaml
> index 0de7f93f0c4c..cf07ea7f0727 100644
> --- a/Documentation/netlink/specs/netdev.yaml
> +++ b/Documentation/netlink/specs/netdev.yaml
> @@ -206,6 +206,13 @@ attribute-sets:
>          doc: io-uring memory provider information.
>          type: nest
>          nested-attributes: io-uring-provider-info
> +      -
> +        name: xsk
> +        doc: |
> +          The page pool takes its buffers from the UMEM of an AF_XDP
> +          socket with explicit chunk return.
> +        type: nest
> +        nested-attributes: xsk-info
>    -
>      name: page-pool-info
>      subset-of: page-pool
> @@ -678,6 +685,7 @@ operations:
>              - detach-time
>              - dmabuf
>              - io-uring
> +            - xsk
>        dump:
>          request:
>            attributes:
> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index 9e542d793df7..c1fde6420940 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -4460,6 +4460,7 @@ u32 dev_xdp_prog_id(struct net_device *dev, enum bp=
f_xdp_mode mode);
>
>  u32 dev_get_min_mp_channel_count(const struct net_device *dev);
>  bool dev_mp_blocks_xdp(const struct net_device *dev);
> +bool dev_xdp_drv_prog_held(struct net_device *dev);
>
>  int __dev_forward_skb(struct net_device *dev, struct sk_buff *skb);
>  int dev_forward_skb(struct net_device *dev, struct sk_buff *skb);
> diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
> index ef4bbf7f66b9..e26162f956c4 100644
> --- a/include/net/xsk_buff_pool.h
> +++ b/include/net/xsk_buff_pool.h
> @@ -11,6 +11,7 @@
>  #include <net/xdp.h>
>
>  struct xsk_buff_pool;
> +struct xsk_mp;
>  struct xdp_rxq_info;
>  struct xsk_cb_desc;
>  struct xsk_queue;
> @@ -54,6 +55,8 @@ struct xsk_buff_pool {
>         spinlock_t xsk_tx_list_lock;
>         refcount_t users;
>         struct xdp_umem *umem;
> +       /* RX with explicit return, see net/xdp/xsk_mp.c */
> +       struct xsk_mp *mp;
>         struct work_struct work;
>         /* Protects generic receive in shared and non-shared umem mode. *=
/
>         spinlock_t rx_lock;
> diff --git a/include/uapi/linux/if_xdp.h b/include/uapi/linux/if_xdp.h
> index 50d67df78911..60f01759a1d4 100644
> --- a/include/uapi/linux/if_xdp.h
> +++ b/include/uapi/linux/if_xdp.h
> @@ -45,6 +45,14 @@
>   */
>  #define XDP_UMEM_TX_METADATA_LEN       (1 << 2)
>
> +/* With explicit return, the kernel and the driver decide where packets
> + * land in a chunk, how many share it and the headroom: userspace only
> + * supplies chunks on FILL. An RX descriptor does not give its chunk
> + * back, and a packet may span chunks. Needs aligned page-sized chunks
> + * and no headroom.
> + */
> +#define XDP_UMEM_EXPLICIT_RETURN       (1 << 4)
> +
>  struct sockaddr_xdp {
>         __u16 sxdp_family;
>         __u16 sxdp_flags;
> diff --git a/include/uapi/linux/netdev.h b/include/uapi/linux/netdev.h
> index 9026e0414fbe..0e2b4cdf1ef4 100644
> --- a/include/uapi/linux/netdev.h
> +++ b/include/uapi/linux/netdev.h
> @@ -112,6 +112,7 @@ enum {
>         NETDEV_A_PAGE_POOL_DETACH_TIME,
>         NETDEV_A_PAGE_POOL_DMABUF,
>         NETDEV_A_PAGE_POOL_IO_URING,
> +       NETDEV_A_PAGE_POOL_XSK,
>
>         __NETDEV_A_PAGE_POOL_MAX,
>         NETDEV_A_PAGE_POOL_MAX =3D (__NETDEV_A_PAGE_POOL_MAX - 1)
> diff --git a/net/core/dev.c b/net/core/dev.c
> index 9ca2bfedcab5..12e852cc3855 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -10813,6 +10813,22 @@ static void dev_xdp_uninstall(struct net_device =
*dev)
>         dev->xdp_from_upper =3D 0;
>  }
>
> +/* A queue of @dev has an XDP-only memory provider */
> +static bool dev_has_xdp_only_mp(const struct net_device *dev)
> +{
> +       const struct memory_provider_ops *ops;
> +       unsigned int i;
> +
> +       netdev_assert_locked_ops(dev);
> +       for (i =3D 0; i < dev->real_num_rx_queues; i++) {
> +               ops =3D dev->_rx[i].mp_params.mp_ops;
> +               if (ops && ops->flags & MP_XDP_ONLY)
> +                       return true;
> +       }
> +
> +       return false;
> +}
> +
>  static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack=
 *extack,
>                           struct bpf_xdp_link *link, struct bpf_prog *new=
_prog,
>                           struct bpf_prog *old_prog, u32 flags)
> @@ -10881,6 +10897,12 @@ static int dev_xdp_attach(struct net_device *dev=
, struct netlink_ext_ack *extack
>                 NL_SET_ERR_MSG(extack, "Active program does not match exp=
ected");
>                 return -EEXIST;
>         }
> +       if (cur_prog && !new_prog && !link && mode =3D=3D XDP_MODE_DRV &&
> +           dev_has_xdp_only_mp(dev)) {
> +               NL_SET_ERR_MSG(extack,
> +                              "An XDP-only provider needs the program");
> +               return -EBUSY;
> +       }
>
>         /* put effective new program into new_prog */
>         if (link)
> @@ -11190,6 +11212,16 @@ bool dev_mp_blocks_xdp(const struct net_device *=
dev)
>         return false;
>  }
>
> +/* A native program is attached, and dev_xdp_attach() keeps it while an
> + * AF_XDP socket receives with explicit return on @dev. A BPF link could=
 go
> + * without asking, and so could a program that an upper device propagate=
d.
> + */
> +bool dev_xdp_drv_prog_held(struct net_device *dev)
> +{
> +       return dev_xdp_prog_id(dev, XDP_MODE_DRV) &&
> +              !dev_xdp_link(dev, XDP_MODE_DRV) && !dev->xdp_from_upper;
> +}
> +
>  u32 dev_get_min_mp_channel_count(const struct net_device *dev)
>  {
>         int i;
> diff --git a/net/xdp/Kconfig b/net/xdp/Kconfig
> index 71af2febe72a..c9c68d3b3712 100644
> --- a/net/xdp/Kconfig
> +++ b/net/xdp/Kconfig
> @@ -2,6 +2,7 @@
>  config XDP_SOCKETS
>         bool "XDP sockets"
>         depends on BPF_SYSCALL
> +       select PAGE_POOL
>         default n
>         help
>           XDP sockets allows a channel between XDP programs and
> diff --git a/net/xdp/Makefile b/net/xdp/Makefile
> index 30cdc4315f42..add6c7a7dec4 100644
> --- a/net/xdp/Makefile
> +++ b/net/xdp/Makefile
> @@ -1,4 +1,4 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  obj-$(CONFIG_XDP_SOCKETS) +=3D xsk.o xdp_umem.o xsk_queue.o xskmap.o
> -obj-$(CONFIG_XDP_SOCKETS) +=3D xsk_buff_pool.o
> +obj-$(CONFIG_XDP_SOCKETS) +=3D xsk_buff_pool.o xsk_mp.o
>  obj-$(CONFIG_XDP_SOCKETS_DIAG) +=3D xsk_diag.o
> diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
> index d707fb308001..2cfe069e9959 100644
> --- a/net/xdp/xsk_buff_pool.c
> +++ b/net/xdp/xsk_buff_pool.c
> @@ -7,6 +7,7 @@
>  #include <net/xdp_sock_drv.h>
>
>  #include "xsk_queue.h"
> +#include "xsk_mp.h"
>  #include "xdp_umem.h"
>  #include "xsk.h"
>
> @@ -69,9 +70,14 @@ struct xsk_buff_pool *xp_create_and_assign_umem(struct=
 xdp_sock *xs,
>         if (!pool)
>                 goto out;
>
> -       pool->heads =3D kvzalloc_objs(*pool->heads, umem->chunks);
> -       if (!pool->heads)
> -               goto out;
> +       /* Receiving with explicit return and copy TX take none */
> +       if (!(umem->flags & XDP_UMEM_EXPLICIT_RETURN)) {
> +               pool->heads =3D kvzalloc_objs(*pool->heads, umem->chunks)=
;
> +               if (!pool->heads)
> +                       goto out;
> +               pool->heads_cnt =3D umem->chunks;
> +               pool->free_heads_cnt =3D umem->chunks;
> +       }
>
>         if (xs->tx)
>                 if (xp_alloc_tx_descs(pool, xs, max_segs))
> @@ -79,8 +85,6 @@ struct xsk_buff_pool *xp_create_and_assign_umem(struct =
xdp_sock *xs,
>
>         pool->chunk_mask =3D ~((u64)umem->chunk_size - 1);
>         pool->addrs_cnt =3D umem->size;
> -       pool->heads_cnt =3D umem->chunks;
> -       pool->free_heads_cnt =3D umem->chunks;
>         pool->headroom =3D umem->headroom;
>         pool->chunk_size =3D umem->chunk_size;
>         pool->chunk_shift =3D ffs(umem->chunk_size) - 1;
> @@ -189,6 +193,12 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
>         if (force_zc && force_copy)
>                 return -EINVAL;
>
> +       /* Explicit return lets the kernel place the packets, which is
> +        * neither of the classic modes
> +        */
> +       if (umem_flags & XDP_UMEM_EXPLICIT_RETURN && (force_zc || force_c=
opy))
> +               return -EOPNOTSUPP;

Just some food for thought and not something to address for this patch
set: would it make sense to have an "emulated" copy mode for your new
mode at some point in time, or could we just defer any copy use-case
to the legacy mode that exists today? Is there a use case for it
except "nice to have the exactly the same programming model for both
modes"? We do not want to add pointless code. The complexity seems to
be significant, but I have not looked into this at all.

> +
>         if (pool->tx_sw_csum && (netdev->priv_flags & IFF_TX_SKB_NO_LINEA=
R))
>                 return -EOPNOTSUPP;
>
> @@ -219,6 +229,13 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
>          */
>         hlist_add_head(&pool->dev_node, &netdev->xsk_pools);
>
> +       if (pool->umem->flags & XDP_UMEM_EXPLICIT_RETURN) {
> +               err =3D xsk_mp_bind(pool, netdev, queue_id, flags);
> +               if (err)
> +                       goto err_unbind;
> +               return 0;
> +       }
> +
>         if (force_copy)
>                 /* For copy-mode, we are done. */
>                 return 0;
> @@ -271,6 +288,7 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
>  err_unreg_pool:
>         if (!force_zc)
>                 err =3D 0; /* fallback to copy mode */
> +err_unbind:
>         if (err) {
>                 pool->umem->flags =3D umem_flags;
>                 xsk_clear_pool_at_qid(netdev, queue_id);
> @@ -288,6 +306,9 @@ int xp_assign_dev_shared(struct xsk_buff_pool *pool, =
struct xdp_sock *umem_xs,
>         struct xdp_umem *umem =3D umem_xs->umem;
>
>         flags =3D umem->zc ? XDP_ZEROCOPY : XDP_COPY;
> +       /* Explicit return has no copy mode */
> +       if (umem->flags & XDP_UMEM_EXPLICIT_RETURN)
> +               flags =3D 0;
>
>         if (umem->flags & XDP_UMEM_SG_FLAG)
>                 flags |=3D XDP_USE_SG;
> @@ -303,7 +324,10 @@ static void __xp_clear_dev(struct xsk_buff_pool *poo=
l)
>         struct net_device *netdev =3D pool->netdev;
>
>         netdev_assert_locked_ops_compat(netdev);
> -       xp_disable_drv_zc(pool);
> +       if (pool->mp)
> +               xsk_mp_unbind(pool);
> +       else
> +               xp_disable_drv_zc(pool);
>         xsk_clear_pool_at_qid(netdev, pool->queue_id);
>         hlist_del(&pool->dev_node);
>         pool->netdev =3D NULL;
> diff --git a/net/xdp/xsk_mp.c b/net/xdp/xsk_mp.c
> new file mode 100644
> index 000000000000..0e33fd4d9fd5
> --- /dev/null
> +++ b/net/xdp/xsk_mp.c
> @@ -0,0 +1,443 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/* AF_XDP RX with explicit return
> + *
> + * Userspace hands page-sized UMEM chunks to the kernel through the FILL
> + * ring, and only XDP_RX_CHUNK_RETURNED gives them back. Each chunk
> + * becomes a net_iov of a page pool memory provider, and the device spli=
ts it
> + * as it splits pages: a chunk may hold several RX buffers, and a packet=
 may
> + * span chunks.
> + *
> + * One context at a time owns the provider state of a queue: the queue's
> + * NAPI, in softirq, busy polling or its thread, or a driver operation t=
hat
> + * runs only while that NAPI cannot use the rings, as a queue restart or=
 an
> + * error recovery does. A driver that lets the provider in agrees, see
> + * PP_FLAG_ALLOW_XDP_ONLY_NETMEM. It fills and drains its rings only whi=
le
> + * the queue's NAPI cannot use them, so the owner reads FILL and changes=
 the
> + * chunk states without a lock. The exception is a page pool that goes
> + * away: it releases the chunks it never handed out from any context, on=
to
> + * a lock-free list.
> + *
> + * The kernel maps the chunks through the UMEM mapping, so XDP programs =
read
> + * and write the packets in place. The kernel stores none of its own dat=
a in
> + * the chunks: the shared info of a packet lives in the buffer pool, see
> + * %XDP_FLAGS_SINFO_EXT, and the core turns every verdict that would bui=
ld an
> + * skb or a frame in the buffers into a drop.
> + */
> +
> +#include <linux/nospec.h>
> +#include <net/netdev_queues.h>
> +#include <net/netdev_rx_queue.h>
> +#include <net/page_pool/helpers.h>
> +#include <net/page_pool/memory_provider.h>
> +#include <net/xdp_sock_drv.h>
> +
> +#include "../core/dev.h"
> +#include "xsk_queue.h"
> +#include "xsk_mp.h"
> +
> +#define XSK_MP_DMA_ATTR (DMA_ATTR_WEAK_ORDERING | DMA_ATTR_SKIP_CPU_SYNC=
)
> +/* Chunks a refill tops up to with released ones */
> +#define XSK_MP_RESERVE 32
> +
> +/* &net_iov.mp_state: whether userspace or the kernel has the chunk */
> +enum {
> +       XSK_MP_USER,
> +       XSK_MP_LENT,
> +};
> +
> +struct xsk_mp {
> +       struct net_iov_area area;
> +       struct device *dev;
> +       struct xsk_buff_pool *pool;
> +       /* NULL once no queue uses the provider */
> +       struct netdev_rx_queue *rxq;
> +       refcount_t refs;
> +       /* NULL once no queue refills from the provider. Its consumer is =
the
> +        * owner of the queue, see the top of this file.
> +        */
> +       struct xsk_queue *fq;
> +       /* One node per chunk: chunks that page pools released, from any
> +        * context
> +        */
> +       struct llist_node *nodes;
> +       struct llist_head released;
> +};
> +
> +static void xsk_mp_free(struct xsk_mp *mp)
> +{
> +       kvfree(mp->nodes);
> +       kvfree(mp->area.niovs);
> +       kfree(mp);
> +}
> +
> +static void xsk_mp_put(struct xsk_mp *mp)
> +{
> +       if (refcount_dec_and_test(&mp->refs))
> +               xsk_mp_free(mp);
> +}
> +
> +static int xsk_mp_init(struct page_pool *pp)
> +{
> +       struct xsk_mp *mp =3D pp->mp_priv;
> +
> +       /* Each net_iov is one chunk, mapped for one device */
> +       if (pp->p.order)
> +               return -E2BIG;
> +       if (pp->p.dev !=3D mp->dev || pp->p.offset + pp->p.max_len > PAGE=
_SIZE)
> +               return -EINVAL;
> +       /* A chunk that its page pool takes back from FILL keeps the page
> +        * pool info, see xsk_mp_take_fill(), and would miss the callback
> +        */
> +       if (pp->slow.init_callback)
> +               return -EOPNOTSUPP;
> +       /* Rings that keep every chunk posted leave none to replace the o=
nes
> +        * the device filled: mlx5 posts about 16K pages per queue at MTU
> +        * 9000.
> +        */
> +       if (pp->p.pool_size + PP_ALLOC_CACHE_SIZE >=3D mp->area.num_niovs=
)
> +               return -ENOSPC;
> +
> +       refcount_inc(&mp->refs);
> +       return 0;
> +}
> +
> +static void xsk_mp_destroy(struct page_pool *pp)
> +{
> +       xsk_mp_put(pp->mp_priv);
> +}
> +
> +/* Takes the chunks of FILL entries into the cache of @pp, which holds t=
hem
> + * from now on: a chunk that userspace has counts against no page pool. =
It
> + * keeps the info of the page pool it went back from, which takes it bac=
k
> + * cheaply. Returns the number of chunks taken. The owner of the queue i=
s
> + * the only consumer of FILL.
> + */
> +static u32 xsk_mp_take_fill(struct xsk_mp *mp, struct page_pool *pp,
> +                           struct xsk_queue *fq)
> +{
> +       u32 i, entries, cons, mask, nr, n =3D 0, held =3D 0;
> +       struct net_iov *niov, *niovs =3D mp->area.niovs;
> +       struct xdp_umem_ring *ring;
> +       netmem_ref netmem;
> +       bool lent;
> +       u64 addr;
> +
> +       /* One cache worth, bounding NAPI work */
> +       entries =3D fq ? xskq_cons_nb_entries(fq, PP_ALLOC_CACHE_SIZE) : =
0;
> +       if (!entries)
> +               return 0;
> +
> +       nr =3D mp->area.num_niovs;
> +       ring =3D (struct xdp_umem_ring *)fq->ring;
> +       mask =3D fq->ring_mask;
> +       cons =3D fq->cached_cons;
> +       for (i =3D 0; i < entries; i++) {
> +               addr =3D ring->desc[(cons + i) & mask];
> +               niov =3D &niovs[array_index_nospec((u32)(addr >> PAGE_SHI=
FT),
> +                                                nr)];
> +               /* A chunk on FILL twice would be in two places at once. =
This
> +                * pairs with the release that gave it to userspace.
> +                */
> +               lent =3D smp_load_acquire(&niov->mp_state) !=3D XSK_MP_US=
ER;
> +               if (unlikely(addr >=3D (u64)nr << PAGE_SHIFT || lent)) {
> +                       fq->invalid_descs++;
> +                       continue;
> +               }
> +
> +               WRITE_ONCE(niov->mp_state, XSK_MP_LENT);
> +               netmem =3D net_iov_to_netmem(niov);
> +               if (netmem_get_pp(netmem) =3D=3D pp)
> +                       held++;
> +               else
> +                       net_mp_niov_set_page_pool(pp, niov);
> +               pp->alloc.cache[n++] =3D netmem;
> +       }
> +       net_mp_hold_page_pool(pp, held);
> +
> +       xskq_cons_release_n(fq, entries);
> +       __xskq_cons_release(fq);
> +       return n;
> +}
> +
> +/* Tops up the cache of @pp, which holds @n chunks, with chunks that pag=
e
> + * pools released. A reserve, not a source. Each chunk it adds stays in
> + * circulation, so take only what FILL could not give. The owner of the
> + * queue is the only consumer of the list, as llist_del_first() needs.
> + */
> +static u32 xsk_mp_take_released(struct xsk_mp *mp, struct page_pool *pp,
> +                               u32 n)
> +{
> +       struct llist_node *node;
> +       struct net_iov *niov;
> +
> +       /* The page pool cache has 8 entries with 64K pages */
> +       while (n < min(XSK_MP_RESERVE, PP_ALLOC_CACHE_SIZE)) {
> +               node =3D llist_del_first(&mp->released);
> +               if (!node)
> +                       break;
> +               niov =3D &mp->area.niovs[node - mp->nodes];
> +               net_mp_niov_set_page_pool(pp, niov);
> +               pp->alloc.cache[n++] =3D net_iov_to_netmem(niov);
> +       }
> +       return n;
> +}
> +
> +static netmem_ref xsk_mp_alloc_netmems(struct page_pool *pp, gfp_t gfp)
> +{
> +       struct xsk_mp *mp =3D pp->mp_priv;
> +       /* The NAPI owns the need_wakeup flags */
> +       bool napi =3D in_softirq() && !in_hardirq();
> +       struct xsk_queue *fq;
> +       dma_addr_t dma;
> +       u32 i, n;
> +
> +       /* An owner outside the NAPI holds the instance lock. The pool ke=
eps
> +        * its device for as long as the provider, while stop clears @rxq=
.
> +        */
> +       lockdep_assert_once(napi || lockdep_is_held(&mp->pool->netdev->lo=
ck));
> +
> +       /* See xsk_mp_stop() */
> +       fq =3D READ_ONCE(mp->fq);
> +       /* The page pool asks only once its cache is empty */
> +       n =3D xsk_mp_take_fill(mp, pp, fq);
> +       n =3D xsk_mp_take_released(mp, pp, n);
> +       /* Ask for a wakeup only while FILL runs dry, as zero copy driver=
s do:
> +        * a wakeup schedules the NAPI, which a busy poller would rather =
run
> +        * itself. Process context refills new queues only and leaves the
> +        * flag to bind and to their NAPI, which the driver runs once aft=
er a
> +        * start.
> +        */
> +       if (napi && fq) {
> +               if (n)
> +                       xsk_clear_rx_need_wakeup(mp->pool);
> +               else
> +                       xsk_set_rx_need_wakeup(mp->pool);
> +       }
> +       if (fq && !n)
> +               fq->queue_empty_descs++;
> +       if (!n)
> +               return 0;
> +
> +       for (i =3D 0; i < n; i++) {
> +               dma =3D page_pool_get_dma_addr_netmem(pp->alloc.cache[i])=
;
> +               dma_sync_single_range_for_device(pp->p.dev, dma, pp->p.of=
fset,
> +                                                pp->p.max_len, pp->p.dma=
_dir);
> +       }
> +
> +       pp->alloc.count =3D n - 1;
> +       return pp->alloc.cache[n - 1];
> +}
> +
> +static bool xsk_mp_release_netmem(struct page_pool *pp, netmem_ref netme=
m)
> +{
> +       struct net_iov *niov =3D netmem_to_net_iov(netmem);
> +       struct xsk_mp *mp =3D pp->mp_priv;
> +
> +       net_mp_niov_clear_page_pool(niov);
> +       llist_add(&mp->nodes[net_iov_idx(niov)], &mp->released);
> +       return false;
> +}
> +
> +static int xsk_mp_nl_fill(void *mp_priv, struct sk_buff *rsp,
> +                         struct netdev_rx_queue *rxq)
> +{
> +       /* Queue dumps show NETDEV_A_QUEUE_XSK through the queue's pool *=
/
> +       if (rxq)
> +               return 0;
> +       return nla_put_empty_nest(rsp, NETDEV_A_PAGE_POOL_XSK);
> +}
> +
> +/* No queue DMAs to the UMEM any longer: the queue restarted without the
> + * provider, or the device went away, so nothing refills from it
> + */
> +static void xsk_mp_stop(struct xsk_mp *mp)
> +{
> +       struct xsk_queue *fq =3D mp->fq;
> +
> +       WRITE_ONCE(mp->rxq, NULL);
> +       WRITE_ONCE(mp->fq, NULL);
> +       /* Wait for wakeups that found the provider or the queue */
> +       synchronize_net();
> +       if (fq)
> +               xp_dma_unmap(mp->pool, XSK_MP_DMA_ATTR);
> +}
> +
> +/* Device unregister, after the queue stopped */
> +static void xsk_mp_uninstall(void *mp_priv, struct netdev_rx_queue *rxq)
> +{
> +       memset(&rxq->mp_params, 0, sizeof(rxq->mp_params));
> +       xsk_mp_stop(mp_priv);
> +}
> +
> +static const struct memory_provider_ops xsk_mp_ops =3D {
> +       .alloc_netmems  =3D xsk_mp_alloc_netmems,
> +       .release_netmem =3D xsk_mp_release_netmem,
> +       .init           =3D xsk_mp_init,
> +       .destroy        =3D xsk_mp_destroy,
> +       .nl_fill        =3D xsk_mp_nl_fill,
> +       .uninstall      =3D xsk_mp_uninstall,
> +       .flags          =3D MP_XDP_ONLY,
> +};
> +
> +static struct xsk_mp *xsk_mp_create(struct xsk_buff_pool *pool,
> +                                   struct device *dev)
> +{
> +       u32 i, nr =3D pool->umem->chunks;
> +       struct net_iov *niov;
> +       struct xsk_mp *mp;
> +       dma_addr_t dma;
> +
> +       mp =3D kzalloc_obj(*mp, GFP_KERNEL_ACCOUNT);
> +       if (!mp)
> +               return ERR_PTR(-ENOMEM);
> +
> +       /* See &xdp_rxq_info.xdp_only_area */
> +       BUILD_BUG_ON(offsetof(struct xsk_mp, area));
> +
> +       mp->area.niovs =3D kvcalloc(nr, sizeof(*niov), GFP_KERNEL_ACCOUNT=
);
> +       mp->nodes =3D kvcalloc(nr, sizeof(*mp->nodes), GFP_KERNEL_ACCOUNT=
);
> +       if (!mp->area.niovs || !mp->nodes) {
> +               xsk_mp_free(mp);
> +               return ERR_PTR(-ENOMEM);
> +       }
> +
> +       mp->area.num_niovs =3D nr;
> +       /* Chunks are pages, see XDP_UMEM_EXPLICIT_RETURN */
> +       mp->area.xdp_vaddr =3D pool->addrs;
> +       mp->area.xdp_vsize =3D (size_t)nr << PAGE_SHIFT;
> +       mp->area.xdp_shift =3D PAGE_SHIFT;
> +       /* XDP runs on the queue only while the pool is bound, see
> +        * xsk_mp_unbind()
> +        */
> +       mp->area.xdp_sinfo =3D &pool->sinfo;
> +       mp->dev =3D dev;
> +       mp->pool =3D pool;
> +       mp->fq =3D pool->fq;
> +       init_llist_head(&mp->released);
> +       refcount_set(&mp->refs, 1);
> +
> +       /* Chunks are pages, see XDP_UMEM_EXPLICIT_RETURN */
> +       for (i =3D 0; i < nr; i++) {
> +               niov =3D &mp->area.niovs[i];
> +               dma =3D pool->dma_pages[i] & ~XSK_NEXT_PG_CONTIG_MASK;
> +               net_iov_init(niov, &mp->area, NET_IOV_XSK);
> +               if (net_mp_niov_set_dma_addr(niov, dma)) {
> +                       xsk_mp_free(mp);
> +                       return ERR_PTR(-ERANGE);
> +               }
> +       }
> +
> +       return mp;
> +}
> +
> +/* Sockets sharing the pool find no provider after the grace period of
> + * xsk_mp_stop(), see xsk_wakeup()
> + */
> +static void xsk_mp_detach(struct xsk_buff_pool *pool)
> +{
> +       struct xsk_mp *mp =3D pool->mp;
> +
> +       WRITE_ONCE(pool->mp, NULL);
> +       xsk_mp_stop(mp);
> +       xsk_mp_put(mp);
> +       static_branch_dec(&xdp_only_mp_key);
> +}
> +
> +/**
> + * xsk_mp_bind - install the UMEM of @pool as the provider of an RX queu=
e
> + * @pool: buffer pool with an XDP_UMEM_EXPLICIT_RETURN UMEM
> + * @dev: device of the queue
> + * @queue_id: RX queue
> + * @flags: bind flags
> + *
> + * Context: RTNL and the instance lock of @dev.
> + * Return: 0 on success. No copy mode takes over on error.
> + */
> +int xsk_mp_bind(struct xsk_buff_pool *pool, struct net_device *dev,
> +               u16 queue_id, u16 flags)
> +{
> +       struct pp_memory_provider_params p =3D { .mp_ops =3D &xsk_mp_ops =
};
> +       u32 needed =3D NETDEV_XDP_ACT_BASIC | NETDEV_XDP_ACT_REDIRECT;
> +       struct device *dma_dev;
> +       struct xsk_mp *mp;
> +       int err;
> +
> +       /* The provider changes what the program of the queue does to eve=
ry
> +        * packet, and keeps the program from going
> +        */
> +       if (!capable(CAP_NET_ADMIN))
> +               return -EPERM;
> +
> +       /* Without a wakeup, a queue that used up the FILL ring stays dry=
 */
> +       if (!(flags & XDP_USE_NEED_WAKEUP))
> +               return -EINVAL;
> +
> +       if (flags & XDP_USE_SG)
> +               needed |=3D NETDEV_XDP_ACT_RX_SG;
> +       /* The queue must receive, and the device must take the queue bac=
k
> +        * and run programs on what it gives the socket
> +        */
> +       if (!dev->queue_mgmt_ops || (dev->xdp_features & needed) !=3D nee=
ded ||
> +           queue_id >=3D dev->real_num_rx_queues)
> +               return -EOPNOTSUPP;
> +
> +       /* The program of another device would see a leased queue's packe=
ts */
> +       if (netif_rxq_is_leased(dev, queue_id))
> +               return -EOPNOTSUPP;
> +
> +       /* The device of the queue's page pools, which may differ per que=
ue */
> +       dma_dev =3D netdev_queue_get_dma_dev(dev, queue_id, NETDEV_QUEUE_=
TYPE_RX);
> +       if (!dma_dev)
> +               return -EOPNOTSUPP;
> +
> +       /* Without a program, drivers would build skbs from the buffers *=
/
> +       if (!dev_xdp_drv_prog_held(dev))
> +               return -ENOENT;
> +
> +       err =3D xp_dma_map(pool, dma_dev, XSK_MP_DMA_ATTR, pool->umem->pg=
s,
> +                        pool->umem->npgs);
> +       if (err)
> +               return err;
> +
> +       mp =3D xsk_mp_create(pool, dma_dev);
> +       if (IS_ERR(mp)) {
> +               xp_dma_unmap(pool, XSK_MP_DMA_ATTR);
> +               return PTR_ERR(mp);
> +       }
> +
> +       /* Until the first refill of the NAPI: the queue may need FILL to
> +        * start. Set before the NAPI runs, which owns the flags after th=
at.
> +        */
> +       xsk_set_rx_need_wakeup(pool);
> +
> +       /* The core keeps XDP-only buffers to the socket once the queue r=
uns */
> +       static_branch_inc(&xdp_only_mp_key);
> +       mp->rxq =3D __netif_get_rx_queue(dev, queue_id);
> +       pool->mp =3D mp;
> +       p.mp_priv =3D mp;
> +       err =3D netif_mp_open_rxq(dev, queue_id, &p, NULL);
> +       if (err) {
> +               xsk_mp_detach(pool);
> +               return err;
> +       }
> +
> +       return 0;
> +}
> +
> +/* Context: RTNL and the instance lock of the device */
> +void xsk_mp_unbind(struct xsk_buff_pool *pool)
> +{
> +       struct pp_memory_provider_params p =3D {
> +               .mp_ops =3D &xsk_mp_ops,
> +               .mp_priv =3D pool->mp,
> +       };
> +       struct xsk_mp *mp =3D pool->mp;
> +
> +       /* Unregister may have uninstalled the provider already. A queue =
that
> +        * cannot restart without it may still use the UMEM: stop the dev=
ice.
> +        */
> +       if (READ_ONCE(mp->rxq) &&
> +           netif_mp_close_rxq(pool->netdev, pool->queue_id, &p))
> +               netif_close(pool->netdev);
> +       xsk_mp_detach(pool);
> +}
> diff --git a/net/xdp/xsk_mp.h b/net/xdp/xsk_mp.h
> new file mode 100644
> index 000000000000..e6c965bd3b2c
> --- /dev/null
> +++ b/net/xdp/xsk_mp.h
> @@ -0,0 +1,14 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/* AF_XDP RX with explicit return, see xsk_mp.c */
> +
> +#ifndef XSK_MP_H_
> +#define XSK_MP_H_
> +
> +struct net_device;
> +struct xsk_buff_pool;
> +
> +int xsk_mp_bind(struct xsk_buff_pool *pool, struct net_device *dev,
> +               u16 queue_id, u16 flags);
> +void xsk_mp_unbind(struct xsk_buff_pool *pool);
> +
> +#endif /* XSK_MP_H_ */
> diff --git a/tools/include/uapi/linux/if_xdp.h b/tools/include/uapi/linux=
/if_xdp.h
> index 50d67df78911..60f01759a1d4 100644
> --- a/tools/include/uapi/linux/if_xdp.h
> +++ b/tools/include/uapi/linux/if_xdp.h
> @@ -45,6 +45,14 @@
>   */
>  #define XDP_UMEM_TX_METADATA_LEN       (1 << 2)
>
> +/* With explicit return, the kernel and the driver decide where packets
> + * land in a chunk, how many share it and the headroom: userspace only
> + * supplies chunks on FILL. An RX descriptor does not give its chunk
> + * back, and a packet may span chunks. Needs aligned page-sized chunks
> + * and no headroom.
> + */
> +#define XDP_UMEM_EXPLICIT_RETURN       (1 << 4)
> +
>  struct sockaddr_xdp {
>         __u16 sxdp_family;
>         __u16 sxdp_flags;
> diff --git a/tools/include/uapi/linux/netdev.h b/tools/include/uapi/linux=
/netdev.h
> index 9026e0414fbe..0e2b4cdf1ef4 100644
> --- a/tools/include/uapi/linux/netdev.h
> +++ b/tools/include/uapi/linux/netdev.h
> @@ -112,6 +112,7 @@ enum {
>         NETDEV_A_PAGE_POOL_DETACH_TIME,
>         NETDEV_A_PAGE_POOL_DMABUF,
>         NETDEV_A_PAGE_POOL_IO_URING,
> +       NETDEV_A_PAGE_POOL_XSK,
>
>         __NETDEV_A_PAGE_POOL_MAX,
>         NETDEV_A_PAGE_POOL_MAX =3D (__NETDEV_A_PAGE_POOL_MAX - 1)
> --
> 2.56.1
>
>
