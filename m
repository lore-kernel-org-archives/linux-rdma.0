Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651912;
	b=R0ELQixr3xQdxGTRDDWLhsw1MnTCTEfy9u3MC0UDvng3o5WDnR5uDxiLwhRQ/lcS4uRl
	 fZsSqBbsPNbraQKs0nBLW3GWGQw2nyZMkUv2iV2nL6uFQZ53h1XWyjEGttpFePYteP5p5
	 Inoi+C6A7cJpOpw6AorI/OjMy4JUOPIAIVxl7wE8TER5N0ht0TszyRY5MJfRRrwI5BtdS
	 DQP8ojDYvJBVpESD7CQzon5Z66hpr8+2RUVOczFYQdIsidC9M80HMLZ+Uedw+Je/JyOta
	 Ohxaz5okq2wNcp+3oSP1zKn4+uHMmYr3dA4Ht+5/bf4HSKRdGkSmL9YnxcMEX1DYsVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0It0cELoKpZ+rsYREispNwg4zxvnry704JlFvLAdFfs=;
	b=oEfWxU+UEvQLpdRCIj3AY34g+kkJw8yjcfQWv7pGHERSIsBdEqWatxSquATtLwyALoZH
	 muRQGkDvJumwvrxA4BRLYFTy9RAK6kta9BqmqNjbJwMDtgQBnSaiwgpxko9tPprFMaFaF
	 yhp/XnrD4I7+uZKkwzMrRZap4gbBWAos4nNb5BasH+9MRAQQlbq7pHZrUL69gsItpBDmC
	 3qWnXhM/669MJArCtkNZ0SgrtnyViTYMx7o6HLmGFfptywK/tGpUv6F+EHvT1PO4bNTJa
	 hGiyXAXrqnT5fqCY3HPNtQ0QZFItJsff6MqOJJ72Mg70uc4JkdIdBmJk4ECQbdLNaSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tr0ULGVv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B97E606A322
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 13:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B97E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tr0ULGVv
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f07a960666so33765075ad.1
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 05:58:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796651910; cv=none;
        d=google.com; s=arc-20260327;
        b=YXBVPRCIHds21QBXitNEV/AGMjK5WsSDB68h049rd40KTrf5lt+nBADcypjOeVSb4A
         N4hlZSBdRJMINS8FVfwzIcvmdlr7QrObHG8Ic04JmsXcmEETrVOAwCVBFCQGNkHTTWYr
         wfyxTfZsRtXL+GLJYvyUmLyrVwkL3Vt3nt+PC9VqmPu8f27GrNWIUt7TIbgmI3SYpl7L
         OsXFpmcd7TtnUHBxNGlsj8HqL9VJ10bf2Sr+RWd7v/P9THtNVn9OV9jfni1W05lbbawM
         dm0ow+TDQ00cR1Le1Glc6UnV7c0wPZiCh5yHPTuR6SMapE36AZAcV7FKQgPsPlG/3Ot+
         8NZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0It0cELoKpZ+rsYREispNwg4zxvnry704JlFvLAdFfs=;
        fh=9CusDHZrNLvPpkPULSK9Ttu6aVXDaQMLqYMg/X5FAug=;
        b=MV/C7wLk4mgV/Sj92xXV9OF9Np3JzmnAVbTEF27QXgZQZ4QS+v4FAkocagxKBqY2r4
         EL6CrDCAo7Bqjkw0LM+O58XAwETmfMJLRdQomzNeMarJ6ULCvxNi6XsA7fqochXVU/qP
         xZTi9mj9EQBquusJPDf6sPMNGWze/JXsLaLwjEXNbQgICngpB2ufmBdCQrjOJZuqSMAA
         KgVd2CqxNhvPHZYdkO1tuWIBbZAh/Thdn1dMvb9Th3gnTmALH2i2GvPUUiyBMl+6uuZx
         As3LmosMf5Eei0oWNgTXF1FaQNbHFIj2cfadcnKZHInAI2CDH555XAvnEyoFx5hovuY6
         Ovbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796651910; x=1797256710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0It0cELoKpZ+rsYREispNwg4zxvnry704JlFvLAdFfs=;
        b=Tr0ULGVvqVw5ZMvNQw4iY73vu3NIErOYFouFK02aylmz4p74H9QR3FlWdO9Xw14vx7
         UJQlbgOGlbbKgpNdQASJPM0JpYfrPvo5CInv/j3RiuyNtaPixCaMAre7bqwHBHwDi7Nr
         /eJ8wtElvOtzR4o/DSaWeOmXfkDX0DJn1g6tP7guf6J9QSVUcciwlA3p7voln2f8b92A
         hi2KvH1BfS0ybh7FGEb2jGamUZboARM1qzH5+JdqhpZixcidGagKcphZvKv/LQszIi9d
         3bOn5DSFyAuWXU2oL90iioyyIhTW43IU6GxFEmgQ3fwpYnIopXhUJ+msCkTQ/QqqyU5X
         8XHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651910; x=1797256710;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0It0cELoKpZ+rsYREispNwg4zxvnry704JlFvLAdFfs=;
        b=zXALBRgy7x4lwIfOkpnGIb7UeDO9soYzabmH98Jw2N8Iw12kWk/9gakqrlztzcxI2U
         cFsIxK/8+XK9CmlUjHOMeYDdBgJ/p9VlxpA2/DQixtWA1CyvaBpEadoFvgxn5MGqtBGx
         OizNR5RwRGYzx/0ymWcbj0HKRjcSpORKHZuE4zV/lx5bhFHpM8LFk7pOlm+awMa0QWRO
         dsG31tj5xeng6qS4A3JD8Zuem4/IPDQJj520WX75M4zhIYfzWO05AI3NxbaEZncgi0AB
         CRXrFjykuGCv4fDWSqbVd9XUQWqR0YJaYXs37Oh/BqjaCjhqcdgU7OXv9BWwozF97tW8
         sf3w==
