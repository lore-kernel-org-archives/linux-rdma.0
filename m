Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796652115;
	b=vNSZTYbtTABqGtM67LX6RmKn+LquIKMTU9uMcFRaUUJo8z/8SAXXhBEQ0pxdrGl3jzNd
	 Dz3MwYP0mVQg/+KravjvvhYeq7o7uBih2W6Nl6/E+1ys70ftlZvAFKQ4L0DKoD4okno2b
	 +GmOCJO85YVZUQIwaJ+WPMNmgXhaeZG5/y1ccenHf4OJUOqw9XGziJ+MZCHKLNHpW4g41
	 iuDzebn5rpTbsoyCMwGcmojwepIROo287unEXjqOcPzeqwoiT0s/Jkucm82WVfZnekLp/
	 EFWDdIuulK/GQBcxlKKfO6U1425MUMGittK3bgSCx+eysngBvgeHZooZR9bddhRmkHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=s9UYQJ6bOZj4xGloA4i4CLmQ06hpNeshUTZyK1YFEeo=;
	b=wBux8hLoOhbcjqyBv3l3j1ByK3cJvXWnfgmIeeO/D+NaMJpXVyinBcr6Db0OrQDci8iB
	 iKRbCxQHFMl13yK7uNF7OrZrN2x9pb+TQwQF6lLgZnCHuTU+54DGZY4clkTpV/GqU/M3o
	 s93JCIQ+sKpDynQOINkDmRkyts1boteNBEjdzEG/OMWtqK01oO4Fwdr6tHUG0x73cp9w7
	 Eb1HWdGixtNJ6WMFU6WQpHoafLANCtJISpgKUFFmUOGN5jJMJUUrx0jTV/W/srdHqCElu
	 KkuX+JoMmy4rB1TzXdjxfxH5YCmAvhg8ncKVlT+gtx/FjhzBtPBc+IdKKwHfGIBBeGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q4WSSH4z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 591AE606A322
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 14:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 591AE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q4WSSH4z
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f05bc71e01so21101025ad.0
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 06:01:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796652114; cv=none;
        d=google.com; s=arc-20260327;
        b=YkYoJdi4M1xmmwdwoHCJbiloewNoBJAWrRlsXW3cfpctsVQrtKEjEtrhvc1F9LAvJD
         l2/2VGUNZ4iLzHE/KvWLXF5M0bhpIfl+/0cqKbBs3/VPcNatVn99hObeD+4D6SLUQlyo
         /JcG1CZ7EQdohWZYc4G0EVROdtQ8dghEwTXvDUQ46eAxHE2qagWnlTA3j3Qh2GXFBISJ
         vOGT4BHd9kOxCjh6fRtZYk/z1sEcdszkW+Hu6uLfmfBAGqMYTQ1fmit7fBg5JmHtz0bT
         em7Yfr+flEHTmvB1c3ZxhoZxBdRlBEn5J7ark6hD1f1g7fXDyFuNPmHdoGmaEmjrL14E
         zvJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s9UYQJ6bOZj4xGloA4i4CLmQ06hpNeshUTZyK1YFEeo=;
        fh=64ucuCh2vV1cG2SpGK3MMg0ENqHaQ1Z6wKe+BqoOiBw=;
        b=ADZnTnGrG+b+sFLNPGqebkHwI8s8R08g4iRY99iJcsOAQtLhPv3BEwnqpvPAfOAA18
         B0v4ujBfXsh3DJ2M9a0n0PZ/SoIiisPsjq2+5KW6IVKePnCGrnFOJ4AO/dq6m0MjDSao
         LeBK3mi31UxOA4VdtaGWAnxNGbsNyjrABjoHL2t7qitaNwlLTOk/Zz0n3WsQTbZ0k+mE
         JoJobSeXtGTiEYsJqlV5NvIV4EHzutzFCE4tpFtWOwP9YdXW8n2JFmz7jrNTV8KlSuG3
         piEcvJho9PgsIbmuOGv4TA+NecNUG8g2Tk8EdDltBUafNooj4fy9sd1kVmVGBnkk618E
         Pwzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652114; x=1797256914; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s9UYQJ6bOZj4xGloA4i4CLmQ06hpNeshUTZyK1YFEeo=;
        b=q4WSSH4zskfpaGvF+BYczgaLp94EYagMsTSDcwA1R6dyn9LqcPwPbW023t0Yaa+VsR
         Ri+UEh4oJL+FcZxFI8lhrg8wN+n/sz8VQYMdfYnczjec9l2sGlirM77J8g++NYDAZvKp
         r6TGaegDqtfIO0OdL6iFZHEphxaMtpIrv2FmQJQShqoJHvKOyw4eR9D8xOtD7m18TDZ+
         gP7FLpndoARBir3tjW2UpWAPFWOgaegMw5ZyvSxc3zF3LRSj9OePNwweEPSFoTeqY10J
         YALu//YyvqcBFpH88cv5XRXz5Lg789ubGAPqaBb2IHvufI3Og7dNgSMGCoW2QBAEKKwp
         vPPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652114; x=1797256914;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s9UYQJ6bOZj4xGloA4i4CLmQ06hpNeshUTZyK1YFEeo=;
        b=Ku9y6+QyJiM/t8fAIJ5cHMCO97H0YXAGTCyjCn+W/nHUvCP5bFpMcpOiLOG63yEDzM
         u2/ZAxGcB9q9wRBk/0ecDxzkTTnoDPrujgYkaJn0uJxIa1bmZmG58T/GoK8yr2te4RC6
         1mPfq83xzz+eDMe2L4lDtc2rcTX0+oQXOHh5p/peqAzwJxUs2XqIrmD141I4ie3CjrHU
         f2okZyVaX9q0POyVpSj4XN4Mu2sqfn6ObUdBACMrPNX5PVSln/0Gebx3tAUjuwl6UFRf
         LuJDijfQWnrf9yMh3618B060fdxdkzG9bI5y3dpF9+8olWPcMK+4rq3p4L51Mvv+hJMF
         l7kw==
