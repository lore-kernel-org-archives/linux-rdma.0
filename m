Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796733635;
	b=ZyfjUOZPX8mnQ+eBZC/LyMZmlmglZEPA52j50kD8pyU8czmd/VOcP3b5wDTb1irtMAJi
	 XTFXI/+jC/DnSIe9jSAhZyPr9/xJU3b7QVx3n3zQz9jxdx0ivx2G23JKyXlXLtSCIv9ZK
	 km/hP4921DbcZPJgYu0ABpY/LDYwCak5n6bF/IO5H3Hv6IH84SSyeGv04tFYJu0gkWrSB
	 y1eLj0Mh6hfmZTI1V3nF73aCmvBmNcpbg/VbYBAIXivww9CMtnfqWnIBlgPwFu7L0T9az
	 tiu3XCfh8RA4CJQbt/6roTC+ynoGpiZGbwACN1e5Q6dMYCO4YirGrHOZOVbZtNr7yOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/fK2W2e9FfWVRzCqHkEqw6sgBvWUtzBvwxNU7fFQfUI=;
	b=pASsSklmOFZy4BSXe5W9MdS/yO+okX/tkn08mCBFuFBYtedMNEwJV+B6IiG2KhhbFuX1
	 hiiRhe6OH1VbRsLP0UpW26XD6FogKZqQxUA9xlAHdK5mNg107Ix28HOXvV7FQi+8fklzO
	 iJKdKo5xXhkNJit8za8w+Kj/oPT5WDRK4q2VGfCvayAqDxyUjsiGtD5EkDdOqJ64p8ntk
	 H8fwkRHmNfAvSrkRWPSI5FMRsxq9XmXJMCuNKDqn2HoGncs1g7zHBtd9DTKurFOCCtPMp
	 bGG9RSIv8QhQuVZyhdC/mGE2NIIQ/1QiaK9PKq6afJZqSkGwj0H0Cm+5oxvs4yKyVKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJgVDSeU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA20A606A330
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 12:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA20A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJgVDSeU
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so2073116a91.3
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 04:40:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796733634; cv=none;
        d=google.com; s=arc-20260327;
        b=mshzUBURDMKmkicj5p+b2oA+sqaBVXHVnnM6Vk6DxMcEwS+LjS76vORrfFTszHTs6u
         AeefDbL14HfEFHzufzl1l0Wf5VXf4HS4kOpCzU8CX/JL+vlwkcaE0Ze2BsHGI32b+Srf
         1qc/cpBEGemY3ygljtC7aQkh9KX6SVeAyRibG1d8pqc983mvhj9kY30gdJsS5xja/O+y
         +WqDU6Wxx5CbanDAg1kFSlhkuBwmrnVS3UVPL1RqUau8az28cI50HEHyQvbsx5SyWZDm
         5g3uwu26gi/K+JXSoTO6fSXekGLl/aYPZG+9J44O/Gp76UMvEW/+cQmOcMe0GaoV8Oyj
         bnHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/fK2W2e9FfWVRzCqHkEqw6sgBvWUtzBvwxNU7fFQfUI=;
        fh=ZyIz5k1BiITkiMnHg/AGVca/rO/u4MsU7yUgUXel4OM=;
        b=pEHqkA/aZLHcrAJ1kYRCs0HREawha1PTYJ6GI+plI+gRvZcUqHTteHm6rg/rX6HfxK
         tyTF2E0uAggszTytHz7FlP8KJ6/oD4UJU1fYeeGPgoKE8i3ODgVClDLo5F49sHnQl8l4
         VVXOMGnNhqavhw8fR1o6oD9EI7IxMQGRj00Hfs/dGv19R5BPzpSLxDrpCGPxyrnc8My+
         KV9e+5bBifRc8AB2HZxPNNpHVEYK/MQ5vsau9eNfC3lLUCoMKbzhvOyIAbFfOPGTBlE+
         cDqHtGPGzowuu7+8o2rYpT/rUTwIF0PztJ6eM0sMjyZ6ymWjXZCBnLp2FdjTa46da+RZ
         cYQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733634; x=1797338434; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/fK2W2e9FfWVRzCqHkEqw6sgBvWUtzBvwxNU7fFQfUI=;
        b=CJgVDSeUMPmL4Wvw9DdMrxvd+ZwiNVYZXye3nPmhXMsIkx3LCdkrLKtGTCT5eELFxf
         V5B9mIp7khrV9pkv9Gz/8bAPiXA3/1Gkl34C/rbJVKNUrOBVJPaOqBREGoZW0uC619WI
         iw2y1PHpFHVU1EZb6ftnqc9lQOyN3eFal7iLF051/bVX9GDpctFZC3A8OjrrO0UtGeud
         EO9o8mZ7Ll5xFF93dSYOxEie5Zy7cXALSoMwIl1MJVckG7J6FwdLkvwk8kuXZ6CLt/io
         fxsC67RMUXOTCxlBNZFZg4NOFH4UOniflGlKQeobeQk1ogMMdDbUnBhZmCUEr1gL1kBF
         pIVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733634; x=1797338434;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/fK2W2e9FfWVRzCqHkEqw6sgBvWUtzBvwxNU7fFQfUI=;
        b=fbtDE6dd/xGA9IcxIu//Dh6f6XaXFEuhkh5smQtVHywYMkXynn0FThyn8lIhK/sHPe
         xUq50v1lYLoJmLDwunOTABrjXH02vY/lseovtj1rR+zDZ2Xc7dOO1c8UXsV32YQRW2kh
         u9nZUOdX9t0MB1HIhRuD/OTz/nPAH60Vfd+HIcMR03aTkS1RFZhK8f1QOG4RGs3Rd7AJ
         dIS/Cz2lBCRiiGCZVWSj/iBIDybsfl1MuIlKG0H/c/6ExLWKbbw6h1PJxUWz3lMhDnVh
         wKG6moJjJtpyN/4Q9vX0xDPstmaZ6Fys5WVxFmTGP6YAqwC+JlRjhks57snMRGxFtR5R
         NzDQ==
