Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864817;
	b=YHtqRt21sSIMFMh8bKzYGWlJOy4HVa2MDfz25uAwM7fiRA+ncRKrn8FhKcfC87NV4zua
	 sIvlhJ2GyuejO3a1ijsUV68N9jf4j7CdDnzGWoxHRkFAe7B/EaKuh+2r3QLFiD0LRt0Db
	 LNE3dspxzJzg/3C35nsB1cKprBahBq+afwQ1O2sBZ2TD3uoVgC5zOZmmzFQKqxv5FdD7V
	 gTX14FTQYWUzKtu9qSM4yVOm6DSM8xj7ChxLJXqzQ4ezNQCDYYkrmmHHyY4HVrnbpysuw
	 svaIUqvwv7oi0AKorNI/fIFm7HqWBzWAI+UG8MAETxpN8DVQTr4XANEOkvEN8Rz90Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864817;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FyQsDT7rVZny/ijkYMP74JDBoXz/maWLy+gyVl6m8aU=;
	b=SsBDHGEEq2cpI7joxWStAcuvUm4pgDlpuGZu6FwsRqzbDiCh73j+pFuJVAjxsl63STdO
	 WpA0ukswhu80F+cE7tmOscJtYMuxp7PKfTQnZsTCbam4L8GjDram84KV5F5YKUKX6MD7s
	 +be19QC+RFvo0fNHRSaYKI/1PfCjgSXJGcrDe4ypPPUxfJVW0/WB5HvFgY1WEUo9kBn7E
	 YzutEaFRGlnRMLKZNZOjqDmzoNtUIC7zPhPXoN/B8PF4s3913/A1x3R58qdDbjHgbn/v4
	 xss7E93UVAYHWz52blGFaInbXWvIfSDw2wSVJ+TCyDiVEZtA0jPovV6atD2edzFM1VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVUfNo9L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5150F606A33E;
	Mon, 21 Dec 2026 14:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVUfNo9L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6408F1F00AE7;
	Mon, 21 Dec 2026 14:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864816;
	bh=FyQsDT7rVZny/ijkYMP74JDBoXz/maWLy+gyVl6m8aU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=SVUfNo9Lmc1+8YUuQ9p5YYiKAYh+th2WZoLsvpK77GT/7YYAvAR4qmbImYXHtyikv
	 vO6Z+8D13WmFU5VNWdYQnvhUEsTR/FvRtY2txE+7Z9IenY8+tvIain0mH8Ev+Gk825
	 TwJQ4zCkx/VxMEmYfb0G23I1PkaJo944Q6aYrqtbXhzXMnHRZow7kYbH+x/9KdXspB
	 wdczcKz4PZopeRsj5/IcC40m2eznytGqEviVtC3PX7rtx0RQUYs5yLd1jQmxNWrE6s
	 DY4KjWlhqWCcXuFzA7j851wyqhmIDioJTnACGsa8sRLoh1k5kEX+IaWHmovtemUgKT
	 dyaMAHMLvzlwA==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Tariq Toukan <tariqt@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 netdev@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Alice Mikityanska
 <alice.kernel@fastmail.im>, bpf@vger.kernel.org, Cosmin Ratiu
 <cratiu@nvidia.com>, Daniel Borkmann <daniel@iogearbox.net>, Dragos
 Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>, Jesper
 Dangaard Brouer <hawk@kernel.org>, John Fastabend
 <john.fastabend@gmail.com>, Leon Romanovsky <leon@kernel.org>,
 linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>, Nimrod Oren
 <noren@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Stanislav Fomichev
 <sdf@fomichev.me>, Tariq Toukan <tariqt@nvidia.com>
Subject: Re: [PATCH net] net/mlx5e: XSK, Set the pool RXQ info when the RQ
 is activated
In-Reply-To: <20261221100252.3190641-1-tariqt@nvidia.com>
References: <20261221100252.3190641-1-tariqt@nvidia.com>
Date: Mon, 21 Dec 2026 15:53:32 +0100
Message-ID: <87o6aen0r7.fsf@all.your.base.are.belong.to.us>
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

Tariq Toukan <tariqt@nvidia.com> writes:

> The XSK RQ points the buffers of its pool to its xdp_rxq_info when it
> is created. On a channels switch, the new channels are created while
> the old ones still run, so the pool is pointed to the new RQ while the
> old RQ still receives on it. If the switch then fails, the new
> channels are closed and freed, and the old RQ goes on receiving into
> buffers whose rxq points to freed memory.
>
> Point the pool to the RQ when the RQ is activated instead. A new RQ is
> activated only after the old one stopped receiving, and is never
> activated if the switch fails.
>
> Found by an AI-assisted code review (Claude) of commit ff1ee9cc8993
> ("net/mlx5e: Fix XSK pool corruption when switching channels").
>
> The use-after-free was reproduced on ConnectX-7 by making a channels
> switch fail in a test build, with an AF_XDP socket receiving traffic,
> and this patch was verified to fix it.
>
> Fixes: 39d6443c8daf ("mlx5, xsk: Migrate to new MEM_TYPE_XSK_BUFF_POOL")
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
> Reviewed-by: Nimrod Oren <noren@nvidia.com>

Reviewed-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
