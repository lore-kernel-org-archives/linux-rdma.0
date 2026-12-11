Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007181;
	b=a7+8ETl5TWidCNl/4j++PVI/rSUHNAsiREkzjTDHts04aComLGG5FFVBGgvvHJic9dlK
	 vBbHtxJcglue1SsXyKYMkHVF1fHuVnutucVbocmV6lh0YYM7RmYzuImBviEwlbv2xJEqF
	 BFFTvnuKJWYOylH0b1mQR6GH5quqIwRsrHGsibksKH/HqZ88YG1LUxGLK5GnEvnHRGg99
	 /u+3E9cyeSHpDAL5prP25h9HZVp1cH2r1QLEGKJD2wa35G0DRKepGP90dvNjRMy879bLj
	 y3m47blHeBkn2eKyopEKDZi6VrPd3Pj8ACELHAzpz52ZITfLzgcQMDzfdHKLtqd/afQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007181;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/CCfA2YA4hsBNmaDllikXSVPVSKcBGudXLcnmZO9WqY=;
	b=Lf6au8PE93IamauUauUi4tZm7vsVCPubsHho1e67wGQWWn7RnzXJjxZicx+b+l4d/XP4
	 6qS0gpRDzO843B7+tEzML+qkZPIsMxLnvTrWL+UzQvspJUwPFQtZpI3cbzADLDRzqbvQf
	 WNd+O/QPtMM6pHS2bVdupPHW0mp+YizZPbalkazRGqPUXZxiNPs80coe/CTt6/nesKd2n
	 sFLafpTvk0YvmO+Sv4rlzDK8fN60Ss5CaXaJugMct5Xi0dR/JnvPIcKjo4cslbc96wQhD
	 XAZLtF/70nW1biHOXkdMUv/FCMK6giPb2Zi73z6msi6FylmiagibHzhghluG4BonSuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4iRRUgl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36FAC606A329;
	Fri, 11 Dec 2026 16:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4iRRUgl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A77F1F01563;
	Fri, 11 Dec 2026 16:39:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007181;
	bh=/CCfA2YA4hsBNmaDllikXSVPVSKcBGudXLcnmZO9WqY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=J4iRRUglC6fgTlcdQVLRNAQwlmCKPQfxguvO0ZFf8jiPgkmCyJxFUJXwoJE3eX/mU
	 zg7Coihh3VwrYe7W4N1PMZxE8L67/FvsdiCiCbof0hzTc9UME4kOvVR34K3y0k9VOs
	 L+JSY/7CMll3emhSZ4APomqRt569VVC5EvCpULI/zK9MDAqYgdp0ynh1gYe/GdJ/i5
	 xA5JNxzHiHupqw4dHgAEv79BVEXm34htZ8OePQ9rIruDBODhpJOBOlXajTR4ax9gvz
	 fKSQEAeJyovRHvvZ71cjQ02GH1XwhrnC+djTqLKvGbB7ZLmXaVMWs1gdOVvqkZtHMQ
	 SzEJt6h8/2RrQ==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Dragos Tatulea <dtatulea@nvidia.com>, Saeed Mahameed
 <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>, Mark Bloch
 <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>, Daniel
 Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org,
 bpf@vger.kernel.org
Cc: Stanislav Fomichev <sdf@fomichev.me>, linux-rdma@vger.kernel.org
Subject: Re: [PATCH net 1/2] net/mlx5e: RX, Count frags freed by XDP on
 every path for striding RQ
In-Reply-To: <3fd8dea2-ff48-4c46-b49a-6a0b99364fda@nvidia.com>
References: <20261210192746.3190572-1-bjorn@kernel.org>
 <20261210192746.3190572-2-bjorn@kernel.org>
 <3fd8dea2-ff48-4c46-b49a-6a0b99364fda@nvidia.com>
Date: Fri, 11 Dec 2026 17:39:37 +0100
Message-ID: <8733s3u5yu.fsf@all.your.base.are.belong.to.us>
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

Dragos Tatulea <dtatulea@nvidia.com> writes:

> On 10.12.26 20:27, Bj=C3=B6rn T=C3=B6pel wrote:
>> An XDP program frees frags of a multi-buffer packet with
>> bpf_xdp_adjust_tail() or bpf_xdp_pull_data(), and each freed frag puts
>> one reference of its page. The striding RQ counts the frags of a
>> packet only when XDP transmits, redirects or passes it with frags
>> left, and drains the rest of each page's bias at WQE release. If the
>> program then drops the packet, if its transmit or redirect fails, or
>> if it frees every frag and passes the packet, the release drains one
>> reference too many, and the page never returns to its pool:
>>=20
>>   WARNING: include/net/page_pool/helpers.h:305 at mlx5e_free_rx_mpwqe+0x=
1a4/0x1b0
>>    mlx5e_dealloc_rx_mpwqe+0x32/0x60
>>    mlx5e_free_rx_descs+0xeb/0x1a0
>>    mlx5e_close_queues+0xcb/0x300
>>=20
>> Count every frag of such a packet, and when the packet goes nowhere,
>> put the frags it still holds, as XDP_TX would. Do the same when
>> building its skb fails. Drops that free no frag stay as they are.
>>=20
>> Found by an AI code review agent, in its review of another series. On
>> ConnectX-7 at MTU 5000, programs that pulled 100-byte packets into the
>> linear part and passed or dropped them, or cut 4500-byte packets to 64
>> bytes and dropped them, warned 7 to 100 times per 100 packets at the
>> next channel close. With this patch, none, also at 5000 packets/s, and
>> plain XDP_PASS, XDP_DROP and XDP_TX work as before.
>>=20
>> Fixes: f52ac7028bec ("net/mlx5e: RX, Add XDP multi-buffer support in Str=
iding RQ")
>> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> Thanks for the fix! I had it as well queued for submission. You beat us
> to it :).

Ha! We're running the same LLM... ;-)

> Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
>
> If sashiko mentions a truesize counting issue, we have a fix for that
> as well.

Noted! TY!


Bj=C3=B6rn
