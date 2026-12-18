Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602496;
	b=nI1mvbV3Jw/Mqt8+A9R/ZIWMRFs2QRYxALGKOwM7P7z7s6mwhRr+LnNY+mWtG9wFZwTi
	 zviI/1IqvLO50E7yMz8ODTAZWX0EwkWaYGhrUOkeZolt/gGTRt10ibh/50gQbkT5n8Rga
	 efH7dduD87jknoV99oLF5bmWR5tkzRdmQt6ndTNOSs+DG7YrpYbcJHfJmZiJhivJoxQQs
	 y0skm6OM7AOeqExXrF74hPZu2lazg65ZW56+Z9T02GBgCNhBOBwtXwdJxduOnmTWd78AP
	 vD7U8pbQbLZmvR7c+Zo3ebRTJRRMPcMlkuMauiIO/5lHPkGwzbEXEUGNKlunb4Rn95A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HMlBAjXhWWGpDTZij84eXiWHs3JIrD2YUn1iQhgA7WI=;
	b=eUjSj5bOHGXYXV+z/0r+R1vsFW7wQJvEGFHKdcxAadGUOZ2MLVcYJr5pPUlEomZycwrb
	 2FxUJwPZpnGCF+FOBxRDXqALqa+uhKqoFbK1c9poUd2haluwQgscjpSp5z5PGdgHkFpwq
	 cfsTEHrm9Gtc5uBTMo9oLWdkJ4Pr21V2SJ5WvhFAcnoOsK2faZLrr1S5FUFmAhdln/BX5
	 ZNfKSI+eM4oK35c8n6rpgmtv3YbB8b+IHOv2yBEfwjdCSz3FFB/OZgwB8xQlAIw8QtXbr
	 PcovJ7cq1T64OK8oXiBitAC9XJlNjpySfJ52GANv2PhuJaUZvL7dKuwlgfbKbH1WJcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+JpX+7T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69251606A32E;
	Fri, 18 Dec 2026 14:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+JpX+7T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 469201F000E4;
	Fri, 18 Dec 2026 14:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797602496;
	bh=HMlBAjXhWWGpDTZij84eXiWHs3JIrD2YUn1iQhgA7WI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=L+JpX+7TCbw/RxqDvpOTdBqvQgg3iRbrvBnGuqSV8kgoYPpIM4pWjz6ab5r/Y28wH
	 PtOe3i2iqFKBBBXzhNMIOWjhxspKl4/2wWHylGlsDeq6XlquW3sWNajzbOTP3RZJ1M
	 xiQscx6bmTO3SiAc/CkvBsb8N/9K6Fyc5DERYPZYEinteOVroyxvKDPvu4fMtL55vb
	 UFSThCgy8YrMQCTBWqrEzxD0wHHp5MiEKB11SH7kqMxHEjMyMM56CCSnw5R8hfyUp4
	 8apOHJ2FZyBJv0BaKEVVt0csS5mvcd2VuxSytAyGZcGBcj86SrjBt0kav7ObZp4SgB
	 e2J2IhTBS9aEg==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Donald Hunter
 <donald.hunter@gmail.com>, Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Jonathan Corbet
 <corbet@lwn.net>, Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky
 <leon@kernel.org>, Tariq Toukan <tariqt@nvidia.com>, Mark Bloch
 <mbloch@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>, Alexander Duyck
 <alexanderduyck@fb.com>, Daniel Borkmann <daniel@iogearbox.net>, Nikolay
 Aleksandrov <razor@blackwall.org>, Jesper Dangaard Brouer
 <hawk@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, Alexei
 Starovoitov <ast@kernel.org>, John Fastabend <john.fastabend@gmail.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, netdev@vger.kernel.org,
 bpf@vger.kernel.org
Cc: Stuart Clark <stuclar@meta.com>, Richard Patel <ripatel@wii.dev>, Simon
 Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Mina
 Almasry <almasrymina@google.com>, Dragos Tatulea <dtatulea@nvidia.com>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, kernel-team@meta.com, Martin KaFai Lau
 <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song
 <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis
 <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, "Mike
 Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>, David Wei
 <dw@davidwei.uk>, Tao Cui <cuitao@kylinos.cn>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v3 00/15] xsk: Return UMEM chunks explicitly
In-Reply-To: <20261218133846.1145413-1-bjorn@kernel.org>
References: <20261218133846.1145413-1-bjorn@kernel.org>
Date: Fri, 18 Dec 2026 15:01:32 +0100
Message-ID: <871p7epu0z.fsf@all.your.base.are.belong.to.us>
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

Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> writes:

> Nothing brings out the holiday spirit like zero-copy!
>
> AF_XDP zero copy fills one UMEM chunk per buffer, at the UMEM
> headroom, and each RX descriptor gives its chunk back. Drivers carry a
> second RX path for that layout, and cannot use their own buffer sizes
> or pack small packets into a page.
>
> This series adds explicit chunk return. With XDP_UMEM_EXPLICIT_RETURN,
> the device lays out buffers in the chunks as it does in pages, so a
> chunk may hold several buffers and a packet may span chunks. A chunk
> comes back on a descriptor with XDP_RX_CHUNK_RETURNED, or without one
> once the UMEM stops backing the queue.

Ugh, I just realized I didn't carry Magnus' Acked-by for patch 5 thru 8.