X-Forwarded-Encrypted: i=1; AL+hErG12qKNXb8yUcNLbPjWYTMgOqANkO1jvBB6yD6O5Vj7ytxMseodCN6LU9lCQkZiU7DgV+daQIWlMeNb@vger.kernel.org
X-Gm-Message-State: AB4q+uEtgr+X6w+MvKLteDvoVPFIh0bhrB260hGKDLAoNhz0tiVDw128
	hSsU1HpFosrylern7x8gs6iflq1B0swDvHRmQVyqczx76y1ycJ+kl1mVwmbIWD09RSfyn11wWie
	uHw52wjFzC2e/GOE5zbbbfygwAcrSFuU=
X-Gm-Gg: AZFdTZdUvFOs/RWpvPE7oRkNAf5D1Q1wy3Cxheu9JKjdpwTAdEi62+jSBy3N87+mf8W
	IwolR8dfKIJqBof4+dVODgg6n5p72+cw2M4M/qkb1WvcQaLmIuvlcQlhr18beGIXHTnSXUAuZMx
	yN4IOvEcMTVVaH6Iry8Cx5qudVoZ0Ynx+k5Zd/02Hbcosd9zGezlGjwjvINUgjOvVT5UFHb25DN
	fKX6kZO0Q8o8Hz2z4V1VXU7KgySyAuPemPUeBo4NGsPl1Thjc4wpAlAxKbWPgtjcovIesQSKztK
	MDkgMgJv6CZYYfT4KeB8KshBBzNAmcuLRnveVhKn94VRBkZe0fHv75njxWBzIqzttql5g+SeSwI
	VM7n/2jio3i+YWNt4axXqPY1Io26Wyk82BcaH
X-Received: by 2002:a17:90b:250f:b0:3b7:e55b:c4cc with SMTP id
 98e67ed59e1d1-3b7e55bd0femr4627332a91.3.1796733633782; Tue, 08 Dec 2026
 04:40:33 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204162723.755897-1-bjorn@kernel.org> <20261204162723.755897-9-bjorn@kernel.org>