X-Forwarded-Encrypted: i=1; AL+hErHb9v4ZZeVowBwnyA9aL4umYjgLFxl8L8YU15cECU1qBL3Kph27VX4zCvETBK2YUPGOh+rEaB1Rdd7T@vger.kernel.org
X-Gm-Message-State: AB4q+uFmn9b0uTcpm2/rEinC2AI/5JUovjiyNtARhfJHCOR96KW2k2gK
	MEi3Zq2WroEognIhOsPbNLdUv8nc5MHUwaC4Q4vghVnhMXkOH9LG8XAd/LeWwiUUBUZf7Ll43BK
	pvTuVyzzh0XJNfdauvHr6WO9dA7bynvk=
X-Gm-Gg: AZFdTZcnJ9hY1iCMdkkrNWJTNQT4dJZorb2BAx5VfKlxPi85k4oAYzabNvFFxluSqgt
	h8Scgnx6NnaG3HdpNi2vmEO79NWvKOtAHbp/f5ZMyLBF9mSZmq/aMD47CC/lS60GZYf5p2EAnO9
	9gWaYBUVQXvHxOLvNsM2mUHqfQXs4eQ6gFXVmCzDp97zzXmIfxK+yX3hWb61eao7PW6ucWee9gg
	PUYPIn3LvTU7jSTajp8Daq6BZDcI91TSqFF2UCVo/3e0u8wZplE8xBJit2dPo4ZpwV3Ik5+tRez
	H07CSVj2IwRSxwtEl6eMklos4WPGEUfegf8MOH2jWlIR0GiysV0K+dr2uTPqf+/7OGCw4SyZUvo
	eEA4+BT/d6Q3pzga2UXGVvTPOF0048rkMItNKR1Yus4llTEuTRhSMdUINtyLo
X-Received: by 2002:a17:903:228e:b0:2ef:f280:40ae with SMTP id
 d9443c01a7336-2f1ba139d02mr111974885ad.12.1796651910305; Mon, 07 Dec 2026
 05:58:30 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204162723.755897-1-bjorn@kernel.org> <20261204162723.755897-7-bjorn@kernel.org>
In-Reply-To: <20261204162723.755897-7-bjorn@kernel.org>
From: Magnus Karlsson <magnus.karlsson@gmail.com>
Date: Mon, 7 Dec 2026 14:58:16 +0100
X-Gm-Features: Aa3M54prfkXU7HQfe9lLCd__EZQ2mYBz3BjRUofOVbu0y4DclDeKrH0NHJl3rNI
Message-ID: <CAJ8uoz3V+yzr9yGPmMc_g2zABnWzoRsb0bk2L-_b0n0Z41+8XQ@mail.gmail.com>
Subject: Re: [PATCH net-next v2 06/15] xsk: Deliver packets and return chunks explicitly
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

