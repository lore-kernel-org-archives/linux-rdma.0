Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424373;
	b=S6jywUeBcvW1TXHCp7GlR6XtjCQ2D3ErR+GYehWaFeMZprvkcU6AFu1Dh0ZxV526fCSU
	 XOQ1R/zBd/ZQ14GT0bC1kxOyb12s2dawHSJMMUTygXwMmq6xZo21Zs5P8xu2hcgthxpRz
	 86ThqfWogB/uobkeRhNAGXatK71SBXUa8UYLNE0GvQZ7tcHI6R/Qh6L+Np569KZjd8Vwx
	 rLvUEwM1bLeVutIvC8/FVGg6W0XsgwzVEDdp5GRZmKT8Mi5W9yBWlmcYT3Id0FRHfS49G
	 nkixXqbixrBqq6bxYA0dKilhPg/C8Ze7+uC0+Gxm6qpMRUZbNzundrx/0IViDCMCp/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
	b=FIVQu3ZLBDQ/10CkD7S25T/2fLmeEnK7GNVDsn5oULbb9MMmMmUQe5Y7HGRx3u9O2asO
	 kyE2WWEO/fDIZ0H+g4E6fMiAd6OH7nu0Gh9AGWpZ0YIok6vJh1oInzg0H9rxjQu95sHh0
	 ePBnrJuzrsT8hV3fiuXWACuPdMXOuTOnmBdFLOgn//ddUHv68Ylgf6xyDrqs6lbVayzkF
	 3fgdUXKGkYHpcl82CtlEEm4PtnjRIHvwRQe8uNByCT61V9BJvWt67OT9Z1JTs+nv6IdOm
	 F+ismHEsP+vXn9xKRXw6c39UvJiYqC07OF4jxniB4hI/zLva2HsmwO3DK+usxysCaXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="L/oV7YTE";
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2971E606A32D
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 22:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2971E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L/oV7YTE
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so1867943a12.2
        for <linux-rdma@vger.kernel.org>; Fri, 04 Dec 2026 14:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796424372; x=1797029172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
        b=L/oV7YTE9NrFmS0cNFak18rrcaAPGOonWu+beuM8YdRytt/IgipuPAeOpIMME1paVx
         6oqPrDTSGX+6JuXMg9MOSwHWpnUSugWy97xlcfsueWT53JT1uDLkebV0Z89YyAjA8oGL
         QK0F2armRddmie8PXvfMSI0EJgc/ATqEd/1tRGVFERMHy/3STW9Bes1S1bMBjNytGC7z
         /LWRs5u3AjdwM/7nXSi0fTxswoThoVqhO10gz+2A/jeZ9EPDle3DolYos05Gu8mi5nh+
         Qutcph892ai7yWe1p6gqBn8KNe5N0NSaK/9gFzcSpU+ugS0RoBwlDxau5+MyAB+3XBLG
         zkSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424372; x=1797029172;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
        b=04dM5HzBuPVQMqv1VCVY/laURrwBGW87l/iuGaLWI6Aa23Bb9kQ1WmToeCV2ikPSpU
         pBu0V9RM9Xm7SjWPVZKo2iYLv1dkXkw2tfTwL1VtDP5HMxHtZzzOf1/xb68NxjlFalu8
         qu269clrt3h72/oHzJS4hfQqTehf0pwuOP7G0P9RklUttZX7cU1+e+UdzhXb3DYFXfbq
         j1nin5ajItkwmOBwZqatHvirFQ3cws6ggmp4AFPaQ4xuKUaRq6bFSkyyMIYPnSzKXQpI
         9INpatB2SstGoBD7UvcczSlmJzHCKvkBMXA8Kd0eDVK7iUGzDkJknRJCdsYeACEwY5cs
         DxWA==
X-Forwarded-Encrypted: i=1; AL+hErGljBMjGrEp4D3X50YclavpBox/0IByRIrVIc/5774nkbDcD0Y/Zl7BPLKYb5PyQDHesFaTfQ2+Pec2@vger.kernel.org
X-Gm-Message-State: AB4q+uHI3fdxv5jRM7md64+XFbV68GSr+mVzijFVK+bG6JmKDymOCDot
	H3PcfU/3WieD6rdChUUqBqE1ZsSzxpQLMe0evxWoGbU6rN/ylkvnQIzXCt+0UGyrSA==
