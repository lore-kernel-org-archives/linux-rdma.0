Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832386;
	b=b4aVLgbQDL5T2aU2twxT/Iun+APBN8mpa/u9FJT0ajd+1WEct6VbqSYmQPTiiEcuBlFY
	 D1OJWQ2C3b3B2ncuUfMCEPUnH3gZE3wV9ed74Ofk0DwY5AWyC7tfQPf/y6QFlHFDV3SIZ
	 tnC1C6KyvwaC32+FwKd3hQTdUWB26i6WvvsIskJhcpXQUGzul4/Pdt/SrCuFVwLoF+CJf
	 vBQ61bveQ77s8kfRPAjWY235eFno2pgAde8PpAFLNoCHT9QmYzaurQze/By8rzVUpuC8H
	 1aHYQzlxrIGieL+C/ywGeMEJBW7H1ygtZquW2/6cC+Ei9tOL6nJ+ePY/Joj0RDYFdQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832386;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=l09o3TlxqjW4aCwbf5guXM+vOZ1MfYCeR+AXzJzDRoI=;
	b=gOg0XD2OCLQvSQVLCChtHmgDQTy3QidGK6G5wfz0jYqhn1hscc24hgsrCq+hF84/4OHU
	 J2sto5WQBiqLwmKzVLQegsxEmcVbmD5rcfnESa5vGkgV2vzjIUU03tnJm+ehomsSsJuLn
	 a0c6om3lLQnlFl+Cb6AUXhk+U1UW1zkVVllIEsUvBBtiiiOkc1fD+tJt8BOTA68R5SJ+e
	 HJSWPRLO4kH/1LvzBkQXh90St64UAIQrxjj17wC0MIX6aYoiUrzjZCfyWYidQONUYykgI
	 fvJhZNUb/lr1RfKcjGfqhpAQIT03Bhs9JKbEB9/qlVYS9RE1ZUhWnJf+lzmvxh2WuRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=LLO4SLXQ;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D2F606A696;
	Wed,  9 Dec 2026 16:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72D2F606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=LLO4SLXQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796832380; bh=l09o3TlxqjW4aCwbf5guXM+vOZ1MfYCeR+AXzJzDRoI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=LLO4SLXQmUr1LYDfBUxPw1buUndTkrMEkpsFGYJLBe/vJG0XTLM2xJrnveXAsNdK/
	 BgaWxyG4bNObrq80UTsd0D7PIXJCi9u0VI5K/Zi2c7ohUWoQvCg1gOmwgLHGRjlbDf
	 WIF6qAUx34SyJmdcud9Q5BCS/wmTIUAmPT5yneEg6ZURtKxkDl8V5RZSKv9y0a7RQz
	 goOvIo6ztXerr2zhgE5ijQSELVxE1haVp3hQ2G1gDIifmwIVwSFua+BOpwz5FuA/ju
	 hWesKpQH2Qi1Jt2SqnGIqwFLmf+pZioQGPlgKkDWOTDiyGkHPbAIUcQ4z+F/6pcHE8
	 2uEjBjKtStJjQ==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id CDAE544C4616;
	Wed,  9 Dec 2026 17:06:17 +0100 (CET)
Message-ID: <1dec299a-bbce-4a0b-b4a2-a273bc66534d@corp.free.fr>
Date: Wed, 9 Dec 2026 17:06:17 +0100
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v3 00/12] psp: introduce socket-less associations
To: Todd Bert Freed <toddfreed@meta.com>, Matthieu Baerts <matttbe@kernel.org>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=
 <bjorn@kernel.org>, Boris Pismenny <borisp@nvidia.com>,
 Cosmin Ratiu <cratiu@nvidia.com>, Daniel Zahka <daniel.zahka@gmail.com>,
 Donald Hunter <donald.hunter@gmail.com>, Dragos Tatulea
 <dtatulea@nvidia.com>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>, Leon Romanovsky <leon@kernel.org>,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-rdma@vger.kernel.org,
 Mark Bloch <mbloch@nvidia.com>, Paolo Abeni <pabeni@redhat.com>,
 Pedro Tammela <pctammela@mojatatu.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Simon Horman <horms@kernel.org>, Tariq Toukan <tariqt@nvidia.com>,
 Wei Wang <weiwan@google.com>,
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Qingfang Deng <qingfang.deng@linux.dev>,
 =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
 Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>,
 =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
 Hangbin Liu <hangbin.liu@linux.dev>
References: <20261124221758.3230929-1-toddfreed@meta.com>
 <290defad-73c4-48e7-992f-2f34e9520bd9@kernel.org>
 <CADh2yMwjRdyiJ=EWVa8ayq7bWi2Kij0qVM607S8ur9D9a6TVZA@mail.gmail.com>
 <ec7fb901-625d-41b2-a80c-94e733d4e739@kernel.org>
 <5a9668b2-2405-4215-a6b3-057b4cd7f9e2@corp.free.fr>
 <3f3aa6ef-60da-4320-ac05-305311fd6dd4@kernel.org>
 <CADh2yMzRhwenKYCZKbV3gowpBj_aoFgFnNc1Dm4QwkSPJ59zCQ@mail.gmail.com>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <CADh2yMzRhwenKYCZKbV3gowpBj_aoFgFnNc1Dm4QwkSPJ59zCQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Matthieu,

On 12/7/26 23:56, Todd Bert Freed wrote:
> Alexandre, please go ahead.
As agreed, I am sending v4 of my series and v2 of its iproute2.

-- Alexandre
