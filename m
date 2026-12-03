Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294555;
	b=zTYKCAjnSyLeNqaRkzsC4KA9avIkFUTyvgg31t3uILl5M3lEDPxEvbrHUVF/iaK3UxAY
	 7/HmuBSqRdwdStpz2MJkmTWN4maX6XZHI9Ec0nnrleb8+op7ebxp+OMx0x4Zun9fyyGBr
	 tNzF9Tu09k4ROrHpjmw6Y2TcUqajforuTdRc3QbuPKnOdqD0LQJabZU3FDjWF96BANPDg
	 rqdcghid20rxaVLbMB4mNQvO2phc1Oj9MOwangxjYEuyq6RzFV9xYYS+bfRDTFHahhWOQ
	 ShTg1jzDeQ8fPtZ2qnTe1R7sKAazx6H2oCxXABGoKoeD10Hb8aT3iYnB1yAwvc0xsYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294555;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8YxNOCOjnFnnq4HYqVczGV6AmZknJSuhzXQV0RF5fwk=;
	b=nEXssiosoWdzbLTQlFkJyfN1jaIahCfhm48kYAKS9qrdo0vQijLUZL+w/bKQqbUNEipU
	 Ac4wGkWw2zc3tfAdR18SoPx8m/PKQwGxWQhCCKqUL6toyDkYFGld5VuiHZLWIfA6Ud1rC
	 BVs/1qMnqm7pSnUwofUjavN/2aPgb56ysHDa8R7E3wn5exv4kpYe/EwOxsLnQUCX/2hQo
	 BIMjbIZQ3Ray00twhWFQek49XBwXx5xh4NrvEjz9OqdFOK2fOLo6ww0w7cFELIVisqm/P
	 SMOO4MuBFB8A8aM0tRdKb3er4uMZUy60MPGX0f1T9N4O0mABqYIWPmYfMsBmgDmZniQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFYys1lv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89340606A322;
	Thu,  3 Dec 2026 10:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFYys1lv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD85F1F000C1;
	Thu,  3 Dec 2026 10:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796294555;
	bh=8YxNOCOjnFnnq4HYqVczGV6AmZknJSuhzXQV0RF5fwk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=eFYys1lvAVoWQh0DNcC41VnMEUXND3T2A0/7nC4ezi3qPBGieW8PK10wikaLkbo14
	 +sLbndsZz8dJlu0SpxbLnG8/k+IHMqjuzoU1QcYTSKIjsoXtZYIKdKrrTzToLw1/Lh
	 Au40shBsYtOZyvetI4Iyg3fstPjXOMZtTB5EW1zS46HvpDb8uqVDFAVSyH+c52BkEj
	 cviMvUTQt/z/+KtoFI1x2sjfXWeQ3WAmW2XXjueprzetGB/zzUlhZb2DLg6T2PBama
	 bF8cN8BJYKfzGxrl0zZ1tL2rsm0HY99sgVc1TkmirQKX/Qpa2pw+pqWM+AKZxDCLgc
	 fNZJFGd90yYxA==
Message-ID: <ec7fb901-625d-41b2-a80c-94e733d4e739@kernel.org>
Date: Thu, 3 Dec 2026 11:42:20 +0100
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net-next v3 00/12] psp: introduce socket-less associations
Content-Language: fr
To: Todd Bert Freed <toddfreed@meta.com>,
 Alexandre Cassen <acassen@corp.free.fr>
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
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <CADh2yMwjRdyiJ=EWVa8ayq7bWi2Kij0qVM607S8ur9D9a6TVZA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Todd, Alexandre,

On 02/12/2026 20:34, Todd Bert Freed wrote:
>> FYI, this series is conflicting with the one from Alexandre:
>>
>> https://lore.kernel.org/netdev/20261122213200.3207385-1-acassen@corp.free.fr/
>>
>> Especially in include/uapi/linux/pkt_cls.h.
>>
>> It would be good if you could sync to avoid such conflicts: for the
>> moment, the CI cannot validate both series at the same time. The same
>> conflict is visible in the IPRoute2 patches.
> 
> Thanks for the heads-up. I've applied both, and the two series are
> compatible, and can be applied in either order. All of the conflicts
> are additive.
> 
> Is there some kind of change I can make, that allows both to be
> exercised in CI? I don't think so, but please let me know if so.

Thank you for having checked. The conflict I had was with Alexandre's
patch 6/11 and your patch 7/12:

 https://lore.kernel.org/20261122213200.3207385-7-acassen@corp.free.fr
 https://lore.kernel.org/20261124221758.3230929-8-toddfreed@meta.com

You both adds entries in tcmsg in tc.yaml (which also caused conflicts
in pkt_cls.h, visible on IPRoute2 side).

I understand it is not conflicting in a way that series are not
compatible, but we still need to respect a certain order for the enum :)

How do you want to solve that? I guess you both don't want to wait and
are closed to the end? :)

Would it be OK if one sends a new version, and max a week later (or
earlier if a new version is required -> use pw-bot), the other one sends
his? That means I will have to update IPRoute2 each time, but that's OK
if you ping me on time.

>> Before sending a new version, please ping me to know what to put in
>> place there.
> 
> Will do. There will be a v4 of this series in the next couple of days.

Thanks! But in this case, let's already drop this series from PW to
reduce the netdev maintainers queue:

pw-bot: cr

Cheers,
Matt
