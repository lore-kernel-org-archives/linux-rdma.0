Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354026;
	b=z1jwILTSuXuyi6l0agORS84vtpyJ9vF0cuKBj7SR1lXxhOuvFlBa0rt9mvCn+YRkq9zU
	 RMIc8/m19gAjdrG2SgUH7wJS+0deFEAqltsyLs2YMWWQsked4oRi3AQdkj/VTunvKa4Z0
	 1QXHun5wTnJfz8RsJuqwRwgh647z7Ab0Yz46y2EcPezMazfQDDcV40xU56Q2/wTlluPef
	 Ffkvcqm0sT/4RmbPfHodAE0atohh5l0TMWS4/sozyu6/P0rUtENy2cpqkGMomhlwrA24j
	 fLQfCf7141LsFeEK9oiBOs7imhhudPy+gRJYSkrKHSTk0fhynH3FKsK94HPDqMi3aKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354026;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PzLp29CRKDRcM4CNx9hkOaoAxASSkWRUq/m7xUkxds4=;
	b=5fGDSrFGxnZbE6XGzgTl4V07Q4QxvzpQesY6UJGgd+SON4R4tdTdBSM2U+dcmpxw4ZVb
	 LYrMLZVbSw3nNxK4y1jezYZZ5XX1lxugqQvnuWmzQg1IzTOIbVfLZbiM/3WCaaoReiG35
	 k+Co1+FTAUOMFc9E0lFhCQPQ2yhAnHvwH0oZYwMUrsyighThcBfe3bRT5hlXszqoX4Gl5
	 LdEDh5TLTEKZkXAduSRlFXZHkY/RTn56v2r5aw5t7wdXeyKCz6kgIk7qb2SrV0RyJc5Ti
	 OuH9WGF96xT3qksvbrVOSkxPcMiMbhO0npF6Btzt/kWxE41ekwOMJ+lee3piunYJTuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=Zkhpum2v;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EA9606A329;
	Tue, 15 Dec 2026 17:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5EA9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=Zkhpum2v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797354023; bh=m9YGf7lJsPgnQ+WGx31Jc41c86OUdd1KzOxhDskRlus=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Zkhpum2v/Ca9/hcRQGpKwaMc0EuZ79zoXsOLpA6XEhtYhcm0RFS9O7YOGJv5Ifkqh
	 CiGLCnSfHfPb9zawdSp+z0cdP6Y6AG5oAw2FV6H1c4Uagd+vEX8FbuWT2acJCfiUZR
	 Ri/4kuRBDB1fgW+xW3eH6gVHNmc5gzphyGL7ybfKQ0fOujr9g7zIyjMDMOX/FkE8/6
	 UAx0qftci7ZRVLVljJUqGZbxTmj0eWYyeU4LAUjZZR7LtFbk1u8VpQeGyYZA/cSUs2
	 6uVRGYvSWjf6ALpdcRtVtFYb0mfJwQMkSo43EbnW2WYe7BQGOGxQwiseQShV8pEmMD
	 F+MwGOBlyX2fg==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id A32DD44C059E;
	Tue, 15 Dec 2026 18:00:21 +0100 (CET)
Message-ID: <15cb4008-d478-49df-b340-7e427eacfc0d@corp.free.fr>
Date: Tue, 15 Dec 2026 18:00:21 +0100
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
Subject: Re: [PATCH net-next v5 5/6] net/mlx5e: TC, match the GTP-U TEID in
 NIC flows
To: Jianbo Liu <jianbol@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Donald Hunter <donald.hunter@gmail.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, Shuah Khan <shuah@kernel.org>,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261214180145.1290933-1-acassen@corp.free.fr>
 <20261214180145.1290933-6-acassen@corp.free.fr>
 <acf06ddd-254b-4623-8030-5f278b0bad98@nvidia.com>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <acf06ddd-254b-4623-8030-5f278b0bad98@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/15/26 10:42, Jianbo Liu wrote:
> With skip_hw, the v2 packet from patch 4 doesn't match the "gtpu_teid 
> 256/0xf00 action drop" rule. Since it has 300 at the TEID offset, 
> wouldn't the offloaded rule drop it?


yes, v5 match any GTP version on the card


> With flex parser profile 3, does the device also advertise 
> MLX5_FLEX_PARSER_GTPU_DW_0_ENABLED? If so, can we match the version
> bits in gtpu_dw_0 along with gtpu_teid?

it does on CX7 fw 28.48.1000 (at least ours)

agreed, will make the version part of the flower key. where flower asks 
for v1 and mlx5 matches it in gtpu_dw_0.

this will also fix sw path, there a packet without a GTPv1 hdr match a 
block holding TEID 0...


thanks for your review !

-- Alexandre
