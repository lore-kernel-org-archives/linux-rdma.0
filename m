Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796932352;
	b=Yn9gMRUr3QZZeoMYB/x3qSKWSYtnzI5wBWf1G5wtnwJt55ltjjU6QEIqzWSYedq5RJzH
	 BYQASI7qO5MeA9luFeEMxYtQVOLbVdru/SvlS4IL7RK5woepuvw944rb5GDqZURoV/3wj
	 yPzGDjd4FsYpBIz8UgMbRd91FuTalC7x8tvEiudHhD4VO1Aj4hdZFmnDp+MSa5eT3VJJo
	 bklQx77Di6tPemyl8ztUlcAWsJWgO+2Oe9RtJ4EL/EI2BdwA7HFvEL1SqdfMSIEgQRVl3
	 gI3NvKIcdOLQO/q6c8l1VW7thc0U/ssTG2woyIozuOn8qOqeFNINy7aU2ijjlqqLBpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w9SbAOo8tngFancI4ZDoGvGVxNQsUkfDU+YVyMug8cI=;
	b=u9+/dwhKWhrfUkVZwaVRcvvZNo+4fdwl0DQHyUeh0FyG1ZBfNZbqC1MaCfi+uin8brkN
	 /Sr8vTzHH+e/+2K7Q0Zp2XJvqfu1UxPzprAgi/N0ovSE/wgL116n1ZijLSJPHq4L2iFfd
	 0yCiQUisPDAkZir1hwPRKi6rwnlCn3y/tPFOUO0pHgr2gTAADwHLS9hVZSfH2a/uZlotI
	 I1Qf6MeLLlLTc4TC4lKVfvA81PWe+q/L+OTFar5RAtq6TF4gVE3CHPu8VSlhrmkDxls5U
	 TR2Xa3YCMAe0M69h5IKPxTf0MjL8c8nDbnJdv6W26iuQc+QZSfyVAiE2GgaPXOEtgZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dEYQUn6K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F57606A327
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 19:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F57606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dEYQUn6K
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so2225a12.1
        for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 11:52:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796932350; cv=none;
        d=google.com; s=arc-20260327;
        b=KeHawmOHoB83kWf8ZwTUgQHCRid8NugThz3x7XMYbjPXYaDCbuGrfNYtiJqVqDqYBu
         zSuVTVwm6nBADIpen12RUXwTM/jXlJZi/jXV+Rxyx6Fo6qHMml3GxgM0bpBkhwiDZQYT
         Usliz6wIjFBXHd3wNz4tJ/S0kWzhbX4Ely37IcQH3NsBcdOBF0LN5aAoOvPTuHqQCjoV
         YYyyFirMRBiRG1sMFZ3yDIhQrohYq/dOdWgo7R31AINf/J+GNT/2+qb3cVc+evCV19aI
         qBriqblSrs81SBik+MBEL6t7vZSGG19MqxbG38KdPua6IqcN6znup6LZNT/iU8XTxTSW
         KPdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w9SbAOo8tngFancI4ZDoGvGVxNQsUkfDU+YVyMug8cI=;
        fh=SCRoLs/cPhF8VQXLZXoqbNIjECQ2+Ioz3AEdyWpGDPQ=;
        b=lJP/KkuD6v6wKfNMfwmg1LlOXi6Sq33makzt8044z54ce5JTFNPd60QIzIm++pDBe9
         YR1Imi/HTE1NcOvzVse0+qjk7/xprgp1eGniO7PouVBBHPmo7BFJwVsz0Qn7F88XGHM1
         68WkRbrBSlKzYZVn45pZVgAUYAlw+V4mecL3KnGSnTeRyVE8Q7K4sjCbdgyWndcgdtdO
         nXjE9k+j8EbSt2oXV0Lbx7JMeg/hc+WuWVnofcGXseJgH+4m8LeG1k0zDI9PoU8VDGWb
         IEVr5EQoLQ7P1ZvWUuq9bRjW0m3PxcFPPPB5S1zMnw6Kz3us6Lf+rfZwdspXiufvP51T
         g5Aw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796932350; x=1797537150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w9SbAOo8tngFancI4ZDoGvGVxNQsUkfDU+YVyMug8cI=;
        b=dEYQUn6K/p9qTw543/2dUj58bXRrLUsqt+aNHfMAX5lvwev+9oHz4rdnFsObA/H3hk
         r/is+j/+IHWi3+7//uCpvnEuOAAadnKxN9yc6fbmTDM7WQ2nsJsFiBzcqbyNZ6+kKg2a
         SOe7tTReqSOnZwwQCsZrwECjTwTcPms2i2cgcEhYxocDykM/a8zdftMF6I7EYu5epYBd
         fm7Zpe4+eqvNNti7MEgYrlSeTBeq7YjxMHZMzLJaX05qH9agX6SigSxcQV2rD7ZGJJdP
         8gNVHG6IbVCpTxiU2yF3ejJElcIRmUfBl3MdloXt6FSzaeQLk0McPeSjZDcXDMQ5oJ5v
         /Q5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932350; x=1797537150;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w9SbAOo8tngFancI4ZDoGvGVxNQsUkfDU+YVyMug8cI=;
        b=xGJSiJzrG0diIvG5by8S2rfnpEg9NgL/BLTTNDVh2lR6WKOFpEuOMh97GyrPXuM9rd
         /SPE7DglJjke63X/+J2bQjyVtcA2cl6h/4uARIyEFwzpPxQi/B4M7UPaQpyx/XMeKKN8
         QpIJm3o8P6rmK/YKbHhmo+WVCTLITbDf2jXrGpj/XfJ1WjHEXxiHKAClSYM3p15Su7q6
         YSexYnN4VJmRxgWCCYWNGyHcFMC2FGKmuffq/Zebx7KPCb6VYwL+oFao1AN2CT4hq0pZ
         kQn0U1C9+GFBiaeV8/BjRcriUHjaYhTW+mgXza0rHTLHsfpQYthj8dg7UCPT/4SKYN4y
         XNAw==
