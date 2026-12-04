Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796423692;
	b=sCNTFrm9I97ayM8Ic+lgiHLtKuXVa23HatLET+/VBpLEKNHUAD22DKQyTamGXD7a4k7K
	 aopyS1D0w8hKzSWvQ2mO7H6cb5X7Q8iOYR9DddDWF8MpwboH5WugszaOTwDww+5gtkGSH
	 YjqCQo+4RMLirsIv32LL4gdVK5sW2Kw9IJVPrf+5w/lyaacAspsMwcO3S18dkM0vLj77/
	 BJv0UJfQzXDQy4Lq8a/ltRIaPc0KBbZre/XfCGTIuV9WgmEdnsSNbxpMxZxlGYR1KMtad
	 u5jnm0MnQBx/GDR+ySsBW32S4tY/Z2BiwfwPMfVNDBG6e13YAZiEwD+AjFrjWnlVQNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423692;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/McQKiHCk=;
	b=1+CzEFkXloGfey3kJ+2VIOjh2WaDJBAdWdhH8CJLQjaut2oMJLwokdF2I+LtOPzX7P5z
	 tgL/wBBs2Xesq70ADSn6dejcoGkNF8oyXk2H7J5Ltkb0cvyUpv0MTRwxe3W7y4lAI0wWw
	 ZMOBc3SKZ21KJmFwohl8Q5UFiXayW+LPDbPzHQH0IsyQxSVL8ol8ejRhtmF2L6vyBIq3W
	 VM2qvi7r0hv24/M1HW9UjKgXu99uOF0uKbPfeJTtxwuYRZ2FwDt/M63FwOGVlkH6wrCAb
	 KhpKmz5jwukvDj41r6uUgYm7TnW4grJQaGa56TkuFJ4/uxnCD1vyGn1IzIbrJGHXS6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=WAAu9X0h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E15606A333
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 22:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38E15606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=WAAu9X0h
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4LeXbt156310
	for <linux-rdma@vger.kernel.org>; Fri, 4 Dec 2026 14:34:51 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/Mc
	QKiHCk=; b=WAAu9X0h1SLmDDHBTwQgWnn6VLCHvTHR6XgTr4UtHwSRmPOeZYwBD
	cmOiBeIlWyXU5VsJyakVqjoWTzCi/c+/FEUTSl7uLIzmvxM6zReCAzkWUwE/q+15
	07qCZwMbnWNjByK/+6xRfGD8XoaGROo4oHoaDTFK+L18ICIbXxGoWScc71+xdzsW
	ChyK8YZYS1e3WMHYe2DmxbOHe1jHMzmXaHv3Tu8KnXGz2NgmQ/OydFbxOMUA1wi2
	sHyJQd1Woe0iCcPMZag9Mp/GG5qhcI7w8hjs9XUzgqGuqHhf6Rvyny1zpJDnQkau
	k/LPv58bdV2OI615TvUQL679W7Yy/+vPA==
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jc3tpscb8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rdma@vger.kernel.org>; Fri, 04 Dec 2026 14:34:51 -0800 (PST)
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71b793871dcso1621226eaf.2
        for <linux-rdma@vger.kernel.org>; Fri, 04 Dec 2026 14:34:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423690; cv=none;
        d=google.com; s=arc-20260327;
        b=P/daR25Mihm+rU69irMMLWSc860m2HtgJbyhCyR3xBNH0Ed993f2RbPuTCbVRuqioh
         rhwXDc8moqTd3wxK0GxNdhb2vWZyNlljEg1HS30P6JUNSD/SbdDOtg9gCVaNyvykhWXI
         bFrax6yTB890bpTNDz4JtRu/JWdOcyIPjDYwml7Oc/hFc9DxAuUQvZjKEGkaUPkEY3go
         y8IQ6dPxkYkcnfhLI8cbuhHaeQlqjzyYjYBYLyuSWAw6BY6+N9RPvFMmYP/EwEAdH9A/
         8vWUteJ1pav6t6TApEyB1OUu0auhrRIbX41a/VwCEOptgF8CjSovnuwHyFsfCK/TtToB
         /LJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/McQKiHCk=;
        fh=9cox8kBHt0aOCRPaq7LStY6Pg7k1bfSKFQ9A4mXHy/I=;
        b=TL03wVgCHsh7q2HZ+S3U4SMu3uP8Peh2iJoXAr2eDGbc8YBjS5tYALpnKiNHCJ4H3o
         NECrmQ++0DwtfX5jYUuQ10X4ufPI8nndLAtNlU5QpBoJUTsiwMfzw2zNEArwfFGUc56C
         pMCqS34yvm852sUIIPu7SnHfNjXolKIj94Xt3YORL+FC7g7R2ZkyF5l1HMMAGeivyx8C
         Bvg460MmKEmuUijYI67t7PhIHs304Q0BGRm73eGNXPXr57E/jbz95mGcS3we1PRbCkIn
         1zu6JJEMEFJXsOFBRtV0MN2kosUPs3VayErQ5BXBYM6kjbKpX+JX4ES/Z7fFMn8m84Uo
         0XfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423690; x=1797028490;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/McQKiHCk=;
        b=vmprqLTx+g+AJ3UPIqBDvg7Uho4XpwS8NRW5E2GUO/ulK69mg3RHoswLsQd+QUnRlB
         6P8QkjE8cFetxnbweH1vhhTucxmv4KqMJMdD8fv5u46mqgxJTkkGNOJVK2Vkx7fMGuXx
         W63JVQijjiuwO/QeWsejgKSpBDZZb9Zi7o/CD7KRfk4lp33vrIi2WBWWvjBtrbHPbVVK
         Q0JM2Dm2mytQmpk4oCnGvHwYh0sZWP64SSmaRGge0Yd3SqnGE9+ja2oDN3y6aaa2w9UX
         AFm+9FGL+Hv67lk3C0swGugFdRZxNwLZBOLHvLMcIRehfVkwPiH8fD2NOqx9+SIhD499
         Gfow==
