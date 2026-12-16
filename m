Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422966;
	b=Sdh0Ef0JvricYkodCUf7l4T28K5Xu+V7U4zbAH6F9ZW5ONvphiUECp6m2KgD8ESrwTle
	 UuP1W21VxoVzLskf2wHcM8xiY9NfcUUXfBelv+zWYYQApQbwz89RyF5bfUPIzRnn9jz8C
	 sYJfooDp3bReBcii/333cUAANLY4sAaTQe2JOsFh1IU81OQdS+HFV0l4fJD4IQEUxx7ii
	 Oh/uVjudmSrm3Ya12sWsfGHmP4mB231zJcC9r50BNoyyu7TLoWDpESXEEI0md8xZasFIc
	 zOFOFpphupSg5FIjfyHRpU/OmoVqUmALe49xwaObSo20yDH73q6iEhczBz2ba1QWUvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422966;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qqP/l52Jz1d9d3cTK7cHM+wcg52KyaHwzT7TCyS5kpw=;
	b=C+eQH68e1++9Y5R+vw2AbAinXVqrhXg79Ns18GaDzqaqCdS/n7oVUrHfRwWvjoeMw17R
	 IvVt9hjLq03WXn1zE4bGboHqzHYSTnDuRgU5CFsXf++dqYtohTCK0CJA+2J5CKBBuShlo
	 miIVdVBOE/Bx1ITT5lfHCDEvrhDYgYT8u2zU8+MbnbX/SKaGTGTx5k25Jf8x1+qzjNDYD
	 94PsYdMqW7vB8WeMFC9NG3nSxq+MvJEUnolKJMyJfP+ExftTmtAB6YG62IM6aP0CxTxK/
	 i+9KouoSHzXLG34QYNcnRUNQsYmzABg9/Q4YZH9wHfmxifPplX8+4XVKb/ct8drIrPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=rfLEMoPD;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F22606A32E;
	Wed, 16 Dec 2026 12:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F22606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=rfLEMoPD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797422962; bh=OiSZ+r268kCLYZCco3GS3qsWn1Yh3GYSvf2UkSHJBtI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=rfLEMoPDtyWmCLla2hlhI17wTWIVLwA0matL0ueVySY8DQzAGU08QpmHpPTu4Bpc6
	 rdovjqmhhICjvFYcK8ci+/s3oWwA8apKAbsPaZq3iCsnFHuUhlPqqF5CFlP7NdPQud
	 k7Wx1W08h2P+rzzQfCUD2plGf8aqwdgRTw/7DIhyoPGW7hvZ4H5U3rw96fjjn4BIjk
	 iKbCBHp0pMGTanHyXU3zsiWB+nHVNFR9uNoZk0Jj1Chr7ghd1VVqCTrsxDP2I6A7TY
	 lc51PVlp+raV+DPZlx75vs0fBDgMr2tEWsveA95jRMGZm1Mnds8dQeXy/Fgxx9V+uV
	 ba6fKq2IFnuzA==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 225E544C007E;
	Wed, 16 Dec 2026 13:09:21 +0100 (CET)
Message-ID: <d5bc6a3f-b420-4858-ae7e-3f31c975021b@corp.free.fr>
Date: Wed, 16 Dec 2026 13:09:20 +0100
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
Subject: Re: [PATCH net-next 0/4] net/mlx5e: TC offload with IPsec packet
 offload in NIC mode
To: Jianbo Liu <jianbol@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Cosmin Ratiu <cratiu@nvidia.com>, Boris Pismenny <borisp@nvidia.com>,
 Sabrina Dubroca <sd@queasysnail.net>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org
References: <20261214195423.1399212-1-acassen@corp.free.fr>
 <2f8b8157-fb99-42fc-b7b0-358ab083008d@nvidia.com>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <2f8b8157-fb99-42fc-b7b0-358ab083008d@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Jianbo,


On 12/16/26 04:27, Jianbo Liu wrote:
> I'm not sure a devlink parameter should decide how packets enter a TC 
> chain. Setting postdecrypt_chain to 5 effectively adds a jump to
> chain 5 for decrypted packets, but that jump isn't visible in the TC
> rules.
> 
> If we remove skip_sw from your example, the redirect works in hardware,
> but nothing sends packets to chain 5 if the filter falls back to
> software. Shouldn't the behavior be the same with and without TC
> offload?
> 
> I'm not sure if it's correct, but for NIC mode, could we start with
> tunnel-mode packet offload and send the inner packet back through
> ingress chain 0 after decapsulation? That's where TC starts when 
> software XFRM reinjects the inner packet on the same device.

your option is best, my only point with this devlink param was to keep 
current behaviour if not set, but with your proposal nothing changes for 
a dev that was only filter or only SA...

will drop the devlink in v2 and adapt to the proper plumbing.

one point maybe here is that a filter of chain 0 will match packets 
before and after decryption. is it ok/right to keep the filters with 
goto, ct, or mark mutually exclusive with this SA in the v2 ? (in NIC 
RX, TC and IPsec rules writes the same reg_b and flow_tag)



pw-bot: cr