X-Gm-Gg: AZFdTZdg15Ab90jk0tdXpNFHVvTlmQyjDLohGz3Z0kOuDcZiV1utiEHZKy6X4iYrOi4
	5EBj65Usdbv/TjwlRaS74MYR3J7bq4v87ej4Rl1atKU4iaGj6TeQvWlE6q1OHhxQFO/VYICpoAr
	1/T1mKXj2S5wAkcG8rqqDi85TxpvW1Gk+GeqNTVJA5+lVLpuq36Xqxv0zMqAZlBB/+QTJ/EU+Bw
	hNtrsGDnOiWJvxpcGb7FOxV1ovBYjs/2oNnmrAAfYAwhF9dyIabnc5nl/GCnN+5fkbXr2A9rgb9
	rg2zbJ7BNbW6/S2x1SUPbDQa2JoYiYRovKih6HGH7hEKyO1q64sIJ1BOFkPGSpcFbUGQa8bfYQe
	caDI12GHaq409vymeA1w3W9L+yYjKDaDzUJkLus49as4cXRdo2txWHQfLCPpMzCEUbae6wsp2G7
	es5HNwIyCMKtFzUPqOSjCLMH9jqzEpG0pAgShVF4f5cNfuPzTi53K7WeRTk5NiOwt2lVSk0hsi6
	QoNUGyY4lwWBYmc0rhuEFh4lQkBvVTUda8n/mDRileBqZyDWTROU9gQ9HjhvpFb7iqaQZ44lcNK
	nIRChZGItOuNeeg5q4BbRpnHEQX92H7CCzuapbCDTzxrgdf+M/opHV2a7TFc4ZjssHatSskfAJ4
	rz4LDx2DBxNtFgqU5gZTyibOrNUabeN9gp12nLUJgNC+w3jev9uwB5I1LS8XuqnwPyHolygFSNo
	b2SiOp49axusHpcGn5I04VoFRjqFv8enDUz1sIH2EtNFN1WU/pVjsnELkRXCYmIwm5iJyAvVGSS
	lp/NSqnbWvYjmnYZsdxXGePvRB1EmeShot675tzEoGTojBwFgNNMIp2yIETcghIfBcSYA0ugdMX
	+eDqQVbo/zP+40Ft6veki8ClZAT5SZf7uoeqrx1R514=
X-Received: by 2002:a05:6402:c746:b0:6bc:3179:8ed4 with SMTP id 4fb4d7f45d1cf-6bcc192da07mr2111854a12.17.1796424371566;
        Fri, 04 Dec 2026 14:46:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513dea.dip0.t-ipconnect.de. [217.81.61.234])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfcd34csm1311998a12.17.2026.12.04.14.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:46:10 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: willemb@google.com
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ncardwell@google.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ecree.xilinx@gmail.com,
	andy.moreton@amd.com,
	alex.austin@amd.com,
	linux-net-drivers@amd.com,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	izaiahsun@gmail.com,
	zirajs7@gmail.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v4 1/2] net: keep the TCP fixed-ID flags on the header they describe
Date: Fri,  4 Dec 2026 23:46:10 +0100
Message-ID: <20261204224610.237968-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <willemb.26a81c70aad48@google.com>
References: <cover.1795869698.git.julius@bairaktaris.de> <c9ec995833aac63f552441e4a60bf420a0a52275.1795869698.git.julius@bairaktaris.de> <willemb.26a81c70aad48@google.com>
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
Content-Transfer-Encoding: 8bit

Willem de Bruijn wrote:
> When !encap and a stale skb->inner_protocol remains from an earlier tunnel
> decapsulation, does skipping xfrm_output_gso() without clearing
> skb->inner_protocol cause xfrm4_tunnel_encap_add() and
> xfrm6_tunnel_encap_add() to skip saving the inner header offsets?

Yes. A tunnel that decapsulates clears skb->encapsulation but leaves
inner_protocol set, and the xfrm tunnel and transport mode outputs take
a set inner_protocol to mean that the inner headers are recorded.

[...]
> qdisc_pkt_len_segs_init() then sees a negative or invalid
> skb_inner_transport_offset(skb) on the offloaded SKB_GSO_ESP packet and
> drops it with SKB_DROP_REASON_SKB_BAD_GSO.

It does: after fraglist GRO inner_transport_header was never set. v5
clears inner_protocol in the crypto offload path of xfrm_output() when
the packet was not encapsulated on entry, so both modes record the
packet's own offsets. The selftest now forwards a decapsulated VXLAN
stream with rx-gro-list on into offloaded tunnel and transport mode
SAs; both cases lose every segment on v4, transport mode also on
net-next, and pass on v5:
https://lore.kernel.org/netdev/cover.1796423662.git.julius@bairaktaris.de/

Julius