X-Forwarded-Encrypted: i=1; AL+hErGrSFTEc+gKsLg+h3JNwKkTzvx3gWIDSnkwbz5moO8cYJyEH03Mv/B5bFr1pqfTmBtGlUxCmRa+LoQK@vger.kernel.org
X-Gm-Message-State: APuU4Z9YtgREtOi3NlhFf3PHGK9Q9reizgy3FAsgxhEDwmq6zkW6EQHI
	sCKyAABb7cxpP6JoW0e8apcHtoyRuW+8GyxOpvFiY3JZEPHfB+q29GsodkUyChR01hS5utNPmn6
	+rI4wrl8GQSJcoFI8Qw9i6OdehEkzHfrETiN0DTN4qL467xZ2fkmWQXGoBSUr3wXIIRH6m7ul7B
	ue24wbWIjc8gO76FP6qQS424K6iJ/YYjbYxZFA
X-Gm-Gg: AZFdTZdPjx57czfY+r2fJdJ/3PKxz0PB6gAfFClDCqXSTrT0mkQxVBi26LZ+GoRaLIh
	Dy0uVOhFSYw0wRad903AFPNynTLTRTzqhIldHZ+esIMV8TLFVYgS6g4iPaUhS1Ytd3ayElsz9bA
	6kKf9oEUlivwTGnPSU6psbIKQ4t9DXQOof1V2FD5GWVS3l1+3i1yCO/hgHotx+dl6FVH/z5H43
X-Received: by 2002:a05:6820:a286:10b0:71b:1715:7cee with SMTP id 006d021491bc7-71bf208751dmr2472321eaf.35.1796423690368;
        Fri, 04 Dec 2026 14:34:50 -0800 (PST)
X-Received: by 2002:a05:6820:a286:10b0:71b:1715:7cee with SMTP id
 006d021491bc7-71bf208751dmr2472305eaf.35.1796423689907; Fri, 04 Dec 2026
 14:34:49 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204162723.755897-1-bjorn@kernel.org> <20261204162723.755897-10-bjorn@kernel.org>
