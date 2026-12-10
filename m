Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922479;
	b=ykEJQKYkyB2DlfmRz9TjrX0gDk9en7B8TdvRd+5OqX9sVPJR++Jf4MWXBrhqXpqj7iXr
	 D4af9YON9r0jvp1dqxQVi0FBFRFc8qUeAKW/KDxx0w0oGC7pMcAB4Y0qWUoe/7qBJ3ZuY
	 3ZMvKwZyeP8SICd6GcFk/YG8Eb8RvrknnhbcDcIcVGUOTpPHl5W1Tij/1cPtUHT3op4P7
	 M/9g0hucl1ewudIYsR2CjMVQeQHVZwWnpItk3fRl6N1s9htPM6FoFl6vy6rudI9gnaz+R
	 VaUxjm/aF/uRazWXjYNFRxSAKS7H+e7AlU7J9lSQSIW8XId7RCqWHab5w9hgfgoq0wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922479;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rRGsKlJvnoH4Zi7NlZ3uU8SVY7kUFXYtYzsQSMEhN/w=;
	b=xsa9JXMbT7WwlX6vHnqIhTnxZ+zJowz+TXDhghwJ6MSsulyer+GdtnDRZ56Ws+Z2B5de
	 N4L62FyVfsnPQUBHwglY49ELzwejise1eAgxw01QW7OVHO5D9XnDzBGkg+V3HtyAmYrIU
	 dKPzSNM/tk4fachPBvLaJDhHjDEmlddwDh4Y3/s/NztjOJChbCs7SJsEY8MGY0Zx06KAP
	 S1okh/50ykmGi1xt2bQV+HKD53cA3eethiAlnayAzweVuIwIz60VN3NCg9FaYUI587r48
	 aJu0fbaMSeV4OzIgTZmZthVvt61NgVeINTYynHZGj33cm3ySRBUErf67ppKGlP/ZaKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=jxhBKV2K;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 344D1606A31A;
	Thu, 10 Dec 2026 17:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 344D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=jxhBKV2K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796922475; bh=+Af80/AkjbQ7XexlE8cOEgYpFiDxkvQeUamOE+JyWSo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=jxhBKV2Kkx5mCdahNcP6uktXEDWG2ta9tGtoMcQQvEKZODWzgcPv9wcU1iVvSsHM5
	 am3/hGeVPi0ZljxwY0TQ/ChGZ3Usr5i9FgEhCpQu7XHfdJyftwvp+wKa5OuCgTJq22
	 8z362Ljk8UTqvoM1wjmucyjryH1hl+9hcqsdGoRfCU/mPsiW7E6cy9yu0A8enrZ6b/
	 mwcSK8cfwfggP/rmrQ93tekWaLwFFKfZ2KUnNS0i4VY5baAMv0ftWArV0g6aE+dJaE
	 A4VvuhmYIg2qoh34V1SRGKWDqx7Nz9+Em/hJjdVcn+1/b8GHpcPyqZ5duAH32q5RyW
	 5/HHjJlCnpkzw==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id A9C8744C0E30;
	Thu, 10 Dec 2026 18:07:53 +0100 (CET)
Message-ID: <a7d503b6-4c54-48e2-b3f8-79da6341fa30@corp.free.fr>
Date: Thu, 10 Dec 2026 18:07:53 +0100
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
Subject: Re: [PATCH net-next v4 0/6] tc flower: tunnel key partitioning for RX
 queue steering
To: Matthieu Baerts <matttbe@kernel.org>
Cc: Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Jianbo Liu <jianbol@nvidia.com>, Donald Hunter <donald.hunter@gmail.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, Shuah Khan <shuah@kernel.org>,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Todd Freed <toddfreed@meta.com>
References: <20261209160921.274900-1-acassen@corp.free.fr>
 <615eb1aa-5ee9-4c80-b4d1-0ce5a2b1c856@kernel.org>
 <86427485-3b36-4a81-9e37-eac2253455e2@kernel.org>
 <58e2c6e0-570f-4e1e-97ce-0497f2c5c8a9@corp.free.fr>
 <d9e1bbaf-b6d3-4673-94b7-6069f72f1190@kernel.org>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <d9e1bbaf-b6d3-4673-94b7-6069f72f1190@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Matt,

FYI: I will submit a v5 on monday or tuesday since Sashiko is starting 
hitting me...

+
Alex


On 12/10/26 17:58, Matthieu Baerts wrote:
> Hi Alex,
> 
> +cc: Todd
> 
> On 10/12/2026 16:54, Alexandre Cassen wrote:
>> Hello Matt,
>>
>> On 12/10/26 10:03, Matthieu Baerts wrote:
>>> ============================== 8< ==============================
>>> + tc filter add dev veth1 ingress protocol ip pref 1 handle 101 flower
>>> skip_hw ip_proto udp dst_port 2152 gtpu_teid 256/0xf00 action drop
>>> + tc filter show dev veth1 ingress pref 1
>>> filter protocol ip flower chain 0
>>> filter protocol ip flower chain 0 handle 0x65
>>>     eth_type ipv4
>>>     ip_proto udp
>>>     dst_port 2152
>>>     skip_hw
>>>     not_in_hw
>>>           action order 1: gact action drop
>>>            random type none pass val 0
>>>            index 1 ref 1 bind 1
>>> ============================== 8< ==============================
>>>
>>> => So the "tc filter show dev $h2 ingress pref 1" doesn't show anything
>>> matching "gtpu_teid 256/0xf00"
>>
>> I think the test skips because the CI kernel does not have Todd's
>> patchset, while the CI tc has it. PSP v4 is in changes-requested, and
>> all the CI branches with my v4 were built without it, up to net-
>> next-2026-12-10--09-00.
> 
> Indeed, thank you for having checked! Probably best to have one
> conflicting series at a time.
> 
> I just switched IPRoute2 to your version without Todd's one. Let's
> re-add your patches to the test branches:
> 
> pw-bot: new
> 
> Cheers,
> Matt