X-Forwarded-Encrypted: i=1; AL+hErH4+mRzzOuBkYlLaeSzm+W4izpowzq6/AZcE7iKJUm660zJXnq0NdcTVBEq/YJL/i5QRFGakURLmwJU@vger.kernel.org
X-Gm-Message-State: AB4q+uFARdAf174tJEMhCWfmwN4fMqEbO5xmbDDFw31G/odbPv1TjN+J
	YdrF0Tk3jnT31LNm3wmJvDky1Gym9zp2LlvU9+CIimA+8lkfuB8YMN955j2LpLUw/RJ4NUHNbK8
	JpNMrhekF8mDG1vjmiJh0soSx7OjnnCg=
X-Gm-Gg: AZFdTZdfVIcN+RHK0AMZiPMkMW4NY7eXaIUfoWnCBqk5KdOliVO0vq5iwb4MPaapo4p
	NEAZMMtsmkpx1l/EzP0rJoQkQdb3UkS6elZDxFrQU8sQWC/UlhdMX6iKnWjUOOj7m3zX3yXDwjC
	iHBBMr26RF6jD+qFsH0EO58iRhgMKA5cwNHmnmFTcmjpAQ6JFUbjPMNLVWnZ6AsjWxef3+6579l
	Yds5VXaCcCB4ApjIBiP26LSua9s/Wvfex8s766cUWVwjcwzhucl8qn5OEaxQ393QbLHi2CdSTQd
	qOG/4JtCRBbhKOWX6mc6AMhxxv8zHRJ+Tny+LqTh09f3d+HjbMN1QifpOPPdBrY5jEotT1DrxM/
	+/zZZ0zjQ4JYJtjyCQ1F51lP4QSeKx0X8RqwUX+1TLOVOl9WOMSC/maZS4+2S
X-Received: by 2002:a17:902:e849:b0:2e4:a360:fcc6 with SMTP id
 d9443c01a7336-2f1ba1a329cmr112542425ad.35.1796652112742; Mon, 07 Dec 2026
 06:01:52 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204162723.755897-1-bjorn@kernel.org> <20261204162723.755897-8-bjorn@kernel.org>
