Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270434;
	b=joLsKVz9QajzGER3z2sYtOOf1HaCEN1ZjS8uC3645U/HCOvPDi1OcZdblcYaGrykipyE
	 YaiPAk2aTgHXfcw6oHwyz/WRYLtin7UQuNzHcpZBNNGlelL20Q3Xr74+7rJQD+jgW06Y7
	 gO8oQmzP/AOCiGXj9VGwaOuPPuV4rzmSlsmR7sedcIKhPQJn6T/8n9FdiMTfnEKomJtK/
	 vV+UPniQ+LyRoK48T8kFq3jgvGxRKUMLvE4iwTsZNXIzWehkd22oh8S2SKskXhJKE3N0V
	 zmOoz7pgB8QMDtnefAKBCLG0MNvL4URnHbSUdgsrJKo8q1AaTbJK1nPURhD9KN3Xz6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270434;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:DKIM-Signature:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-Authenticated-Id;
	bh=QjSxc5CyaPbJjUuxW6yqamIdnvfE7xvn7jCEa7KD6cc=;
	b=bIG4946QuaGcvZfId61txqpaurkZee/gEFUdK/OHDL1MehG3WY7/GkYElk29jEew/gGc
	 WWRkRZlS4spOMQ3O3EsmxmSmW6jy/WKZgZfqJ8JSfW3IrbwnNXaf1GQRC12+C1CoTeYMa
	 sdmSSpRPVcPjcvL6Jn6cSdAc4n66cuMdTFWpsZe25tpGDtiJC4qLQxQwq3jGoXlA266gP
	 aGHK4bsU9FQIP62mtCc7mSVsBEld8VE4X0VhwQItY7u585t2AGmfVsCAfQs05B6y03QOS
	 2jWYqG/z8qUcj3gv5neBPG4fvuMQZJWy/XoKK5opQVOrEQvyCvsQNt3wzOT91r/Fg9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wii.dev;
	spf=pass smtp.mailfrom=wii.dev;
	dkim=pass header.d=wii.dev header.i=@wii.dev header.a=rsa-sha256 header.s=x header.b=gGhJAgHE;
	arc=none smtp.remote-ip=136.175.108.193
Received: from mail-108-mta193.mxroute.com (mail-108-mta193.mxroute.com [136.175.108.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195DD606A331
	for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 17:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 195DD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=wii.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wii.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wii.dev header.i=@wii.dev header.a=rsa-sha256 header.s=x header.b=gGhJAgHE
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta193.mxroute.com (ZoneMTA) with ESMTPSA id 1a275aa41db000d084.02d
 for <linux-rdma@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 17:47:01 +0000
X-Zone-Loop: 819f140c409c092093bae59c3b7296dd61edc16750c3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=wii.dev;
	s=x; h=In-Reply-To:Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:Subject:Cc:To:From:Date:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=QjSxc5CyaPbJjUuxW6yqamIdnvfE7xvn7jCEa7KD6cc=; b=gGhJAg
	HEgrAR9Mu3pM82W+G+kT99tfI4I5T6IEtN8J4VT+oryFJ69QBbvoQ2/lf29bP50ibvIFMgdEVwZ0h
	C5MGt0I48TNEdYLQ91Tz4UCEFo2WcJKvZ+UjLWw9BexyayNjC8kEq9VtuohkiUk93lWmPjo1Up3FS
	pdP6RP2pYcRtqSpds1+KoIE1k5O3X52dpm/Nq/nOViTDoQYsBae0SWmbnH4eujRmv3W28D0B5jm7y
	pItQMwdfZz3OjoJ9GzVgppBg/ww8wKENkRdvTp7gs5XnW+5QZeMeJe1W3lQiVZj+6/T9D2ZqCZq0g
	2QtrjipJjQihHYApobKw5+NodrrQ==;
Date: Mon, 14 Dec 2026 17:46:35 +0000
From: Richard Patel <ripatel@wii.dev>
To: =?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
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
	Saeed Mahameed <saeedm@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>, netdev@vger.kernel.org,
	bpf@vger.kernel.org, Simon Horman <horms@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>, David Wei <dw@davidwei.uk>,
	Tao Cui <cuitao@kylinos.cn>, linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	"Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>,
	linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org
Subject: Re: [PATCH net-next v2 00/15] xsk: Return UMEM chunks explicitly
Message-ID: <ayAreyBHhk0UDj3O@wii.dev>
References: <20261204162723.755897-1-bjorn@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204162723.755897-1-bjorn@kernel.org>
X-Authenticated-Id: ripatel@wii.dev

On Fri, Dec 04, 2026 at 05:27:05PM +0100, Björn Töpel wrote:
> This series transmits in copy mode; the full branch, with bnxt,
> zero-copy TX and the follow-up optimizations, and its numbers are at
> https://github.com/fb-bjorn/linux/tree/xsk-explicit-return-v2.

Awesome, tested this on bnxt and mlx5 last week.

Sadly, the BCM57414 bnxt NIC does not support zero-copy on your branch
because the P4 chip does not support bnxt_queue_mgmt_ops
(BNXT_SUPPORTS_QUEUE_API requires CFA_RFS_RING_TBL_IDX_V3 which my P4
doesn't have.)

It should be pretty easy to add support for the older bnxt NIC too.
Unless you want to do this, maybe I can submit it after your series
lands?

Funnily, the legacy copy path sped up a ton (25% faster, -25% p50
latency) for me because I was running bnxt in a KVM guest with PCIe
passthru. The "net: Keep the busy-poll timer armed" massively reduces
VMEXITs on Intel when busy polling (VMEXIT happens every time
napi_timer_start() is called on my host)

- Richard
