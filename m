Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640392;
	b=iywbI0uRxn06w+VsnnHiAznJFh9AHE2dc2roLxHcBf3n8fGhrGM9/VUPym7nkpre37SA
	 rlshntbvGezffBqQEVeZz69Xn/1vhTKYdmmDwBo8gVDQjLt5RIA4ZSNpRtyt31+68xNkk
	 X7jYcBVzxaN/2hIIPplQywYpwHuVv90VEtt4mqJ3Rgv/8HRxhPnvgjaxUesxWlGmW83BY
	 OKFYh7lgUOJ7cVh193dQDNi5I3AlV68pXwvJvzaVTorJAL0jW72ObRk2tUI8+Ut2yfF3n
	 /ISe5CcxLo+OZMacyEUvz9NfpIaNLHtRrKAws39/Prlp6znxe8oOEQDg6UoNW17E9+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640392;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=f8ZyW9a+9KsQcwxgYlgC9xwcY432Pd2Exr/TYlZ/Jhs=;
	b=gPpe9vf9nXpqioBlHqltPkTyTCOj3vtQ5CpT/zlEI3/MWPw5K6XTTrMbu/gskkSJhJRH
	 PnSy2O8gvIVJc7o0rx+pVlRpxfkJwYYuFh+D06LcGOJrjhdnWpwp18B2Uw6O/0LyWmcyt
	 lZUQpHprbSODMuqMAftAxHM6jTtuWaF8n/9ml/6w8RZ6RiCLBNkasGnvIPWY4HfW0phQ6
	 /d9dfu+diun12QohXHpp8axTlj4fSewHzsdDEixJJyJM+tOVlWUkgw72flGdxx6hYaaMa
	 idkq0cKy+Px56iFkSvXEHTUJPOKQTQ0zYacYVfAepI0hBZZLV0O2Yt+tprhsebLHMZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFgXaqqe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17024606A32D;
	Sat, 19 Dec 2026 00:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFgXaqqe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 269341F000D9;
	Sat, 19 Dec 2026 00:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797640391;
	bh=f8ZyW9a+9KsQcwxgYlgC9xwcY432Pd2Exr/TYlZ/Jhs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=GFgXaqqec5vLe3PUIIVpi1Rj4/CeLdqAAMtGkgYQjoS7GqWwHdfGPtTT41DEKB2u1
	 9mPtkjLyRLiJ0qg2pxYrpGQxOeOVckt534qFFS1NfzpDSe2KlNNF4PCdcFHRBY7ofh
	 KwXdHjDZeHEBdiFcJ6MnufSKt4q07eM4TFY3x5c1tkl1ks8/3fS6az2hm+mZMvjas8
	 UfdVUUCivAzIa1RGvC3Qeiex4eSDLmeY+oxKZMtwffHE1qlyssrY7STRDix3zhST70
	 wb934s03zkCqC5H4UmfRmn2YNx76BlvP7rm0mHKTap7MBnTXpvJW0j2EuiqH5jAGhS
	 o/jiEDlKctXHQ==
Date: Fri, 18 Dec 2026 16:33:10 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>, Andrew
 Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Alexei
 Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend
 <john.fastabend@gmail.com>, Dragos Tatulea <dtatulea@nvidia.com>,
 netdev@vger.kernel.org, bpf@vger.kernel.org, Stanislav Fomichev
 <sdf@fomichev.me>, linux-rdma@vger.kernel.org
Subject: Re: [PATCH net 0/2] net/mlx5e: Count frags freed by XDP on every
 path
Message-ID: <20261218163310.3f1e2778@kernel.org>
In-Reply-To: <20261210192746.3190572-1-bjorn@kernel.org>
References: <20261210192746.3190572-1-bjorn@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Thu, 10 Dec 2026 20:27:40 +0100 Bj=C3=B6rn T=C3=B6pel wrote:
> An XDP program that frees frags of a multi-buffer packet, with
> bpf_xdp_adjust_tail() or bpf_xdp_pull_data(), and then drops the
> packet or passes it without frags, makes mlx5 drain one page reference
> too many. This is a sibling of the bug that Dragos fixed for transmit,
> redirect and pass with frags left, in
>=20
>   commit db25c42c2e1f ("net/mlx5e: RX, Fix XDP multi-buf frag counting fo=
r striding RQ")
>   commit a6413e6f6c9d ("net/mlx5e: RX, Fix XDP multi-buf frag counting fo=
r legacy RQ")
>=20
> Patch 1 fixes the remaining cases for the striding RQ, patch 2 for the
> legacy RQ.
>=20
> On the legacy RQ the warning comes from NAPI, once per packet. On a
> host with a serial console, a burst of them stalled RCU into a panic.
>=20
> Both were reproduced and tested on ConnectX-7, at MTU 5000, with a
> program per case, on both RQ types.


Could you check/ask you argent to figure out why the XDP ksfts=20
do not cover this? Pretty sure we had a case for trimming
frags off because it's a common source of bugs..