In-Reply-To: <20261204162723.755897-9-bjorn@kernel.org>
From: Magnus Karlsson <magnus.karlsson@gmail.com>
Date: Tue, 8 Dec 2026 13:40:22 +0100
X-Gm-Features: Aa3M54q3gmP3kwhHZW8jmU8h21o0aICnCNpTKdvSR5hkJHXwfbDiulpTR9P624U
Message-ID: <CAJ8uoz0BcDqjgSC6aHsMmJuMO51u1iRnOPNBLey_2Jwma_NSZw@mail.gmail.com>
Subject: Re: [PATCH net-next v2 08/15] xsk: Drop references of a run of
 buffers at once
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

On Fri, 4 Dec 2026 at 17:32, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> wrote=
:
>
> Currently, the AF_XDP provider drops the page pool reference of a
> buffer inside the redirect, before the driver drops its own. A driver
> that lets go of a page after its last buffer still holds the chunk
> then, so the chunk returns later, on an extra empty descriptor. A
> return in the middle of a poll also shows the RX ring and wakes the
> reader.
>
> Drop the references of a run of buffers from one chunk together, when
> a buffer comes from another chunk or at the NAPI flush. A chunk that
> this frees returns on the descriptor of the last buffer of the run. A
> return while a run is pending ends the run first. Returns wait for the
> flush of a poll that delivered to the socket, and go out at once
> otherwise.
>
> Only the queue NAPI delivers, so a run needs no lock and never
> outlives its poll. A receiver that goes during the poll still gets its
> run dropped before its RX ring goes.
>
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> ---

Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>

