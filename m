Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838745;
	b=MdBJk7b0uJICkNafLVn6a+rY3bI86wxyMmcu0Qs2OuWRnsqVbUWKK2yWOs9yPkCzE24O
	 j+bSTTX96GRbfkVKmN5JdgBtbrxFHWKm7jNicCEebhiyl7hLx4EIIvh/poOk2CPdvi9SS
	 6RxIV+vCqxG6SnC/iPXRYw+Ly8yj+tPLCyPCEZj+41sll9ea3oWIyIvcgJxQ1bvXgjGm6
	 8TsahdXjjaW+hvj1PomNS1d4VGp2tloFP8XEacWm3mi8kx34BccsJyJIqv1mmo9Cdpoum
	 mMC7X1dRCytHBq0SgV4CjhW2Qdo+wzGK7SLS67fhdzra0Rw49kDdd+ZTNRKBD8gmncg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838745;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xy2iXFuuvNR04wT8g16b9Pn+fkZHz9SLif3AFfEIFZs=;
	b=G4v7f5xraq44I/GuNGnCIMer69O8+GaB8jDKoKCbuR7wVNJFr0Y+7yhRpikcg994X2Ce
	 ioEEYqdl4zQAaScPYPyf04ebP31LdcWG8572TBHOkCW3JDoaYcsK2vjzwrrXf2R0EvkFC
	 rFcXm7cHLO2daUO9LNw/jAeBm/vQ/Gv/PSrSYcsVlv6l1PV6XvNSswG6dH0HSoYESAQlU
	 7s1E5KFl2ZpHdP+/gwLL2VqFdU7NVOm3XGKJetT55tCm0XnQmSa4O8YkOXP9ja2nNdyii
	 A8OWqQLpqJwGCz/bCvhT8xpmOr2uIgezz8+Td0Q6818vf12ys5L4QjWvQK/h4NeygJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrR62SPM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27053606A31A;
	Wed,  9 Dec 2026 17:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrR62SPM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F2F91F0092B;
	Wed,  9 Dec 2026 17:52:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838744;
	bh=xy2iXFuuvNR04wT8g16b9Pn+fkZHz9SLif3AFfEIFZs=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=ZrR62SPMdu1UA3s8yicgSxjiyKnoW3be+r41yi0pFuUJU+cOIUpmKf5SoNdH9tcr4
	 X1nfgagb9LNehn8ix5pItqHyUE0tO7/MtIL29uMRi3Sv0cwZDDPmUcXoPhALnEXgb4
	 621aiFkFNatBxJlfZVOJmhKP30j0d3PZ0bJx+5cgv1UaynZJWZcNkPIJuNASqfiem8
	 RmjuObq9KLWruf3TBAVFUPDOqGzKiYwArGQv+9bt3h7fxkB4nwlNV3MqmQPaDdutMf
	 MqQbxnyMGZiGYeHjL8sGAInrfrlGL8NW+bfBl6l/fBMf3vLfwFPtq4Da/u1Yi4yjK5
	 2lAh0HO9RN2uQ==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Dragos Tatulea <dtatulea@nvidia.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, John
 Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi
 <memxor@gmail.com>, Nikolay Aleksandrov <razor@blackwall.org>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>, Maciej Fijalkowski
 <maciej.fijalkowski@intel.com>, Donald Hunter <donald.hunter@gmail.com>,
 Alexander Duyck <alexanderduyck@fb.com>, Saeed Mahameed
 <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>, Mark Bloch
 <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>, Shuah Khan
 <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 netdev@vger.kernel.org, bpf@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, David Wei <dw@davidwei.uk>, Tao Cui
 <cuitao@kylinos.cn>, linux-kernel@vger.kernel.org, kernel-team@meta.com,
 "Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>,
 linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH net-next v2 10/15] net/mlx5e: Handle restarts with
 XDP-only providers
In-Reply-To: <6e54f2ce-e151-426e-bb66-4c46ea97f29c@nvidia.com>
References: <20261204162723.755897-1-bjorn@kernel.org>
 <20261204162723.755897-11-bjorn@kernel.org>
 <6e54f2ce-e151-426e-bb66-4c46ea97f29c@nvidia.com>
Date: Wed, 09 Dec 2026 18:52:21 +0100
Message-ID: <87se06wdd6.fsf@all.your.base.are.belong.to.us>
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

> On 04.12.26 17:27, Bj=C3=B6rn T=C3=B6pel wrote:
>> An XDP-only provider backs an RQ with UMEM chunks that come back only
>> through that queue. Currently, mlx5 assumes that an RQ can always get
>> more pages, which does not hold across a channel restart.
>>=20
>> While a queue has such a provider:
>> - skip its RQ, as the XSK RQ already is, in the wait for posted WQEs
>>   on activation. FILL may stay empty, so the wait would time out and
>>   the health reporter could turn off the ICOSQ;
>> - close the old channels of a switch before the new ones run, as the
>>   old RQs hold the buffers that the new ones need, and their last puts
>>   must not overlap the new NAPIs.
>>=20
> Is there a reason why this can't be split in separate patches?

No good reason. I'll split them!

Bj=C3=B6rn

