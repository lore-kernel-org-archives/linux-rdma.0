Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327181;
	b=FPGtLeo7mX7L+O5t/TVe/7CodCcqZQpE2u9Rars5PpLY0S4g0z7ztLhtZ8gjKWrvYJeQ
	 CEzlTFx09NC+wdCU5kJ4S4VMQiKY6Ow+xjIRQPEvvGVeQCRy4IDxWwVCH1RSh0cfRLsNS
	 3lVMOoJtEZO1oAIgqogN+NC0rqZg+0tH0J3pmMAKg9tqagYY9RHMpVpt4AVjiMaF4GZFa
	 GA5EUC5Sz31sfAqrMO7VvYBToRcYDIiL0UnO62nzG3iRXETNnN3UzRMmwmjWlCwJJzUwU
	 gUAGwus+xpKwHxxqnDMnMbALsnsfdp7Z4jEwNYrdlxjaikZD3JpabKx1NQtTiD8qc8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327181;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=QxV5URmqLYkdiORwJrSgDDI6UDBRYIStA2Jcxylr17A=;
	b=v19EzM4dkTRJ8HNt1CjFGHJyv1xKllfoWcyKO6SQNubPUvKeHpeIZ0GRkjmRm4v0fFPq
	 g2Cds0Wz/67uYcZHVb7DJv4w9A9lQxYLmUNwfMijSQt/1g2Or7BcKvrAC8kU7j8eth3vs
	 YgeVwgkLNTbue88l0XQYPfAo3oy8Wcq4GMfov3flEeJLLOpTpSlMYN2JXVZ5l1pbtPN4a
	 Kf0t2+StxYANEGGI4plRX/9i8zow8qf3UUueYIMlW2dHP4Neoc9+zq81uywbcQ75is1EL
	 F37HV+xdoXJTHtJjN/MK1Z9RAPbzLw4jqC60oJrr8JBbQ4RDtMCFbFY846suKXCVdBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=KJZDi5H4;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32215606A32D;
	Thu,  3 Dec 2026 19:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32215606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=KJZDi5H4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796327177; bh=fwAK4CwOXjvXFy8rE6P9AMm4YuLoSTSrVBeTek/nJs0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=KJZDi5H4tsc+STDHmW9l6e/BREOAaSm8H12sFE5bBJDdaqak0X7wtTGvgQKhrlC8F
	 xevIXI6lhnkj04qKEnwmZn62HIieanFJJTwkeEXyCj4d2eCeRgZSgGdancdeensmLN
	 c6Y5JF8O93Hdk/Y6G6uL6sWumMYNvFSoMAQBMGggEXM9Ex/zTe7T2emuiox/NxdvCI
	 asOSxRV6Urp67JWE7URG37JOoD+twJM9vSehjZDFNKu2RfRkxMY0aT36AwIUrtZJCZ
	 7rBmOiUr/W+DkR7Krxm/VkYUUFiiKjtqHhsVB5JrMSkcFBQfhMQeGooJejugTlnaCe
	 GdJg+BGZqhfnw==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 6C1DA44C0102;
	Thu,  3 Dec 2026 20:46:15 +0100 (CET)
Message-ID: <5a9668b2-2405-4215-a6b3-057b4cd7f9e2@corp.free.fr>
Date: Thu, 3 Dec 2026 20:46:14 +0100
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
To: Matthieu Baerts <matttbe@kernel.org>, Todd Bert Freed <toddfreed@meta.com>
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
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <ec7fb901-625d-41b2-a80c-94e733d4e739@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Matthieu, Todd,

I propose to prioritize Todd series over mine, so I will wait.

Todd: push yours and ping me when I can send a new version of mine.

Matthieu: Does the history on my patchset will be preserved ? (I am 
terribly scared about Sashiko boy :)). Will I be able to just sent a v4 
and the rest will reference it ?

-- Alex




On 12/3/26 11:42, Matthieu Baerts wrote:
> Hi Todd, Alexandre,
> 
> On 02/12/2026 20:34, Todd Bert Freed wrote:
>>> FYI, this series is conflicting with the one from Alexandre:
>>>
>>> https://lore.kernel.org/netdev/20261122213200.3207385-1-acassen@corp.free.fr/
>>>
>>> Especially in include/uapi/linux/pkt_cls.h.
>>>
>>> It would be good if you could sync to avoid such conflicts: for the
>>> moment, the CI cannot validate both series at the same time. The same
>>> conflict is visible in the IPRoute2 patches.
>>
>> Thanks for the heads-up. I've applied both, and the two series are
>> compatible, and can be applied in either order. All of the conflicts
>> are additive.
>>
>> Is there some kind of change I can make, that allows both to be
>> exercised in CI? I don't think so, but please let me know if so.
> 
> Thank you for having checked. The conflict I had was with Alexandre's
> patch 6/11 and your patch 7/12:
> 
>   https://lore.kernel.org/20261122213200.3207385-7-acassen@corp.free.fr
>   https://lore.kernel.org/20261124221758.3230929-8-toddfreed@meta.com
> 
> You both adds entries in tcmsg in tc.yaml (which also caused conflicts
> in pkt_cls.h, visible on IPRoute2 side).
> 
> I understand it is not conflicting in a way that series are not
> compatible, but we still need to respect a certain order for the enum :)
> 
> How do you want to solve that? I guess you both don't want to wait and
> are closed to the end? :)
> 
> Would it be OK if one sends a new version, and max a week later (or
> earlier if a new version is required -> use pw-bot), the other one sends
> his? That means I will have to update IPRoute2 each time, but that's OK
> if you ping me on time.
> 
>>> Before sending a new version, please ping me to know what to put in
>>> place there.
>>
>> Will do. There will be a v4 of this series in the next couple of days.
> 
> Thanks! But in this case, let's already drop this series from PW to
> reduce the netdev maintainers queue:
> 
> pw-bot: cr
> 
> Cheers,
> Matt