In-Reply-To: <20261204162723.755897-8-bjorn@kernel.org>
From: Magnus Karlsson <magnus.karlsson@gmail.com>
Date: Mon, 7 Dec 2026 15:01:39 +0100
X-Gm-Features: Aa3M54qPsxjF82gW_UYVCbqD3bJoxJUn0xlHRD_7S9hkep8gJsFLU8QPQVGxun4
Message-ID: <CAJ8uoz1PrNomaVevscobj_0TiK473JiQR0eL14bvyhQy9fODTQ@mail.gmail.com>
Subject: Re: [PATCH net-next v2 07/15] xsk: Receive with explicit chunk return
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
> UMEM registration still refuses XDP_UMEM_EXPLICIT_RETURN.
>
> Accept it with aligned page-sized chunks and no headroom, and install
> the provider when a socket with such a UMEM binds. A bind that cannot
> install it fails rather than fall back.
>
> Only the first socket with an RX ring receives, and later ones get
> -EBUSY until the provider goes, so the NAPI never sees the receiver
> replaced. Sockets sharing the UMEM may transmit, in copy mode.
>
> The provider goes with the queue's last socket, from the freezable
> buffer pool teardown, so unbind never restarts the queue of a
> suspended device. Until then, a queue without a receiver drops what it
> redirects.
>
> Returns need no wakeup, so recvmsg and poll wake the NAPI only for an
> empty FILL ring. A wakeup fails with -ENETDOWN once the provider or
> NAPI is gone.
>
> Once its fd is closed and its rings unmapped, the receiving socket
> waits out the NAPI polls and hand-offs that may write to its RX ring.
> Later hand-offs return chunks without descriptors.
>
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> ---
>
> Notes (v2changes):
>     Changes in v2:
>     - Rename from "xsk: Receive in the device's buffer layout".
>     - Move the XDP_USE_NEED_WAKEUP requirement to patch 5 (Magnus).
>     - Let the provider go with the last socket of the queue, from the
>       deferred teardown of the buffer pool on a freezable workqueue, so
>       that unbind never restarts the queue of a suspended device. v1 let
>       it go with the receiving socket, but a queue that only TX-only
>       sockets used kept it until its pool went (Sashiko). A program detac=
h
>       right after the last close may now fail with EBUSY for a short time=
.
>     - Hand-offs and wakeups follow the single owner of a queue, see patch
>       6; need_wakeup reports only an empty FILL ring. Read the NAPI of th=
e
>       queue under RCU, and mark its writes (Sashiko).
>     - Once the receiving socket closes, give the chunks that the kernel
>       owes it back to the application without descriptors, and drop what
>       the queue redirects until the provider goes (Sashiko).
>
>  include/net/netdev_rx_queue.h |  5 +++
>  net/core/dev.c                |  3 +-
>  net/xdp/xdp_umem.c            |  5 +++
>  net/xdp/xsk.c                 | 82 ++++++++++++++++++++++++++++-----
>  net/xdp/xsk_mp.c              | 85 ++++++++++++++++++++++++++++++++---
>  net/xdp/xsk_mp.h              |  4 +-
>  6 files changed, 163 insertions(+), 21 deletions(-)
>
> diff --git a/include/net/netdev_rx_queue.h b/include/net/netdev_rx_queue.=
h
> index 9415a94d333d..c5cc9d10f0c2 100644
> --- a/include/net/netdev_rx_queue.h
> +++ b/include/net/netdev_rx_queue.h
> @@ -28,6 +28,11 @@ struct netdev_rx_queue {
>  #ifdef CONFIG_XDP_SOCKETS
>         struct xsk_buff_pool            *pool;
>  #endif
> +       /* Readers without the instance lock, such as AF_XDP wakeups, use
> +        * READ_ONCE() under RCU. Drivers clear it before netif_napi_del(=
),
> +        * and wait for a grace period before they free the NAPI, as they
> +        * already must for napi_by_id(), so the NAPI stays valid for the=
m.
> +        */
>         struct napi_struct              *napi;
>         struct netdev_queue_config      qcfg;
>         struct pp_memory_provider_params mp_params;
> diff --git a/net/core/dev.c b/net/core/dev.c
> index 12e852cc3855..42ed8e2514d2 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -7631,7 +7631,8 @@ void netif_queue_set_napi(struct net_device *dev, u=
nsigned int queue_index,
>         switch (type) {
>         case NETDEV_QUEUE_TYPE_RX:
>                 rxq =3D __netif_get_rx_queue(dev, queue_index);
> -               rxq->napi =3D napi;
> +               /* See &netdev_rx_queue.napi */
> +               WRITE_ONCE(rxq->napi, napi);
>                 return;
>         case NETDEV_QUEUE_TYPE_TX:
>                 txq =3D netdev_get_tx_queue(dev, queue_index);
> diff --git a/net/xdp/xdp_umem.c b/net/xdp/xdp_umem.c
> index de8a2747ac9f..84caa001ff6a 100644
> --- a/net/xdp/xdp_umem.c
> +++ b/net/xdp/xdp_umem.c
> @@ -145,6 +145,7 @@ static int xdp_umem_account_pages(struct xdp_umem *um=
em)
>                 XDP_UMEM_UNALIGNED_CHUNK_FLAG | \
>                 XDP_UMEM_TX_SW_CSUM | \
>                 XDP_UMEM_TX_METADATA_LEN | \
> +               XDP_UMEM_EXPLICIT_RETURN | \
>         0)
>
>  static int xdp_umem_reg(struct xdp_umem *umem, struct xdp_umem_reg *mr)
> @@ -198,6 +199,10 @@ static int xdp_umem_reg(struct xdp_umem *umem, struc=
t xdp_umem_reg *mr)
>         if (headroom > chunk_size - XDP_PACKET_HEADROOM - 128)
>                 return -EINVAL;
>
> +       if (mr->flags & XDP_UMEM_EXPLICIT_RETURN &&
> +           (unaligned_chunks || chunk_size !=3D PAGE_SIZE || headroom))
> +               return -EINVAL;
> +
>         if (mr->flags & XDP_UMEM_TX_METADATA_LEN) {
>                 if (mr->tx_metadata_len >=3D 256 || mr->tx_metadata_len %=
 8)
>                         return -EINVAL;
> diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> index 482bb2cd94bf..33d4cbee658d 100644
> --- a/net/xdp/xsk.c
> +++ b/net/xdp/xsk.c
> @@ -55,7 +55,8 @@ void xsk_set_rx_need_wakeup(struct xsk_buff_pool *pool)
>                 return;
>
>         pool->fq->ring->flags |=3D XDP_RING_NEED_WAKEUP;
> -       pool->cached_need_wakeup |=3D XDP_WAKEUP_RX;
> +       WRITE_ONCE(pool->cached_need_wakeup,
> +                  pool->cached_need_wakeup | XDP_WAKEUP_RX);
>  }
>  EXPORT_SYMBOL(xsk_set_rx_need_wakeup);
>
> @@ -72,7 +73,8 @@ void xsk_set_tx_need_wakeup(struct xsk_buff_pool *pool)
>         }
>         rcu_read_unlock();
>
> -       pool->cached_need_wakeup |=3D XDP_WAKEUP_TX;
> +       WRITE_ONCE(pool->cached_need_wakeup,
> +                  pool->cached_need_wakeup | XDP_WAKEUP_TX);
>  }
>  EXPORT_SYMBOL(xsk_set_tx_need_wakeup);
>
> @@ -82,7 +84,8 @@ void xsk_clear_rx_need_wakeup(struct xsk_buff_pool *poo=
l)
>                 return;
>
>         pool->fq->ring->flags &=3D ~XDP_RING_NEED_WAKEUP;
> -       pool->cached_need_wakeup &=3D ~XDP_WAKEUP_RX;
> +       WRITE_ONCE(pool->cached_need_wakeup,
> +                  pool->cached_need_wakeup & ~XDP_WAKEUP_RX);
>  }
>  EXPORT_SYMBOL(xsk_clear_rx_need_wakeup);
>
> @@ -99,7 +102,8 @@ void xsk_clear_tx_need_wakeup(struct xsk_buff_pool *po=
ol)
>         }
>         rcu_read_unlock();
>
> -       pool->cached_need_wakeup &=3D ~XDP_WAKEUP_TX;
> +       WRITE_ONCE(pool->cached_need_wakeup,
> +                  pool->cached_need_wakeup & ~XDP_WAKEUP_TX);
>  }
>  EXPORT_SYMBOL(xsk_clear_tx_need_wakeup);
>
> @@ -800,9 +804,16 @@ u32 xsk_tx_peek_release_desc_batch(struct xsk_buff_p=
ool *pool, u32 nb_pkts)
>  }
>  EXPORT_SYMBOL(xsk_tx_peek_release_desc_batch);
>
> +/* Context: RCU read side, see xsk_mp_unbind() for a provider */
>  static int xsk_wakeup(struct xdp_sock *xs, u8 flags)
>  {
>         struct net_device *dev =3D xs->dev;
> +       struct xsk_mp *mp;
> +
> +       if (xsk_explicit_return(xs)) {
> +               mp =3D READ_ONCE(xs->pool->mp);
> +               return mp ? xsk_mp_wakeup(mp) : -ENETDOWN;
> +       }
>
>         return dev->netdev_ops->ndo_xsk_wakeup(dev, xs->queue_id, flags);
>  }
> @@ -1404,7 +1415,7 @@ static int __xsk_sendmsg(struct socket *sock, struc=
t msghdr *m, size_t total_len
>                 return 0;
>
>         pool =3D xs->pool;
> -       if (pool->cached_need_wakeup & XDP_WAKEUP_TX) {
> +       if (READ_ONCE(pool->cached_need_wakeup) & XDP_WAKEUP_TX) {
>                 if (xs->zc)
>                         return xsk_wakeup(xs, XDP_WAKEUP_TX);
>                 return xsk_generic_xmit(sk);
> @@ -1444,7 +1455,9 @@ static int __xsk_recvmsg(struct socket *sock, struc=
t msghdr *m, size_t len, int
>         if (xsk_no_wakeup(sk))
>                 return 0;
>
> -       if (xs->pool->cached_need_wakeup & XDP_WAKEUP_RX && xs->zc)
> +       /* A socket with explicit return receives without driver zero cop=
y */
> +       if (READ_ONCE(xs->pool->cached_need_wakeup) & XDP_WAKEUP_RX &&
> +           (xs->zc || xsk_explicit_return(xs)))
>                 return xsk_wakeup(xs, XDP_WAKEUP_RX);
>         return 0;
>  }
> @@ -1467,6 +1480,7 @@ static __poll_t xsk_poll(struct file *file, struct =
socket *sock,
>         struct sock *sk =3D sock->sk;
>         struct xdp_sock *xs =3D xdp_sk(sk);
>         struct xsk_buff_pool *pool;
> +       u8 need_wakeup;
>
>         sock_poll_wait(file, sock, wait);
>
> @@ -1475,13 +1489,20 @@ static __poll_t xsk_poll(struct file *file, struc=
t socket *sock,
>                 goto out;
>
>         pool =3D xs->pool;
> +       /* Drivers change it from their NAPI */
> +       need_wakeup =3D READ_ONCE(pool->cached_need_wakeup);
>
> -       if (pool->cached_need_wakeup) {
> -               if (xs->zc)
> -                       xsk_wakeup(xs, pool->cached_need_wakeup);
> -               else if (xs->tx)
> -                       /* Poll needs to drive Tx also in copy mode */
> -                       xsk_generic_xmit(sk);
> +       if (need_wakeup) {
> +               if (xs->zc) {
> +                       xsk_wakeup(xs, need_wakeup);
> +               } else {
> +                       if (xsk_explicit_return(xs) &&
> +                           need_wakeup & XDP_WAKEUP_RX)
> +                               xsk_wakeup(xs, XDP_WAKEUP_RX);
> +                       if (xs->tx)
> +                               /* Poll needs to drive Tx also in copy mo=
de */
> +                               xsk_generic_xmit(sk);
> +               }

Should this be a fix to net? Without the READ_ONCE in the beginning we
could have been reading cached_need_wakeup twice in this routine.

>         }
>
>         if (xs->rx && !xskq_prod_is_empty(xs->rx))
> @@ -1571,6 +1592,28 @@ static void xsk_delete_from_maps(struct xdp_sock *=
xs)
>         }
>  }
>
> +/* The pool, and with it the provider, may outlive the socket, see
> + * xp_put_pool()
> + */
> +static void xsk_mp_release(struct xdp_sock *xs)
> +{
> +       struct xsk_buff_pool *pool =3D READ_ONCE(xs->pool);
> +       struct net_device *dev;
> +
> +       if (!pool || !READ_ONCE(pool->mp))
> +               return;
> +
> +       rtnl_lock();
> +       dev =3D pool->netdev;
> +       if (dev) {
> +               netdev_lock_ops(dev);
> +               if (pool->mp)
> +                       xsk_mp_del_sock(pool->mp, xs);
> +               netdev_unlock_ops(dev);
> +       }
> +       rtnl_unlock();
> +}
> +
>  static int xsk_release(struct socket *sock)
>  {
>         struct sock *sk =3D sock->sk;
> @@ -1592,6 +1635,7 @@ static int xsk_release(struct socket *sock)
>         sock_prot_inuse_add(net, sk->sk_prot, -1);
>
>         xsk_delete_from_maps(xs);
> +       xsk_mp_release(xs);
>         mutex_lock(&xs->mutex);
>         xsk_unbind_dev(xs);
>         mutex_unlock(&xs->mutex);
> @@ -1744,6 +1788,18 @@ static int xsk_bind(struct socket *sock, struct so=
ckaddr_unsized *addr, int addr
>                                 goto out_unlock;
>                         }
>
> +                       /* A queue with explicit return has one
> +                        * receiving socket, and none once that one went
> +                        */
> +                       if (xs->rx &&
> +                           umem_xs->umem->flags & XDP_UMEM_EXPLICIT_RETU=
RN &&
> +                           (!umem_xs->pool->mp ||
> +                            xsk_mp_rx_taken(umem_xs->pool->mp))) {

Do you really need to test for !umem_xs->pool->mp here? Should it not
always be true when you get here with the RTNL lock held?

> +                               err =3D -EBUSY;
> +                               sockfd_put(sock);
> +                               goto out_unlock;
> +                       }
> +
>                         xp_get_pool(umem_xs->pool);
>                         xs->pool =3D umem_xs->pool;
>
> @@ -1796,6 +1852,8 @@ static int xsk_bind(struct socket *sock, struct soc=
kaddr_unsized *addr, int addr
>         xs->sg =3D !!(xs->umem->flags & XDP_UMEM_SG_FLAG);
>         xs->queue_id =3D qid;
>         xp_add_xsk(xs->pool, xs);
> +       if (xs->pool->mp)
> +               xsk_mp_add_sock(xs->pool->mp, xs);
>
>         if (qid < dev->real_num_rx_queues) {
>                 struct netdev_rx_queue *rxq;
> diff --git a/net/xdp/xsk_mp.c b/net/xdp/xsk_mp.c
> index f7db0d6f788a..fa5e715233ad 100644
> --- a/net/xdp/xsk_mp.c
> +++ b/net/xdp/xsk_mp.c
> @@ -93,8 +93,10 @@ struct xsk_mp {
>          * for, see xsk_mp_rcv()
>          */
>         u32 owed;
> -       /* Set once: see xsk_mp_add_sock() */
> +       /* The receiving socket, see xsk_mp_add_sock() */
>         struct xdp_sock *xs;
> +       /* A socket received on the queue, so no other may */
> +       u8 rx_taken;

Nit: should be a bool.

>         /* One node per chunk: chunks that page pools released, from any
>          * context
>          */
> @@ -385,10 +387,27 @@ static bool xsk_mp_hand_off(struct page_pool *pp, n=
etmem_ref netmem)
>         struct xdp_sock *xs;
>
>         niov->mp_hand_off =3D 0;
> -       /* A buffer of the chunk reached the socket, which stays */
> +       /* An owner outside the NAPI, as a queue restart or an RX error
> +        * recovery, runs in process context. The read section keeps the
> +        * socket and its RX ring until this is done, see xsk_mp_del_sock=
().
> +        */
> +       rcu_read_lock();
>         xs =3D READ_ONCE(mp->xs);
> +       if (!xs) {
> +               /* Without a receiver the chunk is the application's agai=
n,
> +                * and counts against @pp no longer. @pp, and with it the
> +                * provider, may go once it does, so touch neither after =
that.
> +                */
> +               /* Pairs with xsk_mp_take_fill() */
> +               smp_store_release(&niov->mp_state, XSK_MP_USER);
> +               net_mp_release_page_pool(pp, 1);
> +               rcu_read_unlock();
> +               return true;
> +       }
> +
>         xsk_mp_return(mp, xs, niov);
>         xsk_mp_publish(mp, xs);
> +       rcu_read_unlock();
>         return true;
>  }
>
> @@ -410,7 +429,14 @@ static void xsk_mp_stop(struct xsk_mp *mp)
>
>         WRITE_ONCE(mp->rxq, NULL);
>         WRITE_ONCE(mp->fq, NULL);
> -       /* Wait for wakeups that found the provider or the queue */
> +       /* Later hand-offs return chunks without descriptors, also if the
> +        * receiving socket closes after its device went away and finds n=
o
> +        * provider to leave, see xsk_mp_release()
> +        */
> +       WRITE_ONCE(mp->xs, NULL);
> +       /* Wait for wakeups that found the provider or the queue, and for
> +        * hand-offs that found the socket
> +        */
>         synchronize_net();
>         if (fq)
>                 xp_dma_unmap(mp->pool, XSK_MP_DMA_ATTR);
> @@ -586,18 +612,39 @@ int xsk_mp_bind(struct xsk_buff_pool *pool, struct =
net_device *dev,
>   */
>  void xsk_mp_add_sock(struct xsk_mp *mp, struct xdp_sock *xs)
>  {
> -       if (xs->rx && !mp->xs) {
> +       if (xs->rx && !mp->rx_taken) {
> +               mp->rx_taken =3D 1;
>                 /* The NAPI acquires the socket once it is set up */
>                 smp_store_release(&mp->xs, xs);
>         }
>  }
>
> -/* The receiving socket, if any.
> +/* Whether a socket received on the queue.
>   * Context: RTNL and the instance lock of the device
>   */
> -struct xdp_sock *xsk_mp_sock(struct xsk_mp *mp)
> +bool xsk_mp_rx_taken(struct xsk_mp *mp)
>  {
> -       return mp->xs;
> +       return mp->rx_taken;
> +}
> +
> +/* The provider stays until the pool goes, see xp_release_deferred(), so
> + * that the queue restarts from a freezable workqueue. A receiving socke=
t
> + * that goes before leaves the queue to drop what it redirects, and
> + * xsk_unbind_dev() waits for the NAPI before its RX ring goes.
> + *
> + * Context: RTNL and the instance lock of the device
> + */
> +void xsk_mp_del_sock(struct xsk_mp *mp, struct xdp_sock *xs)
> +{
> +       if (mp->xs !=3D xs)
> +               return;
> +       WRITE_ONCE(mp->xs, NULL);
> +       /* Waits for the NAPI polls and the hand-offs that may still writ=
e to
> +        * the RX ring of the socket. Later hand-offs give chunks back wi=
thout
> +        * a descriptor, so the kernel owes the socket nothing.
> +        */
> +       synchronize_net();
> +       mp->owed =3D 0;
>  }
>
>  /* Context: RTNL and the instance lock of the device */
> @@ -618,6 +665,30 @@ void xsk_mp_unbind(struct xsk_buff_pool *pool)
>         xsk_mp_detach(pool);
>  }
>
> +/* Schedules the queue NAPI, which refills from FILL. If the NAPI runs,
> + * NAPI_STATE_MISSED makes it poll again. Returned chunks need no wakeup=
, as
> + * their owner posts them as it lets go of them.
> + *
> + * Return: 0, or -ENETDOWN without a NAPI.
> + */
> +int xsk_mp_wakeup(struct xsk_mp *mp)
> +{
> +       struct netdev_rx_queue *rxq;
> +       struct napi_struct *napi;
> +
> +       /* See &netdev_rx_queue.napi */
> +       rcu_read_lock();
> +       rxq =3D READ_ONCE(mp->rxq);
> +       napi =3D rxq ? READ_ONCE(rxq->napi) : NULL;
> +       if (napi) {
> +               local_bh_disable();
> +               napi_schedule(napi);
> +               local_bh_enable();
> +       }
> +       rcu_read_unlock();
> +       return napi ? 0 : -ENETDOWN;
> +}
> +
>  /* The net_iov of @netmem if it is one of ours; tells by its address */
>  static struct net_iov *xsk_mp_niov(struct xsk_mp *mp, netmem_ref netmem)
>  {
> diff --git a/net/xdp/xsk_mp.h b/net/xdp/xsk_mp.h
> index 46d73fdb40a1..b2e3909f282f 100644
> --- a/net/xdp/xsk_mp.h
> +++ b/net/xdp/xsk_mp.h
> @@ -12,8 +12,10 @@ struct xsk_mp;
>  int xsk_mp_bind(struct xsk_buff_pool *pool, struct net_device *dev,
>                 u16 queue_id, u16 flags);
>  void xsk_mp_unbind(struct xsk_buff_pool *pool);
> +int xsk_mp_wakeup(struct xsk_mp *mp);
>  void xsk_mp_flush(struct xsk_mp *mp);
>  void xsk_mp_add_sock(struct xsk_mp *mp, struct xdp_sock *xs);
> -struct xdp_sock *xsk_mp_sock(struct xsk_mp *mp);
> +void xsk_mp_del_sock(struct xsk_mp *mp, struct xdp_sock *xs);
> +bool xsk_mp_rx_taken(struct xsk_mp *mp);
>
>  #endif /* XSK_MP_H_ */
> --
> 2.56.1
>
>
