Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849568;
	b=e5VRNC9vnnn8AgQv/5ydOZ0KdIT4dApZsKXP83T3+rGmXJfZQDL7TXCLZC/x5wIPvcYO
	 vy88l0jc0bXmCZh/bHmcw8TcXC4QHaOMlfJz5qSZIxD0kucMyVo+CcQXqCpForD8/XxCy
	 2tWOixDmYVAnZruRd4YWWsdm0H3gRVydHTgreutzzeMqO8G0V3fAoazM5Nkt7w7Bv1FoY
	 Ku8qW142WpYYt68iAgJFdHmzUtlg34guU4Xb0QjJ+uTgFs04XogPiIzVM6RqLK+Pne8Q1
	 mB/glyDmnswzZ3xb7/20qERbowePagdkN7//fusqQSI1w3+u3OGqKe8VzzrKyhcl7yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849568;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KfMeuvHPr5dv0gywd7QDjuww+2/TN0oprtQ0D3/YGpQ=;
	b=NhnJMaIB4WRiApfTHH8UdqHzFBBYfFFLjHDQPq2eDebjecFdePpHeMW1Nv/HpRlSwDGi
	 1m7DZC/uk2hOuBPwCxF5aQ3al4CJavvA7fQXark6E3DXdTml6dn3djE6D2m/rIDqcUBwx
	 xyZMzJFQrzw4wEWDgDe5k7+OMxBGquL3ED3UfDU7i8dThFqnZbCzocJAb94/041YgvyFO
	 orTlxY5f7cGYe3xjLOT7y2BL4OJOD8A+rItm4vsyOhFSDAjkDI1cRPCM5LW8uddnt7qNx
	 PSi5ZfCl1Pr/8w/2XsifC1q9rwvNN8qQKRv1B/Efbf5TGPLfMqIIvclBHlOZLlZlO+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9Q1c5oH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FAAA606A31A;
	Mon, 21 Dec 2026 10:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9Q1c5oH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A132F1F000D9;
	Mon, 21 Dec 2026 10:39:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849568;
	bh=KfMeuvHPr5dv0gywd7QDjuww+2/TN0oprtQ0D3/YGpQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=a9Q1c5oHvfqHbwe0toCnB97LUE9bPSTaEXM0NXX40v9VjK1KfsTBz49ZFtBEI8eXf
	 ctkXLH0a7Ux04+bYMhwT7fEa/ieM76petKbbo2KIvr0DdxvTozbIU1Vw5SKptJGM+o
	 nIOGEFlhdptr9q/YayAhVSpls8/WfSrUdmYOrrwwHJB8fRifBj+gGuC/x20XvE6HzO
	 wKJRgk0HX+9NcnxqUXkBTTP0Bby6oU1M42/SuJxQJfzJ/t+BBHTO3/7lRzDXAiV1iJ
	 UvivrdPnZaJVjcNC47K5+egFBZrmpc0RkBavatf9WF0v3lfpvuIrfuC6Kv+O7Jx38Y
	 alYvALAOys5CA==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>, Andrew
 Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Alexei
 Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend
 <john.fastabend@gmail.com>, Dragos Tatulea <dtatulea@nvidia.com>,
 netdev@vger.kernel.org, bpf@vger.kernel.org, Stanislav Fomichev
 <sdf@fomichev.me>, linux-rdma@vger.kernel.org
Subject: Re: [PATCH net 0/2] net/mlx5e: Count frags freed by XDP on every path
In-Reply-To: <20261218163310.3f1e2778@kernel.org>
References: <20261210192746.3190572-1-bjorn@kernel.org>
 <20261218163310.3f1e2778@kernel.org>
Date: Mon, 21 Dec 2026 11:39:24 +0100
Message-ID: <87fqvqor37.fsf@all.your.base.are.belong.to.us>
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

Jakub Kicinski <kuba@kernel.org> writes:

> On Thu, 10 Dec 2026 20:27:40 +0100 Bj=C3=B6rn T=C3=B6pel wrote:
>> An XDP program that frees frags of a multi-buffer packet, with
>> bpf_xdp_adjust_tail() or bpf_xdp_pull_data(), and then drops the
>> packet or passes it without frags, makes mlx5 drain one page reference
>> too many. This is a sibling of the bug that Dragos fixed for transmit,
>> redirect and pass with frags left, in
>>=20
>>   commit db25c42c2e1f ("net/mlx5e: RX, Fix XDP multi-buf frag counting f=
or striding RQ")
>>   commit a6413e6f6c9d ("net/mlx5e: RX, Fix XDP multi-buf frag counting f=
or legacy RQ")
>>=20
>> Patch 1 fixes the remaining cases for the striding RQ, patch 2 for the
>> legacy RQ.
>>=20
>> On the legacy RQ the warning comes from NAPI, once per packet. On a
>> host with a serial console, a burst of them stalled RCU into a panic.
>>=20
>> Both were reproduced and tested on ConnectX-7, at MTU 5000, with a
>> program per case, on both RQ types.
>
>
> Could you check/ask you argent to figure out why the XDP ksfts=20
> do not cover this? Pretty sure we had a case for trimming
> frags off because it's a common source of bugs..

Ya, there's a native tail-shrink test, but it only trims up to 256B from
512=E2=80=932048B payloads. E.g., shrinking 2048 to 1792 frees no frag on m=
lx5
legacy RQ with 4K pages. We never check that all frags are gone.

The BPF tests cover removing all frags, but bypass the driver. The
native multi-buffer TX test takes a different path. Also, a6413e6f6c9d
("net/mlx5e: RX, Fix XDP multi-buf frag counting for legacy RQ")
mentions an upcoming 3600-byte test, but that never landed.

I'll put a patch on net-next once it opens again, that tries to cover it
(frags to linear plus multiple XDP actions). Let's see if we can add
some page-pool leak/warn detection as well after detach...


Bj=C3=B6rn
