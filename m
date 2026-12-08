Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770169;
	b=wPd6ZWzbpnb7qqPPqtKcvAploPWmG4k/6+TjVE49miZk9Gm1sA06LQW/AFIp47Rqk6kN
	 aqJJclvPSwn5DAr/TDHMLa4eE9Oiu2vjGElwEe/ADr3y9kL4h/Ao+sKk5TAE+g4Du5YIj
	 ls86yhLVux6cVGDR7paJ4Serp0r4a2FhR5TAhHpMXvN/JNqBizb8g6i5Ewju03FXqmlNW
	 kdwNIJhDX26RyGQYIZrEJ1ABgNHO+l5q73nRJOsdpk2P+xHWrq039tqQzv4FVUjjzUpbH
	 lKPON9qZTILdYvDbzqcenezOnzLE97F3V7xc5a2XsbsrZ4biRsR71dL8N2GigFYWVcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770169;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fwjbeap9X37X+v9g17P+5+tByC5Yfoov7u98JjRlvKQ=;
	b=pjOJ91fZWfXfrxWNYBRJPtnzk1C/TklZWxZ/HlBHtj3/n8talStS/ujbCVKZwRcyfLrB
	 GI91BXpUIV8JaX9yXS2ZpyRVg5n9KhIOabVz2sfhMh7oNm3yTkqwLY2GvHVkhyPoEpwbz
	 lIOBr6+ZaUJX9hxMUkV5jwZZ8v+o4afH78+AsPtVVnYdbBm05Ajj/GEoVFgUtCXb37lh9
	 WMaTg/X4Z3+wYsLlimpa5c4I/BFdSnh17sJ/Bc7DCnNSrJAOqc4pm/mAZm8LwfPe9a8l8
	 yVVZ2P088dDyUFsDsSlF83dmK9Fo3Bsnj8WcVdILE7adgKs/I1EZ6LYPgVVJ5X35HBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Za0A3MEw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201D7606A681;
	Tue,  8 Dec 2026 22:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Za0A3MEw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A58D81F00A06;
	Tue,  8 Dec 2026 22:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796770168;
	bh=fwjbeap9X37X+v9g17P+5+tByC5Yfoov7u98JjRlvKQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Za0A3MEwiPH830i6TaVwXHBq84RhGGpodWNnGEDr0IcXlXQdz6cSBn+PbIcPdXW3N
	 QtIShsUumaxir5OvY1uAXHnHkVF3rbCiPL28iT8WTkIibzphg5i+CA3F56nxj2qblp
	 NlQwzjAbCRlgE8OAC7exFpnFTr7MUNeBFB66MJu3vbQg01O2OxVkfyFK2PIjKjzOQi
	 l48LYOm+nOPNSkAmRVDmPstdaGwQII2kJtUSk24AhnD2KndXJcwG+VZRYTHV16W9z3
	 dKxT34AkRco1LHpcTlmVZT5ZGobtKTaFNqbrTtnB3Kizrt7qV7epVxueb4uaaI246o
	 RGXPcASk4/vJA==
Message-ID: <sashiko-outbox-257640@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 09/13] selftests: drv-net: psp: test
 socket-less associations and the tc psp action
Reply-To: sashiko-reviews@lists.linux.dev
To: "Todd Freed" <toddfreed@meta.com>
Cc: linux-rdma@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261207224731.1740952-10-toddfreed@meta.com>
References: <20261207224731.1740952-1-toddfreed@meta.com>
 <20261207224731.1740952-10-toddfreed@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 22:49:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: drv-net: psp: missing kernel support probes in
  _require_tc_psp()
--

commit 6c0fdba694d486e2f7ad4ce720b8858cbb352d1a
Author: Todd Freed <toddfreed@meta.com>

selftests: drv-net: psp: test socket-less associations and the tc psp action

This commit adds selftests in psp.py for socket-less PSP associations and
the tc psp action, along with a BPF tc redirect program and kconfig
options.

> diff --git a/tools/testing/selftests/drivers/net/psp.py b/tools/testing/s=
elftests/drivers/net/psp.py
> index 67577f722b3b8..82f6c77c49ce3 100755
> --- a/tools/testing/selftests/drivers/net/psp.py
> +++ b/tools/testing/selftests/drivers/net/psp.py

[ ... ]

> +def _require_tc_psp(cfg):
> +    if not hasattr(cfg, 'tc_psp'):
> +        # tc exits with an error either way, look at what it says. The
> +        # tests need both the psp action and the flower psp keys.
> +        try:
> +            act =3D cmd("tc action add action psp help", fail=3DFalse)
> +            flt =3D cmd("tc filter add dev lo ingress flower help",
> +                      fail=3DFalse)
> +        except FileNotFoundError:
> +            cfg.tc_psp =3D False
> +        else:
> +            cfg.tc_psp =3D ("psp encap" in act.stdout + act.stderr and
> +                          "psp_spi" in flt.stdout + flt.stderr)
> +    if not cfg.tc_psp:
> +        raise KsftSkipEx("tc does not support the psp action and matches=
")

[Severity: Low]
Should _require_tc_psp() also probe kernel support for the tc psp action
and flower/clsact?  It only checks userspace tc help output, so on a
kernel with CONFIG_INET_PSP=3Dy and a recent tc binary but without
CONFIG_NET_ACT_PSP, the tc subtests fail instead of skipping.

Similarly, data_tc_encap_wrong_dev() fails rather than raising KsftSkipEx
when CONFIG_DUMMY or CONFIG_NET_ACT_MIRRED is disabled.

_tc_encap_to_ingress() also defaults to skip_on_fail=3DFalse, so the mirred
and tunnel_key tests fail instead of skipping when CONFIG_NET_ACT_MIRRED,
CONFIG_NET_ACT_TUNNEL_KEY, or CONFIG_NET_ACT_GACT is not enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207224731.1740=
952-1-toddfreed@meta.com?part=3D9
