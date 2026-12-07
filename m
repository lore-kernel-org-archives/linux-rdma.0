Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654855;
	b=iRui7HKHmKUmlHC/g0zrc5RoBJ3goXklt9ED46GZgEqqAqHHcNsv5pE55o1dg7q4xJp5
	 ntXydayvhN07PPpqixjzpGmwNnkXyjh1q3Lqx2jM1+lCSElvWXVa23XSXS5NeATgCOtI4
	 4QF9DWozLphe873vT1jOGb7vMIOqCfWi6DnXN1RrgEAyufo952joH0TttTzTVuCTd88az
	 nsR9LLZDIxruca/Z52kDnq/W6sE3l6HPNX7DklUgKQ2gvmyGfiJ0yhmdbgCOQha7aNaOS
	 0jFUaz7IEXAdsdymz5z/Yzhx1JmE0Wp4XjqprK5UyvpPp9bNxYB672FgFpvCBZTLtEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654855;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nMrzF5aRbUcXEm7dmv3+FVGsqWxILercBZXlffAnzH4=;
	b=Cnj0tfRE77RzvI5lqPiDwL/QZMDyx0Gv6k42+O+J5osmyO4+5V3Da0QC4vhcJkxKil0a
	 SSdR1cFtVfWUu8X6X1VuK+bHx8ZZNfmYHVXPY9ikKzyuYSWq+XIkat6+BMcmTIbT4CwhA
	 pvvswTWC0nmWJVOoRFBvwa71qVl95Fr8EDE+sxzgSYRDORLznzmZ5qs0bDF5hBYHzZUuy
	 YyCeC7Bc2wmW1IGfLxaTKx/kBMcAJR/N0iG5tHvRFLWveCZdJAT4mf7URpuqk6/vF3KIb
	 ChjWItcyQGyMXkQanfFLAk3ePM1ap+FljWR0jSalCV9IRyuHO7Okn0Dj76mbkmSnoXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ocTnb9pH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87ECD606A324;
	Mon,  7 Dec 2026 14:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ocTnb9pH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F2811F00A15;
	Mon,  7 Dec 2026 14:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654855;
	bh=nMrzF5aRbUcXEm7dmv3+FVGsqWxILercBZXlffAnzH4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=ocTnb9pHc8K9ODDfbSYCKr6DwwzvhSSSB9HLnOJFjufDHkTLyUxnvGb4W4rNJdQSJ
	 10C7EJBHX9Aals7m+nl+XSSGDJXeeRuEtqwK9DRYd2O9yaQTCA10pYLf1Kk7G+O30F
	 N5e/ZHgXH/IkmTHCkcAJQ/bAoEzUHN0ZtA4G/NYgQr2N+aKdaurPlYBeL5+dOZziJm
	 z89uaRh6leN6yfcDyemnWLtHK2KgdKqyoaA9Io/pDlebucvJ5t2VFAprXsmAfFpmZ2
	 kAd0h65DZFtq0GqeFav8uPknlikvIA/Omf50E/Twkwr30fmonw0LykA8UnXJ7yCA03
	 lJPResw1OqE2A==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Alexander Duyck <alexanderduyck@meta.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 razor@blackwall.org, andrew+netdev@lunn.ch, ilias.apalodimas@linaro.org,
 magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 donald.hunter@gmail.com, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, shuah@kernel.org, corbet@lwn.net,
 netdev@vger.kernel.org, bpf@vger.kernel.org, horms@kernel.org,
 sdf@fomichev.me, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, dw@davidwei.uk, cuitao@kylinos.cn,
 linux-kernel@vger.kernel.org, kernel-team@meta.com,
 mike.marciniszyn@gmail.com, linux-rdma@vger.kernel.org,
 linux-kselftest@vger.kernel.org, skhan@linuxfoundation.org,
 rdunlap@infradead.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH net-next v2 09/15] eth: fbnic: Receive into XDP-only
 memory providers
In-Reply-To: <CAOqJK26snvr44XJeJ1p5u-M-NB5_ZLSmvoY-vXXZG=tU1aHZaw@mail.gmail.com>
References: <20261204162723.755897-1-bjorn@kernel.org>
 <20261204162723.755897-10-bjorn@kernel.org>
 <CAOqJK26snvr44XJeJ1p5u-M-NB5_ZLSmvoY-vXXZG=tU1aHZaw@mail.gmail.com>
Date: Mon, 07 Dec 2026 15:47:32 +0100
Message-ID: <87se09w3jv.fsf@all.your.base.are.belong.to.us>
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

Alexander Duyck <alexanderduyck@meta.com> writes:

> On Fri,  4 Dec 2026 17:27:14 +0100, Bj=C3=B6rn T=C3=B6pel wrote:
>> fbnic still handles RX heads by page address, so an XDP-only provider
>> cannot back its RX pool.
>
> [...]
>
>> +static bool fbnic_has_xdp_only_mp(struct net_device *netdev)
>> +{
>> +     unsigned int i;
>> +
>> +     for (i =3D 0; i < netdev->real_num_rx_queues; i++)
>> +             if (netif_rxq_has_xdp_only_mp(netdev, i))
>> +                     return true;
>> +     return false;
>> +}
>
> Not a blocker: net/core/dev.c already has this loop as the static
> dev_has_xdp_only_mp function. Exporting it next to the
> netif_rxq_has_xdp_only_mp function would save drivers a copy.

Ah! Thanks!

> The rest looks good to me. Heads go back by netmem through pkt->head.
> The rings are filled and drained only while the NAPI is disabled, and
> the FBNIC_INTR_SET write in the open and restart paths runs the NAPI
> once after the queue starts, as PP_FLAG_ALLOW_XDP_ONLY_NETMEM asks.
> The fbnic_pkt_tx function still finds the head with virt_to_page, which
> is safe only because the core turns XDP_TX of XDP-only buffers into
> XDP_DROP.
>
> Reviewed-by: Alexander Duyck <alexanderduyck@fb.com>

...and thanks!


Bj=C3=B6rn