X-Forwarded-Encrypted: i=1; AL+hErEHmrlRsM4xG+z/x0cxwwoONHWYn/eBDJIHoP2g/sglAWQvNOmaCTxUilDwAccNaiEw3qg+s8qDBboZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFOl8wMWpRbAwtEXF1CraHJL4vbf0X8OOQthcS8BjT0QzxN8Bml
	UUiDrLfvEcJffDfLdKP/6Q6loO4q0goh8zsNd2nljt4qZks77LdHV6mNFhGOQNclDGT+1CLZlEM
	BUYgwroG+Cv4OTld2RadmiI6ffDqzc3HyXpOUlUaF
X-Gm-Gg: AZFdTZdp6XbHmZE5mxqWy9PkMh8BpFFo2EYNhG2ahW7QNbn29B7S8058y3EH9DvVGsp
	DKIlnWt/Xzri7ox1Y/K9UMCURPYl9k8c2i6Bip9MW1nwF6C+OK0nzQ0X3pYeKoeo53bMBVvT/gE
	/OHApoHy8MK3Gk9Wgy60WJjpZCP1pbypd8LuY72B4VmOJb/O9RAOvPBkVXQqa+4Ut2R5O8vPUCp
	igSD7uGMNKr8mcmd42JaLNN+X703wJXV2bK7gMKaMzc+kzBQJmfdbieuQ7xw5ZLq2WamHvAktC9
	cESESKebjuUFQfy9sSe3sNE+G9S0l4eqDNdfTIo3ApDcKOtRREmXrlPz2elRXT8CW0CKU2ug70J
	D1/88rNsoLYzJh4VozPphYqMrd35TR7a5UbQbA1ufSzsEt9aBl9QTM1+iUEpKLgQMgd4z9P7OSp
	RtUY7lfES9dLuGFgg8Z7rz6za1+VRN7dL+6fhn6KL53OkozqYyGu8Z+tJGkM0orPp6VOYSuw==
X-Received: by 2002:a05:6402:c1c8:b0:6bc:c257:9e6c with SMTP id
 4fb4d7f45d1cf-6c013ad409amr69422a12.28.1796932349319; Thu, 10 Dec 2026
 11:52:29 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204162723.755897-1-bjorn@kernel.org> <20261204162723.755897-2-bjorn@kernel.org>
