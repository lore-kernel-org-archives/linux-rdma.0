Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921938;
	b=RJNd8F0tb8vBZQmRnmJJyWOOJk6Sdo4x28oCFTxXWY7t5hJ3E8/se0EBD5Ag2agldYaz
	 jlpuq3QwZ2EahhdxzI7FW4eao2afVhb3gpvoZMtutrrZcDxfgzY9n1DKrdUD6uj9xl+5s
	 Zz7TZ6uWCdtpt2GD9OW3gGu7S2vBhvRxGmEGE/OPvWFYOOdr+xWXr45fRu4aQWmbY75x2
	 gkljpkttlcJizg6itQ2SL0fH81D3XTj2CCun0v8QEG2uFMdp7ORssyEFkIPD8EoZldMC2
	 E6dF+LzqK0K9/biUqEOlBl76pwM48ZX4KAy8xLhm1KRN4QxkqJDrHJaMwe/W/v4RyHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921938;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kvVbitHu1wXyFbhyn5jBY6AeeKusnws/ORNBfW91OE0=;
	b=MtvoG3Xe1eK1hnFnzSaOLL2eMo+cV26WTYH8sx9EvXcMn7a+5XpszqMhwjoUJAVF148p
	 NHy2vC5qsvHJMR1kamKp4tD560PIKQ97T8jvOZr5iTNr8cE3tLxTmeS6OZzHF/s/n8gfp
	 ASAFDtIg2wM4orSSndYCVfP2Wl8ffhDIe3AdxAEBfR1TCUqGJiGgG7MXyrQANnb6VzUoQ
	 WRvq1BqvrsTOCDcqJ+bn69NqgyV+a9K82hB5f8N0HN+zQf0BfjWWYn/8E1xOxZvLhqgn9
	 ehJ8jS9AxnPQUHlstzNhnY7bShYEga128BWJe2Rb6kLTyJetbvwAUTtN3roHBKFEp+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDFpZUke;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BCD5606A335;
	Thu, 10 Dec 2026 16:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDFpZUke
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A59201F0092B;
	Thu, 10 Dec 2026 16:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921937;
	bh=kvVbitHu1wXyFbhyn5jBY6AeeKusnws/ORNBfW91OE0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hDFpZUkeQcknkV4dHgDKRnhOKpPaVWXthcXhf7L8jEFB+kXxctIHI51h8GYAY7Vq2
	 MlyLjdDrY/oXgAm8vBwDEhq+oauoslp8Ywy6+M7Qln60EF/5PXm28DlVwdNsHqAcz8
	 cuR9vJACx/gKgCjF+YX/kRVzYbrPS9VEs9+GuMAYtHGtI9Y4R67UXeroBF5zGXmTtT
	 fpaH1gFj8NzVEgXk7Ziellw+B8l2WYprioNddXxCBTbsLwQVHEZOc+ckdoHlkGIKVm
	 IQcn8BnOWg49vJjbgo1D3E0ATwBFO7ODhYT1g4uhOaKdRmQWR4VoRNA4PD9aldqoea
	 GQetz0IhU5CHA==
Message-ID: <d9e1bbaf-b6d3-4673-94b7-6069f72f1190@kernel.org>
Date: Thu, 10 Dec 2026 17:58:43 +0100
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
Subject: Re: [PATCH net-next v4 0/6] tc flower: tunnel key partitioning for RX
 queue steering
Content-Language: fr
To: Alexandre Cassen <acassen@corp.free.fr>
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
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <58e2c6e0-570f-4e1e-97ce-0497f2c5c8a9@corp.free.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Alex,

+cc: Todd

On 10/12/2026 16:54, Alexandre Cassen wrote:
> Hello Matt,
> 
> On 12/10/26 10:03, Matthieu Baerts wrote:
>> ============================== 8< ==============================
>> + tc filter add dev veth1 ingress protocol ip pref 1 handle 101 flower
>> skip_hw ip_proto udp dst_port 2152 gtpu_teid 256/0xf00 action drop
>> + tc filter show dev veth1 ingress pref 1
>> filter protocol ip flower chain 0
>> filter protocol ip flower chain 0 handle 0x65
>>    eth_type ipv4
>>    ip_proto udp
>>    dst_port 2152
>>    skip_hw
>>    not_in_hw
>>          action order 1: gact action drop
>>           random type none pass val 0
>>           index 1 ref 1 bind 1
>> ============================== 8< ==============================
>>
>> => So the "tc filter show dev $h2 ingress pref 1" doesn't show anything
>> matching "gtpu_teid 256/0xf00"
> 
> I think the test skips because the CI kernel does not have Todd's
> patchset, while the CI tc has it. PSP v4 is in changes-requested, and
> all the CI branches with my v4 were built without it, up to net-
> next-2026-12-10--09-00.

Indeed, thank you for having checked! Probably best to have one
conflicting series at a time.

I just switched IPRoute2 to your version without Todd's one. Let's
re-add your patches to the test branches:

pw-bot: new

Cheers,
Matt