On Fri, 4 Dec 2026 at 17:30, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> wrote=
:
>
> Once a chunk holds several buffers, an RX descriptor can no longer
> give its chunk back.
>
> Deliver redirected XDP-only buffers to the queue's receiving socket,
> the first bound socket with an RX ring.
>
> Each buffer becomes one RX descriptor where the device put it, chained
> with XDP_PKT_CONTD, with the program's metadata in front of the head.
> An empty head becomes a zero-length descriptor only if it carries
> metadata. The socket drops and counts packets that do not fit its
> UMEM, XDP_USE_SG setting or RX ring. Redirects, traced by the
> xdp_redirect_map tracepoints, fail with -EOPNOTSUPP outside an XSKMAP
> and with -EINVAL to another socket.
>
> Once the kernel is done with a chunk whose buffer reached the socket,
> the new XDP_RX_CHUNK_RETURNED marks the descriptor of the buffer that
> freed it, or an empty descriptor if the device let go later. The RX
> ring keeps a slot for each chunk owed, so returns never wait, and
> packets drop that much earlier under overload. Returned chunks count
> against no page pool, so they pin none after a restart.
>
> The provider takes no lock, as the socket drops its references in the
> queue's NAPI. So the NAPI, or an operation that runs only while that
> NAPI cannot use the rings, makes every last put of a chunk and every
> RX ring write.
>
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> ---
>
> Notes (v2changes):
>     Changes in v2:
>     - Rename from "xsk: Deliver to the socket in the device's buffer
>       layout".
>     - Rename XDP_RX_CHUNK_FREE to XDP_RX_CHUNK_RETURNED (Magnus).
>     - Deliver an empty head with metadata as a zero-length first
>       descriptor with XDP_PKT_CONTD. v1 dropped such packets (Sashiko).
>     - Say in the uAPI comment of XDP_PKT_CONTD that single-buffer packets
>       never set it, as the options of their descriptor may carry
>       XDP_RX_CHUNK_RETURNED.
>     - Trace redirects and their errors in the xdp_redirect_map
>       tracepoints, at no cost while they are off (Sashiko).
>     - Stop counting a chunk that goes back to userspace against its page
>       pool, once per poll, so that chunks that userspace keeps hold no ol=
d
>       page pool alive after a restart (Sashiko).
>     - A hand-off writes the return descriptor itself, and the RX ring
>       keeps room for the chunks that the device still holds, replacing th=
e
>       list that the next poll posted (Sashiko).
>
>  include/net/xdp_sock.h            |   8 +
>  include/uapi/linux/if_xdp.h       |  21 +-
>  net/core/filter.c                 |  38 ++++
>  net/xdp/xsk.c                     |  28 ++-
>  net/xdp/xsk_mp.c                  | 365 +++++++++++++++++++++++++++++-
>  net/xdp/xsk_mp.h                  |   5 +
>  tools/include/uapi/linux/if_xdp.h |  21 +-
>  7 files changed, 463 insertions(+), 23 deletions(-)
>
> diff --git a/include/net/xdp_sock.h b/include/net/xdp_sock.h
> index 6e70b320b399..f56cacd5c343 100644
> --- a/include/net/xdp_sock.h
> +++ b/include/net/xdp_sock.h
> @@ -126,6 +126,8 @@ struct xsk_tx_metadata_ops {
>  int xsk_generic_rcv(struct xdp_sock *xs, struct xdp_buff *xdp);
>  int __xsk_map_redirect(struct xdp_sock *xs, struct xdp_buff *xdp);
>  void __xsk_map_flush(struct list_head *flush_list);
> +int xsk_mp_redirect(struct xdp_buff *xdp, enum bpf_map_type map_type,
> +                   void *fwd);
>  INDIRECT_CALLABLE_DECLARE(void xsk_destruct_skb(struct sk_buff *));
>
>  /**
> @@ -182,6 +184,12 @@ static inline int xsk_generic_rcv(struct xdp_sock *x=
s, struct xdp_buff *xdp)
>         return -ENOTSUPP;
>  }
>
> +static inline int xsk_mp_redirect(struct xdp_buff *xdp,
> +                                 enum bpf_map_type map_type, void *fwd)
> +{
> +       return -EOPNOTSUPP;
> +}
> +
>  static inline int __xsk_map_redirect(struct xdp_sock *xs, struct xdp_buf=
f *xdp)
>  {
>         return -EOPNOTSUPP;
> diff --git a/include/uapi/linux/if_xdp.h b/include/uapi/linux/if_xdp.h
> index 60f01759a1d4..a319e8d83a97 100644
> --- a/include/uapi/linux/if_xdp.h
> +++ b/include/uapi/linux/if_xdp.h
> @@ -47,9 +47,12 @@
>
>  /* With explicit return, the kernel and the driver decide where packets
>   * land in a chunk, how many share it and the headroom: userspace only
> - * supplies chunks on FILL. An RX descriptor does not give its chunk
> - * back, and a packet may span chunks. Needs aligned page-sized chunks
> - * and no headroom.
> + * supplies chunks on FILL, and a packet may span chunks. Receiving a
> + * buffer does not give its chunk back. A chunk is userspace's again
> + * once an RX descriptor carries XDP_RX_CHUNK_RETURNED for it, or,
> + * without a descriptor, when the receiving socket closes or the UMEM
> + * stops backing the queue. Needs aligned page-sized chunks and no
> + * headroom.
>   */
>  #define XDP_UMEM_EXPLICIT_RETURN       (1 << 4)
>
> @@ -182,12 +185,20 @@ struct xdp_desc {
>
>  /* Flag indicating that the packet continues with the buffer pointed out=
 by the
>   * next frame in the ring. The end of the packet is signalled by setting=
 this
> - * bit to zero. For single buffer packets, every descriptor has 'options=
' set
> - * to 0 and this maintains backward compatibility.
> + * bit to zero. Single buffer packets never set it, and this maintains
> + * backward compatibility.
>   */
>  #define XDP_PKT_CONTD (1 << 0)
>
>  /* TX packet carries valid metadata. */
>  #define XDP_TX_METADATA (1 << 1)
>
> +/* Flag on an RX descriptor of an XDP_UMEM_EXPLICIT_RETURN UMEM: the
> + * kernel is done with the UMEM chunk of the descriptor, and puts nothin=
g
> + * more in it. The chunk is userspace's again. An empty descriptor at th=
e
> + * chunk carries only this flag, when the device let go of the chunk aft=
er
> + * its last buffer.
> + */
> +#define XDP_RX_CHUNK_RETURNED (1 << 2)

I like the names here now. Much clearer.

One nit here is that I do not think we need to mention driver specific
stuff in this file. It is fine to just say "An empty descriptor can
carry only this flag", "It is possible to get a descriptor back
without a packet (len =3D=3D 0) but with this flag set", or something like
that. The reason why is not important to the user.

> +
>  #endif /* _UAPI_LINUX_IF_XDP_H */
> diff --git a/net/core/filter.c b/net/core/filter.c
> index 90e4bf78c689..71a4f93c2b20 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -4770,12 +4770,50 @@ __xdp_do_redirect_frame(struct bpf_redirect_info =
*ri, struct net_device *dev,
>         return err;
>  }
>
> +static noinline int xdp_redirect_xdp_only_traced(const struct net_device=
 *dev,
> +                                                struct xdp_buff *xdp,
> +                                                const struct bpf_prog *p=
rog,
> +                                                struct bpf_redirect_info=
 *ri)
> +{
> +       enum bpf_map_type map_type =3D ri->map_type;
> +       void *fwd =3D ri->tgt_value;
> +       u32 index =3D ri->tgt_index;
> +       u32 map_id =3D ri->map_id;
> +       int err;
> +
> +       ri->map_id =3D 0;
> +       ri->map_type =3D BPF_MAP_TYPE_UNSPEC;
> +       err =3D xsk_mp_redirect(xdp, map_type, fwd);
> +       if (err)
> +               _trace_xdp_redirect_map_err(dev, prog, fwd, map_type, map=
_id,
> +                                           index, err);
> +       else
> +               _trace_xdp_redirect_map(dev, prog, fwd, map_type, map_id,
> +                                       index);
> +       return err;
> +}
> +
>  int xdp_do_redirect(struct net_device *dev, struct xdp_buff *xdp,
>                     const struct bpf_prog *xdp_prog)
>  {
>         struct bpf_redirect_info *ri =3D bpf_net_ctx_get_ri();
>         enum bpf_map_type map_type =3D ri->map_type;
>
> +       if (static_branch_unlikely(&xdp_only_mp_key) &&
> +           xdp_buff_is_xdp_only(xdp)) {
> +               void *fwd;
> +
> +               if (trace_xdp_redirect_enabled() ||
> +                   trace_xdp_redirect_err_enabled())
> +                       return xdp_redirect_xdp_only_traced(dev, xdp, xdp=
_prog,
> +                                                           ri);
> +
> +               fwd =3D ri->tgt_value;
> +               ri->map_id =3D 0;
> +               ri->map_type =3D BPF_MAP_TYPE_UNSPEC;
> +               return xsk_mp_redirect(xdp, map_type, fwd);
> +       }
> +
>         if (map_type =3D=3D BPF_MAP_TYPE_XSKMAP)
>                 return __xdp_do_redirect_xsk(ri, dev, xdp, xdp_prog);
>
> diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> index 48a835e53518..482bb2cd94bf 100644
> --- a/net/xdp/xsk.c
> +++ b/net/xdp/xsk.c
> @@ -35,6 +35,7 @@
>  #include "../core/dev.h"
>
>  #include "xsk_queue.h"
> +#include "xsk_mp.h"
>  #include "xdp_umem.h"
>  #include "xsk.h"
>
> @@ -437,6 +438,12 @@ static bool xsk_dev_queue_valid(const struct xdp_soc=
k *xs,
>         return false;
>  }
>
> +/* The pool receives with explicit return, or did */
> +static bool xsk_explicit_return(const struct xdp_sock *xs)
> +{
> +       return xs->pool->umem->flags & XDP_UMEM_EXPLICIT_RETURN;
> +}
> +
>  static int xsk_rcv_check(struct xdp_sock *xs, struct xdp_buff *xdp, u32 =
len)
>  {
>         if (!xsk_is_bound(xs))
> @@ -454,8 +461,14 @@ static int xsk_rcv_check(struct xdp_sock *xs, struct=
 xdp_buff *xdp, u32 len)
>
>  static void xsk_flush(struct xdp_sock *xs)
>  {
> +       struct xsk_mp *mp =3D xs->pool->mp;
> +
> +       if (mp)
> +               xsk_mp_flush(mp);
>         xskq_prod_submit(xs->rx);
> -       __xskq_cons_release(xs->pool->fq);
> +       /* The provider releases FILL as it takes it, see xsk_mp_take_fil=
l() */
> +       if (!mp)
> +               __xskq_cons_release(xs->pool->fq);
>         sock_def_readable(&xs->sk);
>  }
>
> @@ -465,6 +478,11 @@ int xsk_generic_rcv(struct xdp_sock *xs, struct xdp_=
buff *xdp)
>         int err;
>
>         err =3D xsk_rcv_check(xs, xdp, len);
> +       /* A socket with explicit return takes buffers of its provider on=
ly */
> +       if (!err && xsk_explicit_return(xs)) {
> +               xs->rx_dropped++;
> +               err =3D -EOPNOTSUPP;
> +       }
>         if (!err) {
>                 spin_lock_bh(&xs->pool->rx_lock);
>                 err =3D __xsk_rcv(xs, xdp, len);
> @@ -489,6 +507,14 @@ static int xsk_rcv(struct xdp_sock *xs, struct xdp_b=
uff *xdp)
>                 return xsk_rcv_zc(xs, xdp, len);
>         }
>
> +       /* XDP-only buffers take xsk_mp_redirect(); others cannot go to a
> +        * socket with explicit return
> +        */
> +       if (xsk_explicit_return(xs)) {
> +               xs->rx_dropped++;
> +               return -EOPNOTSUPP;
> +       }
> +
>         err =3D __xsk_rcv(xs, xdp, len);
>         if (!err)
>                 xdp_return_buff(xdp);
> diff --git a/net/xdp/xsk_mp.c b/net/xdp/xsk_mp.c
> index 0e33fd4d9fd5..f7db0d6f788a 100644
> --- a/net/xdp/xsk_mp.c
> +++ b/net/xdp/xsk_mp.c
> @@ -5,23 +5,48 @@
>   * ring, and only XDP_RX_CHUNK_RETURNED gives them back. Each chunk
>   * becomes a net_iov of a page pool memory provider, and the device spli=
ts it
>   * as it splits pages: a chunk may hold several RX buffers, and a packet=
 may
> - * span chunks.
> + * span chunks. Each buffer of a packet that XDP redirects to the socket
> + * becomes one RX descriptor, at the address the device chose.
> + *
> + * The socket drops the page pool reference of each buffer it takes. A c=
hunk
> + * goes back to userspace once nothing in the kernel uses it, if a buffe=
r of
> + * it reached the socket: the descriptor of the buffer that freed it car=
ries
> + * XDP_RX_CHUNK_RETURNED, or, when the device lets go of the chunk later=
, an
> + * empty descriptor at the chunk does:
> + *
> + *   FILL 0x7000
> + *   RX {0x7100, A}
> + *   RX {0x7900, B, XDP_RX_CHUNK_RETURNED}
> + * or
> + *   RX {0x7000, 0, XDP_RX_CHUNK_RETURNED}
> + *
> + * Such a chunk no longer counts against its page pool, so that chunks t=
hat
> + * userspace keeps hold no page pool alive, and the page pool that takes=
 it
> + * from FILL counts it again. Chunks whose buffers all stayed in the ker=
nel, as
> + * for dropped packets, stay in the kernel.
>   *
>   * One context at a time owns the provider state of a queue: the queue's
>   * NAPI, in softirq, busy polling or its thread, or a driver operation t=
hat
>   * runs only while that NAPI cannot use the rings, as a queue restart or=
 an
>   * error recovery does. A driver that lets the provider in agrees, see
>   * PP_FLAG_ALLOW_XDP_ONLY_NETMEM. It fills and drains its rings only whi=
le
> - * the queue's NAPI cannot use them, so the owner reads FILL and changes=
 the
> - * chunk states without a lock. The exception is a page pool that goes
> - * away: it releases the chunks it never handed out from any context, on=
to
> - * a lock-free list.
> + * the queue's NAPI cannot use them, and the buffers leave it only to th=
e
> + * queue's socket, which drops its references in that NAPI. So the owner
> + * makes every last put of a chunk, and reads FILL, writes the RX ring a=
nd
> + * changes the chunk states and counts below without a lock. The excepti=
on
> + * is a page pool that goes away: it releases the chunks it never handed
> + * out from any context, onto a lock-free list.
> + *
> + * The RX ring keeps room for one descriptor per chunk that the kernel o=
wes
> + * back, so a return never waits for room: a packet that would leave les=
s is
> + * dropped.
>   *
>   * The kernel maps the chunks through the UMEM mapping, so XDP programs =
read
> - * and write the packets in place. The kernel stores none of its own dat=
a in
> - * the chunks: the shared info of a packet lives in the buffer pool, see
> - * %XDP_FLAGS_SINFO_EXT, and the core turns every verdict that would bui=
ld an
> - * skb or a frame in the buffers into a drop.
> + * and write the packets in place, and their metadata lands in front of =
the
> + * first buffer. The kernel stores none of its own data in the chunks: t=
he
> + * shared info of a packet lives in the buffer pool, see %XDP_FLAGS_SINF=
O_EXT,
> + * and the core turns every verdict that would build an skb or a frame i=
n the
> + * buffers into a drop.
>   */
>
>  #include <linux/nospec.h>
> @@ -39,9 +64,11 @@
>  /* Chunks a refill tops up to with released ones */
>  #define XSK_MP_RESERVE 32
>
> -/* &net_iov.mp_state: whether userspace or the kernel has the chunk */
> +/* &net_iov.mp_state */
>  enum {
> +       /* Userspace has the chunk */
>         XSK_MP_USER,
> +       /* The kernel has it */
>         XSK_MP_LENT,
>  };

I think it would be much clearer with XSK_MP_KERNEL instead of LENT.
What do you think?

A nit is that the comments could go into the patch that introduces
this enum, patch 5 I believe.

>
> @@ -52,10 +79,22 @@ struct xsk_mp {
>         /* NULL once no queue uses the provider */
>         struct netdev_rx_queue *rxq;
>         refcount_t refs;
> -       /* NULL once no queue refills from the provider. Its consumer is =
the
> -        * owner of the queue, see the top of this file.
> +       /* NULL once no queue refills from the provider. This and the fie=
lds
> +        * up to @owed belong to the owner of the queue, see the top of t=
his
> +        * file.
>          */
>         struct xsk_queue *fq;
> +       /* Page pool of the chunks that went back to userspace and still =
count
> +        * against it, and their number, see xsk_mp_returned()
> +        */
> +       struct page_pool *ret_pp;
> +       u32 ret_nr;
> +       /* Chunks marked mp_hand_off, whose returns the RX ring keeps roo=
m
> +        * for, see xsk_mp_rcv()
> +        */
> +       u32 owed;
> +       /* Set once: see xsk_mp_add_sock() */
> +       struct xdp_sock *xs;
>         /* One node per chunk: chunks that page pools released, from any
>          * context
>          */
> @@ -182,6 +221,104 @@ static u32 xsk_mp_take_released(struct xsk_mp *mp, =
struct page_pool *pp,
>         return n;
>  }

Really nice that you managed to get rid of the locking. Just cross my
fingers that it will survive Sashiko :-).

>
> +/* Counts the returned chunks off their page pool, before the RX ring sh=
ows
> + * them and before the owner lets go of the queue, so the batch is empty
> + * outside a NAPI poll. The page pool, and with it the provider, may go
> + * once its chunks no longer count against it, so touch neither after th=
at.
> + */
> +static void xsk_mp_flush_returned(struct xsk_mp *mp)
> +{
> +       struct page_pool *pp =3D mp->ret_pp;
> +       u32 nr =3D mp->ret_nr;
> +
> +       if (!nr)
> +               return;
> +       mp->ret_pp =3D NULL;
> +       mp->ret_nr =3D 0;
> +       net_mp_release_page_pool(pp, nr);
> +}
> +
> +/* A chunk that goes back to userspace no longer counts against its page
> + * pool, so that chunks that userspace keeps hold no old page pool of a
> + * restarted queue alive. It keeps the page pool info, see
> + * xsk_mp_take_fill(). Returns count off their page pool in batches, see
> + * xsk_mp_flush_returned().
> + */
> +static void xsk_mp_returned(struct xsk_mp *mp, struct net_iov *niov)
> +{
> +       struct page_pool *pp =3D netmem_get_pp(net_iov_to_netmem(niov));
> +
> +       if (pp !=3D mp->ret_pp) {
> +               xsk_mp_flush_returned(mp);
> +               mp->ret_pp =3D pp;
> +       }
> +       mp->ret_nr++;
> +}
> +
> +/* Gives @niov back on an empty RX descriptor. The device let go of it a=
fter
> + * the socket dropped its references, so this comes after the descriptor=
s
> + * of its buffers, and the room that the receive path keeps for it is th=
ere,
> + * unless userspace moved the consumer back, which costs it only its own
> + * descriptors.
> + */
> +static void xsk_mp_return(struct xsk_mp *mp, struct xdp_sock *xs,
> +                         struct net_iov *niov)
> +{
> +       xsk_mp_returned(mp, niov);
> +       mp->owed--;
> +       /* Pairs with xsk_mp_take_fill() */
> +       smp_store_release(&niov->mp_state, XSK_MP_USER);
> +       __xskq_prod_reserve_desc(xs->rx, (u64)net_iov_idx(niov) << PAGE_S=
HIFT,
> +                                0, XDP_RX_CHUNK_RETURNED);
> +}
> +
> +/* Shows what the owner put on the RX ring outside the flush of a poll *=
/
> +static void xsk_mp_publish(struct xsk_mp *mp, struct xdp_sock *xs)
> +{
> +       xsk_mp_flush_returned(mp);
> +       xskq_prod_submit(xs->rx);
> +       xs->sk.sk_data_ready(&xs->sk);
> +}
> +
> +/* Drops the reference of the buffer of @niov that the socket took at th=
e
> + * last RX descriptor. Only the owner of the queue changes the count of =
a
> + * chunk that delivers to the socket, so this needs no atomic.
> + */
> +static void xsk_mp_drop_buf(struct xsk_mp *mp, struct xdp_sock *xs,
> +                           struct net_iov *niov)
> +{
> +       struct xdp_rxtx_ring *ring;
> +       atomic_long_t *count;
> +       long left;
> +
> +       count =3D netmem_get_pp_ref_count_ref(net_iov_to_netmem(niov));
> +       left =3D atomic_long_read(count) - 1;
> +       if (left > 0) {
> +               /* The device still uses it: its last put hands it off, o=
nto
> +                * a descriptor that the RX ring keeps room for
> +                */
> +               atomic_long_set(count, left);
> +               if (!niov->mp_hand_off) {
> +                       niov->mp_hand_off =3D 1;
> +                       mp->owed++;
> +               }
> +               return;
> +       }
> +
> +       /* Free: back to userspace with this descriptor, with the count o=
f a
> +        * free netmem
> +        */
> +       atomic_long_set(count, 1);
> +       mp->owed -=3D niov->mp_hand_off;
> +       niov->mp_hand_off =3D 0;
> +       xsk_mp_returned(mp, niov);
> +       /* Pairs with xsk_mp_take_fill() */
> +       smp_store_release(&niov->mp_state, XSK_MP_USER);
> +       ring =3D (struct xdp_rxtx_ring *)xs->rx->ring;
> +       ring->desc[(xs->rx->cached_prod - 1) & xs->rx->ring_mask].options=
 |=3D
> +               XDP_RX_CHUNK_RETURNED;
> +}
> +
>  static netmem_ref xsk_mp_alloc_netmems(struct page_pool *pp, gfp_t gfp)
>  {
>         struct xsk_mp *mp =3D pp->mp_priv;
> @@ -238,6 +375,23 @@ static bool xsk_mp_release_netmem(struct page_pool *=
pp, netmem_ref netmem)
>         return false;
>  }
>
> +/* The last put of a chunk with a buffer in userspace, by the owner of t=
he
> + * queue: the chunk goes back to userspace
> + */
> +static bool xsk_mp_hand_off(struct page_pool *pp, netmem_ref netmem)
> +{
> +       struct net_iov *niov =3D netmem_to_net_iov(netmem);
> +       struct xsk_mp *mp =3D pp->mp_priv;
> +       struct xdp_sock *xs;
> +
> +       niov->mp_hand_off =3D 0;
> +       /* A buffer of the chunk reached the socket, which stays */
> +       xs =3D READ_ONCE(mp->xs);
> +       xsk_mp_return(mp, xs, niov);
> +       xsk_mp_publish(mp, xs);
> +       return true;
> +}
> +
>  static int xsk_mp_nl_fill(void *mp_priv, struct sk_buff *rsp,
>                           struct netdev_rx_queue *rxq)
>  {
> @@ -272,6 +426,7 @@ static void xsk_mp_uninstall(void *mp_priv, struct ne=
tdev_rx_queue *rxq)
>  static const struct memory_provider_ops xsk_mp_ops =3D {
>         .alloc_netmems  =3D xsk_mp_alloc_netmems,
>         .release_netmem =3D xsk_mp_release_netmem,
> +       .hand_off       =3D xsk_mp_hand_off,
>         .init           =3D xsk_mp_init,
>         .destroy        =3D xsk_mp_destroy,
>         .nl_fill        =3D xsk_mp_nl_fill,
> @@ -424,6 +579,27 @@ int xsk_mp_bind(struct xsk_buff_pool *pool, struct n=
et_device *dev,
>         return 0;
>  }
>
> +/* The first socket with an RX ring receives; others sharing the pool,
> + * such as TX-only sockets, do not.
> + *
> + * Context: RTNL and the instance lock of the device
> + */
> +void xsk_mp_add_sock(struct xsk_mp *mp, struct xdp_sock *xs)
> +{
> +       if (xs->rx && !mp->xs) {
> +               /* The NAPI acquires the socket once it is set up */
> +               smp_store_release(&mp->xs, xs);
> +       }
> +}
> +
> +/* The receiving socket, if any.
> + * Context: RTNL and the instance lock of the device
> + */
> +struct xdp_sock *xsk_mp_sock(struct xsk_mp *mp)
> +{
> +       return mp->xs;
> +}
> +
>  /* Context: RTNL and the instance lock of the device */
>  void xsk_mp_unbind(struct xsk_buff_pool *pool)
>  {
> @@ -441,3 +617,168 @@ void xsk_mp_unbind(struct xsk_buff_pool *pool)
>                 netif_close(pool->netdev);
>         xsk_mp_detach(pool);
>  }
> +
> +/* The net_iov of @netmem if it is one of ours; tells by its address */
> +static struct net_iov *xsk_mp_niov(struct xsk_mp *mp, netmem_ref netmem)
> +{
> +       struct net_iov *niov;
> +
> +       if (!netmem_is_net_iov(netmem))
> +               return NULL;
> +       niov =3D netmem_to_net_iov(netmem);
> +       if ((unsigned long)(niov - mp->area.niovs) >=3D mp->area.num_niov=
s)
> +               return NULL;
> +       return niov;
> +}
> +
> +/* Puts the buffers of a packet on the RX ring, one descriptor each, wit=
h
> + * the metadata of the program in front of the first. Returns 0 if the s=
ocket
> + * took them.
> + */
> +static int xsk_mp_rcv(struct xsk_mp *mp, struct xdp_sock *xs,
> +                     struct xdp_buff *xdp)
> +{
> +       u32 i, n, k, len, hlen, nr_frags =3D 0, headroom;
> +       struct skb_shared_info *sinfo;
> +       struct net_iov *niov, *hniov;
> +       const skb_frag_t *frag;
> +       netmem_ref netmem;
> +       u32 metalen =3D 0;
> +       bool head_desc;
> +       u64 addr, off;
> +
> +       sinfo =3D xdp_get_shared_info_from_buff(xdp);
> +       if (xdp_buff_has_frags(xdp))
> +               nr_frags =3D sinfo->nr_frags;
> +
> +       /* The head sits in the UMEM mapping. It is empty when the device
> +        * puts every byte in fragments, as mlx5 does for a nonlinear RQ.
> +        */
> +       off =3D (u8 *)xdp->data - (u8 *)mp->area.xdp_vaddr;
> +       if (off >=3D (u64)mp->area.num_niovs << PAGE_SHIFT)
> +               goto drop;
> +       hniov =3D &mp->area.niovs[off >> PAGE_SHIFT];
> +       hlen =3D xdp->data_end - xdp->data;
> +       if ((off & ~PAGE_MASK) + hlen > PAGE_SIZE)
> +               goto drop;
> +       headroom =3D min_t(u64, off & ~PAGE_MASK,
> +                        xdp->data - xdp->data_hard_start);
> +
> +       if (!hlen && !nr_frags)
> +               goto drop;
> +
> +       /* The program put metadata in front of the head, which must be t=
he
> +        * first buffer, within its chunk
> +        */
> +       if (!xdp_data_meta_unsupported(xdp))
> +               metalen =3D xdp->data - xdp->data_meta;
> +       if (metalen > headroom)
> +               goto drop;
> +
> +       /* An empty head reaches the socket only with metadata in front o=
f
> +        * it, as a descriptor of length zero that XDP_PKT_CONTD chains t=
o
> +        * the data. Without metadata it holds nothing the socket wants.
> +        */
> +       head_desc =3D hlen || metalen;
> +       n =3D nr_frags + head_desc;
> +       if (n > 1 && !xs->sg)
> +               goto drop;
> +
> +       for (i =3D 0; i < nr_frags; i++)
> +               if (!xsk_mp_niov(mp, skb_frag_netmem(&sinfo->frags[i])))
> +                       goto drop;
> +
> +       /* Room for the packet, and for a return of every chunk that the
> +        * kernel owes after it, so returns never wait: those it owes, an=
d one
> +        * per buffer, as the device may keep the chunk of each
> +        */
> +       k =3D 2 * n + mp->owed;
> +       if (xskq_prod_nb_free(xs->rx, k) < k) {
> +               xs->rx_queue_full++;
> +               return -ENOBUFS;
> +       }
> +
> +       /* Puts nothing, so no return lands between the descriptors */
> +       for (i =3D 0; i < n; i++) {
> +               if (head_desc && !i) {
> +                       niov =3D hniov;
> +                       addr =3D off;
> +                       len =3D hlen;
> +               } else {
> +                       frag =3D &sinfo->frags[i - head_desc];
> +                       niov =3D netmem_to_net_iov(skb_frag_netmem(frag))=
;
> +                       addr =3D ((u64)(niov - mp->area.niovs) << PAGE_SH=
IFT) +
> +                              skb_frag_off(frag);
> +                       len =3D skb_frag_size(frag);
> +               }
> +               __xskq_prod_reserve_desc(xs->rx, addr, len,
> +                                        i + 1 < n ? XDP_PKT_CONTD : 0);
> +               xsk_mp_drop_buf(mp, xs, niov);
> +       }
> +
> +       if (!head_desc) {
> +               netmem =3D net_iov_to_netmem(hniov);
> +               page_pool_put_netmem(netmem_get_pp(netmem), netmem, -1, f=
alse);
> +       }
> +       return 0;
> +
> +drop:
> +       xs->rx_dropped++;
> +       return -EINVAL;
> +}
> +
> +/**
> + * xsk_mp_flush - give back chunks at the end of a NAPI poll
> + * @mp: provider of a socket that received in this poll
> + *
> + * Context: the queue NAPI, from xdp_do_flush(), before the RX ring is
> + * submitted.
> + */
> +void xsk_mp_flush(struct xsk_mp *mp)
> +{
> +       xsk_mp_flush_returned(mp);
> +}
> +
> +/**
> + * xsk_mp_redirect - deliver an XDP-only buffer to a socket of its queue
> + * @xdp: XDP-only buffer, see xdp_buff_is_xdp_only()
> + * @map_type: map of the redirect
> + * @fwd: target of the redirect
> + *
> + * The target must be the receiving socket of the queue in an XSKMAP.
> + * Other maps cannot take XDP-only buffers.
> + *
> + * Context: the queue NAPI, from xdp_do_redirect().
> + * Return: 0 if the socket took the buffer.
> + */
> +int xsk_mp_redirect(struct xdp_buff *xdp, enum bpf_map_type map_type,
> +                   void *fwd)
> +{
> +       struct net_iov_area *area =3D xdp->rxq->xdp_only_area;
> +       struct xdp_sock *xs;
> +       struct xsk_mp *mp;
> +       int err;
> +
> +       /* Set for every queue with an AF_XDP memory provider, see
> +        * PP_FLAG_ALLOW_XDP_ONLY_NETMEM
> +        */
> +       if (unlikely(!area))
> +               return -EINVAL;
> +       mp =3D container_of(area, struct xsk_mp, area);
> +
> +       if (map_type !=3D BPF_MAP_TYPE_XSKMAP)
> +               return -EOPNOTSUPP;
> +
> +       /* Pairs with xsk_mp_add_sock() */
> +       xs =3D smp_load_acquire(&mp->xs);
> +       if (unlikely(!xs || xs !=3D fwd))
> +               return -EINVAL;
> +
> +       err =3D xsk_mp_rcv(mp, xs, xdp);
> +       if (err)
> +               return err;
> +
> +       if (!xs->flush_node.prev)
> +               list_add(&xs->flush_node, bpf_net_ctx_get_xskmap_flush_li=
st());
> +       return 0;
> +}
> diff --git a/net/xdp/xsk_mp.h b/net/xdp/xsk_mp.h
> index e6c965bd3b2c..46d73fdb40a1 100644
> --- a/net/xdp/xsk_mp.h
> +++ b/net/xdp/xsk_mp.h
> @@ -5,10 +5,15 @@
>  #define XSK_MP_H_
>
>  struct net_device;
> +struct xdp_sock;
>  struct xsk_buff_pool;
> +struct xsk_mp;
>
>  int xsk_mp_bind(struct xsk_buff_pool *pool, struct net_device *dev,
>                 u16 queue_id, u16 flags);
>  void xsk_mp_unbind(struct xsk_buff_pool *pool);
> +void xsk_mp_flush(struct xsk_mp *mp);
> +void xsk_mp_add_sock(struct xsk_mp *mp, struct xdp_sock *xs);
> +struct xdp_sock *xsk_mp_sock(struct xsk_mp *mp);
>
>  #endif /* XSK_MP_H_ */
> diff --git a/tools/include/uapi/linux/if_xdp.h b/tools/include/uapi/linux=
/if_xdp.h
> index 60f01759a1d4..a319e8d83a97 100644
> --- a/tools/include/uapi/linux/if_xdp.h
> +++ b/tools/include/uapi/linux/if_xdp.h
> @@ -47,9 +47,12 @@
>
>  /* With explicit return, the kernel and the driver decide where packets
>   * land in a chunk, how many share it and the headroom: userspace only
> - * supplies chunks on FILL. An RX descriptor does not give its chunk
> - * back, and a packet may span chunks. Needs aligned page-sized chunks
> - * and no headroom.
> + * supplies chunks on FILL, and a packet may span chunks. Receiving a
> + * buffer does not give its chunk back. A chunk is userspace's again
> + * once an RX descriptor carries XDP_RX_CHUNK_RETURNED for it, or,
> + * without a descriptor, when the receiving socket closes or the UMEM
> + * stops backing the queue. Needs aligned page-sized chunks and no
> + * headroom.
>   */
>  #define XDP_UMEM_EXPLICIT_RETURN       (1 << 4)
>
> @@ -182,12 +185,20 @@ struct xdp_desc {
>
>  /* Flag indicating that the packet continues with the buffer pointed out=
 by the
>   * next frame in the ring. The end of the packet is signalled by setting=
 this
> - * bit to zero. For single buffer packets, every descriptor has 'options=
' set
> - * to 0 and this maintains backward compatibility.
> + * bit to zero. Single buffer packets never set it, and this maintains
> + * backward compatibility.
>   */
>  #define XDP_PKT_CONTD (1 << 0)
>
>  /* TX packet carries valid metadata. */
>  #define XDP_TX_METADATA (1 << 1)
>
> +/* Flag on an RX descriptor of an XDP_UMEM_EXPLICIT_RETURN UMEM: the
> + * kernel is done with the UMEM chunk of the descriptor, and puts nothin=
g
> + * more in it. The chunk is userspace's again. An empty descriptor at th=
e
> + * chunk carries only this flag, when the device let go of the chunk aft=
er
> + * its last buffer.
> + */
> +#define XDP_RX_CHUNK_RETURNED (1 << 2)
> +
>  #endif /* _UAPI_LINUX_IF_XDP_H */
> --
> 2.56.1
>
>