In-Reply-To: <20261204162723.755897-2-bjorn@kernel.org>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 11:52:17 -0800
X-Gm-Features: Aa3M54rea_C6i3cHYuKKnd_4C2CXc82YjJCrss9HPopC5MqWrvqutBCQyuRF_Lo
Message-ID: <CAHS8izMHSyiaxtvqz++x4QixJOuxz-nzmK34nq90=wXKQi59rA@mail.gmail.com>
Subject: Re: [PATCH net-next v2 01/15] xdp: Let memory providers expose
 net_iovs to XDP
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

On Fri, Dec 4, 2026 at 8:27=E2=80=AFAM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.=
org> wrote:
>
> Currently, the address helpers give NULL for net_iovs, so XDP cannot
> read them. The AF_XDP provider later in this series backs net_iovs
> with UMEM chunks that XDP must read. As for io_uring zcrx, these are
> user pages pinned with GUP, whose struct page fields mm owns, so they
> cannot be page_pool pages.
>
> Let a net_iov area offer an XDP view, an address per net_iov that XDP
> may read and write. Add xdp_netmem_address() and xdp_frag_address()
> for drivers and the BPF helpers. They give NULL for a net_iov without
> a view.
>
> The stack still treats every net_iov as unreadable, so other readers
> get NULL and fail closed. Such buffers must never become skb frags or
> xdp_frames.
>
> Providers still block native XDP and need header split until the next
> patch adds MP_XDP_ONLY.
>
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> ---
>
> Notes (v2changes):
>     Changes in v2:
>     - Rename from "xdp: Let memory providers offer XDP a view of their
>       net_iovs".
>     - Name the provider by what it does, AF_XDP with explicit chunk
>       return, and say that MP_XDP_ONLY comes with the next patch.
>     - Bring the comment on unreadable XDP frags up to date, as XDP reads
>       such frags through the view of their provider (Sashiko).
>
>  include/net/netmem.h |  8 ++++++++
>  include/net/xdp.h    | 47 +++++++++++++++++++++++++++++++++++++++++---
>  net/core/filter.c    |  8 ++++----
>  3 files changed, 56 insertions(+), 7 deletions(-)
>
> diff --git a/include/net/netmem.h b/include/net/netmem.h
> index fb693bc1702a..4cf4ee1cd55d 100644
> --- a/include/net/netmem.h
> +++ b/include/net/netmem.h
> @@ -104,6 +104,14 @@ struct net_iov_area {
>         /* Array of net_iovs for this area. */
>         struct net_iov *niovs;
>         size_t num_niovs;
> +       /* XDP view, see xdp_netmem_address(): XDP may read and write net=
_iov i
> +        * at xdp_vaddr + (i << xdp_shift), xdp_vsize bytes in all. NULL =
if the
> +        * provider offers none. The core and the stack take every net_io=
v as
> +        * unreadable either way.
> +        */
> +       void *xdp_vaddr;
> +       size_t xdp_vsize;
> +       unsigned int xdp_shift;
>  };
>

I have to say I don't entirely like this, and I don't understand how
this came to be in v2. In v1 jakub commented that readable net_iovs
shouldn't exist. I responded that maybe they should, and he didn't
respond. I'm not sure I convinced him.

But then this patchset comes with the really weird concept of a
net_iov that is only readable from xdp point of view. The rest of the
stack thinks its unreadable. The cover letter alludes to the design
being discussed offline. Was this discussed with Jakub and he's fine
with __this__? If so, why? net_iov_address() returns NULL but
xdp_net_iov_address() returns a readable address on the exact same
net-iov? Seems like a mess to me. Either it's not readable and
everywhere is not reading it, or it's readable and all the call sites
read it except for the ones that chose not to read it.

And net_iov_area s meant to be exactly a common struct between all mp
agnostic net-iov data. Putting xdp specific data there is not great.

If this was discussed off-list, it would be nice to do so on-list and
include me. I'm curious why this direction. net-iovs maintainence is
complicated enough, and I don't like the idea of these
sometimes-readable netiovs.

Also my naive understanding of XDP is that on XDP_PASS the frags will
be passed to the stack. Are you doing a copy or net-iov to mem
conversion? Or these become unreadable net-iovs on the stack and
things like csum and loopbacking will not work on them?


--=20
Thanks,
Mina
