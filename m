Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711332;
	b=qfpVXz/P9ymoGOpHYZoIjK3onOWEUUinkgJ3sH/c4Hnpgc473ezGpl6LmXT773uzC65i
	 R+hylcPdtMcukCq2WKI8R5aeQjt2tLIBPlNNPJWlyMiJaheB6bcRzoBksQReyDe7Srbti
	 ngBH1M7g8fOoUmWi1K8hNdUhXCue28XfIbAUfD1G5eD/+LhMNb6+Ye3M63BqwOclgqy3c
	 r3meAfS1e6Nb+q3S/owwgYcO9GMlVvWHFSvrKSl+IgOofsMWRjUIZGOILEwTmzkwfJOFw
	 YvLhTdDVjMe9t1pJgn1GgPsl23Lqm64FRioSVtMfYA7q+Ho+nNBskb/OTAwoZUOV04g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711332;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WNSLkZbUGtl3hX+v3Eiwna+855xiOEttLzWKYsa9KZc=;
	b=Hc3b1YFXtYfGbrPurtgUfK4WacRxNYbSHr6axzDxzVmiznOoryB/V2ElG7wx/kAbINuc
	 xuoKXEbGZdO0mv9957i51uEqH8sGoKOO5Qf7N3kfBcL0O7LKxu2COmTnszLCYmNulFsj9
	 ZJ+5LrQA44X1KZBSyqTbPRrr/HHCTVkaqnu0hk1CaARlyU6zBGgOYqORjd2TEvbuLjOkg
	 1F6dU2ripHE1y/cbLosALiwMETosF3OCh4al/uoEGDCDsSryzgkMzZ2ypd6M/5CqYJU41
	 7k40I2oDloDRbBRi4JxlUEV8inPqfbMedBVvUzVxKSOZOKt7B3nI6VlI1GqyhJrtMQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=MewtgzyS;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A122606A32F;
	Sat, 19 Dec 2026 20:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A122606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=MewtgzyS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797711330; bh=+QSBibsMcbFpU8eIRMZr4+oqRRUswSr9WpytPQrZm1c=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=MewtgzySA5WMNIZuEYpRdeHF4Urr4bGbqQlHBjMv0jAu6FoYfJL3zPNTiUApUUO7L
	 Zs1jatUunmUDEb2Voy4/ZWrbv/LGKEv06XtLX8OZJGWD5Z7qfZjpm4lCLHAL9s9stz
	 yaSvrJdbMNI4H8QZfTyfdi/m2AWOSrj7soB3vzw4VM4v+RiY3tOGT1BpA6fnejvgz7
	 Z8RBwb2nKNFyJ2Gc7kRefK8JCvONQrP2Z5AfVTX0LiQunSfIiMT2ctDRaVtIwWWCZj
	 Qjsc1vwt5DMA8OVCT22xK+H/JpNYKZ6N56gNLOYCLDSu9/bm2VlpRBgTk1nD5m3FSi
	 T3PwtEPF8lH0A==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 1231F44C0A4B;
	Sat, 19 Dec 2026 21:15:29 +0100 (CET)
Message-ID: <36b51d52-1f80-4e7a-af14-80e623f264d0@corp.free.fr>
Date: Sat, 19 Dec 2026 21:15:28 +0100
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
Subject: Re: [PATCH net-next v6 2/7] net/mlx5e: TC, offload RX queue mapping
 in NIC flows
Content-Language: en-US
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
References: <20261217100953.1155893-1-acassen@corp.free.fr>
 <20261217100953.1155893-3-acassen@corp.free.fr>
 <aadc51cf-0d61-4e7e-81f1-377b27e73733@nvidia.com>
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <aadc51cf-0d61-4e7e-81f1-377b27e73733@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 2:27 PM, Jianbo Liu wrote:
> What if we have "action skbedit mark 1 drop" before "action skbedit 
> queue_mapping 1"? And if queue_mapping follows a CT action, how do we 
> guarantee the packet is delivered to the requested queue on a CT miss?
> 
> So, how about restrict queue_mapping to a single action for now? We can 
> relax it later if needed.
agreed, more simple.

pw-bot: cr