> Notes (v2changes):
>     Changes in v2:
>     - New in v2, reworked from "xsk: Drop the references of a run of
>       buffers at once" of the v1 full series. The socket dropped its
>       reference to a buffer inside the redirect, before the driver was
>       done with the page, so a chunk that the driver lets go of after its
>       last buffer still came back on an extra empty descriptor. A return
>       while a run is pending ends the run first, so the run's last
>       descriptor is the last one reserved, and returns of a poll that
>       delivered to the socket wait for its flush.
>
>  net/xdp/xsk.c    |  2 +-
>  net/xdp/xsk_mp.c | 81 +++++++++++++++++++++++++++++++++++++-----------
>  net/xdp/xsk_mp.h |  2 +-
>  3 files changed, 65 insertions(+), 20 deletions(-)
>
> diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> index 33d4cbee658d..2e37f3b2f82f 100644
> --- a/net/xdp/xsk.c
> +++ b/net/xdp/xsk.c
> @@ -468,7 +468,7 @@ static void xsk_flush(struct xdp_sock *xs)
>         struct xsk_mp *mp =3D xs->pool->mp;
>
>         if (mp)
> -               xsk_mp_flush(mp);
> +               xsk_mp_flush(mp, xs);
>         xskq_prod_submit(xs->rx);
>         /* The provider releases FILL as it takes it, see xsk_mp_take_fil=
l() */
>         if (!mp)
> diff --git a/net/xdp/xsk_mp.c b/net/xdp/xsk_mp.c
> index fa5e715233ad..4cf205fbe2e6 100644
> --- a/net/xdp/xsk_mp.c
> +++ b/net/xdp/xsk_mp.c
> @@ -8,9 +8,11 @@
>   * span chunks. Each buffer of a packet that XDP redirects to the socket
>   * becomes one RX descriptor, at the address the device chose.
>   *
> - * The socket drops the page pool reference of each buffer it takes. A c=
hunk
> - * goes back to userspace once nothing in the kernel uses it, if a buffe=
r of
> - * it reached the socket: the descriptor of the buffer that freed it car=
ries
> + * The socket drops the page pool references of the buffers it takes, th=
ose
> + * of a run of buffers of one chunk together, once a buffer of another c=
hunk
> + * comes or the NAPI poll ends. A chunk goes back to userspace once noth=
ing
> + * in the kernel uses it, if a buffer of it reached the socket: the last
> + * descriptor of the run that freed it carries
>   * XDP_RX_CHUNK_RETURNED, or, when the device lets go of the chunk later=
, an
>   * empty descriptor at the chunk does:
>   *
> @@ -84,6 +86,13 @@ struct xsk_mp {
>          * file.
>          */
>         struct xsk_queue *fq;
> +       /* Chunk of the last buffers the socket took in this NAPI poll, a=
nd
> +        * their number. Their references are dropped together, see
> +        * xsk_mp_drop_pend(). Set only from the socket taking a buffer u=
ntil
> +        * the flush of that poll, or a return in between.
> +        */
> +       struct net_iov *pend;
> +       u32 pend_nr;
>         /* Page pool of the chunks that went back to userspace and still =
count
>          * against it, and their number, see xsk_mp_returned()
>          */
> @@ -282,19 +291,24 @@ static void xsk_mp_publish(struct xsk_mp *mp, struc=
t xdp_sock *xs)
>         xs->sk.sk_data_ready(&xs->sk);
>  }
>
> -/* Drops the reference of the buffer of @niov that the socket took at th=
e
> - * last RX descriptor. Only the owner of the queue changes the count of =
a
> - * chunk that delivers to the socket, so this needs no atomic.
> +/* Drops the references of the buffers the socket took from one chunk. O=
nly
> + * the owner of the queue changes the count of a chunk that delivers to =
the
> + * socket, so this needs no atomic.
>   */
> -static void xsk_mp_drop_buf(struct xsk_mp *mp, struct xdp_sock *xs,
> -                           struct net_iov *niov)
> +static void xsk_mp_drop_pend(struct xsk_mp *mp, struct xdp_sock *xs)
>  {
> +       struct net_iov *niov =3D mp->pend;
>         struct xdp_rxtx_ring *ring;
>         atomic_long_t *count;
>         long left;
>
> +       if (!niov)
> +               return;
> +
> +       mp->pend =3D NULL;
>         count =3D netmem_get_pp_ref_count_ref(net_iov_to_netmem(niov));
> -       left =3D atomic_long_read(count) - 1;
> +       left =3D atomic_long_read(count) - mp->pend_nr;
> +       mp->pend_nr =3D 0;
>         if (left > 0) {
>                 /* The device still uses it: its last put hands it off, o=
nto
>                  * a descriptor that the RX ring keeps room for
> @@ -307,8 +321,9 @@ static void xsk_mp_drop_buf(struct xsk_mp *mp, struct=
 xdp_sock *xs,
>                 return;
>         }
>
> -       /* Free: back to userspace with this descriptor, with the count o=
f a
> -        * free netmem
> +       /* Free: back to userspace with the last descriptor of the run, w=
ith
> +        * the count of a free netmem. No return comes between a run and =
its
> +        * end, see xsk_mp_hand_off(), so that is the last one reserved.
>          */
>         atomic_long_set(count, 1);
>         mp->owed -=3D niov->mp_hand_off;
> @@ -321,6 +336,17 @@ static void xsk_mp_drop_buf(struct xsk_mp *mp, struc=
t xdp_sock *xs,
>                 XDP_RX_CHUNK_RETURNED;
>  }
>
> +/* The socket takes a buffer of @niov at the next RX descriptor */
> +static void xsk_mp_take_buf(struct xsk_mp *mp, struct xdp_sock *xs,
> +                           struct net_iov *niov)
> +{
> +       if (mp->pend !=3D niov) {
> +               xsk_mp_drop_pend(mp, xs);
> +               mp->pend =3D niov;
> +       }
> +       mp->pend_nr++;
> +}
> +
>  static netmem_ref xsk_mp_alloc_netmems(struct page_pool *pp, gfp_t gfp)
>  {
>         struct xsk_mp *mp =3D pp->mp_priv;
> @@ -384,6 +410,7 @@ static bool xsk_mp_hand_off(struct page_pool *pp, net=
mem_ref netmem)
>  {
>         struct net_iov *niov =3D netmem_to_net_iov(netmem);
>         struct xsk_mp *mp =3D pp->mp_priv;
> +       struct net_iov *pending;
>         struct xdp_sock *xs;
>
>         niov->mp_hand_off =3D 0;
> @@ -405,8 +432,19 @@ static bool xsk_mp_hand_off(struct page_pool *pp, ne=
tmem_ref netmem)
>                 return true;
>         }
>
> +       /* A NAPI poll that delivered to the socket shows the descriptor =
with
> +        * its flush, as when fbnic cleans its rings after its packets or=
 a
> +        * program drops a packet. A pending run ends first, so that its =
last
> +        * descriptor stays the last of the run. A NAPI after its flush, =
as
> +        * mlx5 when it reposts, shows the descriptor at once, and so doe=
s an
> +        * owner outside the NAPI, which runs only while the NAPI cannot.
> +        * Only the NAPI of the queue puts the socket on its flush list.
> +        */
> +       pending =3D mp->pend;
> +       xsk_mp_drop_pend(mp, xs);
>         xsk_mp_return(mp, xs, niov);
> -       xsk_mp_publish(mp, xs);
> +       if (!pending && !xs->flush_node.prev)
> +               xsk_mp_publish(mp, xs);
>         rcu_read_unlock();
>         return true;
>  }
> @@ -760,10 +798,11 @@ static int xsk_mp_rcv(struct xsk_mp *mp, struct xdp=
_sock *xs,
>                         goto drop;
>
>         /* Room for the packet, and for a return of every chunk that the
> -        * kernel owes after it, so returns never wait: those it owes, an=
d one
> -        * per buffer, as the device may keep the chunk of each
> +        * kernel owes after it, so returns never wait: those it owes, th=
e
> +        * pending one, and one per buffer, as each may start a run whose
> +        * chunk the device keeps
>          */
> -       k =3D 2 * n + mp->owed;
> +       k =3D 2 * n + 1 + mp->owed;
>         if (xskq_prod_nb_free(xs->rx, k) < k) {
>                 xs->rx_queue_full++;
>                 return -ENOBUFS;
> @@ -782,9 +821,9 @@ static int xsk_mp_rcv(struct xsk_mp *mp, struct xdp_s=
ock *xs,
>                                skb_frag_off(frag);
>                         len =3D skb_frag_size(frag);
>                 }
> +               xsk_mp_take_buf(mp, xs, niov);
>                 __xskq_prod_reserve_desc(xs->rx, addr, len,
>                                          i + 1 < n ? XDP_PKT_CONTD : 0);
> -               xsk_mp_drop_buf(mp, xs, niov);
>         }
>
>         if (!head_desc) {
> @@ -800,13 +839,19 @@ static int xsk_mp_rcv(struct xsk_mp *mp, struct xdp=
_sock *xs,
>
>  /**
>   * xsk_mp_flush - give back chunks at the end of a NAPI poll
> - * @mp: provider of a socket that received in this poll
> + * @mp: provider of @xs
> + * @xs: socket that received in this poll
> + *
> + * @xs comes from the flush list, as the provider may have dropped it as
> + * its receiving socket during the poll, see xsk_mp_del_sock(). Its RX
> + * ring stays until the poll ends.
>   *
>   * Context: the queue NAPI, from xdp_do_flush(), before the RX ring is
>   * submitted.
>   */
> -void xsk_mp_flush(struct xsk_mp *mp)
> +void xsk_mp_flush(struct xsk_mp *mp, struct xdp_sock *xs)
>  {
> +       xsk_mp_drop_pend(mp, xs);
>         xsk_mp_flush_returned(mp);
>  }
>
> diff --git a/net/xdp/xsk_mp.h b/net/xdp/xsk_mp.h
> index b2e3909f282f..3a83b615396b 100644
> --- a/net/xdp/xsk_mp.h
> +++ b/net/xdp/xsk_mp.h
> @@ -13,7 +13,7 @@ int xsk_mp_bind(struct xsk_buff_pool *pool, struct net_=
device *dev,
>                 u16 queue_id, u16 flags);
>  void xsk_mp_unbind(struct xsk_buff_pool *pool);
>  int xsk_mp_wakeup(struct xsk_mp *mp);
> -void xsk_mp_flush(struct xsk_mp *mp);
> +void xsk_mp_flush(struct xsk_mp *mp, struct xdp_sock *xs);
>  void xsk_mp_add_sock(struct xsk_mp *mp, struct xdp_sock *xs);
>  void xsk_mp_del_sock(struct xsk_mp *mp, struct xdp_sock *xs);
>  bool xsk_mp_rx_taken(struct xsk_mp *mp);
> --
> 2.56.1
>
>