In-Reply-To: <20261204162723.755897-10-bjorn@kernel.org>
From: Alexander Duyck <alexanderduyck@meta.com>
Date: Fri, 4 Dec 2026 14:34:39 -0800
X-Gm-Features: Aa3M54o6VJKQJP5HjuxSPdkdWaLAKIfPR9t0c7N3ScWmijNKpVaVVRie363XQNE
Message-ID: <CAOqJK24sBsJTVd2d+dkKnJM6UJcUhWCFLqoPcenxNGDa2No5EA@mail.gmail.com>
Subject: Re: [PATCH net-next v2 09/15] eth: fbnic: Receive into XDP-only
 memory providers
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Andrii Nakryiko <andrii@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Nikolay Aleksandrov <razor@blackwall.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Ilias Apalodimas <ilias.apalodimas@linaro.org>,
        Magnus Karlsson <magnus.karlsson@intel.com>,
        Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Alexander Duyck <alexanderduyck@fb.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
        Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        netdev@vger.kernel.org, bpf@vger.kernel.org,
        Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
        Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
        Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>, David Wei <dw@davidwei.uk>,
        Tao Cui <cuitao@kylinos.cn>, linux-kernel@vger.kernel.org,
        kernel-team@meta.com,
        "Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>,
        linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: py6z7miuN-VDhXCgZFjXTXuzZQDGC3S1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA4OSBTYWx0ZWRfX+ikWAGSpcceX
 VV++igy0TpnsUpr56zA2/X0nrxAVto9rqKyBgJHPsjKsTZVwK2HXWczEft4uWzR+s0tTqdaZue2
 zCsdsAsI7Z3QH8seK0SZr2sGaFtrW9o=
X-Authority-Analysis: v=2.4 cv=MtzHeGae c=1 sm=1 tr=0 ts=6b13400b cx=c_pps
 a=lVi5GcDxkcJcfCmEjVJoaw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=jCddH8ec0KUNCymVuxII:22
 a=FOH2dFAWAAAA:8 a=HabI2mT8BcBX9wMcOLMA:9 a=QEXdDO2ut3YA:10
 a=rBiNkAWo9uy_4UTK5NWh:22
X-Proofpoint-ORIG-GUID: py6z7miuN-VDhXCgZFjXTXuzZQDGC3S1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA4OSBTYWx0ZWRfX0DgM/S10mmCX
 cWMno32kh7XXyeICOIRUP1ruD6lcIWDNW6qceVg26czaDdYTRxMC7kwoKTn660Aph9miL6jewip
 EvVKNq1MqRjgusr5V8WmNTjtxQSBsG7pq7lBjyiTb9kz23U6wxYA8qUBh3b/ytCdH/5bzcjTwuF
 1t9SGZ0zJ5Z8sDvRZqDLLN08wJysB4OBsCpxsB2pccgLDAsGw+jrZwvI3OMUYzZf+MdvFW/BE9G
 sYqXeyawhV0ZkyNitrp8mzmoe+PWwKhiFtgkUJC5PkmniidMcyPAtzMFC1XfNvkfQAcA3Cn4hSY
 e38LNCR7slCVmV3bdX3Rasp+tAeQlYfvvuUH0bsx0W90IQ3zbNay9o3jjnWHK6DHGto9OtlZ4ak
 1nwzIP5TdR1auvMaY1Na6dRB7HT0CnJvGp4JtIA6l/WwYt/8YIbKe75rICuCh6ectVvlOu/TMBt
 0jCl7t4/tjZmGnynFeg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01

On Fri,  4 Dec 2026 17:27:14 +0100, Bj=C3=B6rn T=C3=B6pel wrote:
> fbnic still handles RX heads by page address, so an XDP-only provider
> cannot back its RX pool.

[...]

> +static bool fbnic_has_xdp_only_mp(struct net_device *netdev)
> +{
> +     unsigned int i;
> +
> +     for (i =3D 0; i < netdev->real_num_rx_queues; i++)
> +             if (netif_rxq_has_xdp_only_mp(netdev, i))
> +                     return true;
> +     return false;
> +}

Not a blocker: net/core/dev.c already has this loop as the static
dev_has_xdp_only_mp function. Exporting it next to the
netif_rxq_has_xdp_only_mp function would save drivers a copy.

The rest looks good to me. Heads go back by netmem through pkt->head.
The rings are filled and drained only while the NAPI is disabled, and
the FBNIC_INTR_SET write in the open and restart paths runs the NAPI
once after the queue starts, as PP_FLAG_ALLOW_XDP_ONLY_NETMEM asks.
The fbnic_pkt_tx function still finds the head with virt_to_page, which
is safe only because the core turns XDP_TX of XDP-only buffers into
XDP_DROP.

Reviewed-by: Alexander Duyck <alexanderduyck@fb.com>
